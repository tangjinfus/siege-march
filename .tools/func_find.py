import sys
from elftools.elf.elffile import ELFFile
so = sys.argv[1]
elf = ELFFile(open(so, "rb"))
symtab = elf.get_section_by_name(".dynsym")
for t in sys.argv[2:]:
    target = int(t, 16)
    best = None
    for s in symtab.iter_symbols():
        v = s["st_value"]; sz = s["st_size"]
        if v and v <= target < v + max(sz, 4):
            best = (s.name, hex(v), hex(sz))
    print(hex(target), best)
