=== _ZN9CActionAI17FindMapKeyElementEv @ 0x7879c size=0x5d8
0007879c: fd7bb6a9 stp      x29, x30, [sp, #-0xa0]!
000787a0: fd030091 mov      x29, sp
000787a4: f35301a9 stp      x19, x20, [sp, #0x10]
000787a8: 940600b0 adrp     x20, #0x149000
000787ac: f30300aa mov      x19, x0
000787b0: f55b02a9 stp      x21, x22, [sp, #0x20]
000787b4: f76303a9 stp      x23, x24, [sp, #0x30]
000787b8: 813646f9 ldr      x1, [x20, #0xc68]
000787bc: 00008012 mov      w0, #-1
000787c0: 690644b9 ldr      w9, [x19, #0x404]
000787c4: f96b04a9 stp      x25, x26, [sp, #0x40]
000787c8: fb7305a9 stp      x27, x28, [sp, #0x50]
000787cc: 210040f9 ldr      x1, [x1]
000787d0: 3f011f6b cmp      w9, wzr
000787d4: 601604b9 str      w0, [x19, #0x414]
000787d8: a14f00f9 str      x1, [x29, #0x98]
000787dc: 601204b9 str      w0, [x19, #0x410]
000787e0: 601e04b9 str      w0, [x19, #0x41c]
000787e4: 601a04b9 str      w0, [x19, #0x418]
000787e8: 602e04b9 str      w0, [x19, #0x42c]
000787ec: 602a04b9 str      w0, [x19, #0x428]
000787f0: ad2a0054 b.le     #0x78d44
000787f4: 660244b9 ldr      w6, [x19, #0x400]
000787f8: 080080d2 mov      x8, #0
000787fc: 17008052 mov      w23, #0
00078800: 18008052 mov      w24, #0
00078804: 1b008052 mov      w27, #0
00078808: 1a008052 mov      w26, #0
0007880c: 19008052 mov      w25, #0
00078810: df001f6b cmp      w6, wzr
00078814: e703082a mov      w7, w8
00078818: ad030054 b.le     #0x7888c
0007881c: 60fe41f9 ldr      x0, [x19, #0x3f8]
00078820: 03008052 mov      w3, #0
00078824: 017868f8 ldr      x1, [x0, x8, lsl #3]
00078828: a10200b4 cbz      x1, #0x7887c
0007882c: 200040b9 ldr      w0, [x1]
00078830: e0134836 tbz      w0, #9, #0x78aac
00078834: 601a44b9 ldr      w0, [x19, #0x418]
00078838: 1f040031 cmn      w0, #1
0007883c: 00180054 b.eq     #0x78b3c
00078840: 621e44b9 ldr      w2, [x19, #0x41c]
00078844: 5f040031 cmn      w2, #1
00078848: a0170054 b.eq     #0x78b3c
0007884c: 6000004b sub      w0, w3, w0
00078850: e200024b sub      w2, w7, w2
00078854: 007c4093 sxtw     x0, w0
00078858: 427c4093 sxtw     x2, w2
0007885c: 04fc80ca eor      x4, x0, x0, asr #63
00078860: 80fc80cb sub      x0, x4, x0, asr #63
00078864: 44fc82ca eor      x4, x2, x2, asr #63
00078868: 82fc82cb sub      x2, x4, x2, asr #63
0007886c: 00040011 add      w0, w0, #1
00078870: 42040011 add      w2, w2, #1
00078874: 602204b9 str      w0, [x19, #0x420]
00078878: 622604b9 str      w2, [x19, #0x424]
0007887c: 63040011 add      w3, w3, #1
00078880: 21a00091 add      x1, x1, #0x28
00078884: 7f00066b cmp      w3, w6
00078888: 01fdff54 b.ne     #0x78828
0007888c: 08050091 add      x8, x8, #1
00078890: 3f01086b cmp      w9, w8
00078894: ecfbff54 b.gt     #0x78810
00078898: 721eff97 bl       #0x40260
0007889c: 7cc21091 add      x28, x19, #0x430
000788a0: 610a44b9 ldr      w1, [x19, #0x408]
000788a4: 25008052 mov      w5, #1
000788a8: 620e44b9 ldr      w2, [x19, #0x40c]
000788ac: 16008052 mov      w22, #0
000788b0: 631a44b9 ldr      w3, [x19, #0x418]
000788b4: 641e44b9 ldr      w4, [x19, #0x41c]
000788b8: 321dff97 bl       #0x3fd80
000788bc: d57e4093 sxtw     x21, w22
000788c0: 681eff97 bl       #0x40260
000788c4: b5222091 add      x21, x21, #0x808
000788c8: 9c230091 add      x28, x28, #8
000788cc: b5f27dd3 lsl      x21, x21, #3
000788d0: d6060011 add      w22, w22, #1
000788d4: 0000158b add      x0, x0, x21
000788d8: 000440b9 ldr      w0, [x0, #4]
000788dc: 80831fb8 stur     w0, [x28, #-8]
000788e0: 601eff97 bl       #0x40260
000788e4: 0000158b add      x0, x0, x21
000788e8: dff20071 cmp      w22, #0x3c
000788ec: 000840b9 ldr      w0, [x0, #8]
000788f0: 80c31fb8 stur     w0, [x28, #-4]
000788f4: 41feff54 b.ne     #0x788bc
000788f8: 651a44b9 ldr      w5, [x19, #0x418]
000788fc: 7fc20f39 strb     wzr, [x19, #0x3f0]
00078900: bf040031 cmn      w5, #1
00078904: c0180054 b.eq     #0x78c1c
00078908: 6d1e44b9 ldr      w13, [x19, #0x41c]
0007890c: bf050031 cmn      w13, #1
00078910: 60180054 b.eq     #0x78c1c
00078914: 39140034 cbz      w25, #0x78b98
00078918: 800600b0 adrp     x0, #0x149000
0007891c: 005447f9 ldr      x0, [x0, #0xea8]
00078920: 001040b9 ldr      w0, [x0, #0x10]
00078924: 1f080071 cmp      w0, #2
00078928: 00200054 b.eq     #0x78d28
0007892c: 60030052 eor      w0, w27, #1
00078930: 5f03206b cmp      w26, w0, uxtb
00078934: 031f0054 b.lo     #0x78d14
00078938: 0004006f mvni     v0.4s, #0
0007893c: b5c30191 add      x21, x29, #0x70
00078940: e00315aa mov      x0, x21
00078944: 6e2644b9 ldr      w14, [x19, #0x424]
00078948: b1050051 sub      w17, w13, #1
0007894c: ae010e0b add      w14, w13, w14
00078950: 0004813c str      q0, [x0], #0x10
00078954: 3f020e6b cmp      w17, w14
00078958: 0000803d str      q0, [x0]
0007895c: ac170054 b.gt     #0x78c50
00078960: b87340b9 ldr      w24, [x29, #0x70]
00078964: 28008052 mov      w8, #1
00078968: b77740b9 ldr      w23, [x29, #0x74]
0007896c: 2c7e7d93 sbfiz    x12, x17, #3, #0x20
00078970: a08740b9 ldr      w0, [x29, #0x84]
00078974: f903182a mov      w25, w24
00078978: 702244b9 ldr      w16, [x19, #0x420]
0007897c: ea03112a mov      w10, w17
00078980: b27b40b9 ldr      w18, [x29, #0x78]
00078984: 0d010d4b sub      w13, w8, w13
00078988: bc7f40b9 ldr      w28, [x29, #0x7c]
0007898c: c9008052 mov      w9, #6
00078990: b68340b9 ldr      w22, [x29, #0x80]
00078994: 04008012 mov      w4, #-1
00078998: bb8b40b9 ldr      w27, [x29, #0x88]
0007899c: 2fcc8352 mov      w15, #0x1e61
000789a0: ba8f40b9 ldr      w26, [x29, #0x8c]
000789a4: b76b00b9 str      w23, [x29, #0x68]
000789a8: a06f00b9 str      w0, [x29, #0x6c]
000789ac: a1040051 sub      w1, w5, #1
000789b0: ab00100b add      w11, w5, w16
000789b4: 3f000b6b cmp      w1, w11
000789b8: ec060054 b.gt     #0x78a94
000789bc: 227c4093 sxtw     x2, w1
000789c0: 632244b9 ldr      w3, [x19, #0x420]
000789c4: e00302aa mov      x0, x2
000789c8: 42e87bd3 lsl      x2, x2, #5
000789cc: 477d1f53 lsr      w7, w10, #0x1f
000789d0: a300030b add      w3, w5, w3
000789d4: 420c008b add      x2, x2, x0, lsl #3
000789d8: a6010a0b add      w6, w13, w10
000789dc: 22000014 b        #0x78a64
000789e0: 87040035 cbnz     w7, #0x78a70
000789e4: 7e0244b9 ldr      w30, [x19, #0x400]
000789e8: df03016b cmp      w30, w1
000789ec: 2d040054 b.le     #0x78a70
000789f0: 7e0644b9 ldr      w30, [x19, #0x404]
000789f4: df030a6b cmp      w30, w10
000789f8: cd030054 b.le     #0x78a70
000789fc: 7efe41f9 ldr      x30, [x19, #0x3f8]
00078a00: de6b6cf8 ldr      x30, [x30, x12]
00078a04: df0302ab cmn      x30, x2
00078a08: 40030054 b.eq     #0x78a70
00078a0c: de6b62b8 ldr      w30, [x30, x2]
00078a10: df030f6a tst      w30, w15
00078a14: e1020054 b.ne     #0x78a70
00078a18: 007c4093 sxtw     x0, w0
00078a1c: be040051 sub      w30, w5, #1
00078a20: 3f001e6b cmp      w1, w30
00078a24: c000299b smaddl   x0, w6, w9, x0
00078a28: 600e008b add      x0, x19, x0, lsl #3
00078a2c: 01a802b9 str      w1, [x0, #0x2a8]
00078a30: 0aac02b9 str      w10, [x0, #0x2ac]
00078a34: 200d0054 b.eq     #0x78bd8
00078a38: 3f000b6b cmp      w1, w11
00078a3c: 200e0054 b.eq     #0x78c00
00078a40: 3f020a6b cmp      w17, w10
00078a44: 00140054 b.eq     #0x78cc4
00078a48: df010a6b cmp      w14, w10
00078a4c: c0140054 b.eq     #0x78ce4
00078a50: 21040011 add      w1, w1, #1
00078a54: 42a00091 add      x2, x2, #0x28
00078a58: 7f00016b cmp      w3, w1
00078a5c: cb010054 b.lt     #0x78a94
00078a60: eb03032a mov      w11, w3
00078a64: 0001054b sub      w0, w8, w5
00078a68: 0000010b add      w0, w0, w1
00078a6c: a1fbff36 tbz      w1, #0x1f, #0x789e0
00078a70: 007c4093 sxtw     x0, w0
00078a74: 21040011 add      w1, w1, #1
00078a78: 7f00016b cmp      w3, w1
00078a7c: 42a00091 add      x2, x2, #0x28
00078a80: c000299b smaddl   x0, w6, w9, x0
00078a84: 600e008b add      x0, x19, x0, lsl #3
00078a88: 04a802b9 str      w4, [x0, #0x2a8]
00078a8c: 04ac02b9 str      w4, [x0, #0x2ac]
00078a90: 8afeff54 b.ge     #0x78a60
00078a94: 4a050011 add      w10, w10, #1
00078a98: 8c210091 add      x12, x12, #8
00078a9c: 5f010e6b cmp      w10, w14
00078aa0: 6c0c0054 b.gt     #0x78c2c
00078aa4: 651a44b9 ldr      w5, [x19, #0x418]
00078aa8: c1ffff17 b        #0x789ac
00078aac: e0003036 tbz      w0, #6, #0x78ac8
00078ab0: 200440f9 ldr      x0, [x1, #8]
00078ab4: 001840f9 ldr      x0, [x0, #0x30]
00078ab8: 000840b9 ldr      w0, [x0, #8]
00078abc: 1f200071 cmp      w0, #8
00078ac0: f7169f1a csinc    w23, w23, wzr, ne
00078ac4: 6effff17 b        #0x7887c
00078ac8: a0ed3f36 tbz      w0, #7, #0x7887c
00078acc: e50301aa mov      x5, x1
00078ad0: a00c41f8 ldr      x0, [x5, #0x10]!
00078ad4: 1f0005eb cmp      x0, x5
00078ad8: e1000054 b.ne     #0x78af4
00078adc: 68ffff17 b        #0x7887c
00078ae0: 9f080071 cmp      w4, #2
00078ae4: 20030054 b.eq     #0x78b48
00078ae8: 000040f9 ldr      x0, [x0]
00078aec: 1f0005eb cmp      x0, x5
00078af0: 60ecff54 b.eq     #0x7887c
00078af4: 020840f9 ldr      x2, [x0, #0x10]
00078af8: 443040b9 ldr      w4, [x2, #0x30]
00078afc: 9f001f6b cmp      w4, wzr
00078b00: 4dffff54 b.le     #0x78ae8
00078b04: 44dc42b9 ldr      w4, [x2, #0x2dc]
00078b08: 84084051 sub      w4, w4, #2, lsl #12
00078b0c: 9f781272 tst      w4, #0xffffdfff
00078b10: c0feff54 b.eq     #0x78ae8
00078b14: 445040b9 ldr      w4, [x2, #0x50]
00078b18: 9f040071 cmp      w4, #1
00078b1c: 21feff54 b.ne     #0x78ae0
00078b20: 421042f9 ldr      x2, [x2, #0x420]
00078b24: 4a244139 ldrb     w10, [x2, #0x49]
00078b28: 0a030035 cbnz     w10, #0x78b88
00078b2c: 420840b9 ldr      w2, [x2, #8]
00078b30: 5f2c0071 cmp      w2, #0xb
00078b34: 18179f1a csinc    w24, w24, wzr, ne
00078b38: ecffff17 b        #0x78ae8
00078b3c: 631a04b9 str      w3, [x19, #0x418]
00078b40: 671e04b9 str      w7, [x19, #0x41c]
00078b44: 4effff17 b        #0x7887c
00078b48: 441042f9 ldr      x4, [x2, #0x420]
00078b4c: 84244139 ldrb     w4, [x4, #0x49]
00078b50: 64000034 cbz      w4, #0x78b5c
00078b54: 3a008052 mov      w26, #1
00078b58: e4ffff17 b        #0x78ae8
00078b5c: 42d842b9 ldr      w2, [x2, #0x2d8]
00078b60: 5f080071 cmp      w2, #2
00078b64: 69010054 b.ls     #0x78b90
00078b68: 44100051 sub      w4, w2, #4
00078b6c: 9f040071 cmp      w4, #1
00078b70: c9fbff54 b.ls     #0x78ae8
00078b74: 5f0c0071 cmp      w2, #3
00078b78: c0000054 b.eq     #0x78b90
00078b7c: 5f180071 cmp      w2, #6
00078b80: 7b179f1a csinc    w27, w27, wzr, ne
00078b84: d9ffff17 b        #0x78ae8
00078b88: f903042a mov      w25, w4
00078b8c: d7ffff17 b        #0x78ae8
00078b90: 3b008052 mov      w27, #1
00078b94: d5ffff17 b        #0x78ae8
00078b98: 20008052 mov      w0, #1
00078b9c: 60c20f39 strb     w0, [x19, #0x3f0]
00078ba0: 40008052 mov      w0, #2
00078ba4: 60c60f39 strb     w0, [x19, #0x3f1]
00078ba8: 943646f9 ldr      x20, [x20, #0xc68]
00078bac: a14f40f9 ldr      x1, [x29, #0x98]
00078bb0: 800240f9 ldr      x0, [x20]
00078bb4: 3f0000eb cmp      x1, x0
00078bb8: c10d0054 b.ne     #0x78d70
00078bbc: f35341a9 ldp      x19, x20, [sp, #0x10]
00078bc0: f55b42a9 ldp      x21, x22, [sp, #0x20]
00078bc4: f76343a9 ldp      x23, x24, [sp, #0x30]
00078bc8: f96b44a9 ldp      x25, x26, [sp, #0x40]
00078bcc: fb7345a9 ldp      x27, x28, [sp, #0x50]
00078bd0: fd7bcaa8 ldp      x29, x30, [sp], #0xa0
00078bd4: c0035fd6 ret      
00078bd8: 3f070031 cmn      w25, #1
00078bdc: a1f3ff54 b.ne     #0x78a50
00078be0: a06b40b9 ldr      w0, [x29, #0x68]
00078be4: 1f040031 cmn      w0, #1
00078be8: 41f3ff54 b.ne     #0x78a50
00078bec: f7030a2a mov      w23, w10
00078bf0: f803012a mov      w24, w1
00078bf4: aa6b00b9 str      w10, [x29, #0x68]
00078bf8: f903012a mov      w25, w1
00078bfc: 95ffff17 b        #0x78a50
00078c00: 5f060031 cmn      w18, #1
00078c04: 61f2ff54 b.ne     #0x78a50
00078c08: 9f070031 cmn      w28, #1
00078c0c: 21f2ff54 b.ne     #0x78a50
00078c10: fc030a2a mov      w28, w10
00078c14: f203012a mov      w18, w1
00078c18: 8effff17 b        #0x78a50
00078c1c: 20008052 mov      w0, #1
00078c20: 60c20f39 strb     w0, [x19, #0x3f0]
00078c24: 60c60f39 strb     w0, [x19, #0x3f1]
00078c28: e0ffff17 b        #0x78ba8
00078c2c: a06f40b9 ldr      w0, [x29, #0x6c]
00078c30: b87300b9 str      w24, [x29, #0x70]
00078c34: b77700b9 str      w23, [x29, #0x74]
00078c38: b27b00b9 str      w18, [x29, #0x78]
00078c3c: bc7f00b9 str      w28, [x29, #0x7c]
00078c40: bb8b00b9 str      w27, [x29, #0x88]
00078c44: ba8f00b9 str      w26, [x29, #0x8c]
00078c48: b68300b9 str      w22, [x29, #0x80]
00078c4c: a08700b9 str      w0, [x29, #0x84]
00078c50: 79420191 add      x25, x19, #0x50
00078c54: 78320191 add      x24, x19, #0x4c
00078c58: 160080d2 mov      x22, #0
00078c5c: 811dff97 bl       #0x40260
00078c60: 00104091 add      x0, x0, #4, lsl #12
00078c64: 1fe00039 strb     wzr, [x0, #0x38]
00078c68: 1fe40039 strb     wzr, [x0, #0x39]
00078c6c: 7d1dff97 bl       #0x40260
00078c70: ba6a76b8 ldr      w26, [x21, x22]
00078c74: a202168b add      x2, x21, x22
00078c78: 610a44b9 ldr      w1, [x19, #0x408]
00078c7c: 05008052 mov      w5, #0
00078c80: e3031a2a mov      w3, w26
00078c84: 570440b9 ldr      w23, [x2, #4]
00078c88: 620e44b9 ldr      w2, [x19, #0x40c]
00078c8c: e403172a mov      w4, w23
00078c90: 3c1cff97 bl       #0x3fd80
00078c94: 731dff97 bl       #0x40260
00078c98: e10319aa mov      x1, x25
00078c9c: e20318aa mov      x2, x24
00078ca0: a419ff97 bl       #0x3f330
00078ca4: 604e40b9 ldr      w0, [x19, #0x4c]
00078ca8: 1f040031 cmn      w0, #1
00078cac: a1020054 b.ne     #0x78d00
00078cb0: d6220091 add      x22, x22, #8
00078cb4: df8200f1 cmp      x22, #0x20
00078cb8: 21fdff54 b.ne     #0x78c5c
00078cbc: 7f421839 strb     wzr, [x19, #0x610]
00078cc0: baffff17 b        #0x78ba8
00078cc4: df060031 cmn      w22, #1
00078cc8: 41ecff54 b.ne     #0x78a50
00078ccc: a06f40b9 ldr      w0, [x29, #0x6c]
00078cd0: 1f040031 cmn      w0, #1
00078cd4: e1ebff54 b.ne     #0x78a50
00078cd8: b16f00b9 str      w17, [x29, #0x6c]
00078cdc: f603012a mov      w22, w1
00078ce0: 5cffff17 b        #0x78a50
00078ce4: 7f070031 cmn      w27, #1
00078ce8: 41ebff54 b.ne     #0x78a50
00078cec: 5f070031 cmn      w26, #1
00078cf0: 01ebff54 b.ne     #0x78a50
00078cf4: fa030e2a mov      w26, w14
00078cf8: fb03012a mov      w27, w1
00078cfc: 55ffff17 b        #0x78a50
00078d00: 20008052 mov      w0, #1
00078d04: 7a1204b9 str      w26, [x19, #0x410]
00078d08: 771604b9 str      w23, [x19, #0x414]
00078d0c: 60421839 strb     w0, [x19, #0x610]
00078d10: a6ffff17 b        #0x78ba8
00078d14: 60ca4f39 ldrb     w0, [x19, #0x3f2]
00078d18: 00e1ff34 cbz      w0, #0x78938
00078d1c: 40008052 mov      w0, #2
00078d20: 60c20f39 strb     w0, [x19, #0x3f0]
00078d24: 05ffff17 b        #0x78938
00078d28: b7010034 cbz      w23, #0x78d5c
00078d2c: 18e0ff35 cbnz     w24, #0x7892c
00078d30: 20008052 mov      w0, #1
00078d34: 60c20f39 strb     w0, [x19, #0x3f0]
00078d38: 80008052 mov      w0, #4
00078d3c: 60c60f39 strb     w0, [x19, #0x3f1]
00078d40: 9affff17 b        #0x78ba8
00078d44: 17008052 mov      w23, #0
00078d48: 18008052 mov      w24, #0
00078d4c: 1b008052 mov      w27, #0
00078d50: 1a008052 mov      w26, #0
00078d54: 19008052 mov      w25, #0
00078d58: d0feff17 b        #0x78898
00078d5c: 20008052 mov      w0, #1
00078d60: 60c20f39 strb     w0, [x19, #0x3f0]
00078d64: 60008052 mov      w0, #3
00078d68: 60c60f39 strb     w0, [x19, #0x3f1]
00078d6c: 8fffff17 b        #0x78ba8
00078d70: b01bff97 bl       #0x3fc30
