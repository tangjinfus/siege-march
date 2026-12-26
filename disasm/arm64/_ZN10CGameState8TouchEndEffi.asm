=== _ZN10CGameState8TouchEndEffi @ 0x47d14 size=0x484
00047d14: fd7bb8a9 stp      x29, x30, [sp, #-0x80]!
00047d18: fd030091 mov      x29, sp
00047d1c: f35301a9 stp      x19, x20, [sp, #0x10]
00047d20: 140800d0 adrp     x20, #0x149000
00047d24: f30300aa mov      x19, x0
00047d28: 00844039 ldrb     w0, [x0, #0x21]
00047d2c: f55b02a9 stp      x21, x22, [sp, #0x20]
00047d30: 823646f9 ldr      x2, [x20, #0xc68]
00047d34: f76303a9 stp      x23, x24, [sp, #0x30]
00047d38: f92300f9 str      x25, [sp, #0x40]
00047d3c: 420040f9 ldr      x2, [x2]
00047d40: a23f00f9 str      x2, [x29, #0x78]
00047d44: 60000035 cbnz     w0, #0x47d50
00047d48: 608a4039 ldrb     w0, [x19, #0x22]
00047d4c: e0000034 cbz      w0, #0x47d68
00047d50: 603640b9 ldr      w0, [x19, #0x34]
00047d54: 1f00016b cmp      w0, w1
00047d58: e0010054 b.eq     #0x47d94
00047d5c: 603a40b9 ldr      w0, [x19, #0x38]
00047d60: 1f00016b cmp      w0, w1
00047d64: 60040054 b.eq     #0x47df0
00047d68: 943646f9 ldr      x20, [x20, #0xc68]
00047d6c: a13f40f9 ldr      x1, [x29, #0x78]
00047d70: 800240f9 ldr      x0, [x20]
00047d74: 3f0000eb cmp      x1, x0
00047d78: e1200054 b.ne     #0x48194
00047d7c: f35341a9 ldp      x19, x20, [sp, #0x10]
00047d80: f55b42a9 ldp      x21, x22, [sp, #0x20]
00047d84: f76343a9 ldp      x23, x24, [sp, #0x30]
00047d88: f92340f9 ldr      x25, [sp, #0x40]
00047d8c: fd7bc8a8 ldp      x29, x30, [sp], #0x80
00047d90: c0035fd6 ret      
00047d94: 623a40b9 ldr      w2, [x19, #0x38]
00047d98: 20008052 mov      w0, #1
00047d9c: 7f860039 strb     wzr, [x19, #0x21]
00047da0: 7f3600b9 str      wzr, [x19, #0x34]
00047da4: 3f00026b cmp      w1, w2
00047da8: 60020054 b.eq     #0x47df4
00047dac: 61824039 ldrb     w1, [x19, #0x20]
00047db0: 3f00006b cmp      w1, w0
00047db4: a2fdff54 b.hs     #0x47d68
00047db8: 150800d0 adrp     x21, #0x149000
00047dbc: b55647f9 ldr      x21, [x21, #0xea8]
00047dc0: a0324039 ldrb     w0, [x21, #0xc]
00047dc4: e0010035 cbnz     w0, #0x47e00
00047dc8: 602640f9 ldr      x0, [x19, #0x48]
00047dcc: 801300b4 cbz      x0, #0x4803c
00047dd0: 015040b9 ldr      w1, [x0, #0x50]
00047dd4: 3f040071 cmp      w1, #1
00047dd8: c00b0054 b.eq     #0x47f50
00047ddc: 1f001139 strb     wzr, [x0, #0x440]
00047de0: 605a40f9 ldr      x0, [x19, #0xb0]
00047de4: 7f2600f9 str      xzr, [x19, #0x48]
00047de8: 0ecfff97 bl       #0x3ba20
00047dec: dfffff17 b        #0x47d68
00047df0: 00008052 mov      w0, #0
00047df4: 7f8a0039 strb     wzr, [x19, #0x22]
00047df8: 7f3a00b9 str      wzr, [x19, #0x38]
00047dfc: ecffff17 b        #0x47dac
00047e00: 604640f9 ldr      x0, [x19, #0x88]
00047e04: 006840b9 ldr      w0, [x0, #0x68]
00047e08: 60060034 cbz      w0, #0x47ed4
00047e0c: 1f040071 cmp      w0, #1
00047e10: c1faff54 b.ne     #0x47d68
00047e14: 130800d0 adrp     x19, #0x149000
00047e18: a1c30191 add      x1, x29, #0x70
00047e1c: 0300381e fcvtzs   w3, s0
00047e20: a2d30191 add      x2, x29, #0x74
00047e24: 2400381e fcvtzs   w4, s1
00047e28: 73ba43f9 ldr      x19, [x19, #0x770]
00047e2c: e00313aa mov      x0, x19
00047e30: a37300b9 str      w3, [x29, #0x70]
00047e34: a47700b9 str      w4, [x29, #0x74]
00047e38: 92deff97 bl       #0x3f880
00047e3c: a17340b9 ldr      w1, [x29, #0x70]
00047e40: e00313aa mov      x0, x19
00047e44: a27740b9 ldr      w2, [x29, #0x74]
00047e48: eadbff97 bl       #0x3edf0
00047e4c: f30300aa mov      x19, x0
00047e50: c0f8ffb4 cbz      x0, #0x47d68
00047e54: 000440f9 ldr      x0, [x0, #8]
00047e58: 80f8ffb4 cbz      x0, #0x47d68
00047e5c: 010040f9 ldr      x1, [x0]
00047e60: 212040f9 ldr      x1, [x1, #0x40]
00047e64: 20003fd6 blr      x1
00047e68: 001c0053 uxtb     w0, w0
00047e6c: e0f7ff34 cbz      w0, #0x47d68
00047e70: 610640f9 ldr      x1, [x19, #8]
00047e74: e00301aa mov      x0, x1
00047e78: 210040f9 ldr      x1, [x1]
00047e7c: 212440f9 ldr      x1, [x1, #0x48]
00047e80: 20003fd6 blr      x1
00047e84: f603002a mov      w22, w0
00047e88: a06640b9 ldr      w0, [x21, #0x64]
00047e8c: df02006b cmp      w22, w0
00047e90: 0c140054 b.gt     #0x48110
00047e94: 610640f9 ldr      x1, [x19, #8]
00047e98: e00301aa mov      x0, x1
00047e9c: 210040f9 ldr      x1, [x1]
00047ea0: 212840f9 ldr      x1, [x1, #0x50]
00047ea4: 20003fd6 blr      x1
00047ea8: a06640b9 ldr      w0, [x21, #0x64]
00047eac: 1f00166b cmp      w0, w22
00047eb0: 6b000054 b.lt     #0x47ebc
00047eb4: 0000164b sub      w0, w0, w22
00047eb8: a06600b9 str      w0, [x21, #0x64]
00047ebc: 000800d0 adrp     x0, #0x149000
00047ec0: 01038052 mov      w1, #0x18
00047ec4: 02008052 mov      w2, #0
00047ec8: 008c44f9 ldr      x0, [x0, #0x918]
00047ecc: c9d9ff97 bl       #0x3e5f0
00047ed0: a6ffff17 b        #0x47d68
00047ed4: 603a40f9 ldr      x0, [x19, #0x70]
00047ed8: a117803d str      q1, [x29, #0x50]
00047edc: a01b803d str      q0, [x29, #0x60]
00047ee0: cce0ff97 bl       #0x40210
00047ee4: 001c0053 uxtb     w0, w0
00047ee8: 00f4ff35 cbnz     w0, #0x47d68
00047eec: 150800d0 adrp     x21, #0x149000
00047ef0: a01bc03d ldr      q0, [x29, #0x60]
00047ef4: a117c03d ldr      q1, [x29, #0x50]
00047ef8: b5ba43f9 ldr      x21, [x21, #0x770]
00047efc: a04240f9 ldr      x0, [x21, #0x80]
00047f00: 40f3ffb5 cbnz     x0, #0x47d68
00047f04: e00315aa mov      x0, x21
00047f08: 0ad1ff97 bl       #0x3c330
00047f0c: f60300aa mov      x22, x0
00047f10: c0f2ffb4 cbz      x0, #0x47d68
00047f14: 001042f9 ldr      x0, [x0, #0x420]
00047f18: 000840b9 ldr      w0, [x0, #8]
00047f1c: 1f2c0071 cmp      w0, #0xb
00047f20: 40f2ff54 b.eq     #0x47d68
00047f24: 000800d0 adrp     x0, #0x149000
00047f28: 02008052 mov      w2, #0
00047f2c: e1028052 mov      w1, #0x17
00047f30: 008c44f9 ldr      x0, [x0, #0x918]
00047f34: afd9ff97 bl       #0x3e5f0
00047f38: e00315aa mov      x0, x21
00047f3c: e10316aa mov      x1, x22
00047f40: dccdff97 bl       #0x3b6b0
00047f44: 603e40f9 ldr      x0, [x19, #0x78]
00047f48: facdff97 bl       #0x3b730
00047f4c: 87ffff17 b        #0x47d68
00047f50: 150800d0 adrp     x21, #0x149000
00047f54: a1c30191 add      x1, x29, #0x70
00047f58: 0300381e fcvtzs   w3, s0
00047f5c: a2d30191 add      x2, x29, #0x74
00047f60: 2400381e fcvtzs   w4, s1
00047f64: 16008052 mov      w22, #0
00047f68: b7ba43f9 ldr      x23, [x21, #0x770]
00047f6c: e00317aa mov      x0, x23
00047f70: a37300b9 str      w3, [x29, #0x70]
00047f74: a47700b9 str      w4, [x29, #0x74]
00047f78: e6ddff97 bl       #0x3f710
00047f7c: a17340b9 ldr      w1, [x29, #0x70]
00047f80: e00317aa mov      x0, x23
00047f84: a27740b9 ldr      w2, [x29, #0x74]
00047f88: 9adbff97 bl       #0x3edf0
00047f8c: f70300aa mov      x23, x0
00047f90: 602640f9 ldr      x0, [x19, #0x48]
00047f94: 015040b9 ldr      w1, [x0, #0x50]
00047f98: 3f040071 cmp      w1, #1
00047f9c: e0090054 b.eq     #0x480d8
00047fa0: 98daff97 bl       #0x3ea00
00047fa4: 180800d0 adrp     x24, #0x149000
00047fa8: 612640f9 ldr      x1, [x19, #0x48]
00047fac: bdd3ff97 bl       #0x3cea0
00047fb0: 184744f9 ldr      x24, [x24, #0x888]
00047fb4: 00ffdf08 ldarb    w0, [x24]
00047fb8: 80060036 tbz      w0, #0, #0x48088
00047fbc: 190800d0 adrp     x25, #0x149000
00047fc0: a27340b9 ldr      w2, [x29, #0x70]
00047fc4: 20d743f9 ldr      x0, [x25, #0x7a8]
00047fc8: 612640f9 ldr      x1, [x19, #0x48]
00047fcc: a37740b9 ldr      w3, [x29, #0x74]
00047fd0: 54ceff97 bl       #0x3b920
00047fd4: 622640f9 ldr      x2, [x19, #0x48]
00047fd8: 5f001139 strb     wzr, [x2, #0x440]
00047fdc: 37f0ffb4 cbz      x23, #0x47de0
00047fe0: a17340b9 ldr      w1, [x29, #0x70]
00047fe4: df060071 cmp      w22, #1
00047fe8: a07740b9 ldr      w0, [x29, #0x74]
00047fec: 246c1c53 lsl      w4, w1, #4
00047ff0: 036c1c53 lsl      w3, w0, #4
00047ff4: 8108010b add      w1, w4, w1, lsl #2
00047ff8: 6008000b add      w0, w3, w0, lsl #2
00047ffc: 2000221e scvtf    s0, w1
00048000: 0100221e scvtf    s1, w0
00048004: 0290241e fmov     s2, #10.00000000
00048008: 0028221e fadd     s0, s0, s2
0004800c: 2128221e fadd     s1, s1, s2
00048010: 000b0054 b.eq     #0x48170
00048014: 40f85039 ldrb     w0, [x2, #0x43e]
00048018: 40eeff35 cbnz     w0, #0x47de0
0004801c: e10240b9 ldr      w1, [x23]
00048020: 20cc8352 mov      w0, #0x1e61
00048024: 3f00006a tst      w1, w0
00048028: c1edff54 b.ne     #0x47de0
0004802c: a0ba43f9 ldr      x0, [x21, #0x770]
00048030: 01008052 mov      w1, #0
00048034: 7bd4ff97 bl       #0x3d220
00048038: 6affff17 b        #0x47de0
0004803c: 000800b0 adrp     x0, #0x149000
00048040: 00b843f9 ldr      x0, [x0, #0x770]
00048044: c3d6ff97 bl       #0x3db50
00048048: 602600f9 str      x0, [x19, #0x48]
0004804c: e0e8ffb4 cbz      x0, #0x47d68
00048050: 000800b0 adrp     x0, #0x149000
00048054: e1028052 mov      w1, #0x17
00048058: 02008052 mov      w2, #0
0004805c: 008c44f9 ldr      x0, [x0, #0x918]
00048060: 64d9ff97 bl       #0x3e5f0
00048064: 602640f9 ldr      x0, [x19, #0x48]
00048068: 22008052 mov      w2, #1
0004806c: 015040b9 ldr      w1, [x0, #0x50]
00048070: 02001139 strb     w2, [x0, #0x440]
00048074: 3f040071 cmp      w1, #1
00048078: 605a40f9 ldr      x0, [x19, #0xb0]
0004807c: 60050054 b.eq     #0x48128
00048080: 68ceff97 bl       #0x3ba20
00048084: 39ffff17 b        #0x47d68
00048088: e00318aa mov      x0, x24
0004808c: 190800b0 adrp     x25, #0x149000
00048090: 1ce1ff97 bl       #0x40500
00048094: 60f9ff34 cbz      w0, #0x47fc0
00048098: 21d743f9 ldr      x1, [x25, #0x7a8]
0004809c: e00318aa mov      x0, x24
000480a0: a13300f9 str      x1, [x29, #0x60]
000480a4: 3f0000f9 str      xzr, [x1]
000480a8: 3f0400f9 str      xzr, [x1, #8]
000480ac: 3f0800f9 str      xzr, [x1, #0x10]
000480b0: 3f4800b9 str      wzr, [x1, #0x48]
000480b4: 3fc00f39 strb     wzr, [x1, #0x3f0]
000480b8: 2ed2ff97 bl       #0x3c970
000480bc: 000800b0 adrp     x0, #0x149000
000480c0: a13340f9 ldr      x1, [x29, #0x60]
000480c4: 020800d0 adrp     x2, #0x14a000
000480c8: 42000091 add      x2, x2, #0
000480cc: 009845f9 ldr      x0, [x0, #0xb30]
000480d0: 70daff97 bl       #0x3ea90
000480d4: bbffff17 b        #0x47fc0
000480d8: 02d842b9 ldr      w2, [x0, #0x2d8]
000480dc: 42100051 sub      w2, w2, #4
000480e0: 5f040071 cmp      w2, #1
000480e4: e8f5ff54 b.hi     #0x47fa0
000480e8: d7f5ffb4 cbz      x23, #0x47fa0
000480ec: e20240b9 ldr      w2, [x23]
000480f0: 82f51f36 tbz      w2, #3, #0x47fa0
000480f4: a27740b9 ldr      w2, [x29, #0x74]
000480f8: f603012a mov      w22, w1
000480fc: a37340b9 ldr      w3, [x29, #0x70]
00048100: 033404b9 str      w3, [x0, #0x434]
00048104: 023804b9 str      w2, [x0, #0x438]
00048108: 01f01039 strb     w1, [x0, #0x43c]
0004810c: a5ffff17 b        #0x47fa0
00048110: 000800b0 adrp     x0, #0x149000
00048114: 21038052 mov      w1, #0x19
00048118: 02008052 mov      w2, #0
0004811c: 008c44f9 ldr      x0, [x0, #0x918]
00048120: 34d9ff97 bl       #0x3e5f0
00048124: 11ffff17 b        #0x47d68
00048128: 82cdff97 bl       #0x3b730
0004812c: 612640f9 ldr      x1, [x19, #0x48]
00048130: e00301aa mov      x0, x1
00048134: 210040f9 ldr      x1, [x1]
00048138: 213c40f9 ldr      x1, [x1, #0x78]
0004813c: 20003fd6 blr      x1
00048140: 1f8c0171 cmp      w0, #0x63
00048144: e0010054 b.eq     #0x48180
00048148: 612640f9 ldr      x1, [x19, #0x48]
0004814c: 735a40f9 ldr      x19, [x19, #0xb0]
00048150: e00301aa mov      x0, x1
00048154: 210040f9 ldr      x1, [x1]
00048158: 213840f9 ldr      x1, [x1, #0x70]
0004815c: 20003fd6 blr      x1
00048160: e10300aa mov      x1, x0
00048164: e00313aa mov      x0, x19
00048168: 22ddff97 bl       #0x3f5f0
0004816c: fffeff17 b        #0x47d68
00048170: a0ba43f9 ldr      x0, [x21, #0x770]
00048174: e103162a mov      w1, w22
00048178: 2ad4ff97 bl       #0x3d220
0004817c: 19ffff17 b        #0x47de0
00048180: 605a40f9 ldr      x0, [x19, #0xb0]
00048184: e1050090 adrp     x1, #0x104000
00048188: 21c00291 add      x1, x1, #0xb0
0004818c: 19ddff97 bl       #0x3f5f0
00048190: f6feff17 b        #0x47d68
00048194: a7deff97 bl       #0x3fc30
