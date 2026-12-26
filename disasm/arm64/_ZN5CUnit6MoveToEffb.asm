=== _ZN5CUnit6MoveToEffb @ 0x71c18 size=0x158
00071c18: fd7bbba9 stp      x29, x30, [sp, #-0x50]!
00071c1c: 03102c1e fmov     s3, #0.50000000
00071c20: 211c0053 uxtb     w1, w1
00071c24: fd030091 mov      x29, sp
00071c28: 025440bd ldr      s2, [x0, #0x54]
00071c2c: e8a7016d stp      d8, d9, [sp, #0x18]
00071c30: f30b00f9 str      x19, [sp, #0x10]
00071c34: f30300aa mov      x19, x0
00071c38: 4238201e fsub     s2, s2, s0
00071c3c: ea1700fd str      d10, [sp, #0x28]
00071c40: 4200381e fcvtzs   w2, s2
00071c44: 427c4093 sxtw     x2, w2
00071c48: 43fc82ca eor      x3, x2, x2, asr #63
00071c4c: 62fc82cb sub      x2, x3, x2, asr #63
00071c50: 4200221e scvtf    s2, w2
00071c54: 5020231e fcmpe    s2, s3
00071c58: 45010054 b.pl     #0x71c80
00071c5c: 025840bd ldr      s2, [x0, #0x58]
00071c60: 4238211e fsub     s2, s2, s1
00071c64: 4200381e fcvtzs   w2, s2
00071c68: 427c4093 sxtw     x2, w2
00071c6c: 43fc82ca eor      x3, x2, x2, asr #63
00071c70: 62fc82cb sub      x2, x3, x2, asr #63
00071c74: 4200221e scvtf    s2, w2
00071c78: 5020231e fcmpe    s2, s3
00071c7c: a4060054 b.mi     #0x71d50
00071c80: a10f803d str      q1, [x29, #0x30]
00071c84: a013803d str      q0, [x29, #0x40]
00071c88: 21040035 cbnz     w1, #0x71d0c
00071c8c: 6a3e40bd ldr      s10, [x19, #0x3c]
00071c90: e00313aa mov      x0, x19
00071c94: 41008052 mov      w1, #2
00071c98: ea2dff97 bl       #0x3d440
00071c9c: a10fc03d ldr      q1, [x29, #0x30]
00071ca0: a013c03d ldr      q0, [x29, #0x40]
00071ca4: 695a40bd ldr      s9, [x19, #0x58]
00071ca8: 20008052 mov      w0, #1
00071cac: 685640bd ldr      s8, [x19, #0x54]
00071cb0: 609a0c39 strb     w0, [x19, #0x326]
00071cb4: 2938291e fsub     s9, s1, s9
00071cb8: 0838281e fsub     s8, s0, s8
00071cbc: 602a03bd str      s0, [x19, #0x328]
00071cc0: 612e03bd str      s1, [x19, #0x32c]
00071cc4: 2009291e fmul     s0, s9, s9
00071cc8: 0001081f fmadd    s0, s8, s8, s0
00071ccc: e927ff97 bl       #0x3bc70
00071cd0: 0809201e fmul     s8, s8, s0
00071cd4: 2909201e fmul     s9, s9, s0
00071cd8: 08092a1e fmul     s8, s8, s10
00071cdc: 29092a1e fmul     s9, s9, s10
00071ce0: 1821201e fcmpe    s8, #0.0
00071ce4: 680e03bd str      s8, [x19, #0x30c]
00071ce8: 691203bd str      s9, [x19, #0x310]
00071cec: 2d020054 b.le     #0x71d30
00071cf0: 00102e1e fmov     s0, #1.00000000
00071cf4: 601e03bd str      s0, [x19, #0x31c]
00071cf8: f30b40f9 ldr      x19, [sp, #0x10]
00071cfc: e8a7416d ldp      d8, d9, [sp, #0x18]
00071d00: ea1740fd ldr      d10, [sp, #0x28]
00071d04: fd7bc5a8 ldp      x29, x30, [sp], #0x50
00071d08: c0035fd6 ret      
00071d0c: 623e40bd ldr      s2, [x19, #0x3c]
00071d10: e00313aa mov      x0, x19
00071d14: 6a4e40bd ldr      s10, [x19, #0x4c]
00071d18: 81008052 mov      w1, #4
00071d1c: 4a082a1e fmul     s10, s2, s10
00071d20: c82dff97 bl       #0x3d440
00071d24: a013c03d ldr      q0, [x29, #0x40]
00071d28: a10fc03d ldr      q1, [x29, #0x30]
00071d2c: deffff17 b        #0x71ca4
00071d30: 45feff54 b.pl     #0x71cf8
00071d34: 00103e1e fmov     s0, #-1.00000000
00071d38: e8a7416d ldp      d8, d9, [sp, #0x18]
00071d3c: ea1740fd ldr      d10, [sp, #0x28]
00071d40: 601e03bd str      s0, [x19, #0x31c]
00071d44: f30b40f9 ldr      x19, [sp, #0x10]
00071d48: fd7bc5a8 ldp      x29, x30, [sp], #0x50
00071d4c: c0035fd6 ret      
00071d50: 21008052 mov      w1, #1
00071d54: bb2dff97 bl       #0x3d440
00071d58: 7f9a0c39 strb     wzr, [x19, #0x326]
00071d5c: e8a7416d ldp      d8, d9, [sp, #0x18]
00071d60: f30b40f9 ldr      x19, [sp, #0x10]
00071d64: ea1740fd ldr      d10, [sp, #0x28]
00071d68: fd7bc5a8 ldp      x29, x30, [sp], #0x50
00071d6c: c0035fd6 ret      
