#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""《要塞围城》重打包脚本。

流程：
  1. 读取项目目录中的原始 APK（先断言原始 APK 哈希未变），逐条复刻全部条目
     （保留压缩方式与时间戳），按替换表替换以下条目：
       - lib/arm64-v8a/libfortress-under-siege.so ← build/ 下的补丁版 .so；
       - assets/map01.map / assets/map01.xml ← build/bigmap/ 下的大地图（阶段二）；
       - assets/upgradedef.xml ← build/xml/ 下的去等级限制版（unit 组 maxlevel=9999）。
     同时剔除旧 v1 签名文件（MANIFEST.MF / *.SF / *.RSA 等）。
  2. 调用项目内 build-tools 的 zipalign 对齐。
  3. 使用项目内密钥以 v1+v2+v3 方案签名，输出到 dist/。
  4. 调用 apksigner verify 做签名与摘要校验，zipalign -c 复核，
     并回读 APK 核对全部替换条目与源文件逐字节一致。

所有输入、输出与临时文件均位于 fortress-mod 项目目录内。
"""

import argparse
import copy
import hashlib
import io
import os
import struct
import subprocess
import sys
import zipfile

from project_paths import output_path, stage_environment

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
ORIG_APK = os.path.join(ROOT, "orig", "fortress-1.4.6-original.apk")
ORIG_SHA256 = "addbc138c32c499cff366c93d0bf599dbf0f1405844b7e415ff4dcabafecf27c"
PATCHED_SO = os.path.join(ROOT, "build", "lib", "arm64-v8a", "libfortress-under-siege.so")
SO_ENTRY = "lib/arm64-v8a/libfortress-under-siege.so"
BIGMAP_DIR = os.path.join(ROOT, "build", "bigmap")
XML_DIR = os.path.join(ROOT, "build", "xml")
# 条目名 -> 源文件；所有源文件必须存在，且每个条目必须命中一次
REPLACEMENTS = {
    SO_ENTRY: PATCHED_SO,
    "assets/map01.map": os.path.join(BIGMAP_DIR, "map01.map"),
    "assets/map01.xml": os.path.join(BIGMAP_DIR, "map01.xml"),
    "assets/upgradedef.xml": os.path.join(XML_DIR, "upgradedef.xml"),
}
UNSIGNED_APK = os.path.join(ROOT, "build", "fortress-mod-unsigned.apk")
ALIGNED_APK = os.path.join(ROOT, "build", "fortress-mod-aligned.apk")
OUT_APK = os.path.join(ROOT, "dist", "要塞围城-大地图-1.4.6.apk")
BUILD_TOOLS = os.path.join(ROOT, ".tools", "build-tools", "android-14")
ZIPALIGN = os.path.join(BUILD_TOOLS, "zipalign.exe")
APKSIGNER = os.path.join(BUILD_TOOLS, "apksigner.bat")
KEYSTORE = os.path.join(ROOT, ".keys", "fortress.p12")
KEY_ALIAS = "fortress"
KEY_PASS = "android"
JAVA_HOME = r"D:\install\jdk17"


def is_v1_sig(name):
    upper = name.upper()
    if upper == "META-INF/MANIFEST.MF":
        return True
    if upper.startswith("META-INF/") and upper.rsplit(".", 1)[-1] in ("SF", "RSA", "DSA", "EC"):
        return True
    return False


def raw_zip_repack(raw, payloads, destination, allow_new=()):
    """Copy unchanged compressed members without opening/decompressing assets."""
    records = []
    replaced = set()
    skipped = 0
    with zipfile.ZipFile(io.BytesIO(raw)) as metadata:
        cursor = metadata.start_dir
        comment = metadata.comment
        for info in metadata.infolist():
            assert raw[cursor:cursor + 4] == b"PK\x01\x02", "Invalid central directory"
            lengths = struct.unpack_from("<3H", raw, cursor + 28)
            central = bytearray(raw[cursor:cursor + 46 + sum(lengths)])
            cursor += len(central)
            assert struct.unpack_from("<I", central, 42)[0] != 0xffffffff, "ZIP64 offset unsupported"
            if is_v1_sig(info.filename) or info.filename == "stamp-cert-sha256":
                skipped += 1
                continue
            if info.filename in payloads:
                member = io.BytesIO()
                with zipfile.ZipFile(member, "w") as writer:
                    writer.writestr(copy.copy(info), payloads[info.filename])
                encoded = member.getvalue()
                with zipfile.ZipFile(io.BytesIO(encoded)) as generated:
                    local = encoded[:generated.start_dir]
                    central = bytearray(encoded[generated.start_dir:-22])
                replaced.add(info.filename)
            else:
                start = info.header_offset
                assert raw[start:start + 4] == b"PK\x03\x04", "Invalid local member"
                name_size, extra_size = struct.unpack_from("<2H", raw, start + 26)
                end = start + 30 + name_size + extra_size + info.compress_size
                if info.flag_bits & 8:
                    zip64 = 0xffffffff in struct.unpack_from("<2I", raw, start + 18)
                    end += (20 if zip64 else 12) + (4 if raw[end:end + 4] == b"PK\x07\x08" else 0)
                assert end <= metadata.start_dir, "Member overlaps central directory"
                local = raw[start:end]
            records.append((local, central))
    missing = set(payloads) - replaced
    assert missing <= set(allow_new), "Replacement member missing"
    for name in sorted(missing):
        member = io.BytesIO()
        with zipfile.ZipFile(member, "w") as writer:
            info = zipfile.ZipInfo(name, date_time=(2026, 12, 28, 0, 0, 0))
            info.compress_type = zipfile.ZIP_DEFLATED
            writer.writestr(info, payloads[name])
        encoded = member.getvalue()
        with zipfile.ZipFile(io.BytesIO(encoded)) as generated:
            local = encoded[:generated.start_dir]
            central = bytearray(encoded[generated.start_dir:-22])
        records.append((local, central))
        replaced.add(name)
    assert replaced == set(payloads), "Replacement member missing"
    assert len(records) < 65535, "ZIP64 member count unsupported"
    central_records = []
    offset = 0
    for local, central in records:
        assert offset < 0xffffffff, "ZIP64 archive unsupported"
        struct.pack_into("<I", central, 42, offset)
        destination.write(local)
        offset += len(local)
        central_records.append(central)
    central_size = sum(map(len, central_records))
    assert offset + central_size < 0xffffffff, "ZIP64 archive unsupported"
    for central in central_records:
        destination.write(central)
    destination.write(struct.pack("<4s4H2IH", b"PK\x05\x06", 0, 0,
                                  len(records), len(records), central_size, offset, len(comment)))
    destination.write(comment)
    return len(records), skipped, replaced


def run(cmd, env=None, timeout=300):
    safe = list(cmd)
    for index, arg in enumerate(safe[:-1]):
        if arg in ("--ks-pass", "--key-pass"):
            safe[index + 1] = "[redacted]"
    print(">", " ".join(safe))
    proc = subprocess.run(cmd, cwd=ROOT, env=env, capture_output=True, text=True,
                          encoding="utf-8", errors="replace", timeout=timeout)
    if proc.stdout:
        print(proc.stdout.rstrip())
    if proc.stderr:
        print(proc.stderr.rstrip())
    if proc.returncode != 0:
        raise SystemExit("命令失败(%d): %s" % (proc.returncode, cmd[0]))
    return proc


def main():
    global PATCHED_SO, REPLACEMENTS, UNSIGNED_APK, ALIGNED_APK, OUT_APK
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--stage", type=int, choices=range(1, 7), default=1)
    parser.add_argument("--so")
    parser.add_argument("--output")
    parser.add_argument("--work-dir")
    parser.add_argument("--force", action="store_true")
    parser.add_argument("--panel-font", action="store_true")
    args = parser.parse_args()
    work = output_path(args.work_dir or "build/stage-%d" % args.stage)
    PATCHED_SO = args.so or str(work / "lib/arm64-v8a/libfortress-under-siege.so")
    REPLACEMENTS = dict(REPLACEMENTS, **{SO_ENTRY: PATCHED_SO})
    UNSIGNED_APK = str(output_path(work / "unsigned.apk"))
    ALIGNED_APK = str(output_path(work / "aligned.apk"))
    OUT_APK = str(output_path(args.output or "dist/fortress-stage-%d.apk" % args.stage))
    assert os.path.abspath(OUT_APK) != os.path.join(ROOT, "dist", "要塞围城-大地图-1.4.6.apk"), "Do not overwrite baseline"
    if os.path.exists(OUT_APK) and not args.force:
        raise SystemExit("Output exists; use --force for this stage artifact: " + OUT_APK)
    env = stage_environment(args.stage)
    for path in (UNSIGNED_APK, ALIGNED_APK, OUT_APK):
        print("PRECHECK", output_path(path))
    assert os.path.isfile(ORIG_APK), "找不到原始 APK: " + ORIG_APK
    with open(ORIG_APK, "rb") as source:
        original = source.read()
    orig_sha = hashlib.sha256(original).hexdigest()
    assert orig_sha == ORIG_SHA256, "原始 APK 哈希异常: " + orig_sha
    payloads = {}
    for entry, path in REPLACEMENTS.items():
        assert os.path.isfile(path), "找不到替换源文件: " + path
        data = open(path, "rb").read()
        payloads[entry] = data
        print("替换条目 %s <- %s (%d 字节 sha256: %s)" % (
            entry, os.path.relpath(path, ROOT), len(data), hashlib.sha256(data).hexdigest()))
    added = ()
    if args.panel_font:
        from panel_font import font_payloads
        generated = font_payloads()
        added = tuple(generated)
        payloads.update(generated)
        print("Panel font generated from a vector font directly into opaque APK payloads; no images read")

    os.makedirs(os.path.dirname(UNSIGNED_APK), exist_ok=True)
    os.makedirs(os.path.dirname(OUT_APK), exist_ok=True)

    with open(UNSIGNED_APK, "wb") as destination:
        total, skipped, replaced = raw_zip_repack(original, payloads, destination, added)
    assert replaced == set(payloads), "以下条目未在原始 APK 中命中: %s" % sorted(set(payloads) - replaced)
    print("重打包完成，条目 %d，剔除旧签名/残留 stamp 条目 %d 个" % (total, skipped))
    print("Unchanged assets copied as opaque ZIP members; no images opened or decompressed")

    if os.path.exists(ALIGNED_APK):
        os.remove(ALIGNED_APK)
    run([ZIPALIGN, "-p", "-f", "4", UNSIGNED_APK, ALIGNED_APK], env=env)

    env["JAVA_HOME"] = JAVA_HOME
    env["PATH"] = os.path.join(JAVA_HOME, "bin") + os.pathsep + env.get("PATH", "")
    if os.path.exists(OUT_APK):
        os.remove(OUT_APK)
    run(["cmd", "/c", APKSIGNER, "sign",
         "--ks", KEYSTORE, "--ks-key-alias", KEY_ALIAS,
         "--ks-pass", "pass:" + KEY_PASS, "--key-pass", "pass:" + KEY_PASS,
         "--v1-signing-enabled", "true", "--v2-signing-enabled", "true",
         "--v4-signing-enabled", "false",
         "--out", OUT_APK, ALIGNED_APK], env=env, timeout=300)

    run(["cmd", "/c", APKSIGNER, "verify", "--verbose", "--print-certs", OUT_APK],
        env=env, timeout=120)
    run([ZIPALIGN, "-c", "-p", "4", OUT_APK], env=env)

    # 回读最终 APK：条目数与全部替换内容逐字节核对
    with zipfile.ZipFile(OUT_APK, "r") as zchk:
        infos = zchk.infolist()
        sig_n = sum(1 for i in infos if is_v1_sig(i.filename))
        assert len(infos) - sig_n == total, ("条目数异常", len(infos), sig_n, total)
        for entry, data in payloads.items():
            got = zchk.read(entry)
            assert got == data, "APK 内条目与源文件不一致: " + entry
        final_metadata = {info.filename: info for info in infos}
        with zipfile.ZipFile(io.BytesIO(original)) as original_metadata:
            for info in original_metadata.infolist():
                if info.filename in payloads or is_v1_sig(info.filename) or info.filename == "stamp-cert-sha256":
                    continue
                final = final_metadata[info.filename]
                assert (info.CRC, info.file_size, info.compress_type) == (final.CRC, final.file_size, final.compress_type)
    print("回读核对通过：条目 %d（其中签名条目 %d），替换条目 %s 与源文件逐字节一致" % (
        len(infos), sig_n, sorted(payloads)))
    print("输出 APK: %s (%d 字节)" % (OUT_APK, os.path.getsize(OUT_APK)))
    print("sha256:", hashlib.sha256(open(OUT_APK, "rb").read()).hexdigest())
    print("RESULT=success")


if __name__ == "__main__":
    sys.exit(main())
