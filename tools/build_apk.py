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

import hashlib
import os
import subprocess
import sys
import zipfile

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
ORIG_APK = os.path.join(os.path.dirname(ROOT), "要塞围城（优化版，适配安卓12）_1.4.6.apk")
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


def run(cmd, env=None, timeout=300):
    print(">", " ".join(cmd))
    proc = subprocess.run(cmd, env=env, capture_output=True, text=True,
                          encoding="utf-8", errors="replace", timeout=timeout)
    if proc.stdout:
        print(proc.stdout.rstrip())
    if proc.stderr:
        print(proc.stderr.rstrip())
    if proc.returncode != 0:
        raise SystemExit("命令失败(%d): %s" % (proc.returncode, cmd[0]))
    return proc


def main():
    assert os.path.isfile(ORIG_APK), "找不到原始 APK: " + ORIG_APK
    orig_sha = hashlib.sha256(open(ORIG_APK, "rb").read()).hexdigest()
    assert orig_sha == ORIG_SHA256, "原始 APK 哈希异常: " + orig_sha
    payloads = {}
    for entry, path in REPLACEMENTS.items():
        assert os.path.isfile(path), "找不到替换源文件: " + path
        data = open(path, "rb").read()
        payloads[entry] = data
        print("替换条目 %s <- %s (%d 字节 sha256: %s)" % (
            entry, os.path.relpath(path, ROOT), len(data), hashlib.sha256(data).hexdigest()))

    os.makedirs(os.path.dirname(UNSIGNED_APK), exist_ok=True)
    os.makedirs(os.path.dirname(OUT_APK), exist_ok=True)

    replaced = set()
    skipped = 0
    total = 0
    with zipfile.ZipFile(ORIG_APK, "r") as zin, \
            zipfile.ZipFile(UNSIGNED_APK, "w", allowZip64=True) as zout:
        for info in zin.infolist():
            # 剔除旧 v1 签名条目，以及旧签名后遗留的 source stamp 条目
            # （apksigner 重新签名时会自动移除 stamp-cert-sha256，这里显式跳过以便条目计数自洽）
            if is_v1_sig(info.filename) or info.filename == "stamp-cert-sha256":
                skipped += 1
                continue
            data = payloads[info.filename] if info.filename in payloads else zin.read(info.filename)
            if info.filename in payloads:
                replaced.add(info.filename)
            total += 1
            zi = zipfile.ZipInfo(info.filename, date_time=info.date_time)
            zi.compress_type = info.compress_type
            zi.external_attr = info.external_attr
            zi.internal_attr = info.internal_attr
            zi.create_system = info.create_system
            zi.flag_bits = info.flag_bits & ~0x08  # 避免数据描述符，便于顺序读取
            zout.writestr(zi, data)
    assert replaced == set(REPLACEMENTS), "以下条目未在原始 APK 中命中: %s" % sorted(set(REPLACEMENTS) - replaced)
    print("重打包完成，条目 %d，剔除旧签名/残留 stamp 条目 %d 个" % (total, skipped))

    if os.path.exists(ALIGNED_APK):
        os.remove(ALIGNED_APK)
    run([ZIPALIGN, "-p", "-f", "4", UNSIGNED_APK, ALIGNED_APK])

    env = dict(os.environ)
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
    run([ZIPALIGN, "-c", "-p", "4", OUT_APK])

    # 回读最终 APK：条目数与全部替换内容逐字节核对
    with zipfile.ZipFile(OUT_APK, "r") as zchk:
        infos = zchk.infolist()
        sig_n = sum(1 for i in infos if is_v1_sig(i.filename))
        assert len(infos) - sig_n == total, ("条目数异常", len(infos), sig_n, total)
        for entry, data in payloads.items():
            got = zchk.read(entry)
            assert got == data, "APK 内条目与源文件不一致: " + entry
    print("回读核对通过：条目 %d（其中签名条目 %d），替换条目 %s 与源文件逐字节一致" % (
        len(infos), sig_n, sorted(payloads)))
    print("输出 APK: %s (%d 字节)" % (OUT_APK, os.path.getsize(OUT_APK)))
    print("sha256:", hashlib.sha256(open(OUT_APK, "rb").read()).hexdigest())


if __name__ == "__main__":
    sys.exit(main())
