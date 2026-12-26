import sys, struct
from elftools.elf.elffile import ELFFile
so = sys.argv[1]
raw = open(so, "rb").read()
elf = ELFFile(open(so, "rb"))
print("sections:")
for s in elf.iter_sections():
    if s.name in (".data.rel.ro", ".rela.dyn", ".dynsym", ".got", ".rodata"):
        print(s.name, hex(s["sh_addr"]), hex(s["sh_offset"]), hex(s["sh_size"]), s["sh_entsize"])
# 找 vtable 符号
symtab = elf.get_section_by_name(".dynsym")
names = ["_ZTV5CUnit", "_ZTV9CGameObject", "_ZTV11CBuilding", "_ZTV6CTower"]
for s in symtab.iter_symbols():
    if any(n in s.name for n in names) or "ZTV" in s.name and ("Unit" in s.name or "Build" in s.name or "Tower" in s.name):
        print("sym", s.name, hex(s["st_value"]), hex(s["st_size"]))
