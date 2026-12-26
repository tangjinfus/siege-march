=== _ZN10CGameState10TouchBeginEffi @ 0x4a214 size=0x2c4
0004a214: stp      x29, x30, [sp, #-0x80]!
0004a218: mov      x29, sp
0004a21c: stp      x19, x20, [sp, #0x10]
0004a220: adrp     x20, #0x149000
0004a224: mov      x19, x0
0004a228: str      q0, [x29, #0x40]
0004a22c: str      x1, [x29, #0x50]
0004a230: str      q1, [x29, #0x60]
0004a234: ldr      x0, [x20, #0xc68]
0004a238: stp      x21, x22, [sp, #0x20]
0004a23c: stp      x23, x24, [sp, #0x30]
0004a240: ldr      x0, [x0]
0004a244: str      x0, [x29, #0x78]
0004a248: bl       #0x3ed40 <_ZN15ecMultipleTouch8InstanceEv>
0004a24c: ldr      x2, [x0]
0004a250: ldr      q1, [x29, #0x60]
0004a254: ldr      x1, [x29, #0x50]
0004a258: cmp      x2, x0
0004a25c: ldr      q0, [x29, #0x40]
0004a260: b.eq     #0x4a280
0004a264: mov      x3, #0
0004a268: ldr      x2, [x2]
0004a26c: add      x3, x3, #1
0004a270: cmp      x0, x2
0004a274: b.ne     #0x4a268
0004a278: cmp      w3, #1
0004a27c: b.eq     #0x4a3a0
0004a280: ldr      w0, [x19, #0x34]
0004a284: cbnz     w0, #0x4a2fc
0004a288: fcvtzs   w23, s0
0004a28c: adrp     x21, #0x149000
0004a290: fcvtzs   w22, s1
0004a294: mov      w0, #1
0004a298: strb     wzr, [x19, #0x20]
0004a29c: str      w1, [x19, #0x34]
0004a2a0: strb     w0, [x19, #0x21]
0004a2a4: str      w23, [x19, #0x24]
0004a2a8: str      w22, [x19, #0x2c]
0004a2ac: str      s0, [x19, #0x18]
0004a2b0: str      s1, [x19, #0x1c]
0004a2b4: ldr      x0, [x21, #0xea8]
0004a2b8: ldrb     w0, [x0, #0xc]
0004a2bc: cbz      w0, #0x4a2d4
0004a2c0: ldr      x0, [x19, #0x88]
0004a2c4: ldr      w0, [x0, #0x68]
0004a2c8: cbz      w0, #0x4a3c4
0004a2cc: cmp      w0, #2
0004a2d0: b.eq     #0x4a324
0004a2d4: ldr      x20, [x20, #0xc68]
0004a2d8: ldr      x1, [x29, #0x78]
0004a2dc: ldr      x0, [x20]
0004a2e0: cmp      x1, x0
0004a2e4: b.ne     #0x4a4d4
0004a2e8: ldp      x19, x20, [sp, #0x10]
0004a2ec: ldp      x21, x22, [sp, #0x20]
0004a2f0: ldp      x23, x24, [sp, #0x30]
0004a2f4: ldp      x29, x30, [sp], #0x80
0004a2f8: ret      
0004a2fc: ldr      w0, [x19, #0x38]
0004a300: cbnz     w0, #0x4a2d4
0004a304: fcvtzs   w4, s0
0004a308: mov      w2, #1
0004a30c: fcvtzs   w0, s1
0004a310: strb     w2, [x19, #0x22]
0004a314: str      w1, [x19, #0x38]
0004a318: str      w4, [x19, #0x28]
0004a31c: str      w0, [x19, #0x30]
0004a320: b        #0x4a2d4
0004a324: ldr      x0, [x19, #0x80]
0004a328: ldr      w0, [x0, #0x44]
0004a32c: tbnz     w0, #0x11, #0x4a2d4
0004a330: adrp     x21, #0x149000
0004a334: ldr      x21, [x21, #0x770]
0004a338: mov      x0, x21
0004a33c: bl       #0x3d280 <_ZN6CScene16SelectSellObjectEff>
0004a340: mov      x22, x0
0004a344: cbz      x0, #0x4a2d4
0004a348: mov      x0, x21
0004a34c: mov      x1, x22
0004a350: bl       #0x3af70 <_ZN6CScene13SetSellObjectEP11CGameObject>
0004a354: ldr      w0, [x22, #0xc]
0004a358: sub      w0, w0, #9
0004a35c: cmp      w0, #1
0004a360: b.ls     #0x4a4c8
0004a364: ldr      x1, [x22]
0004a368: mov      x0, x22
0004a36c: ldr      x1, [x1, #0x90]
0004a370: blr      x1
0004a374: scvtf    s0, w0
0004a378: ldr      x0, [x19, #0x80]
0004a37c: ldr      s1, #0x4a4d8
0004a380: fmul     s0, s0, s1
0004a384: fcvtzs   w1, s0
0004a388: cmp      w1, wzr
0004a38c: csinc    w1, w1, wzr, gt
0004a390: bl       #0x3ef60 <_ZN14GUISellConfirm7SetGoldEi>
0004a394: ldr      x0, [x19, #0x80]
0004a398: bl       #0x3b730 <_ZN10GUIElement4ShowEv>
0004a39c: b        #0x4a2d4
0004a3a0: mov      x0, x19
0004a3a4: str      x1, [x29, #0x40]
0004a3a8: str      q1, [x29, #0x50]
0004a3ac: str      q0, [x29, #0x60]
0004a3b0: bl       #0x3f190 <_ZN10CGameState15ResetTouchStateEv>
0004a3b4: ldr      x1, [x29, #0x40]
0004a3b8: ldr      q1, [x29, #0x50]
0004a3bc: ldr      q0, [x29, #0x60]
0004a3c0: b        #0x4a280
0004a3c4: ldr      x0, [x19, #0x70]
0004a3c8: bl       #0x40210 <_ZN13GUIBuildPanel15HasItemSelectedEv>
0004a3cc: uxtb     w0, w0
0004a3d0: cbz      w0, #0x4a480
0004a3d4: adrp     x24, #0x149000
0004a3d8: ldr      x0, [x24, #0x770]
0004a3dc: ldr      x0, [x0, #0x60]
0004a3e0: cbnz     x0, #0x4a490
0004a3e4: ldr      x0, [x19, #0x70]
0004a3e8: bl       #0x3d480 <_ZN13GUIBuildPanel19GetSelectedItemTypeEv>
0004a3ec: mov      w3, w0
0004a3f0: sub      w0, w0, #0xa
0004a3f4: tst      w0, #0xfffffffd
0004a3f8: b.eq     #0x4a404
0004a3fc: cmp      w3, #7
0004a400: b.ne     #0x4a2d4
0004a404: ldr      x24, [x24, #0x770]
0004a408: add      x1, x29, #0x70
0004a40c: add      x2, x29, #0x74
0004a410: str      x3, [x29, #0x60]
0004a414: mov      x0, x24
0004a418: str      w23, [x29, #0x70]
0004a41c: str      w22, [x29, #0x74]
0004a420: bl       #0x3f880 <_ZN6CScene12ScreenToGridERiS0_>
0004a424: ldr      x0, [x19, #0x70]
0004a428: bl       #0x3dee0 <_ZN13GUIBuildPanel20GetSeledtedItemPriceEv>
0004a42c: ldr      x21, [x21, #0xea8]
0004a430: ldr      x3, [x29, #0x60]
0004a434: ldr      w1, [x21, #0x64]
0004a438: cmp      w0, w1
0004a43c: b.gt     #0x4a2d4
0004a440: ldr      w1, [x29, #0x70]
0004a444: adrp     x4, #0x106000
0004a448: ldr      w2, [x29, #0x74]
0004a44c: mov      x0, x24
0004a450: add      x4, x4, #0xb40
0004a454: bl       #0x3b750 <_ZN6CScene13AddEditElmentEii16MAP_ELEMENT_TYPEPKc>
0004a458: uxtb     w0, w0
0004a45c: cbz      w0, #0x4a2d4
0004a460: ldr      x0, [x19, #0x70]
0004a464: bl       #0x3dee0 <_ZN13GUIBuildPanel20GetSeledtedItemPriceEv>
0004a468: ldr      w1, [x21, #0x64]
0004a46c: cmp      w0, w1
0004a470: b.gt     #0x4a2d4
0004a474: sub      w1, w1, w0
0004a478: str      w1, [x21, #0x64]
0004a47c: b        #0x4a2d4
0004a480: adrp     x0, #0x149000
0004a484: ldr      x0, [x0, #0x770]
0004a488: ldr      x0, [x0, #0x80]
0004a48c: cbz      x0, #0x4a2d4
0004a490: ldr      w1, [x0, #0x14]
0004a494: ldr      w0, [x0, #0x10]
0004a498: lsl      w3, w1, #4
0004a49c: lsl      w2, w0, #4
0004a4a0: add      w1, w3, w1, lsl #2
0004a4a4: add      w0, w2, w0, lsl #2
0004a4a8: scvtf    s1, w1
0004a4ac: scvtf    s0, w0
0004a4b0: fmov     s2, #10.00000000
0004a4b4: fadd     s1, s1, s2
0004a4b8: fadd     s0, s0, s2
0004a4bc: str      s1, [x19, #0x40]
0004a4c0: str      s0, [x19, #0x3c]
0004a4c4: b        #0x4a2d4
0004a4c8: mov      x0, x21
0004a4cc: bl       #0x3c240 <_ZN6CScene17ConfirmSellObjectEv>
0004a4d0: b        #0x4a2d4
0004a4d4: bl       #0x3fc30 <__stack_chk_fail>
