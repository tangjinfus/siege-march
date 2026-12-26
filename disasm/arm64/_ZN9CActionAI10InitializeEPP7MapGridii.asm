=== _ZN9CActionAI10InitializeEPP7MapGridii @ 0x78d74 size=0xec
00078d74: fd7bbba9 stp      x29, x30, [sp, #-0x50]!
00078d78: fd030091 mov      x29, sp
00078d7c: f35301a9 stp      x19, x20, [sp, #0x10]
00078d80: f51300f9 str      x21, [sp, #0x20]
00078d84: f30300aa mov      x19, x0
00078d88: 01fc01f9 str      x1, [x0, #0x3f8]
00078d8c: 15008012 mov      w21, #-1
00078d90: 020004b9 str      w2, [x0, #0x400]
00078d94: 030404b9 str      w3, [x0, #0x404]
00078d98: 1fc80f39 strb     wzr, [x0, #0x3f2]
00078d9c: 1fc00f39 strb     wzr, [x0, #0x3f0]
00078da0: 1fc40f39 strb     wzr, [x0, #0x3f1]
00078da4: a11f00f9 str      x1, [x29, #0x38]
00078da8: a22300f9 str      x2, [x29, #0x40]
00078dac: a32700f9 str      x3, [x29, #0x48]
00078db0: 2c1dff97 bl       #0x40260
00078db4: a22340f9 ldr      x2, [x29, #0x40]
00078db8: a32740f9 ldr      x3, [x29, #0x48]
00078dbc: a11f40f9 ldr      x1, [x29, #0x38]
00078dc0: 900fff97 bl       #0x3cc00
00078dc4: 7f0a04b9 str      wzr, [x19, #0x408]
00078dc8: 610644b9 ldr      w1, [x19, #0x404]
00078dcc: e00313aa mov      x0, x19
00078dd0: 217c410b add      w1, w1, w1, lsr #31
00078dd4: 217c0113 asr      w1, w1, #1
00078dd8: 610e04b9 str      w1, [x19, #0x40c]
00078ddc: 1d09ff97 bl       #0x3b250
00078de0: 0817ff97 bl       #0x3ea00
00078de4: 140040f9 ldr      x20, [x0]
00078de8: 0617ff97 bl       #0x3ea00
00078dec: 9f0200eb cmp      x20, x0
00078df0: 00030054 b.eq     #0x78e50
00078df4: 930a40f9 ldr      x19, [x20, #0x10]
00078df8: e00313aa mov      x0, x19
00078dfc: 610240f9 ldr      x1, [x19]
00078e00: 210840f9 ldr      x1, [x1, #0x10]
00078e04: 20003fd6 blr      x1
00078e08: 001c0053 uxtb     w0, w0
00078e0c: a0010035 cbnz     w0, #0x78e40
00078e10: 61424039 ldrb     w1, [x19, #0x10]
00078e14: 60524039 ldrb     w0, [x19, #0x14]
00078e18: 61c20139 strb     w1, [x19, #0x70]
00078e1c: 61ca0139 strb     w1, [x19, #0x72]
00078e20: 60c60139 strb     w0, [x19, #0x71]
00078e24: 60ce0139 strb     w0, [x19, #0x73]
00078e28: 75d20139 strb     w21, [x19, #0x74]
00078e2c: 75d60139 strb     w21, [x19, #0x75]
00078e30: 7f6200b9 str      wzr, [x19, #0x60]
00078e34: 7f6600b9 str      wzr, [x19, #0x64]
00078e38: 756a00b9 str      w21, [x19, #0x68]
00078e3c: 7f6e00b9 str      wzr, [x19, #0x6c]
00078e40: 940240f9 ldr      x20, [x20]
00078e44: ef16ff97 bl       #0x3ea00
00078e48: 9f0200eb cmp      x20, x0
00078e4c: 41fdff54 b.ne     #0x78df4
00078e50: f35341a9 ldp      x19, x20, [sp, #0x10]
00078e54: f51340f9 ldr      x21, [sp, #0x20]
00078e58: fd7bc5a8 ldp      x29, x30, [sp], #0x50
00078e5c: c0035fd6 ret      
