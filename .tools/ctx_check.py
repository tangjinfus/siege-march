import sys
from capstone import Cs, CS_ARCH_ARM64, CS_MODE_ARM
so = sys.argv[1]
raw = open(so, "rb").read()
md = Cs(CS_ARCH_ARM64, CS_MODE_ARM)
def show(start, n):
    for ins in md.disasm(raw[start:start+n], start):
        print(f"{ins.address:08x}: {ins.mnemonic:8s} {ins.op_str}")
for a,b in ((0x72c60,0x72d40),(0x3e060,0x3e0a0)):
    print("=== %#x" % a); show(a, b-a)
