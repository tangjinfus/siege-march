=== _ZN10CGameState6UpdateEf @ 0x49b04 size=0x6e4
00049b04: fd7bb8a9 stp      x29, x30, [sp, #-0x80]!
00049b08: fd030091 mov      x29, sp
00049b0c: e8a7036d stp      d8, d9, [sp, #0x38]
00049b10: 01a04339 ldrb     w1, [x0, #0xe8]
00049b14: eaaf046d stp      d10, d11, [sp, #0x48]
00049b18: f35301a9 stp      x19, x20, [sp, #0x10]
00049b1c: ecb7056d stp      d12, d13, [sp, #0x58]
00049b20: f55b02a9 stp      x21, x22, [sp, #0x20]
00049b24: f71b00f9 str      x23, [sp, #0x30]
00049b28: f30300aa mov      x19, x0
00049b2c: 61150035 cbnz     w1, #0x49dd8
00049b30: 60a64339 ldrb     w0, [x19, #0xe9]
00049b34: 20140035 cbnz     w0, #0x49db8
00049b38: 60aa4339 ldrb     w0, [x19, #0xea]
00049b3c: e0120035 cbnz     w0, #0x49d98
00049b40: 60ae4339 ldrb     w0, [x19, #0xeb]
00049b44: a0110035 cbnz     w0, #0x49d78
00049b48: 15080090 adrp     x21, #0x149000
00049b4c: b45647f9 ldr      x20, [x21, #0xea8]
00049b50: 80024039 ldrb     w0, [x20]
00049b54: 20010034 cbz      w0, #0x49b78
00049b58: f35341a9 ldp      x19, x20, [sp, #0x10]
00049b5c: e8a7436d ldp      d8, d9, [sp, #0x38]
00049b60: f55b42a9 ldp      x21, x22, [sp, #0x20]
00049b64: eaaf446d ldp      d10, d11, [sp, #0x48]
00049b68: f71b40f9 ldr      x23, [sp, #0x30]
00049b6c: ecb7456d ldp      d12, d13, [sp, #0x58]
00049b70: fd7bc8a8 ldp      x29, x30, [sp], #0x80
00049b74: c0035fd6 ret      
00049b78: 02080090 adrp     x2, #0x149000
00049b7c: 605640f9 ldr      x0, [x19, #0xa8]
00049b80: 8233001c ldr      s2, #0x4a1f0
00049b84: 816640b9 ldr      w1, [x20, #0x64]
00049b88: 421c46f9 ldr      x2, [x2, #0xc38]
00049b8c: 420840b9 ldr      w2, [x2, #8]
00049b90: 4100221e scvtf    s1, w2
00049b94: 2128221e fadd     s1, s1, s2
00049b98: 2118221e fdiv     s1, s1, s2
00049b9c: 0808211e fmul     s8, s0, s1
00049ba0: 18c9ff97 bl       #0x3c000
00049ba4: 00080090 adrp     x0, #0x149000
00049ba8: 0041201e fmov     s0, s8
00049bac: 008c44f9 ldr      x0, [x0, #0x918]
00049bb0: 9cd4ff97 bl       #0x3ee20
00049bb4: 80324039 ldrb     w0, [x20, #0xc]
00049bb8: a0110035 cbnz     w0, #0x49dec
00049bbc: 602640f9 ldr      x0, [x19, #0x48]
00049bc0: 800100b4 cbz      x0, #0x49bf0
00049bc4: 013040b9 ldr      w1, [x0, #0x30]
00049bc8: 3f001f6b cmp      w1, wzr
00049bcc: ad000054 b.le     #0x49be0
00049bd0: 01dc42b9 ldr      w1, [x0, #0x2dc]
00049bd4: 21084051 sub      w1, w1, #2, lsl #12
00049bd8: 3f781272 tst      w1, #0xffffdfff
00049bdc: a1000054 b.ne     #0x49bf0
00049be0: 1f001139 strb     wzr, [x0, #0x440]
00049be4: 605a40f9 ldr      x0, [x19, #0xb0]
00049be8: 7f2600f9 str      xzr, [x19, #0x48]
00049bec: 8dc7ff97 bl       #0x3ba20
00049bf0: 00080090 adrp     x0, #0x149000
00049bf4: 14080090 adrp     x20, #0x149000
00049bf8: 0041201e fmov     s0, s8
00049bfc: 008045f9 ldr      x0, [x0, #0xb00]
00049c00: e0d7ff97 bl       #0x3fb80
00049c04: 60864039 ldrb     w0, [x19, #0x21]
00049c08: 00050034 cbz      w0, #0x49ca8
00049c0c: 608a4039 ldrb     w0, [x19, #0x22]
00049c10: c0040035 cbnz     w0, #0x49ca8
00049c14: 606640f9 ldr      x0, [x19, #0xc8]
00049c18: 800400b4 cbz      x0, #0x49ca8
00049c1c: 007040b9 ldr      w0, [x0, #0x70]
00049c20: 4004f837 tbnz     w0, #0x1f, #0x49ca8
00049c24: 602640b9 ldr      w0, [x19, #0x24]
00049c28: 96ba43f9 ldr      x22, [x20, #0x770]
00049c2c: 492e001c ldr      s9, #0x4a1f4
00049c30: 0a00221e scvtf    s10, w0
00049c34: c00640f9 ldr      x0, [x22, #8]
00049c38: 5021291e fcmpe    s10, s9
00049c3c: 0b0040bd ldr      s11, [x0]
00049c40: 0c0440bd ldr      s12, [x0, #4]
00049c44: a51c0054 b.pl     #0x49fd8
00049c48: 0041211e fneg     s0, s8
00049c4c: e00316aa mov      x0, x22
00049c50: 422d001c ldr      s2, #0x4a1f8
00049c54: e103271e fmov     s1, wzr
00049c58: 0008221e fmul     s0, s0, s2
00049c5c: 31d7ff97 bl       #0x3f920
00049c60: 602e40b9 ldr      w0, [x19, #0x2c]
00049c64: 0a00221e scvtf    s10, w0
00049c68: 5021291e fcmpe    s10, s9
00049c6c: e5190054 b.pl     #0x49fa8
00049c70: 0141211e fneg     s1, s8
00049c74: 80ba43f9 ldr      x0, [x20, #0x770]
00049c78: 022c001c ldr      s2, #0x4a1f8
00049c7c: e003271e fmov     s0, wzr
00049c80: 2108221e fmul     s1, s1, s2
00049c84: 27d7ff97 bl       #0x3f920
00049c88: 80ba43f9 ldr      x0, [x20, #0x770]
00049c8c: 010440f9 ldr      x1, [x0, #8]
00049c90: 000c40f9 ldr      x0, [x0, #0x18]
00049c94: 200040bd ldr      s0, [x1]
00049c98: 210440bd ldr      s1, [x1, #4]
00049c9c: 00382b1e fsub     s0, s0, s11
00049ca0: 21382c1e fsub     s1, s1, s12
00049ca4: 0bcbff97 bl       #0x3c8d0
00049ca8: 0041201e fmov     s0, s8
00049cac: 80ba43f9 ldr      x0, [x20, #0x770]
00049cb0: 04d1ff97 bl       #0x3e0c0
00049cb4: 0041201e fmov     s0, s8
00049cb8: a05647f9 ldr      x0, [x21, #0xea8]
00049cbc: 61d0ff97 bl       #0x3de40
00049cc0: 606640f9 ldr      x0, [x19, #0xc8]
00049cc4: 004440b9 ldr      w0, [x0, #0x44]
00049cc8: 200b8837 tbnz     w0, #0x11, #0x49e2c
00049ccc: 602e40f9 ldr      x0, [x19, #0x58]
00049cd0: 004440b9 ldr      w0, [x0, #0x44]
00049cd4: 20f48f37 tbnz     w0, #0x11, #0x49b58
00049cd8: 603240f9 ldr      x0, [x19, #0x60]
00049cdc: 600000b4 cbz      x0, #0x49ce8
00049ce0: 004440b9 ldr      w0, [x0, #0x44]
00049ce4: a0f38f37 tbnz     w0, #0x11, #0x49b58
00049ce8: 603640f9 ldr      x0, [x19, #0x68]
00049cec: 600000b4 cbz      x0, #0x49cf8
00049cf0: 004440b9 ldr      w0, [x0, #0x44]
00049cf4: 20f38f37 tbnz     w0, #0x11, #0x49b58
00049cf8: b45647f9 ldr      x20, [x21, #0xea8]
00049cfc: 80524039 ldrb     w0, [x20, #0x14]
00049d00: c0f2ff34 cbz      w0, #0x49b58
00049d04: cbcfff97 bl       #0x3dc30
00049d08: 96cdff97 bl       #0x3d360
00049d0c: 80564039 ldrb     w0, [x20, #0x15]
00049d10: 601b0034 cbz      w0, #0x4a07c
00049d14: c7cfff97 bl       #0x3dc30
00049d18: c10500f0 adrp     x1, #0x104000
00049d1c: 020080d2 mov      x2, #0
00049d20: 21a00591 add      x1, x1, #0x168
00049d24: d7d2ff97 bl       #0x3e880
00049d28: c2cfff97 bl       #0x3dc30
00049d2c: 01008052 mov      w1, #0
00049d30: 88d1ff97 bl       #0x3e350
00049d34: 77d0ff97 bl       #0x3df10
00049d38: 612e40f9 ldr      x1, [x19, #0x58]
00049d3c: a1d3ff97 bl       #0x3ebc0
00049d40: b55647f9 ldr      x21, [x21, #0xea8]
00049d44: 602e40f9 ldr      x0, [x19, #0x58]
00049d48: a1564039 ldrb     w1, [x21, #0x15]
00049d4c: 61ccff97 bl       #0x3ced0
00049d50: 603e40f9 ldr      x0, [x19, #0x78]
00049d54: 33c7ff97 bl       #0x3ba20
00049d58: 602640f9 ldr      x0, [x19, #0x48]
00049d5c: e0efffb4 cbz      x0, #0x49b58
00049d60: 605a40f9 ldr      x0, [x19, #0xb0]
00049d64: 2fc7ff97 bl       #0x3ba20
00049d68: 602640f9 ldr      x0, [x19, #0x48]
00049d6c: 1f001139 strb     wzr, [x0, #0x440]
00049d70: 7f2600f9 str      xzr, [x19, #0x48]
00049d74: 79ffff17 b        #0x49b58
00049d78: a01f803d str      q0, [x29, #0x70]
00049d7c: 65d0ff97 bl       #0x3df10
00049d80: 617240f9 ldr      x1, [x19, #0xe0]
00049d84: 3bc5ff97 bl       #0x3b270
00049d88: 7f7200f9 str      xzr, [x19, #0xe0]
00049d8c: 7fae0339 strb     wzr, [x19, #0xeb]
00049d90: a01fc03d ldr      q0, [x29, #0x70]
00049d94: 6dffff17 b        #0x49b48
00049d98: a01f803d str      q0, [x29, #0x70]
00049d9c: 5dd0ff97 bl       #0x3df10
00049da0: 616240f9 ldr      x1, [x19, #0xc0]
00049da4: 33c5ff97 bl       #0x3b270
00049da8: 7f6200f9 str      xzr, [x19, #0xc0]
00049dac: 7faa0339 strb     wzr, [x19, #0xea]
00049db0: a01fc03d ldr      q0, [x29, #0x70]
00049db4: 63ffff17 b        #0x49b40
00049db8: a01f803d str      q0, [x29, #0x70]
00049dbc: 55d0ff97 bl       #0x3df10
00049dc0: 615e40f9 ldr      x1, [x19, #0xb8]
00049dc4: 2bc5ff97 bl       #0x3b270
00049dc8: 7f5e00f9 str      xzr, [x19, #0xb8]
00049dcc: 7fa60339 strb     wzr, [x19, #0xe9]
00049dd0: a01fc03d ldr      q0, [x29, #0x70]
00049dd4: 59ffff17 b        #0x49b38
00049dd8: a01f803d str      q0, [x29, #0x70]
00049ddc: b9ceff97 bl       #0x3d8c0
00049de0: a01fc03d ldr      q0, [x29, #0x70]
00049de4: 7fa20339 strb     wzr, [x19, #0xe8]
00049de8: 52ffff17 b        #0x49b30
00049dec: 60864039 ldrb     w0, [x19, #0x21]
00049df0: 14080090 adrp     x20, #0x149000
00049df4: 80000034 cbz      w0, #0x49e04
00049df8: 608a4039 ldrb     w0, [x19, #0x22]
00049dfc: 14080090 adrp     x20, #0x149000
00049e00: e0020034 cbz      w0, #0x49e5c
00049e04: eaaf446d ldp      d10, d11, [sp, #0x48]
00049e08: 0041201e fmov     s0, s8
00049e0c: ecb7456d ldp      d12, d13, [sp, #0x58]
00049e10: 80ba43f9 ldr      x0, [x20, #0x770]
00049e14: e8a7436d ldp      d8, d9, [sp, #0x38]
00049e18: f35341a9 ldp      x19, x20, [sp, #0x10]
00049e1c: f55b42a9 ldp      x21, x22, [sp, #0x20]
00049e20: f71b40f9 ldr      x23, [sp, #0x30]
00049e24: fd7bc8a8 ldp      x29, x30, [sp], #0x80
00049e28: a6d0ff17 b        #0x3e0c0
00049e2c: f5d2ff97 bl       #0x3ea00
00049e30: 00d840b9 ldr      w0, [x0, #0xd8]
00049e34: 1f001f6b cmp      w0, wzr
00049e38: acf4ff54 b.gt     #0x49ccc
00049e3c: 606640f9 ldr      x0, [x19, #0xc8]
00049e40: 017040b9 ldr      w1, [x0, #0x70]
00049e44: 8100f837 tbnz     w1, #0x1f, #0x49e54
00049e48: 603e40f9 ldr      x0, [x19, #0x78]
00049e4c: f5c6ff97 bl       #0x3ba20
00049e50: 606640f9 ldr      x0, [x19, #0xc8]
00049e54: f3c6ff97 bl       #0x3ba20
00049e58: 9dffff17 b        #0x49ccc
00049e5c: 603a40f9 ldr      x0, [x19, #0x70]
00049e60: ecd8ff97 bl       #0x40210
00049e64: 001c0053 uxtb     w0, w0
00049e68: 80000035 cbnz     w0, #0x49e78
00049e6c: 80ba43f9 ldr      x0, [x20, #0x770]
00049e70: 004040f9 ldr      x0, [x0, #0x80]
00049e74: 80fcffb4 cbz      x0, #0x49e04
00049e78: 80ba43f9 ldr      x0, [x20, #0x770]
00049e7c: 000440f9 ldr      x0, [x0, #8]
00049e80: 0c0040bd ldr      s12, [x0]
00049e84: 0b0440bd ldr      s11, [x0, #4]
00049e88: 7ec8ff97 bl       #0x3c080
00049e8c: 001c40b9 ldr      w0, [x0, #0x1c]
00049e90: 1f0c0071 cmp      w0, #3
00049e94: e00b0054 b.eq     #0x4a010
00049e98: ad1a001c ldr      s13, #0x4a1ec
00049e9c: 602640b9 ldr      w0, [x19, #0x24]
00049ea0: a91a001c ldr      s9, #0x4a1f4
00049ea4: 0a00221e scvtf    s10, w0
00049ea8: 5021291e fcmpe    s10, s9
00049eac: 650b0054 b.pl     #0x4a018
00049eb0: 0041211e fneg     s0, s8
00049eb4: 80ba43f9 ldr      x0, [x20, #0x770]
00049eb8: 021a001c ldr      s2, #0x4a1f8
00049ebc: e103271e fmov     s1, wzr
00049ec0: 0008221e fmul     s0, s0, s2
00049ec4: 97d6ff97 bl       #0x3f920
00049ec8: 602e40b9 ldr      w0, [x19, #0x2c]
00049ecc: 0a00221e scvtf    s10, w0
00049ed0: 5021291e fcmpe    s10, s9
00049ed4: c50b0054 b.pl     #0x4a04c
00049ed8: 0141211e fneg     s1, s8
00049edc: 80ba43f9 ldr      x0, [x20, #0x770]
00049ee0: c218001c ldr      s2, #0x4a1f8
00049ee4: e003271e fmov     s0, wzr
00049ee8: 2108221e fmul     s1, s1, s2
00049eec: 8dd6ff97 bl       #0x3f920
00049ef0: 96ba43f9 ldr      x22, [x20, #0x770]
00049ef4: c03240f9 ldr      x0, [x22, #0x60]
00049ef8: 800d00b4 cbz      x0, #0x4a0a8
00049efc: c10640f9 ldr      x1, [x22, #8]
00049f00: f5cc8c52 mov      w21, #0x6667
00049f04: 603e40bd ldr      s0, [x19, #0x3c]
00049f08: e203152a mov      w2, w21
00049f0c: 624240bd ldr      s2, [x19, #0x40]
00049f10: d5ccac72 movk     w21, #0x6666, lsl #16
00049f14: 210040bd ldr      s1, [x1]
00049f18: c2ccac72 movk     w2, #0x6666, lsl #16
00049f1c: 23008052 mov      w3, #1
00049f20: 21382c1e fsub     s1, s1, s12
00049f24: 2028201e fadd     s0, s1, s0
00049f28: 603e00bd str      s0, [x19, #0x3c]
00049f2c: 210440bd ldr      s1, [x1, #4]
00049f30: 0100381e fcvtzs   w1, s0
00049f34: 20382b1e fsub     s0, s1, s11
00049f38: 357c359b smull    x21, w1, w21
00049f3c: 0028221e fadd     s0, s0, s2
00049f40: b5fe60d3 lsr      x21, x21, #0x20
00049f44: b57e0313 asr      w21, w21, #3
00049f48: b57e814b sub      w21, w21, w1, asr #31
00049f4c: 0400381e fcvtzs   w4, s0
00049f50: e103152a mov      w1, w21
00049f54: 604200bd str      s0, [x19, #0x40]
00049f58: 827c229b smull    x2, w4, w2
00049f5c: 42fc60d3 lsr      x2, x2, #0x20
00049f60: 427c0313 asr      w2, w2, #3
00049f64: 537c844b sub      w19, w2, w4, asr #31
00049f68: e203132a mov      w2, w19
00049f6c: 41d2ff97 bl       #0x3e870
00049f70: d73240f9 ldr      x23, [x22, #0x60]
00049f74: e00e40b9 ldr      w0, [x23, #0xc]
00049f78: 40100034 cbz      w0, #0x4a180
00049f7c: e10240f9 ldr      x1, [x23]
00049f80: e00317aa mov      x0, x23
00049f84: 213040f9 ldr      x1, [x1, #0x60]
00049f88: 20003fd6 blr      x1
00049f8c: 001c0053 uxtb     w0, w0
00049f90: 20080034 cbz      w0, #0x4a094
00049f94: 80ba43f9 ldr      x0, [x20, #0x770]
00049f98: e19f0832 mov      w1, #-0xff0100
00049f9c: 003040f9 ldr      x0, [x0, #0x60]
00049fa0: 012400b9 str      w1, [x0, #0x24]
00049fa4: 98ffff17 b        #0x49e04
00049fa8: 36c8ff97 bl       #0x3c080
00049fac: 001440b9 ldr      w0, [x0, #0x14]
00049fb0: 0000221e scvtf    s0, w0
00049fb4: 0938291e fsub     s9, s0, s9
00049fb8: 5021291e fcmpe    s10, s9
00049fbc: 6de6ff54 b.le     #0x49c88
00049fc0: c111001c ldr      s1, #0x4a1f8
00049fc4: 80ba43f9 ldr      x0, [x20, #0x770]
00049fc8: e003271e fmov     s0, wzr
00049fcc: 0109211e fmul     s1, s8, s1
00049fd0: 54d6ff97 bl       #0x3f920
00049fd4: 2dffff17 b        #0x49c88
00049fd8: 2ac8ff97 bl       #0x3c080
00049fdc: 001040b9 ldr      w0, [x0, #0x10]
00049fe0: e110001c ldr      s1, #0x4a1fc
00049fe4: 0000221e scvtf    s0, w0
00049fe8: 0038211e fsub     s0, s0, s1
00049fec: 0038291e fsub     s0, s0, s9
00049ff0: 5021201e fcmpe    s10, s0
00049ff4: 6de3ff54 b.le     #0x49c60
00049ff8: 0010001c ldr      s0, #0x4a1f8
00049ffc: e00316aa mov      x0, x22
0004a000: e103271e fmov     s1, wzr
0004a004: 0009201e fmul     s0, s8, s0
0004a008: 46d6ff97 bl       #0x3f920
0004a00c: 15ffff17 b        #0x49c60
0004a010: cd0e001c ldr      s13, #0x4a1e8
0004a014: a2ffff17 b        #0x49e9c
0004a018: 1ac8ff97 bl       #0x3c080
0004a01c: 001040b9 ldr      w0, [x0, #0x10]
0004a020: 0000221e scvtf    s0, w0
0004a024: 00382d1e fsub     s0, s0, s13
0004a028: 0038291e fsub     s0, s0, s9
0004a02c: 5021201e fcmpe    s10, s0
0004a030: cdf4ff54 b.le     #0x49ec8
0004a034: 200e001c ldr      s0, #0x4a1f8
0004a038: 80ba43f9 ldr      x0, [x20, #0x770]
0004a03c: e103271e fmov     s1, wzr
0004a040: 0009201e fmul     s0, s8, s0
0004a044: 37d6ff97 bl       #0x3f920
0004a048: a0ffff17 b        #0x49ec8
0004a04c: 0dc8ff97 bl       #0x3c080
0004a050: 001440b9 ldr      w0, [x0, #0x14]
0004a054: 0000221e scvtf    s0, w0
0004a058: 0938291e fsub     s9, s0, s9
0004a05c: 5021291e fcmpe    s10, s9
0004a060: 8df4ff54 b.le     #0x49ef0
0004a064: a10c001c ldr      s1, #0x4a1f8
0004a068: 80ba43f9 ldr      x0, [x20, #0x770]
0004a06c: e003271e fmov     s0, wzr
0004a070: 0109211e fmul     s1, s8, s1
0004a074: 2bd6ff97 bl       #0x3f920
0004a078: 9effff17 b        #0x49ef0
0004a07c: edceff97 bl       #0x3dc30
0004a080: c10500d0 adrp     x1, #0x104000
0004a084: 020080d2 mov      x2, #0
0004a088: 21e00591 add      x1, x1, #0x178
0004a08c: fdd1ff97 bl       #0x3e880
0004a090: 26ffff17 b        #0x49d28
0004a094: 80ba43f9 ldr      x0, [x20, #0x770]
0004a098: e13f0832 mov      w1, #-0xffff01
0004a09c: 003040f9 ldr      x0, [x0, #0x60]
0004a0a0: 012400b9 str      w1, [x0, #0x24]
0004a0a4: 58ffff17 b        #0x49e04
0004a0a8: c04240f9 ldr      x0, [x22, #0x80]
0004a0ac: c0eaffb4 cbz      x0, #0x49e04
0004a0b0: c40640f9 ldr      x4, [x22, #8]
0004a0b4: e1cc8c52 mov      w1, #0x6667
0004a0b8: 623e40bd ldr      s2, [x19, #0x3c]
0004a0bc: e203012a mov      w2, w1
0004a0c0: 614240bd ldr      s1, [x19, #0x40]
0004a0c4: c1ccac72 movk     w1, #0x6666, lsl #16
0004a0c8: 800040bd ldr      s0, [x4]
0004a0cc: c2ccac72 movk     w2, #0x6666, lsl #16
0004a0d0: 23008052 mov      w3, #1
0004a0d4: 0c382c1e fsub     s12, s0, s12
0004a0d8: 8c29221e fadd     s12, s12, s2
0004a0dc: 6c3e00bd str      s12, [x19, #0x3c]
0004a0e0: 800440bd ldr      s0, [x4, #4]
0004a0e4: 9501381e fcvtzs   w21, s12
0004a0e8: 0b382b1e fsub     s11, s0, s11
0004a0ec: a17e219b smull    x1, w21, w1
0004a0f0: 6b29211e fadd     s11, s11, s1
0004a0f4: 21fc60d3 lsr      x1, x1, #0x20
0004a0f8: 217c0313 asr      w1, w1, #3
0004a0fc: 357c954b sub      w21, w1, w21, asr #31
0004a100: 6401381e fcvtzs   w4, s11
0004a104: e103152a mov      w1, w21
0004a108: 6b4200bd str      s11, [x19, #0x40]
0004a10c: 827c229b smull    x2, w4, w2
0004a110: 42fc60d3 lsr      x2, x2, #0x20
0004a114: 427c0313 asr      w2, w2, #3
0004a118: 537c844b sub      w19, w2, w4, asr #31
0004a11c: e203132a mov      w2, w19
0004a120: d4d1ff97 bl       #0x3e870
0004a124: d74240f9 ldr      x23, [x22, #0x80]
0004a128: e00316aa mov      x0, x22
0004a12c: e103152a mov      w1, w21
0004a130: e203132a mov      w2, w19
0004a134: 2fd3ff97 bl       #0x3edf0
0004a138: 600000b4 cbz      x0, #0x4a144
0004a13c: 00804039 ldrb     w0, [x0, #0x20]
0004a140: 20040035 cbnz     w0, #0x4a1c4
0004a144: e00317aa mov      x0, x23
0004a148: 01008052 mov      w1, #0
0004a14c: bdc9ff97 bl       #0x3c840
0004a150: 93ba43f9 ldr      x19, [x20, #0x770]
0004a154: 614240f9 ldr      x1, [x19, #0x80]
0004a158: e00301aa mov      x0, x1
0004a15c: 210040f9 ldr      x1, [x1]
0004a160: 213040f9 ldr      x1, [x1, #0x60]
0004a164: 20003fd6 blr      x1
0004a168: 001c0053 uxtb     w0, w0
0004a16c: 40020034 cbz      w0, #0x4a1b4
0004a170: 604240f9 ldr      x0, [x19, #0x80]
0004a174: e19f0832 mov      w1, #-0xff0100
0004a178: 012400b9 str      w1, [x0, #0x24]
0004a17c: 22ffff17 b        #0x49e04
0004a180: e00316aa mov      x0, x22
0004a184: e103152a mov      w1, w21
0004a188: e203132a mov      w2, w19
0004a18c: 19d3ff97 bl       #0x3edf0
0004a190: 600000b4 cbz      x0, #0x4a19c
0004a194: 00804039 ldrb     w0, [x0, #0x20]
0004a198: e0010035 cbnz     w0, #0x4a1d4
0004a19c: e00317aa mov      x0, x23
0004a1a0: 01008052 mov      w1, #0
0004a1a4: a7c9ff97 bl       #0x3c840
0004a1a8: 80ba43f9 ldr      x0, [x20, #0x770]
0004a1ac: 173040f9 ldr      x23, [x0, #0x60]
0004a1b0: 73ffff17 b        #0x49f7c
0004a1b4: 604240f9 ldr      x0, [x19, #0x80]
0004a1b8: e13f0832 mov      w1, #-0xffff01
0004a1bc: 012400b9 str      w1, [x0, #0x24]
0004a1c0: 11ffff17 b        #0x49e04
0004a1c4: e00317aa mov      x0, x23
0004a1c8: 21008052 mov      w1, #1
0004a1cc: 9dc9ff97 bl       #0x3c840
0004a1d0: e0ffff17 b        #0x4a150
0004a1d4: e00317aa mov      x0, x23
0004a1d8: 21008052 mov      w1, #1
0004a1dc: 99c9ff97 bl       #0x3c840
0004a1e0: d73240f9 ldr      x23, [x22, #0x60]
0004a1e4: 66ffff17 b        #0x49f7c
