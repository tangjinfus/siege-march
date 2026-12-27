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

import os
import sys

from capstone import Cs, CS_ARCH_ARM64, CS_MODE_ARM
from elftools.elf.elffile import ELFFile

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
SO = os.path.join(ROOT, "build", "lib", "arm64-v8a", "libfortress-under-siege.so")
CAVE = 0x132870
CAVE_CODE_END = 0x132E70   # circle_blocks 起始：其后为静态数据
CAVE_TEXT_END = 0x132EE0   # hook .text 总长 0x670
CAVE2 = 0x800A0
CAVE2_END = 0x80BD4   # auto_hook.o .text 总长 0xb34（含尸体与箭矢钩子）
BASE = 0x7A00000000


def sxt(v, bits):
    return v - (1 << bits) if v & (1 << (bits - 1)) else v


def main():
    raw = open(SO, "rb").read()
    # 确认代码洞位于可执行第一段（文件偏移==VA）且未越页
    elf = ELFFile(open(SO, "rb"))
    segs = [(s["p_offset"], s["p_vaddr"], s["p_filesz"], s["p_flags"])
            for s in elf.iter_segments() if s["p_type"] == "PT_LOAD"]
    assert segs[0][0] == 0 and segs[0][1] == 0 and segs[0][3] & 1, segs
    assert CAVE_TEXT_END <= 0x133000 and CAVE2_END <= 0x132864, (hex(CAVE_TEXT_END), hex(CAVE2_END))

    md = Cs(CS_ARCH_ARM64, CS_MODE_ARM)
    bad = 0
    for name, start, end in (("cave1", CAVE, CAVE_CODE_END), ("cave2", CAVE2, CAVE2_END)):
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
                    assert orig in (0x3B7E0, 0x3D610, 0x3DEE0, 0x3EA00, 0x3E2B0, 0x3B750,
                                    0x3D1C0, 0x3C5C0, 0x3D480, 0x3CCA0, 0x3E830, 0x3B5F0,
                                    0x3C900, 0x3C080, 0x40370, 0x3E280, 0x4A224, 0x3C9C0,
                                    0x3B920, 0x3F770, 0x3E060, 0x3BD20,
                                    0x3FED0, 0x3D440, 0x40080, 0x3B4E0, 0x3FDA0, 0x3E300,
                                    0x3AFE0, 0x3E5F0, 0x7C560), (name, hex(ins.address), hex(orig))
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
                    assert nxt is not None and nxt.mnemonic == "b" and rd == 20, (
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
                assert orig in (0x149EA8, 0x17ADC0, 0x17ADC4, 0x149990, 0x17AB80, 0x149000,
                                0x1497A8, 0x149770, 0x17ADC8, 0x499B4, 0x103FA8, 0x149918), (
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


if __name__ == "__main__":
    sys.exit(main())
