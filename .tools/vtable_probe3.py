import sys, struct
from elftools.elf.elffile import ELFFile
so = sys.argv[1]
elf = ELFFile(open(so, "rb"))
rela = elf.get_section_by_name(".rela.dyn")
symtab = elf.get_section_by_name(".dynsym")
targets = {}
for r in rela.iter_relocations():
    targets.setdefault(r["r_offset"], []).append((r["r_info_type"], r["r_info_sym"], r["r_addend"]))
for vt, name in ((0x145010, "CUnit"), (0x145360, "CBuilding"), (0x144f50, "CTower")):
    print("===", name, hex(vt))
    base = vt + 0x10  # 跳过 offset-to-top 和 typeinfo
    for i in range(0, 0x30, 8):
        slot = base + i
        info = targets.get(slot)
        if not info:
            print("  +%#04x (slot %#x): 无重定位" % (i, slot)); continue
        for t, si, add in info:
            sym = symtab.get_symbol(si).name if si else ""
            print("  +%#04x -> type=%d sym=%s addend=%#x" % (i, t, sym or "(relative)", add & 0xffffffffffffffff))
