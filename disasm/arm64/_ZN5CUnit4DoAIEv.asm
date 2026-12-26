=== _ZN5CUnit4DoAIEv @ 0x72bf8 size=0x29c
00072bf8: fd7bbca9 stp      x29, x30, [sp, #-0x40]!
00072bfc: fd030091 mov      x29, sp
00072c00: 01f45039 ldrb     w1, [x0, #0x43d]
00072c04: f35301a9 stp      x19, x20, [sp, #0x10]
00072c08: f51300f9 str      x21, [sp, #0x20]
00072c0c: a1020034 cbz      w1, #0x72c60
00072c10: f30300aa mov      x19, x0
00072c14: a00600f0 adrp     x0, #0x149000
00072c18: 005447f9 ldr      x0, [x0, #0xea8]
00072c1c: 00304039 ldrb     w0, [x0, #0xc]
00072c20: 80020035 cbnz     w0, #0x72c70
00072c24: 60724d39 ldrb     w0, [x19, #0x35c]
00072c28: c0050034 cbz      w0, #0x72ce0
00072c2c: 616640b9 ldr      w1, [x19, #0x64]
00072c30: 3f400071 cmp      w1, #0x10
00072c34: c0060054 b.eq     #0x72d0c
00072c38: 3f080071 cmp      w1, #2
00072c3c: a0080054 b.eq     #0x72d50
00072c40: 3f100071 cmp      w1, #4
00072c44: 20020054 b.eq     #0x72c88
00072c48: 3f040071 cmp      w1, #1
00072c4c: 20010054 b.eq     #0x72c70
00072c50: 3f800071 cmp      w1, #0x20
00072c54: c00b0054 b.eq     #0x72dcc
00072c58: 3f044071 cmp      w1, #1, lsl #12
00072c5c: 800b0054 b.eq     #0x72dcc
00072c60: f35341a9 ldp      x19, x20, [sp, #0x10]
00072c64: f51340f9 ldr      x21, [sp, #0x20]
00072c68: fd7bc4a8 ldp      x29, x30, [sp], #0x40
00072c6c: c0035fd6 ret      
00072c70: e00313aa mov      x0, x19
00072c74: 21008052 mov      w1, #1
00072c78: f35341a9 ldp      x19, x20, [sp, #0x10]
00072c7c: f51340f9 ldr      x21, [sp, #0x20]
00072c80: fd7bc4a8 ldp      x29, x30, [sp], #0x40
00072c84: ef29ff17 b        #0x3d440
00072c88: 605240b9 ldr      w0, [x19, #0x50]
00072c8c: 1f040071 cmp      w0, #1
00072c90: 000e0054 b.eq     #0x72e50
00072c94: 61c24139 ldrb     w1, [x19, #0x70]
00072c98: 60c64139 ldrb     w0, [x19, #0x71]
00072c9c: 621242f9 ldr      x2, [x19, #0x420]
00072ca0: 246c1c53 lsl      w4, w1, #4
00072ca4: 036c1c53 lsl      w3, w0, #4
00072ca8: 8108010b add      w1, w4, w1, lsl #2
00072cac: 6008000b add      w0, w3, w0, lsl #2
00072cb0: 02102e1e fmov     s2, #1.00000000
00072cb4: 436440bd ldr      s3, [x2, #0x64]
00072cb8: 0100221e scvtf    s1, w0
00072cbc: e00313aa mov      x0, x19
00072cc0: 2000221e scvtf    s0, w1
00072cc4: 6020221e fcmp     s3, s2
00072cc8: 0290241e fmov     s2, #10.00000000
00072ccc: 0028221e fadd     s0, s0, s2
00072cd0: 2128221e fadd     s1, s1, s2
00072cd4: 81070054 b.ne     #0x72dc4
00072cd8: 01008052 mov      w1, #0
00072cdc: 2d000014 b        #0x72d90
00072ce0: b40600f0 adrp     x20, #0x149000
00072ce4: 944644f9 ldr      x20, [x20, #0x888]
00072ce8: 80fedf08 ldarb    w0, [x20]
00072cec: 40070036 tbz      w0, #0, #0x72dd4
00072cf0: b50600f0 adrp     x21, #0x149000
00072cf4: a0d643f9 ldr      x0, [x21, #0x7a8]
00072cf8: e10313aa mov      x1, x19
00072cfc: d92cff97 bl       #0x3e060
00072d00: 616640b9 ldr      w1, [x19, #0x64]
00072d04: 3f400071 cmp      w1, #0x10
00072d08: 81f9ff54 b.ne     #0x72c38
00072d0c: 605643bd ldr      s0, [x19, #0x354]
00072d10: 615a43bd ldr      s1, [x19, #0x358]
00072d14: 3020201e fcmpe    s1, s0
00072d18: 4b040054 b.lt     #0x72da0
00072d1c: e003271e fmov     s0, wzr
00072d20: 7f720d39 strb     wzr, [x19, #0x35c]
00072d24: e00313aa mov      x0, x19
00072d28: 605a03bd str      s0, [x19, #0x358]
00072d2c: 9930ff97 bl       #0x3ef90
00072d30: 61c24139 ldrb     w1, [x19, #0x70]
00072d34: 601240b9 ldr      w0, [x19, #0x10]
00072d38: 3f00006b cmp      w1, w0
00072d3c: eb030054 b.lt     #0x72db8
00072d40: 0df9ff54 b.le     #0x72c60
00072d44: 00102e1e fmov     s0, #1.00000000
00072d48: 601e03bd str      s0, [x19, #0x31c]
00072d4c: c5ffff17 b        #0x72c60
00072d50: 605240b9 ldr      w0, [x19, #0x50]
00072d54: 1f040071 cmp      w0, #1
00072d58: 60060054 b.eq     #0x72e24
00072d5c: 63c24139 ldrb     w3, [x19, #0x70]
00072d60: e00313aa mov      x0, x19
00072d64: 62c64139 ldrb     w2, [x19, #0x71]
00072d68: 01008052 mov      w1, #0
00072d6c: 656c1c53 lsl      w5, w3, #4
00072d70: 446c1c53 lsl      w4, w2, #4
00072d74: a308030b add      w3, w5, w3, lsl #2
00072d78: 8208020b add      w2, w4, w2, lsl #2
00072d7c: 6000221e scvtf    s0, w3
00072d80: 4100221e scvtf    s1, w2
00072d84: 0290241e fmov     s2, #10.00000000
00072d88: 0028221e fadd     s0, s0, s2
00072d8c: 2128221e fadd     s1, s1, s2
00072d90: f35341a9 ldp      x19, x20, [sp, #0x10]
00072d94: f51340f9 ldr      x21, [sp, #0x20]
00072d98: fd7bc4a8 ldp      x29, x30, [sp], #0x40
00072d9c: 9132ff17 b        #0x3f7e0
00072da0: 21008052 mov      w1, #1
00072da4: e00313aa mov      x0, x19
00072da8: 61720d39 strb     w1, [x19, #0x35c]
00072dac: 21008052 mov      w1, #1
00072db0: a429ff97 bl       #0x3d440
00072db4: dfffff17 b        #0x72d30
00072db8: 00103e1e fmov     s0, #-1.00000000
00072dbc: 601e03bd str      s0, [x19, #0x31c]
00072dc0: a8ffff17 b        #0x72c60
00072dc4: 21008052 mov      w1, #1
00072dc8: f2ffff17 b        #0x72d90
00072dcc: e00313aa mov      x0, x19
00072dd0: aaffff17 b        #0x72c78
00072dd4: e00314aa mov      x0, x20
00072dd8: b50600f0 adrp     x21, #0x149000
00072ddc: c935ff97 bl       #0x40500
00072de0: a0f8ff34 cbz      w0, #0x72cf4
00072de4: a1d643f9 ldr      x1, [x21, #0x7a8]
00072de8: e00314aa mov      x0, x20
00072dec: a11f00f9 str      x1, [x29, #0x38]
00072df0: 3f0000f9 str      xzr, [x1]
00072df4: 3f0400f9 str      xzr, [x1, #8]
00072df8: 3f0800f9 str      xzr, [x1, #0x10]
00072dfc: 3f4800b9 str      wzr, [x1, #0x48]
00072e00: 3fc00f39 strb     wzr, [x1, #0x3f0]
00072e04: db26ff97 bl       #0x3c970
00072e08: a00600f0 adrp     x0, #0x149000
00072e0c: a11f40f9 ldr      x1, [x29, #0x38]
00072e10: c2060090 adrp     x2, #0x14a000
00072e14: 42000091 add      x2, x2, #0
00072e18: 009845f9 ldr      x0, [x0, #0xb30]
00072e1c: 1d2fff97 bl       #0x3ea90
00072e20: b5ffff17 b        #0x72cf4
00072e24: f72eff97 bl       #0x3ea00
00072e28: 00d440b9 ldr      w0, [x0, #0xd4]
00072e2c: 611242f9 ldr      x1, [x19, #0x420]
00072e30: 1f001f6b cmp      w0, wzr
00072e34: e00313aa mov      x0, x19
00072e38: 2d020054 b.le     #0x72e7c
00072e3c: 212840bd ldr      s1, [x1, #0x28]
00072e40: a002001c ldr      s0, #0x72e94
00072e44: 2008201e fmul     s0, s1, s0
00072e48: ba20ff97 bl       #0x3b130
00072e4c: c4ffff17 b        #0x72d5c
00072e50: ec2eff97 bl       #0x3ea00
00072e54: 00d440b9 ldr      w0, [x0, #0xd4]
00072e58: 611242f9 ldr      x1, [x19, #0x420]
00072e5c: 1f001f6b cmp      w0, wzr
00072e60: e00313aa mov      x0, x19
00072e64: 2d010054 b.le     #0x72e88
00072e68: 212840bd ldr      s1, [x1, #0x28]
00072e6c: 4001001c ldr      s0, #0x72e94
00072e70: 2008201e fmul     s0, s1, s0
00072e74: af20ff97 bl       #0x3b130
00072e78: 87ffff17 b        #0x72c94
00072e7c: 202840bd ldr      s0, [x1, #0x28]
00072e80: ac20ff97 bl       #0x3b130
00072e84: b6ffff17 b        #0x72d5c
00072e88: 202840bd ldr      s0, [x1, #0x28]
00072e8c: a920ff97 bl       #0x3b130
00072e90: 81ffff17 b        #0x72c94
