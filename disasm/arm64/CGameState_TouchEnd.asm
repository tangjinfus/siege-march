=== _ZN10CGameState8TouchEndEffi @ 0x47d14 size=0x484
00047d14: stp      x29, x30, [sp, #-0x80]!
00047d18: mov      x29, sp
00047d1c: stp      x19, x20, [sp, #0x10]
00047d20: adrp     x20, #0x149000
00047d24: mov      x19, x0
00047d28: ldrb     w0, [x0, #0x21]
00047d2c: stp      x21, x22, [sp, #0x20]
00047d30: ldr      x2, [x20, #0xc68]
00047d34: stp      x23, x24, [sp, #0x30]
00047d38: str      x25, [sp, #0x40]
00047d3c: ldr      x2, [x2]
00047d40: str      x2, [x29, #0x78]
00047d44: cbnz     w0, #0x47d50
00047d48: ldrb     w0, [x19, #0x22]
00047d4c: cbz      w0, #0x47d68
00047d50: ldr      w0, [x19, #0x34]
00047d54: cmp      w0, w1
00047d58: b.eq     #0x47d94
00047d5c: ldr      w0, [x19, #0x38]
00047d60: cmp      w0, w1
00047d64: b.eq     #0x47df0
00047d68: ldr      x20, [x20, #0xc68]
00047d6c: ldr      x1, [x29, #0x78]
00047d70: ldr      x0, [x20]
00047d74: cmp      x1, x0
00047d78: b.ne     #0x48194
00047d7c: ldp      x19, x20, [sp, #0x10]
00047d80: ldp      x21, x22, [sp, #0x20]
00047d84: ldp      x23, x24, [sp, #0x30]
00047d88: ldr      x25, [sp, #0x40]
00047d8c: ldp      x29, x30, [sp], #0x80
00047d90: ret      
00047d94: ldr      w2, [x19, #0x38]
00047d98: mov      w0, #1
00047d9c: strb     wzr, [x19, #0x21]
00047da0: str      wzr, [x19, #0x34]
00047da4: cmp      w1, w2
00047da8: b.eq     #0x47df4
00047dac: ldrb     w1, [x19, #0x20]
00047db0: cmp      w1, w0
00047db4: b.hs     #0x47d68
00047db8: adrp     x21, #0x149000
00047dbc: ldr      x21, [x21, #0xea8]
00047dc0: ldrb     w0, [x21, #0xc]
00047dc4: cbnz     w0, #0x47e00
00047dc8: ldr      x0, [x19, #0x48]
00047dcc: cbz      x0, #0x4803c
00047dd0: ldr      w1, [x0, #0x50]
00047dd4: cmp      w1, #1
00047dd8: b.eq     #0x47f50
00047ddc: strb     wzr, [x0, #0x440]
00047de0: ldr      x0, [x19, #0xb0]
00047de4: str      xzr, [x19, #0x48]
00047de8: bl       #0x3ba20 <_ZN10GUIElement4HideEv>
00047dec: b        #0x47d68
00047df0: mov      w0, #0
00047df4: strb     wzr, [x19, #0x22]
00047df8: str      wzr, [x19, #0x38]
00047dfc: b        #0x47dac
00047e00: ldr      x0, [x19, #0x88]
00047e04: ldr      w0, [x0, #0x68]
00047e08: cbz      w0, #0x47ed4
00047e0c: cmp      w0, #1
00047e10: b.ne     #0x47d68
00047e14: adrp     x19, #0x149000
00047e18: add      x1, x29, #0x70
00047e1c: fcvtzs   w3, s0
00047e20: add      x2, x29, #0x74
00047e24: fcvtzs   w4, s1
00047e28: ldr      x19, [x19, #0x770]
00047e2c: mov      x0, x19
00047e30: str      w3, [x29, #0x70]
00047e34: str      w4, [x29, #0x74]
00047e38: bl       #0x3f880 <_ZN6CScene12ScreenToGridERiS0_>
00047e3c: ldr      w1, [x29, #0x70]
00047e40: mov      x0, x19
00047e44: ldr      w2, [x29, #0x74]
00047e48: bl       #0x3edf0 <_ZN6CScene10GetMapGridEii>
00047e4c: mov      x19, x0
00047e50: cbz      x0, #0x47d68
00047e54: ldr      x0, [x0, #8]
00047e58: cbz      x0, #0x47d68
00047e5c: ldr      x1, [x0]
00047e60: ldr      x1, [x1, #0x40]
00047e64: blr      x1
00047e68: uxtb     w0, w0
00047e6c: cbz      w0, #0x47d68
00047e70: ldr      x1, [x19, #8]
00047e74: mov      x0, x1
00047e78: ldr      x1, [x1]
00047e7c: ldr      x1, [x1, #0x48]
00047e80: blr      x1
00047e84: mov      w22, w0
00047e88: ldr      w0, [x21, #0x64]
00047e8c: cmp      w22, w0
00047e90: b.gt     #0x48110
00047e94: ldr      x1, [x19, #8]
00047e98: mov      x0, x1
00047e9c: ldr      x1, [x1]
00047ea0: ldr      x1, [x1, #0x50]
00047ea4: blr      x1
00047ea8: ldr      w0, [x21, #0x64]
00047eac: cmp      w0, w22
00047eb0: b.lt     #0x47ebc
00047eb4: sub      w0, w0, w22
00047eb8: str      w0, [x21, #0x64]
00047ebc: adrp     x0, #0x149000
00047ec0: mov      w1, #0x18
00047ec4: mov      w2, #0
00047ec8: ldr      x0, [x0, #0x918]
00047ecc: bl       #0x3e5f0 <_ZN9CSoundRes6PlaySEE10SND_EFFECTb>
00047ed0: b        #0x47d68
00047ed4: ldr      x0, [x19, #0x70]
00047ed8: str      q1, [x29, #0x50]
00047edc: str      q0, [x29, #0x60]
00047ee0: bl       #0x40210 <_ZN13GUIBuildPanel15HasItemSelectedEv>
00047ee4: uxtb     w0, w0
00047ee8: cbnz     w0, #0x47d68
00047eec: adrp     x21, #0x149000
00047ef0: ldr      q0, [x29, #0x60]
00047ef4: ldr      q1, [x29, #0x50]
00047ef8: ldr      x21, [x21, #0x770]
00047efc: ldr      x0, [x21, #0x80]
00047f00: cbnz     x0, #0x47d68
00047f04: mov      x0, x21
00047f08: bl       #0x3c330 <_ZN6CScene10SelectUnitEff>
00047f0c: mov      x22, x0
00047f10: cbz      x0, #0x47d68
00047f14: ldr      x0, [x0, #0x420]
00047f18: ldr      w0, [x0, #8]
00047f1c: cmp      w0, #0xb
00047f20: b.eq     #0x47d68
00047f24: adrp     x0, #0x149000
00047f28: mov      w2, #0
00047f2c: mov      w1, #0x17
00047f30: ldr      x0, [x0, #0x918]
00047f34: bl       #0x3e5f0 <_ZN9CSoundRes6PlaySEE10SND_EFFECTb>
00047f38: mov      x0, x21
00047f3c: mov      x1, x22
00047f40: bl       #0x3b6b0 <_ZN6CScene11SetMoveUnitEP5CUnit>
00047f44: ldr      x0, [x19, #0x78]
00047f48: bl       #0x3b730 <_ZN10GUIElement4ShowEv>
00047f4c: b        #0x47d68
00047f50: adrp     x21, #0x149000
00047f54: add      x1, x29, #0x70
00047f58: fcvtzs   w3, s0
00047f5c: add      x2, x29, #0x74
00047f60: fcvtzs   w4, s1
00047f64: mov      w22, #0
00047f68: ldr      x23, [x21, #0x770]
00047f6c: mov      x0, x23
00047f70: str      w3, [x29, #0x70]
00047f74: str      w4, [x29, #0x74]
00047f78: bl       #0x3f710 <_ZN6CScene13GetTargetGridERiS0_>
00047f7c: ldr      w1, [x29, #0x70]
00047f80: mov      x0, x23
00047f84: ldr      w2, [x29, #0x74]
00047f88: bl       #0x3edf0 <_ZN6CScene10GetMapGridEii>
00047f8c: mov      x23, x0
00047f90: ldr      x0, [x19, #0x48]
00047f94: ldr      w1, [x0, #0x50]
00047f98: cmp      w1, #1
00047f9c: b.eq     #0x480d8
00047fa0: bl       #0x3ea00 <_ZN14CObjectManager8InstanceEv>
00047fa4: adrp     x24, #0x149000
00047fa8: ldr      x1, [x19, #0x48]
00047fac: bl       #0x3cea0 <_ZN14CObjectManager11MoveToFrontEP11CGameObject>
00047fb0: ldr      x24, [x24, #0x888]
00047fb4: ldarb    w0, [x24]
00047fb8: tbz      w0, #0, #0x48088
00047fbc: adrp     x25, #0x149000
00047fc0: ldr      w2, [x29, #0x70]
00047fc4: ldr      x0, [x25, #0x7a8]
00047fc8: ldr      x1, [x19, #0x48]
00047fcc: ldr      w3, [x29, #0x74]
00047fd0: bl       #0x3b920 <_ZN9CActionAI14SerPlayerOrderEP5CUnitii>
00047fd4: ldr      x2, [x19, #0x48]
00047fd8: strb     wzr, [x2, #0x440]
00047fdc: cbz      x23, #0x47de0
00047fe0: ldr      w1, [x29, #0x70]
00047fe4: cmp      w22, #1
00047fe8: ldr      w0, [x29, #0x74]
00047fec: lsl      w4, w1, #4
00047ff0: lsl      w3, w0, #4
00047ff4: add      w1, w4, w1, lsl #2
00047ff8: add      w0, w3, w0, lsl #2
00047ffc: scvtf    s0, w1
00048000: scvtf    s1, w0
00048004: fmov     s2, #10.00000000
00048008: fadd     s0, s0, s2
0004800c: fadd     s1, s1, s2
00048010: b.eq     #0x48170
00048014: ldrb     w0, [x2, #0x43e]
00048018: cbnz     w0, #0x47de0
0004801c: ldr      w1, [x23]
00048020: mov      w0, #0x1e61
00048024: tst      w1, w0
00048028: b.ne     #0x47de0
0004802c: ldr      x0, [x21, #0x770]
00048030: mov      w1, #0
00048034: bl       #0x3d220 <_ZN6CScene10ShowTargetEiff>
00048038: b        #0x47de0
0004803c: adrp     x0, #0x149000
00048040: ldr      x0, [x0, #0x770]
00048044: bl       #0x3db50 <_ZN6CScene25SelectUnitPlayerUnitFirstEff>
00048048: str      x0, [x19, #0x48]
0004804c: cbz      x0, #0x47d68
00048050: adrp     x0, #0x149000
00048054: mov      w1, #0x17
00048058: mov      w2, #0
0004805c: ldr      x0, [x0, #0x918]
00048060: bl       #0x3e5f0 <_ZN9CSoundRes6PlaySEE10SND_EFFECTb>
00048064: ldr      x0, [x19, #0x48]
00048068: mov      w2, #1
0004806c: ldr      w1, [x0, #0x50]
00048070: strb     w2, [x0, #0x440]
00048074: cmp      w1, #1
00048078: ldr      x0, [x19, #0xb0]
0004807c: b.eq     #0x48128
00048080: bl       #0x3ba20 <_ZN10GUIElement4HideEv>
00048084: b        #0x47d68
00048088: mov      x0, x24
0004808c: adrp     x25, #0x149000
00048090: bl       #0x40500 <__cxa_guard_acquire>
00048094: cbz      w0, #0x47fc0
00048098: ldr      x1, [x25, #0x7a8]
0004809c: mov      x0, x24
000480a0: str      x1, [x29, #0x60]
000480a4: str      xzr, [x1]
000480a8: str      xzr, [x1, #8]
000480ac: str      xzr, [x1, #0x10]
000480b0: str      wzr, [x1, #0x48]
000480b4: strb     wzr, [x1, #0x3f0]
000480b8: bl       #0x3c970 <__cxa_guard_release>
000480bc: adrp     x0, #0x149000
000480c0: ldr      x1, [x29, #0x60]
000480c4: adrp     x2, #0x14a000
000480c8: add      x2, x2, #0
000480cc: ldr      x0, [x0, #0xb30]
000480d0: bl       #0x3ea90 <__cxa_atexit>
000480d4: b        #0x47fc0
000480d8: ldr      w2, [x0, #0x2d8]
000480dc: sub      w2, w2, #4
000480e0: cmp      w2, #1
000480e4: b.hi     #0x47fa0
000480e8: cbz      x23, #0x47fa0
000480ec: ldr      w2, [x23]
000480f0: tbz      w2, #3, #0x47fa0
000480f4: ldr      w2, [x29, #0x74]
000480f8: mov      w22, w1
000480fc: ldr      w3, [x29, #0x70]
00048100: str      w3, [x0, #0x434]
00048104: str      w2, [x0, #0x438]
00048108: strb     w1, [x0, #0x43c]
0004810c: b        #0x47fa0
00048110: adrp     x0, #0x149000
00048114: mov      w1, #0x19
00048118: mov      w2, #0
0004811c: ldr      x0, [x0, #0x918]
00048120: bl       #0x3e5f0 <_ZN9CSoundRes6PlaySEE10SND_EFFECTb>
00048124: b        #0x47d68
00048128: bl       #0x3b730 <_ZN10GUIElement4ShowEv>
0004812c: ldr      x1, [x19, #0x48]
00048130: mov      x0, x1
00048134: ldr      x1, [x1]
00048138: ldr      x1, [x1, #0x78]
0004813c: blr      x1
00048140: cmp      w0, #0x63
00048144: b.eq     #0x48180
00048148: ldr      x1, [x19, #0x48]
0004814c: ldr      x19, [x19, #0xb0]
00048150: mov      x0, x1
00048154: ldr      x1, [x1]
00048158: ldr      x1, [x1, #0x70]
0004815c: blr      x1
00048160: mov      x1, x0
00048164: mov      x0, x19
00048168: bl       #0x3f5f0 <_ZN10GUISelUnit11SetUnitNameEPKc>
0004816c: b        #0x47d68
00048170: ldr      x0, [x21, #0x770]
00048174: mov      w1, w22
00048178: bl       #0x3d220 <_ZN6CScene10ShowTargetEiff>
0004817c: b        #0x47de0
00048180: ldr      x0, [x19, #0xb0]
00048184: adrp     x1, #0x104000
00048188: add      x1, x1, #0xb0
0004818c: bl       #0x3f5f0 <_ZN10GUISelUnit11SetUnitNameEPKc>
00048190: b        #0x47d68
00048194: bl       #0x3fc30 <__stack_chk_fail>
