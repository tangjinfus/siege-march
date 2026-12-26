#!/usr/bin/env python3
"""按地址/符号名输出带 PLT 符号注释的 arm64 反汇编（只读分析工具）。"""
import sys
from elftools.elf.elffile import ELFFile
from capstone import Cs, CS_ARCH_ARM64, CS_MODE_ARM

P = 'apk/lib/arm64-v8a/libfortress-under-siege.so'
data = open(P, 'rb').read()
e = ELFFile(open(P, 'rb'))
dyn = e.get_section_by_name('.dynsym')
plt = e.get_section_by_name('.plt')
base = plt['sh_addr']
stub = {}
for i, r in enumerate(e.get_section_by_name('.rela.plt').iter_relocations()):
    stub[base + 0x20 + 16 * i] = dyn.get_symbol(r['r_info_sym']).name
syms = [(s['st_value'], s['st_size'], s.name) for s in dyn.iter_symbols() if s.name and s['st_value'] and s['st_size']]
text = e.get_section_by_name('.text')
md = Cs(CS_ARCH_ARM64, CS_MODE_ARM)

def dis(start, size):
    code = data[text['sh_offset'] + start - text['sh_addr']:][:size]
    for ins in md.disasm(code, start):
        op = ins.op_str
        if ins.mnemonic in ('bl', 'b') and op.startswith('#'):
            try:
                t = int(op[1:], 16)
                n = stub.get(t)
                if n:
                    op += ' <' + n + '>'
            except ValueError:
                pass
        print(f'{ins.address:08x}: {ins.mnemonic:8s} {op}')

if __name__ == '__main__':
    arg = sys.argv[1]
    if arg.startswith('0x'):
        a = int(arg, 16)
        n = int(sys.argv[2], 0) if len(sys.argv) > 2 else 0x100
        dis(a, n)
    else:
        for lo, sz, nm in syms:
            if arg in nm:
                print(f'=== {nm} @ {lo:#x} size={sz:#x}')
                dis(lo, sz)
