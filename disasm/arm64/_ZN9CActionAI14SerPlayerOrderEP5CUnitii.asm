=== _ZN9CActionAI14SerPlayerOrderEP5CUnitii @ 0x75acc size=0x184
00075acc: fd7bbba9 stp      x29, x30, [sp, #-0x50]!
00075ad0: fd030091 mov      x29, sp
00075ad4: 070040f9 ldr      x7, [x0]
00075ad8: 060440f9 ldr      x6, [x0, #8]
00075adc: f35301a9 stp      x19, x20, [sp, #0x10]
00075ae0: f55b02a9 stp      x21, x22, [sp, #0x20]
00075ae4: f76303a9 stp      x23, x24, [sp, #0x30]
00075ae8: f92300f9 str      x25, [sp, #0x40]
00075aec: ff0006eb cmp      x7, x6
00075af0: e40307aa mov      x4, x7
00075af4: a0020054 b.eq     #0x75b48
00075af8: 13008052 mov      w19, #0
00075afc: 04000014 b        #0x75b0c
00075b00: 84400091 add      x4, x4, #0x10
00075b04: df0004eb cmp      x6, x4
00075b08: 40010054 b.eq     #0x75b30
00075b0c: 850440f9 ldr      x5, [x4, #8]
00075b10: 3f0005eb cmp      x1, x5
00075b14: 61ffff54 b.ne     #0x75b00
00075b18: 820000b9 str      w2, [x4]
00075b1c: 84400091 add      x4, x4, #0x10
00075b20: 83401fb8 stur     w3, [x4, #-0xc]
00075b24: df0004eb cmp      x6, x4
00075b28: 33008052 mov      w19, #1
00075b2c: 01ffff54 b.ne     #0x75b0c
00075b30: e4400091 add      x4, x7, #0x10
00075b34: c40004cb sub      x4, x6, x4
00075b38: 84ec7c92 and      x4, x4, #0xfffffffffffffff0
00075b3c: 84400091 add      x4, x4, #0x10
00075b40: e400048b add      x4, x7, x4
00075b44: 53010035 cbnz     w19, #0x75b6c
00075b48: 050840f9 ldr      x5, [x0, #0x10]
00075b4c: bf0004eb cmp      x5, x4
00075b50: c0010054 b.eq     #0x75b88
00075b54: 840000b4 cbz      x4, #0x75b64
00075b58: 820000b9 str      w2, [x4]
00075b5c: 830400b9 str      w3, [x4, #4]
00075b60: 810400f9 str      x1, [x4, #8]
00075b64: 84400091 add      x4, x4, #0x10
00075b68: 040400f9 str      x4, [x0, #8]
00075b6c: 20008052 mov      w0, #1
00075b70: f92340f9 ldr      x25, [sp, #0x40]
00075b74: f35341a9 ldp      x19, x20, [sp, #0x10]
00075b78: f55b42a9 ldp      x21, x22, [sp, #0x20]
00075b7c: f76343a9 ldp      x23, x24, [sp, #0x30]
00075b80: fd7bc5a8 ldp      x29, x30, [sp], #0x50
00075b84: c0035fd6 ret      
00075b88: 840007cb sub      x4, x4, x7
00075b8c: f803032a mov      w24, w3
00075b90: 85fc4493 asr      x5, x4, #4
00075b94: f903022a mov      w25, w2
00075b98: f70301aa mov      x23, x1
00075b9c: f30300aa mov      x19, x0
00075ba0: 850300b4 cbz      x5, #0x75c10
00075ba4: a0f87fd3 lsl      x0, x5, #1
00075ba8: f4018092 mov      x20, #-0x10
00075bac: bf0000eb cmp      x5, x0
00075bb0: 09040054 b.ls     #0x75c30
00075bb4: e00314aa mov      x0, x20
00075bb8: 6e26ff97 bl       #0x3f570
00075bbc: f50300aa mov      x21, x0
00075bc0: 600240f9 ldr      x0, [x19]
00075bc4: 660640f9 ldr      x6, [x19, #8]
00075bc8: e70300aa mov      x7, x0
00075bcc: d60007cb sub      x22, x6, x7
00075bd0: a40216ab adds     x4, x21, x22
00075bd4: c5fe4493 asr      x5, x22, #4
00075bd8: 80000054 b.eq     #0x75be8
00075bdc: b96a36b8 str      w25, [x21, x22]
00075be0: 980400b9 str      w24, [x4, #4]
00075be4: 970400f9 str      x23, [x4, #8]
00075be8: 850100b5 cbnz     x5, #0x75c18
00075bec: c6420091 add      x6, x22, #0x10
00075bf0: b602068b add      x22, x21, x6
00075bf4: 400000b4 cbz      x0, #0x75bfc
00075bf8: 3a16ff97 bl       #0x3b4e0
00075bfc: b402148b add      x20, x21, x20
00075c00: 750200f9 str      x21, [x19]
00075c04: 760600f9 str      x22, [x19, #8]
00075c08: 740a00f9 str      x20, [x19, #0x10]
00075c0c: d8ffff17 b        #0x75b6c
00075c10: 140280d2 mov      x20, #0x10
00075c14: e8ffff17 b        #0x75bb4
00075c18: e10300aa mov      x1, x0
00075c1c: e20316aa mov      x2, x22
00075c20: e00315aa mov      x0, x21
00075c24: 671bff97 bl       #0x3c9c0
00075c28: 600240f9 ldr      x0, [x19]
00075c2c: f0ffff17 b        #0x75bec
00075c30: 0400fe92 mov      x4, #0xfffffffffffffff
00075c34: 1f0004eb cmp      x0, x4
00075c38: e8fbff54 b.hi     #0x75bb4
00075c3c: b4e87bd3 lsl      x20, x5, #5
00075c40: a0fbffb5 cbnz     x0, #0x75bb4
00075c44: e00307aa mov      x0, x7
00075c48: 150080d2 mov      x21, #0
00075c4c: e0ffff17 b        #0x75bcc
