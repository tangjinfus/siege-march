import sys, struct
from elftools.elf.elffile import ELFFile
so = sys.argv[1]
raw = open(so, "rb").read()
elf = ELFFile(open(so, "rb"))
def off(va):
    # VA -> file offset given load segments
    for s in elf.iter_segments():
        if s["p_type"] == "PT_LOAD" and s["p_vaddr"] <= va < s["p_vaddr"] + s["p_filesz"]:
            return s["p_offset"] + (va - s["p_vaddr"])
    return None
symtab = elf.get_section_by_name(".dynsym")
sym_by_val = {}
for s in symtab.iter_symbols():
    if s["st_value"]:
        sym_by_val.setdefault(s["st_value"], s.name)
for vt, name in ((0x145010, "CUnit"), (0x145360, "CBuilding"), (0x144f50, "CTower")):
    print("===", name, hex(vt))
    o = off(vt)
    for i in range(0, 0x38, 8):
        v = struct.unpack_from("<Q", raw, o + i)[0]
        print("  +%#04x -> %#x %s" % (i, v, sym_by_val.get(v, "")))
