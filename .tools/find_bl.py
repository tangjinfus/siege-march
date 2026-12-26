import sys
from capstone import Cs, CS_ARCH_ARM64, CS_MODE_ARM
so = sys.argv[1]; targets = set(int(t, 16) for t in sys.argv[2:])
raw = open(so, "rb").read()
md = Cs(CS_ARCH_ARM64, CS_MODE_ARM)
lo, hi = 0x3b700, 0xf0000
for ins in md.disasm(raw[lo:hi], lo):
    if ins.mnemonic in ("bl", "b") and ins.op_str.startswith("#"):
        t = int(ins.op_str[1:], 16)
        if t in targets:
            print(hex(ins.address), ins.mnemonic, hex(t))
