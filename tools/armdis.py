#!/usr/bin/env python3
"""按动态符号名反汇编 arm64-v8a 库中的函数（只读分析工具）。"""
import sys
from elftools.elf.elffile import ELFFile
from capstone import Cs, CS_ARCH_ARM64, CS_MODE_ARM


def load(path):
    with open(path, "rb") as f:
        data = f.read()
    elf = ELFFile(open(path, "rb"))
    symtab = elf.get_section_by_name(".dynsym")
    text = elf.get_section_by_name(".text")
    syms = {}
    for s in symtab.iter_symbols():
        if s.name:
            syms.setdefault(s.name, []).append((s["st_value"], s["st_size"]))
    return data, text, syms


def main():
    path, name = sys.argv[1], sys.argv[2]
    n = int(sys.argv[3]) if len(sys.argv) > 3 else 200
    data, text, syms = load(path)
    matches = [k for k in syms if name in k]
    if not matches:
        print("未找到符号")
        return
    for key in sorted(matches):
        for addr, size in syms[key]:
            print(f"=== {key} @ {addr:#x} size={size:#x}")
            start = text["sh_addr"]
            off = text["sh_offset"] + (addr - start)
            code = data[off:off + max(n, size)]
            md = Cs(CS_ARCH_ARM64, CS_MODE_ARM)
            for ins in md.disasm(code, addr):
                print(f"{ins.address:08x}: {ins.bytes.hex():8s} {ins.mnemonic:8s} {ins.op_str}")


if __name__ == "__main__":
    main()
