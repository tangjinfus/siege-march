=== _ZN10CObjectDef11LoadUnitDefEv @ 0x5db34 size=0xdc0
0005db34: stp      x29, x30, [sp, #-0x180]!
0005db38: mov      x1, #0
0005db3c: mov      x29, sp
0005db40: add      x2, x29, #0x108
0005db44: stp      d8, d9, [sp, #0x60]
0005db48: stp      x19, x20, [sp, #0x10]
0005db4c: str      x2, [x29, #0x70]
0005db50: mov      x19, x2
0005db54: adrp     x2, #0x149000
0005db58: stp      x25, x26, [sp, #0x40]
0005db5c: mov      x25, x0
0005db60: adrp     x0, #0x105000
0005db64: ldr      x2, [x2, #0xc68]
0005db68: add      x0, x0, #0xa00
0005db6c: stp      x21, x22, [sp, #0x20]
0005db70: stp      x23, x24, [sp, #0x30]
0005db74: ldr      x2, [x2]
0005db78: str      x2, [x29, #0x178]
0005db7c: stp      x27, x28, [sp, #0x50]
0005db80: bl       #0x40540 <_Z7GetPathPKcS0_>
0005db84: mov      x1, x0
0005db88: mov      x0, x19
0005db8c: bl       #0x3c160 <_ZN13TiXmlDocumentC1EPKc>
0005db90: mov      x0, x19
0005db94: mov      w1, #0
0005db98: bl       #0x3f9c0 <_ZN13TiXmlDocument8LoadFileE13TiXmlEncoding>
0005db9c: uxtb     w0, w0
0005dba0: cbnz     w0, #0x5dc10
0005dba4: adrp     x1, #0x149000
0005dba8: adrp     x2, #0x149000
0005dbac: ldr      x0, [x29, #0x160]
0005dbb0: ldr      x1, [x1, #0xdd8]
0005dbb4: ldr      x2, [x2, #0xfa0]
0005dbb8: add      x1, x1, #0x10
0005dbbc: str      x1, [x29, #0x108]
0005dbc0: cmp      x0, x2
0005dbc4: b.eq     #0x5dbd0
0005dbc8: cbz      x0, #0x5dbd0
0005dbcc: bl       #0x3e230 <_ZdaPv>
0005dbd0: ldr      x0, [x29, #0x70]
0005dbd4: bl       #0x3fe90 <_ZN9TiXmlNodeD2Ev>
0005dbd8: adrp     x0, #0x149000
0005dbdc: ldr      x1, [x29, #0x178]
0005dbe0: ldr      x0, [x0, #0xc68]
0005dbe4: ldr      x0, [x0]
0005dbe8: cmp      x1, x0
0005dbec: b.ne     #0x5e8a8
0005dbf0: ldp      x19, x20, [sp, #0x10]
0005dbf4: ldp      d8, d9, [sp, #0x60]
0005dbf8: ldp      x21, x22, [sp, #0x20]
0005dbfc: ldp      x23, x24, [sp, #0x30]
0005dc00: ldp      x25, x26, [sp, #0x40]
0005dc04: ldp      x27, x28, [sp, #0x50]
0005dc08: ldp      x29, x30, [sp], #0x180
0005dc0c: ret      
0005dc10: adrp     x1, #0x105000
0005dc14: ldr      x0, [x29, #0x70]
0005dc18: add      x1, x1, #0x958
0005dc1c: bl       #0x3e810 <_ZN9TiXmlNode10FirstChildEPKc>
0005dc20: cbz      x0, #0x5dba4
0005dc24: ldr      x23, [x0, #0x28]
0005dc28: cbz      x23, #0x5dba4
0005dc2c: ldr      s9, #0x5e8f4
0005dc30: adrp     x0, #0x105000
0005dc34: add      x0, x0, #0x6e0
0005dc38: add      x22, x29, #0xa4
0005dc3c: str      x0, [x29, #0x78]
0005dc40: fmov     s8, #1.00000000
0005dc44: ldr      x1, [x23]
0005dc48: mov      x0, x23
0005dc4c: ldr      x1, [x1, #0x60]
0005dc50: blr      x1
0005dc54: mov      x20, x0
0005dc58: cbz      x0, #0x5e3e8
0005dc5c: mov      x0, #0x88
0005dc60: bl       #0x3f570 <_Znwm>
0005dc64: adrp     x2, #0x149000
0005dc68: mov      x19, x0
0005dc6c: mov      x21, x19
0005dc70: ldr      x1, [x29, #0x78]
0005dc74: mov      x0, x20
0005dc78: add      x27, x19, #0x70
0005dc7c: ldr      x2, [x2, #0xec0]
0005dc80: add      x28, x19, #0x78
0005dc84: add      x2, x2, #0x18
0005dc88: str      x2, [x21], #0x50
0005dc8c: str      x2, [x19, #0x50]
0005dc90: str      x2, [x19, #0x70]
0005dc94: str      x2, [x19, #0x78]
0005dc98: bl       #0x3c9a0 <_ZNK12TiXmlElement9AttributeEPKc>
0005dc9c: mov      x24, x0
0005dca0: bl       #0x3cbd0 <strlen>
0005dca4: mov      x1, x24
0005dca8: mov      x2, x0
0005dcac: mov      x0, x19
0005dcb0: bl       #0xee9a8
0005dcb4: adrp     x1, #0x105000
0005dcb8: str      wzr, [x19, #8]
0005dcbc: mov      x0, x20
0005dcc0: add      x1, x1, #0x800
0005dcc4: bl       #0x3c9a0 <_ZNK12TiXmlElement9AttributeEPKc>
0005dcc8: mov      x26, x0
0005dccc: cbz      x0, #0x5dce4
0005dcd0: adrp     x1, #0x105000
0005dcd4: add      x1, x1, #0xa10
0005dcd8: bl       #0x3c350 <strcmp>
0005dcdc: cbnz     w0, #0x5e498
0005dce0: str      wzr, [x19, #8]
0005dce4: adrp     x1, #0x105000
0005dce8: mov      x0, x20
0005dcec: add      x1, x1, #0x7f8
0005dcf0: mov      x2, x22
0005dcf4: bl       #0x40030 <_ZNK12TiXmlElement17QueryIntAttributeEPKcPi>
0005dcf8: cbnz     w0, #0x5dd04
0005dcfc: ldr      w0, [x29, #0xa4]
0005dd00: str      w0, [x19, #0xc]
0005dd04: adrp     x1, #0x105000
0005dd08: strb     wzr, [x19, #0x49]
0005dd0c: mov      x0, x20
0005dd10: add      x1, x1, #0xaa0
0005dd14: mov      x2, x22
0005dd18: bl       #0x40030 <_ZNK12TiXmlElement17QueryIntAttributeEPKcPi>
0005dd1c: cbnz     w0, #0x5dd30
0005dd20: ldr      w0, [x29, #0xa4]
0005dd24: cbz      w0, #0x5dd30
0005dd28: mov      w0, #1
0005dd2c: strb     w0, [x19, #0x49]
0005dd30: adrp     x1, #0x105000
0005dd34: strb     wzr, [x19, #0x48]
0005dd38: mov      x0, x20
0005dd3c: add      x1, x1, #0xaa8
0005dd40: mov      x2, x22
0005dd44: bl       #0x40030 <_ZNK12TiXmlElement17QueryIntAttributeEPKcPi>
0005dd48: cbnz     w0, #0x5dd5c
0005dd4c: ldr      w0, [x29, #0xa4]
0005dd50: cbz      w0, #0x5dd5c
0005dd54: mov      w0, #1
0005dd58: strb     w0, [x19, #0x48]
0005dd5c: adrp     x1, #0x105000
0005dd60: mov      x0, x20
0005dd64: add      x1, x1, #0x938
0005dd68: mov      x2, x22
0005dd6c: bl       #0x40030 <_ZNK12TiXmlElement17QueryIntAttributeEPKcPi>
0005dd70: cbnz     w0, #0x5dd7c
0005dd74: ldr      w0, [x29, #0xa4]
0005dd78: str      w0, [x19, #0x10]
0005dd7c: adrp     x1, #0x105000
0005dd80: mov      x0, x20
0005dd84: add      x1, x1, #0xab0
0005dd88: mov      x2, x22
0005dd8c: bl       #0x40030 <_ZNK12TiXmlElement17QueryIntAttributeEPKcPi>
0005dd90: cbnz     w0, #0x5dd9c
0005dd94: ldr      w0, [x29, #0xa4]
0005dd98: str      w0, [x19, #0x14]
0005dd9c: adrp     x1, #0x105000
0005dda0: mov      x0, x20
0005dda4: add      x1, x1, #0xab8
0005dda8: mov      x2, x22
0005ddac: bl       #0x40030 <_ZNK12TiXmlElement17QueryIntAttributeEPKcPi>
0005ddb0: cbnz     w0, #0x5ddbc
0005ddb4: ldr      w0, [x29, #0xa4]
0005ddb8: str      w0, [x19, #0x18]
0005ddbc: adrp     x1, #0x105000
0005ddc0: mov      x0, x20
0005ddc4: add      x1, x1, #0x940
0005ddc8: mov      x2, x22
0005ddcc: bl       #0x40030 <_ZNK12TiXmlElement17QueryIntAttributeEPKcPi>
0005ddd0: cbnz     w0, #0x5dddc
0005ddd4: ldr      w0, [x29, #0xa4]
0005ddd8: str      w0, [x19, #0x1c]
0005dddc: adrp     x1, #0x105000
0005dde0: mov      x0, x20
0005dde4: add      x1, x1, #0x990
0005dde8: mov      x2, x22
0005ddec: bl       #0x40030 <_ZNK12TiXmlElement17QueryIntAttributeEPKcPi>
0005ddf0: cbnz     w0, #0x5ddfc
0005ddf4: ldr      w0, [x29, #0xa4]
0005ddf8: str      w0, [x19, #0x20]
0005ddfc: adrp     x1, #0x105000
0005de00: mov      x0, x20
0005de04: add      x1, x1, #0x818
0005de08: mov      x2, x22
0005de0c: bl       #0x40030 <_ZNK12TiXmlElement17QueryIntAttributeEPKcPi>
0005de10: cbnz     w0, #0x5de1c
0005de14: ldr      w0, [x29, #0xa4]
0005de18: str      w0, [x19, #0x24]
0005de1c: adrp     x1, #0x105000
0005de20: mov      x0, x20
0005de24: add      x1, x1, #0x828
0005de28: add      x2, x29, #0xb0
0005de2c: bl       #0x3f4a0 <_ZNK12TiXmlElement20QueryDoubleAttributeEPKcPd>
0005de30: cbnz     w0, #0x5de40
0005de34: ldr      d0, [x29, #0xb0]
0005de38: fcvt     s0, d0
0005de3c: str      s0, [x19, #0x28]
0005de40: adrp     x1, #0x105000
0005de44: mov      x0, x20
0005de48: add      x1, x1, #0xac0
0005de4c: add      x2, x29, #0xb8
0005de50: bl       #0x3f4a0 <_ZNK12TiXmlElement20QueryDoubleAttributeEPKcPd>
0005de54: cbnz     w0, #0x5e42c
0005de58: ldr      d0, [x29, #0xb8]
0005de5c: fcvt     s0, d0
0005de60: adrp     x1, #0x105000
0005de64: mov      x0, x20
0005de68: add      x1, x1, #0x860
0005de6c: add      x2, x29, #0xc0
0005de70: str      s0, [x19, #0x2c]
0005de74: bl       #0x3f4a0 <_ZNK12TiXmlElement20QueryDoubleAttributeEPKcPd>
0005de78: cbnz     w0, #0x5de88
0005de7c: ldr      d0, [x29, #0xc0]
0005de80: fcvt     s0, d0
0005de84: str      s0, [x19, #0x38]
0005de88: adrp     x1, #0x105000
0005de8c: mov      x0, x20
0005de90: add      x1, x1, #0xad0
0005de94: add      x2, x29, #0xc8
0005de98: bl       #0x3f4a0 <_ZNK12TiXmlElement20QueryDoubleAttributeEPKcPd>
0005de9c: cbnz     w0, #0x5deac
0005dea0: ldr      d0, [x29, #0xc8]
0005dea4: fcvt     s0, d0
0005dea8: str      s0, [x19, #0x30]
0005deac: adrp     x1, #0x105000
0005deb0: mov      x0, x20
0005deb4: add      x1, x1, #0xae0
0005deb8: add      x2, x29, #0xd0
0005debc: bl       #0x3f4a0 <_ZNK12TiXmlElement20QueryDoubleAttributeEPKcPd>
0005dec0: cbnz     w0, #0x5ded0
0005dec4: ldr      d0, [x29, #0xd0]
0005dec8: fcvt     s0, d0
0005decc: str      s0, [x19, #0x34]
0005ded0: adrp     x1, #0x105000
0005ded4: strb     wzr, [x19, #0x60]
0005ded8: mov      x0, x20
0005dedc: add      x1, x1, #0xaf0
0005dee0: add      x2, x29, #0xd8
0005dee4: str      s9, [x19, #0x64]
0005dee8: bl       #0x3f4a0 <_ZNK12TiXmlElement20QueryDoubleAttributeEPKcPd>
0005deec: cbnz     w0, #0x5df04
0005def0: ldr      d0, [x29, #0xd8]
0005def4: mov      w0, #1
0005def8: strb     w0, [x19, #0x60]
0005defc: fcvt     s0, d0
0005df00: str      s0, [x19, #0x64]
0005df04: adrp     x1, #0x105000
0005df08: mov      x0, x20
0005df0c: add      x1, x1, #0xb00
0005df10: mov      x2, x22
0005df14: bl       #0x40030 <_ZNK12TiXmlElement17QueryIntAttributeEPKcPi>
0005df18: mov      w1, #1
0005df1c: cbnz     w0, #0x5df24
0005df20: ldr      w1, [x29, #0xa4]
0005df24: str      w1, [x19, #0x4c]
0005df28: adrp     x1, #0x105000
0005df2c: mov      x0, x20
0005df30: add      x1, x1, #0xb08
0005df34: mov      x2, x22
0005df38: bl       #0x40030 <_ZNK12TiXmlElement17QueryIntAttributeEPKcPi>
0005df3c: mov      w1, #1
0005df40: cbnz     w0, #0x5df48
0005df44: ldr      w1, [x29, #0xa4]
0005df48: str      w1, [x19, #0x68]
0005df4c: adrp     x1, #0x105000
0005df50: mov      x0, x20
0005df54: add      x1, x1, #0xb10
0005df58: mov      x2, x22
0005df5c: bl       #0x40030 <_ZNK12TiXmlElement17QueryIntAttributeEPKcPi>
0005df60: mov      w1, #0
0005df64: cbnz     w0, #0x5df6c
0005df68: ldr      w1, [x29, #0xa4]
0005df6c: str      w1, [x19, #0x6c]
0005df70: adrp     x1, #0x105000
0005df74: mov      x0, x20
0005df78: add      x1, x1, #0xb18
0005df7c: add      x2, x29, #0xe0
0005df80: str      s8, [x19, #0x58]
0005df84: bl       #0x3f4a0 <_ZNK12TiXmlElement20QueryDoubleAttributeEPKcPd>
0005df88: cbnz     w0, #0x5df98
0005df8c: ldr      d0, [x29, #0xe0]
0005df90: fcvt     s0, d0
0005df94: str      s0, [x19, #0x58]
0005df98: adrp     x1, #0x105000
0005df9c: mov      x0, x20
0005dfa0: add      x1, x1, #0xb20
0005dfa4: bl       #0x3c9a0 <_ZNK12TiXmlElement9AttributeEPKc>
0005dfa8: str      x0, [x29, #0x98]
0005dfac: bl       #0x3cbd0 <strlen>
0005dfb0: ldr      x1, [x29, #0x98]
0005dfb4: mov      x2, x0
0005dfb8: mov      x0, x21
0005dfbc: bl       #0xee9a8
0005dfc0: adrp     x1, #0x105000
0005dfc4: strb     wzr, [x19, #0x3c]
0005dfc8: mov      x0, x20
0005dfcc: add      x1, x1, #0xb28
0005dfd0: mov      x2, x22
0005dfd4: bl       #0x40030 <_ZNK12TiXmlElement17QueryIntAttributeEPKcPi>
0005dfd8: cbnz     w0, #0x5dfec
0005dfdc: ldr      w0, [x29, #0xa4]
0005dfe0: cbz      w0, #0x5dfec
0005dfe4: mov      w0, #1
0005dfe8: strb     w0, [x19, #0x3c]
0005dfec: adrp     x1, #0x105000
0005dff0: mov      x0, x20
0005dff4: add      x1, x1, #0xb38
0005dff8: bl       #0x3c9a0 <_ZNK12TiXmlElement9AttributeEPKc>
0005dffc: adrp     x1, #0x105000
0005e000: mov      x21, x0
0005e004: add      x1, x1, #0xb40
0005e008: bl       #0x3c350 <strcmp>
0005e00c: cbnz     w0, #0x5e40c
0005e010: mov      w0, #1
0005e014: str      w0, [x19, #0x5c]
0005e018: adrp     x1, #0x105000
0005e01c: mov      x0, x20
0005e020: add      x1, x1, #0xba8
0005e024: add      x2, x29, #0xe8
0005e028: str      s8, [x19, #0x40]
0005e02c: bl       #0x3f4a0 <_ZNK12TiXmlElement20QueryDoubleAttributeEPKcPd>
0005e030: cbnz     w0, #0x5e040
0005e034: ldr      d0, [x29, #0xe8]
0005e038: fcvt     s0, d0
0005e03c: str      s0, [x19, #0x40]
0005e040: adrp     x1, #0x105000
0005e044: mov      x0, x20
0005e048: add      x1, x1, #0xbb8
0005e04c: add      x2, x29, #0xf0
0005e050: str      s8, [x19, #0x44]
0005e054: bl       #0x3f4a0 <_ZNK12TiXmlElement20QueryDoubleAttributeEPKcPd>
0005e058: cbnz     w0, #0x5e068
0005e05c: ldr      d0, [x29, #0xf0]
0005e060: fcvt     s0, d0
0005e064: str      s0, [x19, #0x44]
0005e068: adrp     x21, #0x105000
0005e06c: mov      x0, x20
0005e070: add      x1, x21, #0xbd0
0005e074: bl       #0x3c9a0 <_ZNK12TiXmlElement9AttributeEPKc>
0005e078: cbz      x0, #0x5e508
0005e07c: mov      x0, x20
0005e080: add      x1, x21, #0xbd0
0005e084: bl       #0x3c9a0 <_ZNK12TiXmlElement9AttributeEPKc>
0005e088: str      x0, [x29, #0x98]
0005e08c: bl       #0x3cbd0 <strlen>
0005e090: ldr      x1, [x29, #0x98]
0005e094: mov      x2, x0
0005e098: mov      x0, x27
0005e09c: bl       #0xee9a8
0005e0a0: adrp     x21, #0x105000
0005e0a4: mov      x0, x20
0005e0a8: add      x1, x21, #0xbd8
0005e0ac: bl       #0x3c9a0 <_ZNK12TiXmlElement9AttributeEPKc>
0005e0b0: cbz      x0, #0x5e0d8
0005e0b4: mov      x0, x20
0005e0b8: add      x1, x21, #0xbd8
0005e0bc: bl       #0x3c9a0 <_ZNK12TiXmlElement9AttributeEPKc>
0005e0c0: str      x0, [x29, #0x98]
0005e0c4: bl       #0x3cbd0 <strlen>
0005e0c8: ldr      x1, [x29, #0x98]
0005e0cc: mov      x2, x0
0005e0d0: mov      x0, x28
0005e0d4: bl       #0xee9a8
0005e0d8: add      x21, x29, #0xf8
0005e0dc: adrp     x1, #0x105000
0005e0e0: mov      x0, x20
0005e0e4: add      x1, x1, #0xbf0
0005e0e8: mov      x2, x21
0005e0ec: bl       #0x3f4a0 <_ZNK12TiXmlElement20QueryDoubleAttributeEPKcPd>
0005e0f0: fmov     s0, wzr
0005e0f4: cbnz     w0, #0x5e100
0005e0f8: ldr      d0, [x29, #0xf8]
0005e0fc: fcvt     s0, d0
0005e100: add      x0, x29, #0x100
0005e104: adrp     x1, #0x105000
0005e108: mov      x2, x0
0005e10c: str      x0, [x29, #0x80]
0005e110: add      x1, x1, #0xbf8
0005e114: mov      x0, x20
0005e118: str      s0, [x19, #0x80]
0005e11c: bl       #0x3f4a0 <_ZNK12TiXmlElement20QueryDoubleAttributeEPKcPd>
0005e120: fmov     s0, wzr
0005e124: cbnz     w0, #0x5e130
0005e128: ldr      d0, [x29, #0x100]
0005e12c: fcvt     s0, d0
0005e130: add      x0, x29, #0xa8
0005e134: mov      x1, x24
0005e138: mov      x2, x21
0005e13c: mov      x20, x0
0005e140: str      x0, [x29, #0x88]
0005e144: str      s0, [x19, #0x84]
0005e148: bl       #0xec3d4
0005e14c: ldr      x27, [x25, #0x40]
0005e150: add      x0, x25, #0x38
0005e154: str      x0, [x29, #0x98]
0005e158: mov      x21, x0
0005e15c: cbz      x27, #0x5e5cc
0005e160: ldr      x20, [x20]
0005e164: mov      x24, #0x7fffffff
0005e168: sub      x0, x20, #0x18
0005e16c: str      x0, [x29, #0x90]
0005e170: ldur     x28, [x20, #-0x18]
0005e174: ldr      x2, [x27, #0x20]
0005e178: mov      x1, x20
0005e17c: mov      x0, x2
0005e180: ldur     x26, [x2, #-0x18]
0005e184: cmp      x26, x28
0005e188: csel     x2, x26, x28, ls
0005e18c: bl       #0x3f010 <memcmp>
0005e190: cbnz     w0, #0x5e1ac
0005e194: sub      x0, x26, x28
0005e198: cmp      x0, x24
0005e19c: b.gt     #0x5e1b0
0005e1a0: mov      x1, #-0xffffffff80000000
0005e1a4: cmp      x0, x1
0005e1a8: b.lt     #0x5e3f4
0005e1ac: tbnz     w0, #0x1f, #0x5e3f4
0005e1b0: mov      x21, x27
0005e1b4: ldr      x27, [x27, #0x10]
0005e1b8: cbnz     x27, #0x5e174
0005e1bc: ldr      x0, [x29, #0x98]
0005e1c0: cmp      x0, x21
0005e1c4: b.eq     #0x5e204
0005e1c8: ldr      x2, [x21, #0x20]
0005e1cc: mov      x0, x20
0005e1d0: mov      x1, x2
0005e1d4: ldur     x24, [x2, #-0x18]
0005e1d8: cmp      x24, x28
0005e1dc: csel     x2, x24, x28, ls
0005e1e0: bl       #0x3f010 <memcmp>
0005e1e4: cbnz     w0, #0x5e434
0005e1e8: sub      x0, x28, x24
0005e1ec: mov      x1, #0x7fffffff
0005e1f0: cmp      x0, x1
0005e1f4: b.gt     #0x5e2e0
0005e1f8: mov      x1, #-0xffffffff80000000
0005e1fc: cmp      x0, x1
0005e200: b.ge     #0x5e434
0005e204: mov      x0, #0x30
0005e208: mov      x20, x21
0005e20c: add      x24, x25, x0
0005e210: bl       #0x3f570 <_Znwm>
0005e214: ldr      x5, [x29, #0x88]
0005e218: mov      x21, x0
0005e21c: add      x27, x21, #0x20
0005e220: mov      x1, x20
0005e224: mov      x2, x27
0005e228: mov      x0, x24
0005e22c: ldr      x3, [x5]
0005e230: str      x3, [x21, #0x20]
0005e234: adrp     x3, #0x149000
0005e238: ldr      x3, [x3, #0xec0]
0005e23c: str      xzr, [x21, #0x28]
0005e240: add      x4, x3, #0x18
0005e244: str      x3, [x29, #0x90]
0005e248: str      x4, [x5]
0005e24c: bl       #0x3b3b0 <_ZNSt8_Rb_treeISsSt4pairIKSsP7UnitDefESt10_Select1stIS4_ESt4lessISsESaIS4_EE29_M_get_insert_hint_unique_posESt23_Rb_tree_const_iteratorIS4_ERS1_>
0005e250: mov      x2, x0
0005e254: mov      x20, x1
0005e258: ldr      x3, [x29, #0x90]
0005e25c: cbz      x1, #0x5e5d4
0005e260: cbnz     x0, #0x5e764
0005e264: ldr      x0, [x29, #0x98]
0005e268: cmp      x0, x1
0005e26c: b.eq     #0x5e764
0005e270: ldr      x1, [x21, #0x20]
0005e274: ldr      x2, [x20, #0x20]
0005e278: mov      x0, x1
0005e27c: ldur     x27, [x1, #-0x18]
0005e280: mov      x1, x2
0005e284: ldur     x3, [x2, #-0x18]
0005e288: str      x3, [x29, #0x90]
0005e28c: cmp      x3, x27
0005e290: csel     x2, x3, x27, ls
0005e294: bl       #0x3f010 <memcmp>
0005e298: cbnz     w0, #0x5e648
0005e29c: ldr      x3, [x29, #0x90]
0005e2a0: mov      x0, #0x7fffffff
0005e2a4: sub      x27, x27, x3
0005e2a8: cmp      x27, x0
0005e2ac: mov      w0, #0
0005e2b0: b.le     #0x5e634
0005e2b4: ldr      x3, [x29, #0x98]
0005e2b8: mov      x1, x21
0005e2bc: mov      x2, x20
0005e2c0: bl       #0xea498
0005e2c4: ldr      x0, [x24, #0x28]
0005e2c8: add      x0, x0, #1
0005e2cc: str      x0, [x24, #0x28]
0005e2d0: ldr      x0, [x29, #0x88]
0005e2d4: ldr      x20, [x0]
0005e2d8: sub      x0, x20, #0x18
0005e2dc: str      x0, [x29, #0x90]
0005e2e0: adrp     x0, #0x149000
0005e2e4: str      x19, [x21, #0x28]
0005e2e8: ldr      x1, [x29, #0x90]
0005e2ec: ldr      x0, [x0, #0xec0]
0005e2f0: cmp      x1, x0
0005e2f4: b.ne     #0x5e450
0005e2f8: ldr      x0, [x25, #0x70]
0005e2fc: add      x21, x25, #0x68
0005e300: cbz      x0, #0x5e490
0005e304: ldr      w2, [x19, #0xc]
0005e308: mov      x20, x21
0005e30c: ldr      w1, [x0, #0x20]
0005e310: cmp      w2, w1
0005e314: b.gt     #0x5e400
0005e318: mov      x20, x0
0005e31c: ldr      x0, [x0, #0x10]
0005e320: cbnz     x0, #0x5e30c
0005e324: cmp      x21, x20
0005e328: b.eq     #0x5e338
0005e32c: ldr      w0, [x20, #0x20]
0005e330: cmp      w2, w0
0005e334: b.ge     #0x5e3e4
0005e338: mov      x0, #0x30
0005e33c: add      x24, x25, #0x60
0005e340: bl       #0x3f570 <_Znwm>
0005e344: ldr      w27, [x19, #0xc]
0005e348: cmp      x21, x20
0005e34c: str      w27, [x0, #0x20]
0005e350: mov      x26, x0
0005e354: str      xzr, [x0, #0x28]
0005e358: add      x1, x0, #0x20
0005e35c: b.eq     #0x5e520
0005e360: ldr      w28, [x20, #0x20]
0005e364: cmp      w27, w28
0005e368: b.ge     #0x5e4d8
0005e36c: ldr      x2, [x25, #0x78]
0005e370: str      x1, [x29, #0x98]
0005e374: cmp      x20, x2
0005e378: b.eq     #0x5e3ac
0005e37c: mov      x0, x20
0005e380: bl       #0xea2f8
0005e384: mov      x2, x0
0005e388: ldr      w0, [x0, #0x20]
0005e38c: ldr      x1, [x29, #0x98]
0005e390: cmp      w27, w0
0005e394: b.le     #0x5e538
0005e398: ldr      x0, [x2, #0x18]
0005e39c: cmp      x0, xzr
0005e3a0: csel     x2, x2, x20, eq
0005e3a4: cmp      x0, xzr
0005e3a8: csel     x20, x20, xzr, ne
0005e3ac: cbnz     x20, #0x5e6ec
0005e3b0: cmp      x21, x2
0005e3b4: b.eq     #0x5e6ec
0005e3b8: ldr      w27, [x26, #0x20]
0005e3bc: ldr      w28, [x2, #0x20]
0005e3c0: cmp      w28, w27
0005e3c4: cset     w0, gt
0005e3c8: mov      x1, x26
0005e3cc: mov      x3, x21
0005e3d0: mov      x20, x26
0005e3d4: bl       #0xea498
0005e3d8: ldr      x0, [x24, #0x28]
0005e3dc: add      x0, x0, #1
0005e3e0: str      x0, [x24, #0x28]
0005e3e4: str      x19, [x20, #0x28]
0005e3e8: ldr      x23, [x23, #0x48]
0005e3ec: cbnz     x23, #0x5dc44
0005e3f0: b        #0x5dba4
0005e3f4: ldr      x27, [x27, #0x18]
0005e3f8: cbnz     x27, #0x5e174
0005e3fc: b        #0x5e1bc
0005e400: ldr      x0, [x0, #0x18]
0005e404: cbnz     x0, #0x5e30c
0005e408: b        #0x5e324
0005e40c: adrp     x1, #0x105000
0005e410: mov      x0, x21
0005e414: add      x1, x1, #0xb48
0005e418: bl       #0x3c350 <strcmp>
0005e41c: cbnz     w0, #0x5e4b8
0005e420: mov      w0, #5
0005e424: str      w0, [x19, #0x5c]
0005e428: b        #0x5e018
0005e42c: fmov     s0, #15.00000000
0005e430: b        #0x5de60
0005e434: tbnz     w0, #0x1f, #0x5e204
0005e438: adrp     x0, #0x149000
0005e43c: str      x19, [x21, #0x28]
0005e440: ldr      x1, [x29, #0x90]
0005e444: ldr      x0, [x0, #0xec0]
0005e448: cmp      x1, x0
0005e44c: b.eq     #0x5e2f8
0005e450: adrp     x0, #0x149000
0005e454: ldr      x0, [x0, #0xbf8]
0005e458: cbz      x0, #0x5e680
0005e45c: sub      x20, x20, #8
0005e460: ldaxr    w0, [x20]
0005e464: sub      w1, w0, #1
0005e468: stlxr    w2, w1, [x20]
0005e46c: cbnz     w2, #0x5e460
0005e470: cmp      w0, wzr
0005e474: b.gt     #0x5e2f8
0005e478: ldr      x0, [x29, #0x90]
0005e47c: add      x21, x25, #0x68
0005e480: ldr      x1, [x29, #0x80]
0005e484: bl       #0xefbc0
0005e488: ldr      x0, [x25, #0x70]
0005e48c: cbnz     x0, #0x5e304
0005e490: mov      x20, x21
0005e494: b        #0x5e338
0005e498: adrp     x1, #0x105000
0005e49c: mov      x0, x26
0005e4a0: add      x1, x1, #0xa20
0005e4a4: bl       #0x3c350 <strcmp>
0005e4a8: cbnz     w0, #0x5e4e8
0005e4ac: mov      w0, #1
0005e4b0: str      w0, [x19, #8]
0005e4b4: b        #0x5dce4
0005e4b8: adrp     x1, #0x105000
0005e4bc: mov      x0, x21
0005e4c0: add      x1, x1, #0xb50
0005e4c4: bl       #0x3c350 <strcmp>
0005e4c8: cbnz     w0, #0x5e550
0005e4cc: mov      w0, #6
0005e4d0: str      w0, [x19, #0x5c]
0005e4d4: b        #0x5e018
0005e4d8: b.gt     #0x5e570
0005e4dc: mov      x0, x26
0005e4e0: bl       #0x3b4e0 <_ZdlPv>
0005e4e4: b        #0x5e3e4
0005e4e8: adrp     x1, #0x105000
0005e4ec: mov      x0, x26
0005e4f0: add      x1, x1, #0xa30
0005e4f4: bl       #0x3c350 <strcmp>
0005e4f8: cbnz     w0, #0x5e5ac
0005e4fc: mov      w0, #2
0005e500: str      w0, [x19, #8]
0005e504: b        #0x5dce4
0005e508: adrp     x1, #0x105000
0005e50c: mov      x0, x27
0005e510: add      x1, x1, #0xbe0
0005e514: mov      x2, #0xb
0005e518: bl       #0xee9a8
0005e51c: b        #0x5e0a0
0005e520: ldr      x0, [x25, #0x88]
0005e524: cbz      x0, #0x5e538
0005e528: ldr      x2, [x25, #0x80]
0005e52c: ldr      w0, [x2, #0x20]
0005e530: cmp      w27, w0
0005e534: b.gt     #0x5e6cc
0005e538: mov      x0, x24
0005e53c: bl       #0x3e170 <_ZNSt8_Rb_treeIiSt4pairIKiP7UnitDefESt10_Select1stIS4_ESt4lessIiESaIS4_EE24_M_get_insert_unique_posERS1_>
0005e540: mov      x20, x0
0005e544: mov      x2, x1
0005e548: cbnz     x1, #0x5e3ac
0005e54c: b        #0x5e4dc
0005e550: adrp     x1, #0x105000
0005e554: mov      x0, x21
0005e558: add      x1, x1, #0xb60
0005e55c: bl       #0x3c350 <strcmp>
0005e560: cbnz     w0, #0x5e5f4
0005e564: mov      w0, #3
0005e568: str      w0, [x19, #0x5c]
0005e56c: b        #0x5e018
0005e570: ldr      x0, [x25, #0x80]
0005e574: str      x1, [x29, #0x98]
0005e578: cmp      x20, x0
0005e57c: b.eq     #0x5e6c4
0005e580: mov      x0, x20
0005e584: bl       #0xea238
0005e588: mov      x2, x0
0005e58c: ldr      w0, [x0, #0x20]
0005e590: ldr      x1, [x29, #0x98]
0005e594: cmp      w27, w0
0005e598: b.ge     #0x5e538
0005e59c: ldr      x0, [x20, #0x18]
0005e5a0: cbz      x0, #0x5e6c4
0005e5a4: mov      x20, x2
0005e5a8: b        #0x5e3ac
0005e5ac: adrp     x1, #0x105000
0005e5b0: mov      x0, x26
0005e5b4: add      x1, x1, #0xa38
0005e5b8: bl       #0x3c350 <strcmp>
0005e5bc: cbnz     w0, #0x5e614
0005e5c0: mov      w0, #3
0005e5c4: str      w0, [x19, #8]
0005e5c8: b        #0x5dce4
0005e5cc: ldr      x21, [x29, #0x98]
0005e5d0: b        #0x5e204
0005e5d4: ldr      x1, [x21, #0x20]
0005e5d8: sub      x0, x1, #0x18
0005e5dc: cmp      x0, x3
0005e5e0: b.ne     #0x5e6f4
0005e5e4: mov      x0, x21
0005e5e8: mov      x21, x2
0005e5ec: bl       #0x3b4e0 <_ZdlPv>
0005e5f0: b        #0x5e2d0
0005e5f4: adrp     x1, #0x105000
0005e5f8: mov      x0, x21
0005e5fc: add      x1, x1, #0xb68
0005e600: bl       #0x3c350 <strcmp>
0005e604: cbnz     w0, #0x5e650
0005e608: mov      w0, #4
0005e60c: str      w0, [x19, #0x5c]
0005e610: b        #0x5e018
0005e614: adrp     x1, #0x105000
0005e618: mov      x0, x26
0005e61c: add      x1, x1, #0xa40
0005e620: bl       #0x3c350 <strcmp>
0005e624: cbnz     w0, #0x5e690
0005e628: mov      w0, #4
0005e62c: str      w0, [x19, #8]
0005e630: b        #0x5dce4
0005e634: mov      x1, #-0xffffffff80000000
0005e638: mov      w0, #1
0005e63c: cmp      x27, x1
0005e640: b.lt     #0x5e2b4
0005e644: mov      w0, w27
0005e648: lsr      w0, w0, #0x1f
0005e64c: b        #0x5e2b4
0005e650: adrp     x1, #0x105000
0005e654: mov      x0, x21
0005e658: add      x1, x1, #0xb70
0005e65c: bl       #0x3c350 <strcmp>
0005e660: cbz      w0, #0x5e6d4
0005e664: adrp     x1, #0x105000
0005e668: mov      x0, x21
0005e66c: add      x1, x1, #0xb78
0005e670: bl       #0x3c350 <strcmp>
0005e674: cbnz     w0, #0x5e730
0005e678: str      wzr, [x19, #0x5c]
0005e67c: b        #0x5e018
0005e680: ldur     w0, [x20, #-8]
0005e684: sub      w1, w0, #1
0005e688: stur     w1, [x20, #-8]
0005e68c: b        #0x5e470
0005e690: adrp     x1, #0x105000
0005e694: mov      x0, x26
0005e698: add      x1, x1, #0xa48
0005e69c: bl       #0x3c350 <strcmp>
0005e6a0: cbz      w0, #0x5e6e0
0005e6a4: adrp     x1, #0x105000
0005e6a8: mov      x0, x26
0005e6ac: add      x1, x1, #0xa58
0005e6b0: bl       #0x3c350 <strcmp>
0005e6b4: cbnz     w0, #0x5e76c
0005e6b8: mov      w0, #6
0005e6bc: str      w0, [x19, #8]
0005e6c0: b        #0x5dce4
0005e6c4: mov      x2, x20
0005e6c8: b        #0x5e3c0
0005e6cc: mov      x20, #0
0005e6d0: b        #0x5e3ac
0005e6d4: mov      w0, #2
0005e6d8: str      w0, [x19, #0x5c]
0005e6dc: b        #0x5e018
0005e6e0: mov      w0, #5
0005e6e4: str      w0, [x19, #8]
0005e6e8: b        #0x5dce4
0005e6ec: mov      w0, #1
0005e6f0: b        #0x5e3c8
0005e6f4: adrp     x3, #0x149000
0005e6f8: ldr      x3, [x3, #0xbf8]
0005e6fc: cbz      x3, #0x5e7d8
0005e700: sub      x1, x1, #8
0005e704: ldaxr    w3, [x1]
0005e708: sub      w4, w3, #1
0005e70c: stlxr    w5, w4, [x1]
0005e710: cbnz     w5, #0x5e704
0005e714: cmp      w3, wzr
0005e718: b.gt     #0x5e5e4
0005e71c: ldr      x1, [x29, #0x80]
0005e720: str      x2, [x29, #0x98]
0005e724: bl       #0xefbc0
0005e728: ldr      x2, [x29, #0x98]
0005e72c: b        #0x5e5e4
0005e730: adrp     x1, #0x105000
0005e734: mov      x0, x21
0005e738: add      x1, x1, #0xb80
0005e73c: bl       #0x3c350 <strcmp>
0005e740: cbz      w0, #0x5e7a0
0005e744: adrp     x1, #0x105000
0005e748: mov      x0, x21
0005e74c: add      x1, x1, #0xb88
0005e750: bl       #0x3c350 <strcmp>
0005e754: cbnz     w0, #0x5e7b8
0005e758: mov      w0, #8
0005e75c: str      w0, [x19, #0x5c]
0005e760: b        #0x5e018
0005e764: mov      w0, #1
0005e768: b        #0x5e2b4
0005e76c: adrp     x1, #0x105000
0005e770: mov      x0, x26
0005e774: add      x1, x1, #0xa60
0005e778: bl       #0x3c350 <strcmp>
0005e77c: cbz      w0, #0x5e7ac
0005e780: adrp     x1, #0x105000
0005e784: mov      x0, x26
0005e788: add      x1, x1, #0xa68
0005e78c: bl       #0x3c350 <strcmp>
0005e790: cbnz     w0, #0x5e7e8
0005e794: mov      w0, #8
0005e798: str      w0, [x19, #8]
0005e79c: b        #0x5dce4
0005e7a0: mov      w0, #7
0005e7a4: str      w0, [x19, #0x5c]
0005e7a8: b        #0x5e018
0005e7ac: mov      w0, #7
0005e7b0: str      w0, [x19, #8]
0005e7b4: b        #0x5dce4
0005e7b8: adrp     x1, #0x105000
0005e7bc: mov      x0, x21
0005e7c0: add      x1, x1, #0xb90
0005e7c4: bl       #0x3c350 <strcmp>
0005e7c8: cbnz     w0, #0x5e808
0005e7cc: mov      w0, #9
0005e7d0: str      w0, [x19, #0x5c]
0005e7d4: b        #0x5e018
0005e7d8: ldur     w3, [x1, #-8]
0005e7dc: sub      w4, w3, #1
0005e7e0: stur     w4, [x1, #-8]
0005e7e4: b        #0x5e714
0005e7e8: adrp     x1, #0x105000
0005e7ec: mov      x0, x26
0005e7f0: add      x1, x1, #0xa70
0005e7f4: bl       #0x3c350 <strcmp>
0005e7f8: cbnz     w0, #0x5e828
0005e7fc: mov      w0, #9
0005e800: str      w0, [x19, #8]
0005e804: b        #0x5dce4
0005e808: adrp     x1, #0x105000
0005e80c: mov      x0, x21
0005e810: add      x1, x1, #0xb98
0005e814: bl       #0x3c350 <strcmp>
0005e818: cbnz     w0, #0x5e8ac
0005e81c: mov      w0, #0xa
0005e820: str      w0, [x19, #0x5c]
0005e824: b        #0x5e018
0005e828: adrp     x1, #0x105000
0005e82c: mov      x0, x26
0005e830: add      x1, x1, #0xa80
0005e834: bl       #0x3c350 <strcmp>
0005e838: cbnz     w0, #0x5e8d4
0005e83c: mov      w0, #0xa
0005e840: str      w0, [x19, #8]
0005e844: b        #0x5dce4
0005e848: mov      x19, x0
0005e84c: adrp     x0, #0x149000
0005e850: ldr      x21, [x29, #0xa8]
0005e854: ldr      x1, [x0, #0xec0]
0005e858: sub      x0, x21, #0x18
0005e85c: cmp      x0, x1
0005e860: b.eq     #0x5e86c
0005e864: ldr      x1, [x29, #0x80]
0005e868: bl       #0x40590
0005e86c: adrp     x1, #0x149000
0005e870: adrp     x2, #0x149000
0005e874: ldr      x0, [x29, #0x160]
0005e878: ldr      x1, [x1, #0xdd8]
0005e87c: ldr      x2, [x2, #0xfa0]
0005e880: add      x1, x1, #0x10
0005e884: str      x1, [x29, #0x108]
0005e888: cmp      x0, x2
0005e88c: b.eq     #0x5e898
0005e890: cbz      x0, #0x5e898
0005e894: bl       #0x3e230 <_ZdaPv>
0005e898: ldr      x0, [x29, #0x70]
0005e89c: bl       #0x3fe90 <_ZN9TiXmlNodeD2Ev>
0005e8a0: mov      x0, x19
0005e8a4: bl       #0x101be4
0005e8a8: bl       #0x3fc30 <__stack_chk_fail>
0005e8ac: adrp     x1, #0x105000
0005e8b0: mov      x0, x21
0005e8b4: add      x1, x1, #0xba0
0005e8b8: bl       #0x3c350 <strcmp>
0005e8bc: cbnz     w0, #0x5e018
0005e8c0: mov      w0, #0xb
0005e8c4: str      w0, [x19, #0x5c]
0005e8c8: b        #0x5e018
0005e8cc: mov      x19, x0
0005e8d0: b        #0x5e86c
0005e8d4: adrp     x1, #0x105000
0005e8d8: mov      x0, x26
0005e8dc: add      x1, x1, #0xa90
0005e8e0: bl       #0x3c350 <strcmp>
0005e8e4: cbnz     w0, #0x5dce4
0005e8e8: mov      w0, #0xb
0005e8ec: str      w0, [x19, #8]
0005e8f0: b        #0x5dce4
