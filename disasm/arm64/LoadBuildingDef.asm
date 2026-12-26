===== LoadBuildingDef 0x60ddc 0x958
00060ddc: stp      x29, x30, [sp, #-0x120]!
00060de0: mov      x1, #0
00060de4: mov      x29, sp
00060de8: add      x2, x29, #0xa8
00060dec: stp      x19, x20, [sp, #0x10]
00060df0: str      x2, [x29, #0x60]
00060df4: mov      x19, x2
00060df8: adrp     x2, #0x149000
00060dfc: stp      x23, x24, [sp, #0x30]
00060e00: mov      x23, x0
00060e04: adrp     x0, #0x105000
00060e08: ldr      x2, [x2, #0xc68]
00060e0c: add      x0, x0, #0xd10
00060e10: stp      x21, x22, [sp, #0x20]
00060e14: stp      x25, x26, [sp, #0x40]
00060e18: ldr      x2, [x2]
00060e1c: str      x2, [x29, #0x118]
00060e20: stp      x27, x28, [sp, #0x50]
00060e24: bl       #0x40540 <_Z7GetPathPKcS0_>
00060e28: mov      x1, x0
00060e2c: mov      x0, x19
00060e30: bl       #0x3c160 <_ZN13TiXmlDocumentC1EPKc>
00060e34: mov      x0, x19
00060e38: mov      w1, #0
00060e3c: bl       #0x3f9c0 <_ZN13TiXmlDocument8LoadFileE13TiXmlEncoding>
00060e40: uxtb     w0, w0
00060e44: cbnz     w0, #0x60eb0
00060e48: adrp     x1, #0x149000
00060e4c: adrp     x2, #0x149000
00060e50: ldr      x0, [x29, #0x100]
00060e54: ldr      x1, [x1, #0xdd8]
00060e58: ldr      x2, [x2, #0xfa0]
00060e5c: add      x1, x1, #0x10
00060e60: str      x1, [x29, #0xa8]
00060e64: cmp      x0, x2
00060e68: b.eq     #0x60e74
00060e6c: cbz      x0, #0x60e74
00060e70: bl       #0x3e230 <_ZdaPv>
00060e74: ldr      x0, [x29, #0x60]
00060e78: bl       #0x3fe90 <_ZN9TiXmlNodeD2Ev>
00060e7c: adrp     x0, #0x149000
00060e80: ldr      x1, [x29, #0x118]
00060e84: ldr      x0, [x0, #0xc68]
00060e88: ldr      x0, [x0]
00060e8c: cmp      x1, x0
00060e90: b.ne     #0x616c8
00060e94: ldp      x19, x20, [sp, #0x10]
00060e98: ldp      x21, x22, [sp, #0x20]
00060e9c: ldp      x23, x24, [sp, #0x30]
00060ea0: ldp      x25, x26, [sp, #0x40]
00060ea4: ldp      x27, x28, [sp, #0x50]
00060ea8: ldp      x29, x30, [sp], #0x120
00060eac: ret      
00060eb0: adrp     x1, #0x105000
00060eb4: ldr      x0, [x29, #0x60]
00060eb8: add      x1, x1, #0xd20
00060ebc: bl       #0x3e810 <_ZN9TiXmlNode10FirstChildEPKc>
00060ec0: cbz      x0, #0x60e48
00060ec4: ldr      x22, [x0, #0x28]
00060ec8: cbz      x22, #0x60e48
00060ecc: adrp     x0, #0x105000
00060ed0: add      x0, x0, #0x6e0
00060ed4: str      x0, [x29, #0x78]
00060ed8: adrp     x0, #0x105000
00060edc: add      x0, x0, #0x800
00060ee0: str      x0, [x29, #0x70]
00060ee4: adrp     x0, #0x105000
00060ee8: add      x0, x0, #0x7f8
00060eec: str      x0, [x29, #0x68]
00060ef0: ldr      x1, [x22]
00060ef4: mov      x0, x22
00060ef8: ldr      x1, [x1, #0x60]
00060efc: blr      x1
00060f00: mov      x20, x0
00060f04: cbz      x0, #0x61428
00060f08: mov      x0, #0x58
00060f0c: bl       #0x3f570 <_Znwm>
00060f10: adrp     x2, #0x149000
00060f14: mov      x19, x0
00060f18: mov      x24, x19
00060f1c: ldr      x1, [x29, #0x78]
00060f20: mov      x0, x20
00060f24: add      x28, x19, #0x38
00060f28: ldr      x2, [x2, #0xec0]
00060f2c: add      x27, x19, #0x40
00060f30: add      x26, x19, #0x48
00060f34: add      x2, x2, #0x18
00060f38: str      x2, [x24], #0x30
00060f3c: str      x2, [x19, #0x30]
00060f40: str      x2, [x19, #0x38]
00060f44: str      x2, [x19, #0x40]
00060f48: str      x2, [x19, #0x48]
00060f4c: bl       #0x3c9a0 <_ZNK12TiXmlElement9AttributeEPKc>
00060f50: mov      x25, x0
00060f54: bl       #0x3cbd0 <strlen>
00060f58: mov      x1, x25
00060f5c: mov      x2, x0
00060f60: mov      x0, x19
00060f64: bl       #0xee9a8
00060f68: ldr      x1, [x29, #0x70]
00060f6c: mov      x0, x20
00060f70: str      wzr, [x19, #8]
00060f74: bl       #0x3c9a0 <_ZNK12TiXmlElement9AttributeEPKc>
00060f78: mov      x21, x0
00060f7c: cbz      x0, #0x60f98
00060f80: adrp     x1, #0x105000
00060f84: add      x1, x1, #0xd30
00060f88: bl       #0x3c350 <strcmp>
00060f8c: cbnz     w0, #0x614b0
00060f90: mov      w0, #1
00060f94: str      w0, [x19, #8]
00060f98: add      x21, x29, #0x9c
00060f9c: ldr      x1, [x29, #0x68]
00060fa0: mov      x0, x20
00060fa4: mov      x2, x21
00060fa8: bl       #0x40030 <_ZNK12TiXmlElement17QueryIntAttributeEPKcPi>
00060fac: cbnz     w0, #0x60fb8
00060fb0: ldr      w0, [x29, #0x9c]
00060fb4: str      w0, [x19, #0xc]
00060fb8: adrp     x1, #0x105000
00060fbc: mov      x0, x20
00060fc0: add      x1, x1, #0xd90
00060fc4: mov      x2, x21
00060fc8: bl       #0x40030 <_ZNK12TiXmlElement17QueryIntAttributeEPKcPi>
00060fcc: cbnz     w0, #0x60fd8
00060fd0: ldr      w0, [x29, #0x9c]
00060fd4: str      w0, [x19, #0x10]
00060fd8: adrp     x1, #0x105000
00060fdc: mov      x0, x20
00060fe0: add      x1, x1, #0xd00
00060fe4: mov      x2, x21
00060fe8: bl       #0x40030 <_ZNK12TiXmlElement17QueryIntAttributeEPKcPi>
00060fec: cbnz     w0, #0x60ff8
00060ff0: ldr      w0, [x29, #0x9c]
00060ff4: str      w0, [x19, #0x14]
00060ff8: adrp     x1, #0x105000
00060ffc: mov      x0, x20
00061000: add      x1, x1, #0xd08
00061004: mov      x2, x21
00061008: bl       #0x40030 <_ZNK12TiXmlElement17QueryIntAttributeEPKcPi>
0006100c: cbnz     w0, #0x61018
00061010: ldr      w0, [x29, #0x9c]
00061014: str      w0, [x19, #0x18]
00061018: adrp     x1, #0x105000
0006101c: mov      x0, x20
00061020: add      x1, x1, #0x940
00061024: mov      x2, x21
00061028: bl       #0x40030 <_ZNK12TiXmlElement17QueryIntAttributeEPKcPi>
0006102c: cbnz     w0, #0x61038
00061030: ldr      w0, [x29, #0x9c]
00061034: str      w0, [x19, #0x1c]
00061038: adrp     x1, #0x105000
0006103c: mov      x0, x20
00061040: add      x1, x1, #0xab0
00061044: mov      x2, x21
00061048: bl       #0x40030 <_ZNK12TiXmlElement17QueryIntAttributeEPKcPi>
0006104c: cbnz     w0, #0x61058
00061050: ldr      w0, [x29, #0x9c]
00061054: str      w0, [x19, #0x20]
00061058: adrp     x1, #0x105000
0006105c: mov      x0, x20
00061060: add      x1, x1, #0x818
00061064: mov      x2, x21
00061068: bl       #0x40030 <_ZNK12TiXmlElement17QueryIntAttributeEPKcPi>
0006106c: cbnz     w0, #0x61078
00061070: ldr      w0, [x29, #0x9c]
00061074: str      w0, [x19, #0x24]
00061078: adrp     x1, #0x105000
0006107c: mov      x0, x20
00061080: add      x1, x1, #0xd98
00061084: mov      x2, x21
00061088: bl       #0x40030 <_ZNK12TiXmlElement17QueryIntAttributeEPKcPi>
0006108c: cbnz     w0, #0x61098
00061090: ldr      w0, [x29, #0x9c]
00061094: str      w0, [x19, #0x28]
00061098: adrp     x1, #0x105000
0006109c: mov      x0, x20
000610a0: add      x1, x1, #0xb08
000610a4: mov      x2, x21
000610a8: bl       #0x40030 <_ZNK12TiXmlElement17QueryIntAttributeEPKcPi>
000610ac: mov      w1, #1
000610b0: cbnz     w0, #0x610b8
000610b4: ldr      w1, [x29, #0x9c]
000610b8: str      w1, [x19, #0x2c]
000610bc: adrp     x1, #0x105000
000610c0: strb     wzr, [x19, #0x50]
000610c4: mov      x0, x20
000610c8: add      x1, x1, #0xda0
000610cc: mov      x2, x21
000610d0: bl       #0x40030 <_ZNK12TiXmlElement17QueryIntAttributeEPKcPi>
000610d4: cbnz     w0, #0x610e8
000610d8: ldr      w0, [x29, #0x9c]
000610dc: cbz      w0, #0x610e8
000610e0: mov      w0, #1
000610e4: strb     w0, [x19, #0x50]
000610e8: adrp     x1, #0x105000
000610ec: mov      x0, x20
000610f0: add      x1, x1, #0xda8
000610f4: bl       #0x3c9a0 <_ZNK12TiXmlElement9AttributeEPKc>
000610f8: cbz      x0, #0x61114
000610fc: str      x0, [x29, #0x88]
00061100: bl       #0x3cbd0 <strlen>
00061104: ldr      x1, [x29, #0x88]
00061108: mov      x2, x0
0006110c: mov      x0, x24
00061110: bl       #0xee9a8
00061114: adrp     x1, #0x105000
00061118: mov      x0, x20
0006111c: add      x1, x1, #0xdb0
00061120: bl       #0x3c9a0 <_ZNK12TiXmlElement9AttributeEPKc>
00061124: cbz      x0, #0x61140
00061128: str      x0, [x29, #0x88]
0006112c: bl       #0x3cbd0 <strlen>
00061130: ldr      x1, [x29, #0x88]
00061134: mov      x2, x0
00061138: mov      x0, x28
0006113c: bl       #0xee9a8
00061140: adrp     x1, #0x105000
00061144: mov      x0, x20
00061148: add      x1, x1, #0xdb8
0006114c: bl       #0x3c9a0 <_ZNK12TiXmlElement9AttributeEPKc>
00061150: cbz      x0, #0x6116c
00061154: str      x0, [x29, #0x88]
00061158: bl       #0x3cbd0 <strlen>
0006115c: ldr      x1, [x29, #0x88]
00061160: mov      x2, x0
00061164: mov      x0, x27
00061168: bl       #0xee9a8
0006116c: adrp     x1, #0x105000
00061170: mov      x0, x20
00061174: add      x1, x1, #0xb10
00061178: bl       #0x3c9a0 <_ZNK12TiXmlElement9AttributeEPKc>
0006117c: cbz      x0, #0x61198
00061180: str      x0, [x29, #0x88]
00061184: bl       #0x3cbd0 <strlen>
00061188: ldr      x1, [x29, #0x88]
0006118c: mov      x2, x0
00061190: mov      x0, x26
00061194: bl       #0xee9a8
00061198: add      x26, x29, #0xa0
0006119c: mov      x1, x25
000611a0: mov      x0, x26
000611a4: add      x2, x29, #0x90
000611a8: bl       #0xec3d4
000611ac: ldr      x27, [x23, #0x268]
000611b0: add      x0, x23, #0x260
000611b4: str      x0, [x29, #0x88]
000611b8: cbz      x27, #0x61588
000611bc: ldr      x21, [x26]
000611c0: mov      x20, x0
000611c4: mov      x24, #0x7fffffff
000611c8: sub      x0, x21, #0x18
000611cc: str      x0, [x29, #0x80]
000611d0: ldur     x28, [x21, #-0x18]
000611d4: ldr      x2, [x27, #0x20]
000611d8: mov      x1, x21
000611dc: mov      x0, x2
000611e0: ldur     x25, [x2, #-0x18]
000611e4: cmp      x25, x28
000611e8: csel     x2, x25, x28, ls
000611ec: bl       #0x3f010 <memcmp>
000611f0: cbnz     w0, #0x6120c
000611f4: sub      x0, x25, x28
000611f8: cmp      x0, x24
000611fc: b.gt     #0x61210
00061200: mov      x1, #-0xffffffff80000000
00061204: cmp      x0, x1
00061208: b.lt     #0x61434
0006120c: tbnz     w0, #0x1f, #0x61434
00061210: mov      x20, x27
00061214: ldr      x27, [x27, #0x10]
00061218: cbnz     x27, #0x611d4
0006121c: ldr      x0, [x29, #0x88]
00061220: cmp      x0, x20
00061224: b.eq     #0x61264
00061228: ldr      x2, [x20, #0x20]
0006122c: mov      x0, x21
00061230: mov      x1, x2
00061234: ldur     x24, [x2, #-0x18]
00061238: cmp      x24, x28
0006123c: csel     x2, x24, x28, ls
00061240: bl       #0x3f010 <memcmp>
00061244: cbnz     w0, #0x6144c
00061248: sub      x0, x28, x24
0006124c: mov      x1, #0x7fffffff
00061250: cmp      x0, x1
00061254: b.gt     #0x61328
00061258: mov      x1, #-0xffffffff80000000
0006125c: cmp      x0, x1
00061260: b.ge     #0x6144c
00061264: mov      x0, #0x30
00061268: add      x21, x23, #0x258
0006126c: mov      x24, x20
00061270: bl       #0x3f570 <_Znwm>
00061274: mov      x20, x0
00061278: ldr      x3, [x26]
0006127c: add      x25, x20, #0x20
00061280: mov      x1, x24
00061284: mov      x2, x25
00061288: mov      x0, x21
0006128c: str      x3, [x20, #0x20]
00061290: adrp     x3, #0x149000
00061294: ldr      x28, [x3, #0xec0]
00061298: str      xzr, [x20, #0x28]
0006129c: add      x3, x28, #0x18
000612a0: str      x3, [x26]
000612a4: bl       #0x3b090 <_ZNSt8_Rb_treeISsSt4pairIKSsP11BuildingDefESt10_Select1stIS4_ESt4lessISsESaIS4_EE29_M_get_insert_hint_unique_posESt23_Rb_tree_const_iteratorIS4_ERS1_>
000612a8: mov      x2, x0
000612ac: mov      x24, x1
000612b0: cbz      x1, #0x61590
000612b4: cbnz     x0, #0x616b0
000612b8: ldr      x0, [x29, #0x88]
000612bc: cmp      x0, x1
000612c0: b.eq     #0x616b0
000612c4: ldr      x1, [x20, #0x20]
000612c8: ldr      x2, [x24, #0x20]
000612cc: mov      x0, x1
000612d0: ldur     x25, [x1, #-0x18]
000612d4: mov      x1, x2
000612d8: ldur     x28, [x2, #-0x18]
000612dc: cmp      x28, x25
000612e0: csel     x2, x28, x25, ls
000612e4: bl       #0x3f010 <memcmp>
000612e8: cbnz     w0, #0x615e4
000612ec: mov      x0, #0x7fffffff
000612f0: sub      x25, x25, x28
000612f4: cmp      x25, x0
000612f8: mov      w0, #0
000612fc: b.le     #0x615d0
00061300: ldr      x3, [x29, #0x88]
00061304: mov      x1, x20
00061308: mov      x2, x24
0006130c: bl       #0xea498
00061310: ldr      x0, [x21, #0x28]
00061314: add      x0, x0, #1
00061318: str      x0, [x21, #0x28]
0006131c: ldr      x21, [x26]
00061320: sub      x0, x21, #0x18
00061324: str      x0, [x29, #0x80]
00061328: adrp     x0, #0x149000
0006132c: str      x19, [x20, #0x28]
00061330: ldr      x1, [x29, #0x80]
00061334: ldr      x0, [x0, #0xec0]
00061338: cmp      x1, x0
0006133c: b.ne     #0x61468
00061340: ldr      x0, [x23, #0x298]
00061344: add      x21, x23, #0x290
00061348: cbz      x0, #0x614a8
0006134c: ldr      w2, [x19, #0xc]
00061350: mov      x20, x21
00061354: ldr      w1, [x0, #0x20]
00061358: cmp      w1, w2
0006135c: b.lt     #0x61440
00061360: mov      x20, x0
00061364: ldr      x0, [x0, #0x10]
00061368: cbnz     x0, #0x61354
0006136c: cmp      x21, x20
00061370: b.eq     #0x61380
00061374: ldr      w0, [x20, #0x20]
00061378: cmp      w0, w2
0006137c: b.le     #0x61424
00061380: mov      x0, #0x30
00061384: add      x24, x23, #0x288
00061388: bl       #0x3f570 <_Znwm>
0006138c: ldr      w26, [x19, #0xc]
00061390: cmp      x21, x20
00061394: str      w26, [x0, #0x20]
00061398: mov      x25, x0
0006139c: str      xzr, [x0, #0x28]
000613a0: add      x28, x0, #0x20
000613a4: b.eq     #0x61500
000613a8: ldr      w27, [x20, #0x20]
000613ac: cmp      w26, w27
000613b0: b.ge     #0x614d0
000613b4: ldr      x2, [x23, #0x2a0]
000613b8: cmp      x20, x2
000613bc: b.eq     #0x613ec
000613c0: mov      x0, x20
000613c4: bl       #0xea2f8
000613c8: mov      x2, x0
000613cc: ldr      w0, [x0, #0x20]
000613d0: cmp      w26, w0
000613d4: b.le     #0x61518
000613d8: ldr      x0, [x2, #0x18]
000613dc: cmp      x0, xzr
000613e0: csel     x2, x2, x20, eq
000613e4: cmp      x0, xzr
000613e8: csel     x20, x20, xzr, ne
000613ec: cbnz     x20, #0x6164c
000613f0: cmp      x21, x2
000613f4: b.eq     #0x6164c
000613f8: ldr      w26, [x25, #0x20]
000613fc: ldr      w27, [x2, #0x20]
00061400: cmp      w27, w26
00061404: cset     w0, gt
00061408: mov      x1, x25
0006140c: mov      x3, x21
00061410: mov      x20, x25
00061414: bl       #0xea498
00061418: ldr      x0, [x24, #0x28]
0006141c: add      x0, x0, #1
00061420: str      x0, [x24, #0x28]
00061424: str      x19, [x20, #0x28]
00061428: ldr      x22, [x22, #0x48]
0006142c: cbnz     x22, #0x60ef0
00061430: b        #0x60e48
00061434: ldr      x27, [x27, #0x18]
00061438: cbnz     x27, #0x611d4
0006143c: b        #0x6121c
00061440: ldr      x0, [x0, #0x18]
00061444: cbnz     x0, #0x61354
00061448: b        #0x6136c
0006144c: tbnz     w0, #0x1f, #0x61264
00061450: adrp     x0, #0x149000
00061454: str      x19, [x20, #0x28]
00061458: ldr      x1, [x29, #0x80]
0006145c: ldr      x0, [x0, #0xec0]
00061460: cmp      x1, x0
00061464: b.eq     #0x61340
00061468: adrp     x0, #0x149000
0006146c: ldr      x0, [x0, #0xbf8]
00061470: cbz      x0, #0x615ec
00061474: sub      x21, x21, #8
00061478: ldaxr    w0, [x21]
0006147c: sub      w1, w0, #1
00061480: stlxr    w2, w1, [x21]
00061484: cbnz     w2, #0x61478
00061488: cmp      w0, wzr
0006148c: b.gt     #0x61340
00061490: ldr      x0, [x29, #0x80]
00061494: add      x1, x29, #0x98
00061498: add      x21, x23, #0x290
0006149c: bl       #0xefbc0
000614a0: ldr      x0, [x23, #0x298]
000614a4: cbnz     x0, #0x6134c
000614a8: mov      x20, x21
000614ac: b        #0x61380
000614b0: adrp     x1, #0x105000
000614b4: mov      x0, x21
000614b8: add      x1, x1, #0xd40
000614bc: bl       #0x3c350 <strcmp>
000614c0: cbnz     w0, #0x614e0
000614c4: mov      w0, #2
000614c8: str      w0, [x19, #8]
000614cc: b        #0x60f98
000614d0: b.gt     #0x61534
000614d4: mov      x0, x25
000614d8: bl       #0x3b4e0 <_ZdlPv>
000614dc: b        #0x61424
000614e0: adrp     x1, #0x105000
000614e4: mov      x0, x21
000614e8: add      x1, x1, #0xd50
000614ec: bl       #0x3c350 <strcmp>
000614f0: cbnz     w0, #0x61568
000614f4: mov      w0, #3
000614f8: str      w0, [x19, #8]
000614fc: b        #0x60f98
00061500: ldr      x0, [x23, #0x2b0]
00061504: cbz      x0, #0x61518
00061508: ldr      x2, [x23, #0x2a8]
0006150c: ldr      w0, [x2, #0x20]
00061510: cmp      w26, w0
00061514: b.gt     #0x61638
00061518: mov      x0, x24
0006151c: mov      x1, x28
00061520: bl       #0x3e3b0 <_ZNSt8_Rb_treeIiSt4pairIKiP11BuildingDefESt10_Select1stIS4_ESt4lessIiESaIS4_EE24_M_get_insert_unique_posERS1_>
00061524: mov      x20, x0
00061528: mov      x2, x1
0006152c: cbnz     x1, #0x613ec
00061530: b        #0x614d4
00061534: ldr      x0, [x23, #0x2a8]
00061538: cmp      x20, x0
0006153c: b.eq     #0x61630
00061540: mov      x0, x20
00061544: bl       #0xea238
00061548: mov      x2, x0
0006154c: ldr      w0, [x0, #0x20]
00061550: cmp      w26, w0
00061554: b.ge     #0x61518
00061558: ldr      x0, [x20, #0x18]
0006155c: cbz      x0, #0x61630
00061560: mov      x20, x2
00061564: b        #0x613ec
00061568: adrp     x1, #0x105000
0006156c: mov      x0, x21
00061570: add      x1, x1, #0xd60
00061574: bl       #0x3c350 <strcmp>
00061578: cbnz     w0, #0x615b0
0006157c: mov      w0, #4
00061580: str      w0, [x19, #8]
00061584: b        #0x60f98
00061588: ldr      x20, [x29, #0x88]
0006158c: b        #0x61264
00061590: ldr      x1, [x20, #0x20]
00061594: sub      x0, x1, #0x18
00061598: cmp      x0, x28
0006159c: b.ne     #0x61654
000615a0: mov      x0, x20
000615a4: mov      x20, x2
000615a8: bl       #0x3b4e0 <_ZdlPv>
000615ac: b        #0x6131c
000615b0: adrp     x1, #0x105000
000615b4: mov      x0, x21
000615b8: add      x1, x1, #0xd70
000615bc: bl       #0x3c350 <strcmp>
000615c0: cbnz     w0, #0x615fc
000615c4: mov      w0, #5
000615c8: str      w0, [x19, #8]
000615cc: b        #0x60f98
000615d0: mov      x1, #-0xffffffff80000000
000615d4: mov      w0, #1
000615d8: cmp      x25, x1
000615dc: b.lt     #0x61300
000615e0: mov      w0, w25
000615e4: lsr      w0, w0, #0x1f
000615e8: b        #0x61300
000615ec: ldur     w0, [x21, #-8]
000615f0: sub      w1, w0, #1
000615f4: stur     w1, [x21, #-8]
000615f8: b        #0x61488
000615fc: adrp     x1, #0x105000
00061600: mov      x0, x21
00061604: add      x1, x1, #0xd78
00061608: bl       #0x3c350 <strcmp>
0006160c: cbz      w0, #0x61640
00061610: adrp     x1, #0x105000
00061614: mov      x0, x21
00061618: add      x1, x1, #0xd80
0006161c: bl       #0x3c350 <strcmp>
00061620: cbnz     w0, #0x61690
00061624: mov      w0, #7
00061628: str      w0, [x19, #8]
0006162c: b        #0x60f98
00061630: mov      x2, x20
00061634: b        #0x61400
00061638: mov      x20, #0
0006163c: b        #0x613ec
00061640: mov      w0, #6
00061644: str      w0, [x19, #8]
00061648: b        #0x60f98
0006164c: mov      w0, #1
00061650: b        #0x61408
00061654: adrp     x3, #0x149000
00061658: ldr      x3, [x3, #0xbf8]
0006165c: cbz      x3, #0x616b8
00061660: sub      x1, x1, #8
00061664: ldaxr    w3, [x1]
00061668: sub      w4, w3, #1
0006166c: stlxr    w5, w4, [x1]
00061670: cbnz     w5, #0x61664
00061674: cmp      w3, wzr
00061678: b.gt     #0x615a0
0006167c: add      x1, x29, #0x98
00061680: str      x2, [x29, #0x88]
00061684: bl       #0xefbc0
00061688: ldr      x2, [x29, #0x88]
0006168c: b        #0x615a0
00061690: adrp     x1, #0x105000
00061694: mov      x0, x21
00061698: add      x1, x1, #0xd88
0006169c: bl       #0x3c350 <strcmp>
000616a0: cbnz     w0, #0x60f98
000616a4: mov      w0, #8
000616a8: str      w0, [x19, #8]
000616ac: b        #0x60f98
000616b0: mov      w0, #1
000616b4: b        #0x61300
000616b8: ldur     w3, [x1, #-8]
000616bc: sub      w4, w3, #1
000616c0: stur     w4, [x1, #-8]
000616c4: b        #0x61674
000616c8: bl       #0x3fc30 <__stack_chk_fail>
000616cc: mov      x19, x0
000616d0: adrp     x0, #0x149000
000616d4: ldr      x1, [x0, #0xec0]
000616d8: ldr      x0, [x29, #0xa0]
000616dc: sub      x0, x0, #0x18
000616e0: cmp      x0, x1
000616e4: b.eq     #0x616f0
000616e8: add      x1, x29, #0x98
000616ec: bl       #0x40590
000616f0: adrp     x1, #0x149000
000616f4: adrp     x2, #0x149000
000616f8: ldr      x0, [x29, #0x100]
000616fc: ldr      x1, [x1, #0xdd8]
00061700: ldr      x2, [x2, #0xfa0]
00061704: add      x1, x1, #0x10
00061708: str      x1, [x29, #0xa8]
0006170c: cmp      x0, x2
00061710: b.eq     #0x6171c
00061714: cbz      x0, #0x6171c
00061718: bl       #0x3e230 <_ZdaPv>
0006171c: ldr      x0, [x29, #0x60]
00061720: bl       #0x3fe90 <_ZN9TiXmlNodeD2Ev>
00061724: mov      x0, x19
00061728: bl       #0x101be4
0006172c: mov      x19, x0
00061730: b        #0x616f0
