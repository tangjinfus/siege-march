#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""重定位后注入代码的运行时地址模拟校验。

以任意加载基址（默认 0x7a00000000，模拟 Android ASLR）重放补丁后 .so 的
代码洞指令，逐条计算 bl/b/adrp+lo12/adr 的实际运行时目标，断言：
  - 外部分支目标 = base + 预期原 .so 虚拟地址；
  - adrp+lo12 数据访问地址 = base + 预期原 .so 虚拟地址；
  - adr / 本地分支目标落在代码洞内正确位置；
  - 不存在加载绝对地址的字面量（ldr Xn, #绝对地址 指向非指令流外裸 VA）。
只读 build/ 下的补丁后 .so，不写任何文件。
"""

import argparse
import json
import os
import sys

from capstone import Cs, CS_ARCH_ARM64, CS_MODE_ARM
from elftools.elf.elffile import ELFFile

import patch_arm64 as patch
from project_paths import output_path

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
SO = os.path.join(ROOT, "build", "lib", "arm64-v8a", "libfortress-under-siege.so")
CAVE = 0x132870
CAVE_CODE_END = 0x132E70   # circle_blocks 起始：其后为静态数据
CAVE_TEXT_END = 0x132EE0   # hook .text 总长 0x670
CAVE2 = patch.CAVE2
CAVE2_END = 0x80BD4   # auto_hook.o .text 总长 0xb34（含尸体与箭矢钩子）
CAVE3 = 0xA9344
CAVE3_END = 0xA97FC   # exp_hook.o .text 总长 0x4b8（战斗经验与实时升级）
CAVE3_LIMIT = 0xAA338
BASE = 0x7A00000000


def sxt(v, bits):
    return v - (1 << bits) if v & (1 << (bits - 1)) else v


def main():
    global SO, CAVE_CODE_END, CAVE_TEXT_END, CAVE2_END, CAVE3_END, BASE
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--stage", type=int, choices=range(1, 7), default=1)
    parser.add_argument("--so")
    parser.add_argument("--objects-dir")
    parser.add_argument("--base", type=lambda value: int(value, 0), default=BASE)
    parser.add_argument("--bundle-123", action="store_true")
    args = parser.parse_args()
    BASE = args.base
    assert BASE % 0x1000 == 0, "ELF load base must be page aligned"
    SO = args.so or str(output_path(
        "build/stage-%d/lib/arm64-v8a/libfortress-under-siege.so" % args.stage))
    objects = output_path(args.objects_dir or ".tools/stage-%d" % args.stage)
    hook, symbols, _ = patch.load_object(str(objects / "hook.o"), patch.SYMBOLS)
    auto, _, _ = patch.load_object(str(objects / "auto_hook.o"), patch.AUTO_SYMBOLS)
    exp, _, _ = patch.load_object(str(objects / "exp_hook.o"), patch.EXP_SYMBOLS)
    CAVE_CODE_END = CAVE + symbols[patch.HOOK_CODE_END_SYMBOL]
    CAVE_TEXT_END = CAVE + len(hook)
    CAVE2_END = CAVE2 + len(auto)
    CAVE3_END = CAVE3 + len(exp)
    expected_branch = patch.HOOK_EXPECTED_BRANCH | patch.AUTO_EXPECTED_BRANCH | patch.EXP_EXPECTED_BRANCH
    expected_data = patch.HOOK_EXPECTED_DATA | patch.AUTO_EXPECTED_DATA | patch.EXP_EXPECTED_DATA
    raw = open(SO, "rb").read()
    if args.bundle_123:
        import feature_module
        descriptor = json.loads((objects / "feature.json").read_text(encoding="utf-8"))
        feature_module.verify(raw[descriptor["base"]:descriptor["end"]], descriptor, patch, BASE)
        assert any(s["p_type"] == "PT_LOAD" and s["p_flags"] == 5 and
                   s["p_vaddr"] <= descriptor["base"] and
                   s["p_vaddr"] + s["p_filesz"] >= descriptor["end"]
                   for s in ELFFile(open(SO, "rb")).iter_segments())
        print("Combined feature module ASLR check passed")
    # 确认代码洞位于可执行第一段（文件偏移==VA）且未越页
    elf = ELFFile(open(SO, "rb"))
    segs = [(s["p_offset"], s["p_vaddr"], s["p_filesz"], s["p_flags"])
            for s in elf.iter_segments() if s["p_type"] == "PT_LOAD"]
    assert segs[0][0] == 0 and segs[0][1] == 0 and segs[0][3] & 1, segs
    assert CAVE_TEXT_END <= 0x133000 and CAVE2_END <= patch.CAVE2_END, (hex(CAVE_TEXT_END), hex(CAVE2_END))
    assert CAVE3_END <= CAVE3_LIMIT, hex(CAVE3_END)

    md = Cs(CS_ARCH_ARM64, CS_MODE_ARM)
    bad = 0
    for name, start, end in (("cave1", CAVE, CAVE_CODE_END), ("cave2", CAVE2, CAVE2_END),
                             ("cave3", CAVE3, CAVE3_END)):
        code = raw[start:end]
        insns = list(md.disasm(code, start))
        assert insns[-1].address == end - 4, (name, len(insns))
        n_ext_branch = n_ext_data = n_local = 0
        for idx, ins in enumerate(insns):
            pc = BASE + ins.address
            w = int.from_bytes(code[ins.address - start:ins.address - start + 4], "little")
            if ins.mnemonic in ("bl", "b"):
                imm26 = sxt(w & 0x03FFFFFF, 26)
                target = (pc + (imm26 << 2)) & ((1 << 64) - 1)
                if start <= (target - BASE) < end:
                    n_local += 1
                    assert (target - BASE) % 4 == 0, (hex(ins.address), hex(target - BASE))
                else:
                    orig = target - BASE
                    assert 0 < orig < 0x143070 or orig >= 0x143070, hex(orig)
                    assert orig in expected_branch, (name, hex(ins.address), hex(orig))
                    n_ext_branch += 1
            elif ins.mnemonic == "adrp":
                rd = w & 0x1F
                immhi = (w >> 5) & 0x7FFFF
                immlo = (w >> 29) & 3
                imm21 = sxt((immhi << 2) | immlo, 21)
                page = ((pc & ~0xFFF) + (imm21 << 12)) & ((1 << 64) - 1)
                nxt = insns[idx + 1] if idx + 1 < len(insns) else None
                if nxt is None or nxt.mnemonic not in ("ldr", "ldrb", "str", "add"):
                    # 仅允许 tramp_touch_begin 重放原指令 adrp x20, 0x149000 后直接 b 回 0x4a224
                    assert nxt is not None and nxt.mnemonic == "b" and rd in (1, 20), (
                        name, hex(ins.address), nxt.mnemonic if nxt else None)
                    orig = page - BASE
                    assert orig == 0x149000, (name, hex(ins.address), hex(orig))
                    n_ext_data += 1
                    continue
                wn = int.from_bytes(code[nxt.address - start:nxt.address - start + 4], "little")
                assert nxt.mnemonic == "add" or ((wn >> 5) & 0x1F) == rd, (
                    name, hex(ins.address), "adrp/后续指令寄存器不匹配")
                lo12 = (wn >> 10) & 0xFFF
                if nxt.mnemonic == "add":
                    assert (wn & 0x7F800000) == 0x11000000, hex(wn)
                    addr = page + lo12
                else:
                    # ldr/ldrb/str 无符号偏移：imm12 按访问宽度缩放
                    reg = nxt.op_str.split(",")[0].strip()
                    if reg.startswith("x"):
                        sh = 3
                    elif reg.startswith("w"):
                        sh = 2
                    elif reg.endswith("b") or nxt.mnemonic.endswith("b"):
                        sh = 0
                    else:
                        sh = 1
                    disp = lo12 << sh
                    assert ("#" + hex(disp)) in nxt.op_str, (
                        name, hex(ins.address), nxt.mnemonic, nxt.op_str, hex(disp))
                    addr = page + disp
                orig = addr - BASE
                assert orig in expected_data, (
                    name, hex(ins.address), hex(orig))
                if orig == 0x499B4:
                    # 返回地址常量：adrp+add 与相邻 cmp 配合，并非常规数据访问
                    assert nxt.mnemonic == "add", (name, hex(ins.address), nxt.mnemonic)
                n_ext_data += 1
            elif ins.mnemonic in ("adr",):
                w2 = int.from_bytes(code[ins.address - start:ins.address - start + 4], "little")
                immlo = (w2 >> 29) & 3
                immhi = (w2 >> 5) & 0x7FFFF
                target = (pc + sxt((immhi << 2) | immlo, 21)) & ((1 << 64) - 1)
                toff = target - BASE
                # adr 仅允许指向本代码洞代码区或其后静态数据（circle_blocks/form_strings）
                lim = CAVE_TEXT_END if name == "cave1" else end
                assert start <= toff < lim, (name, hex(ins.address), hex(toff))
                n_local += 1
            elif ins.mnemonic.startswith("ldr") and "[" not in ins.op_str:
                # 字面量加载只允许指向代码洞内部（若有），不存在时必须报错
                print("发现字面量加载:", name, hex(ins.address), ins.mnemonic, ins.op_str)
                bad += 1
        print("%s: 指令 %d 条，外部 bl/b %d，adrp+lo12 数据访问 %d，本地 adr/分支 %d" % (
            name, len(insns), n_ext_branch, n_ext_data, n_local))
    assert bad == 0, "存在字面量绝对地址加载"
    print("运行时地址模拟通过（基址 %#x）：全部引用按基址平移正确，无裸绝对地址" % BASE)
    print("RESULT=success")


if __name__ == "__main__":
    sys.exit(main())
