import sys, struct
from elftools.elf.elffile import ELFFile
so = sys.argv[1]
elf = ELFFile(open(so, "rb"))
rela = elf.get_section_by_name(".rela.dyn")
symtab = elf.get_section_by_name(".dynsym")
targets = {}
for r in rela.iter_relocations():
    targets.setdefault(r["r_offset"], []).append((r["r_info_type"], r["r_info_sym"], r["r_addend"]))
for vt, name, n in ((0x145010, "CUnit", 0x80), (0x145360, "CBuilding", 0xb0), (0x144f50, "CTower", 0xa0)):
    print("===", name, hex(vt))
    base = vt + 0x10
    for i in range(0, n, 8):
        slot = base + i
        info = targets.get(slot)
        if not info:
            print("  +%#04x: -" % (i+0x10)); continue
        for t, si, add in info:
            sym = symtab.get_symbol(si).name if si else ""
            print("  +%#04x -> %s" % (i+0x10, sym))
