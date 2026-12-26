=== _ZN10CGameState9TouchMoveEffi @ 0x475e0 size=0x6dc
000475e0: stp      x29, x30, [sp, #-0x80]!
000475e4: mov      x29, sp
000475e8: stp      x19, x20, [sp, #0x10]
000475ec: stp      d8, d9, [sp, #0x48]
000475f0: adrp     x20, #0x149000
000475f4: mov      x19, x0
000475f8: ldrb     w0, [x0, #0x21]
000475fc: stp      x21, x22, [sp, #0x20]
00047600: ldr      x2, [x20, #0xc68]
00047604: stp      x23, x24, [sp, #0x30]
00047608: str      x25, [sp, #0x40]
0004760c: ldr      x2, [x2]
00047610: str      x2, [x29, #0x78]
00047614: str      d10, [sp, #0x58]
00047618: fmov     s8, s0
0004761c: fmov     s9, s1
00047620: cbz      w0, #0x47638
00047624: ldrb     w0, [x19, #0x22]
00047628: cbnz     w0, #0x4766c
0004762c: ldr      w0, [x19, #0x34]
00047630: cmp      w1, w0
00047634: b.eq     #0x4778c
00047638: ldr      x20, [x20, #0xc68]
0004763c: ldr      x1, [x29, #0x78]
00047640: ldr      x0, [x20]
00047644: cmp      x1, x0
00047648: b.ne     #0x47c8c
0004764c: ldp      x19, x20, [sp, #0x10]
00047650: ldp      d8, d9, [sp, #0x48]
00047654: ldp      x21, x22, [sp, #0x20]
00047658: ldp      x23, x24, [sp, #0x30]
0004765c: ldr      x25, [sp, #0x40]
00047660: ldr      d10, [sp, #0x58]
00047664: ldp      x29, x30, [sp], #0x80
00047668: ret      
0004766c: ldr      w2, [x19, #0x2c]
00047670: ldr      w4, [x19, #0x30]
00047674: ldr      w0, [x19, #0x24]
00047678: ldr      w3, [x19, #0x28]
0004767c: sub      w2, w2, w4
00047680: sub      w0, w0, w3
00047684: mul      w2, w2, w2
00047688: madd     w0, w0, w0, w2
0004768c: scvtf    s0, w0
00047690: fsqrt    s10, s0
00047694: fcmp     s10, s10
00047698: b.ne     #0x47c90
0004769c: ldr      w0, [x19, #0x34]
000476a0: cmp      w1, w0
000476a4: b.eq     #0x47968
000476a8: ldr      w0, [x19, #0x38]
000476ac: cmp      w1, w0
000476b0: b.ne     #0x47638
000476b4: ldr      w1, [x19, #0x2c]
000476b8: ldr      w0, [x19, #0x24]
000476bc: scvtf    s1, w1
000476c0: scvtf    s0, w0
000476c4: fsub     s1, s1, s9
000476c8: fsub     s0, s0, s8
000476cc: fmul     s1, s1, s1
000476d0: fmadd    s0, s0, s0, s1
000476d4: fsqrt    s1, s0
000476d8: fcmp     s1, s1
000476dc: b.ne     #0x47cb0
000476e0: ldr      s0, #0x47cbc
000476e4: fcmpe    s1, s0
000476e8: b.le     #0x47778
000476ec: fcmpe    s10, s0
000476f0: b.le     #0x47778
000476f4: fdiv     s10, s10, s1
000476f8: adrp     x21, #0x149000
000476fc: ldr      w3, [x19, #0x24]
00047700: add      x1, x29, #0x70
00047704: ldr      w0, [x19, #0x2c]
00047708: add      x2, x29, #0x74
0004770c: ldr      x21, [x21, #0x770]
00047710: scvtf    s1, w3
00047714: scvtf    s0, w0
00047718: mov      x0, x21
0004771c: ldr      x3, [x21, #8]
00047720: ldr      s2, [x3, #0x10]
00047724: str      s1, [x29, #0x70]
00047728: str      s0, [x29, #0x74]
0004772c: fdiv     s2, s2, s10
00047730: str      q2, [x29, #0x60]
00047734: bl       #0x3bbb0 <_ZN6CScene13ScreenToSceneERfS0_>
00047738: ldr      x1, [x21, #8]
0004773c: ldr      s1, [x29, #0x70]
00047740: ldr      s4, [x29, #0x74]
00047744: mov      x0, x1
00047748: ldr      s3, [x1, #4]
0004774c: ldr      s0, [x1]
00047750: fsub     s3, s3, s4
00047754: fsub     s0, s0, s1
00047758: ldr      q2, [x29, #0x60]
0004775c: fmadd    s3, s10, s3, s4
00047760: fmadd    s10, s10, s0, s1
00047764: fmov     s1, s3
00047768: fmov     s0, s10
0004776c: str      s10, [x29, #0x70]
00047770: str      s3, [x29, #0x74]
00047774: bl       #0x3e510 <_ZN7CCamera14SetPosAndScaleEfff>
00047778: fcvtzs   w1, s8
0004777c: fcvtzs   w0, s9
00047780: str      w1, [x19, #0x28]
00047784: str      w0, [x19, #0x30]
00047788: b        #0x47638
0004778c: ldr      s0, [x19, #0x18]
00047790: fmov     s1, #10.00000000
00047794: fsub     s0, s0, s8
00047798: fcvtzs   w0, s0
0004779c: sxtw     x0, w0
000477a0: eor      x1, x0, x0, asr #63
000477a4: sub      x0, x1, x0, asr #63
000477a8: scvtf    s0, w0
000477ac: fcmpe    s0, s1
000477b0: b.gt     #0x478e0
000477b4: ldr      s0, [x19, #0x1c]
000477b8: fsub     s0, s0, s9
000477bc: fcvtzs   w0, s0
000477c0: sxtw     x0, w0
000477c4: eor      x1, x0, x0, asr #63
000477c8: sub      x0, x1, x0, asr #63
000477cc: scvtf    s0, w0
000477d0: fcmpe    s0, s1
000477d4: b.gt     #0x478e0
000477d8: adrp     x21, #0x149000
000477dc: ldr      x0, [x21, #0xea8]
000477e0: ldrb     w0, [x0, #0xc]
000477e4: cbz      w0, #0x478ec
000477e8: ldr      x0, [x19, #0x88]
000477ec: ldr      w0, [x0, #0x68]
000477f0: cbnz     w0, #0x478fc
000477f4: ldr      x0, [x19, #0x70]
000477f8: adrp     x24, #0x149000
000477fc: bl       #0x40210 <_ZN13GUIBuildPanel15HasItemSelectedEv>
00047800: uxtb     w0, w0
00047804: cbz      w0, #0x47a40
00047808: ldr      x22, [x24, #0x770]
0004780c: ldr      x0, [x22, #0x60]
00047810: cbz      x0, #0x47ba0
00047814: ldr      w1, [x19, #0x24]
00047818: mov      w21, #0x6667
0004781c: ldr      x5, [x22, #8]
00047820: mov      w4, w21
00047824: ldr      w2, [x19, #0x2c]
00047828: movk     w21, #0x6666, lsl #16
0004782c: scvtf    s0, w1
00047830: movk     w4, #0x6666, lsl #16
00047834: ldr      s4, [x5, #0x10]
00047838: mov      w3, #1
0004783c: ldr      s3, [x19, #0x3c]
00047840: scvtf    s1, w2
00047844: fsub     s0, s8, s0
00047848: ldr      s2, [x19, #0x40]
0004784c: fsub     s1, s9, s1
00047850: fdiv     s0, s0, s4
00047854: fadd     s0, s0, s3
00047858: str      s0, [x19, #0x3c]
0004785c: ldr      s3, [x5, #0x10]
00047860: fcvtzs   w1, s0
00047864: fdiv     s0, s1, s3
00047868: smull    x21, w1, w21
0004786c: lsr      x21, x21, #0x20
00047870: asr      w21, w21, #3
00047874: sub      w21, w21, w1, asr #31
00047878: mov      w1, w21
0004787c: fadd     s0, s0, s2
00047880: fcvtzs   w5, s0
00047884: str      s0, [x19, #0x40]
00047888: smull    x4, w5, w4
0004788c: lsr      x2, x4, #0x20
00047890: asr      w2, w2, #3
00047894: sub      w23, w2, w5, asr #31
00047898: mov      w2, w23
0004789c: bl       #0x3e870 <_ZN11CGameObject10SetGridPosEiib>
000478a0: ldr      x25, [x22, #0x60]
000478a4: ldr      w0, [x25, #0xc]
000478a8: cbz      w0, #0x47b38
000478ac: ldr      x1, [x25]
000478b0: mov      x0, x25
000478b4: ldr      x1, [x1, #0x60]
000478b8: blr      x1
000478bc: uxtb     w0, w0
000478c0: ldr      x24, [x24, #0x770]
000478c4: fcvtzs   w23, s8
000478c8: fcvtzs   w22, s9
000478cc: cbz      w0, #0x47b18
000478d0: ldr      x0, [x24, #0x60]
000478d4: mov      w1, #-0xff0100
000478d8: str      w1, [x0, #0x24]
000478dc: b        #0x47928
000478e0: mov      w0, #1
000478e4: strb     w0, [x19, #0x20]
000478e8: b        #0x477d8
000478ec: ldr      x0, [x19, #0xc8]
000478f0: cbz      x0, #0x478fc
000478f4: ldr      w0, [x0, #0x70]
000478f8: tbz      w0, #0x1f, #0x47934
000478fc: ldr      w0, [x19, #0x24]
00047900: ldr      w1, [x19, #0x2c]
00047904: scvtf    s0, w0
00047908: adrp     x0, #0x149000
0004790c: scvtf    s1, w1
00047910: ldr      x0, [x0, #0x770]
00047914: fsub     s0, s0, s8
00047918: fsub     s1, s1, s9
0004791c: bl       #0x3f920 <_ZN6CScene4MoveEff>
00047920: fcvtzs   w23, s8
00047924: fcvtzs   w22, s9
00047928: str      w23, [x19, #0x24]
0004792c: str      w22, [x19, #0x2c]
00047930: b        #0x47638
00047934: ldr      w1, [x19, #0x24]
00047938: ldr      w0, [x19, #0x2c]
0004793c: scvtf    s0, w1
00047940: adrp     x1, #0x149000
00047944: scvtf    s1, w0
00047948: ldr      x1, [x1, #0x770]
0004794c: fsub     s0, s8, s0
00047950: fsub     s1, s9, s1
00047954: ldr      x0, [x1, #0x18]
00047958: bl       #0x3c8d0 <_ZN11CMagicSpell4MoveEff>
0004795c: fcvtzs   w23, s8
00047960: fcvtzs   w22, s9
00047964: b        #0x47928
00047968: ldr      w1, [x19, #0x30]
0004796c: ldr      w0, [x19, #0x28]
00047970: scvtf    s1, w1
00047974: scvtf    s0, w0
00047978: fsub     s1, s9, s1
0004797c: fsub     s0, s8, s0
00047980: fmul     s1, s1, s1
00047984: fmadd    s0, s0, s0, s1
00047988: fsqrt    s1, s0
0004798c: fcmp     s1, s1
00047990: b.ne     #0x47ca4
00047994: ldr      s0, #0x47cbc
00047998: fcmpe    s1, s0
0004799c: b.le     #0x47a2c
000479a0: fcmpe    s10, s0
000479a4: b.le     #0x47a2c
000479a8: fdiv     s10, s10, s1
000479ac: adrp     x21, #0x149000
000479b0: ldr      w3, [x19, #0x28]
000479b4: add      x1, x29, #0x70
000479b8: ldr      w0, [x19, #0x30]
000479bc: add      x2, x29, #0x74
000479c0: ldr      x21, [x21, #0x770]
000479c4: scvtf    s1, w3
000479c8: scvtf    s0, w0
000479cc: mov      x0, x21
000479d0: ldr      x3, [x21, #8]
000479d4: ldr      s2, [x3, #0x10]
000479d8: str      s1, [x29, #0x70]
000479dc: str      s0, [x29, #0x74]
000479e0: fdiv     s2, s2, s10
000479e4: str      q2, [x29, #0x60]
000479e8: bl       #0x3bbb0 <_ZN6CScene13ScreenToSceneERfS0_>
000479ec: ldr      x1, [x21, #8]
000479f0: ldr      s1, [x29, #0x70]
000479f4: ldr      s4, [x29, #0x74]
000479f8: mov      x0, x1
000479fc: ldr      s3, [x1, #4]
00047a00: ldr      s0, [x1]
00047a04: fsub     s3, s3, s4
00047a08: fsub     s0, s0, s1
00047a0c: ldr      q2, [x29, #0x60]
00047a10: fmadd    s3, s10, s3, s4
00047a14: fmadd    s10, s10, s0, s1
00047a18: fmov     s1, s3
00047a1c: fmov     s0, s10
00047a20: str      s10, [x29, #0x70]
00047a24: str      s3, [x29, #0x74]
00047a28: bl       #0x3e510 <_ZN7CCamera14SetPosAndScaleEfff>
00047a2c: fcvtzs   w1, s8
00047a30: fcvtzs   w0, s9
00047a34: str      w1, [x19, #0x24]
00047a38: str      w0, [x19, #0x2c]
00047a3c: b        #0x47638
00047a40: ldr      x21, [x24, #0x770]
00047a44: ldr      w1, [x19, #0x24]
00047a48: ldr      x0, [x21, #0x80]
00047a4c: cbz      x0, #0x47bcc
00047a50: scvtf    s0, w1
00047a54: ldr      x5, [x21, #8]
00047a58: ldr      w2, [x19, #0x2c]
00047a5c: mov      w23, #0x6667
00047a60: ldr      s3, [x19, #0x3c]
00047a64: mov      w4, w23
00047a68: ldr      s4, [x5, #0x10]
00047a6c: movk     w23, #0x6666, lsl #16
00047a70: fsub     s0, s8, s0
00047a74: movk     w4, #0x6666, lsl #16
00047a78: scvtf    s1, w2
00047a7c: mov      w3, #1
00047a80: ldr      s2, [x19, #0x40]
00047a84: fdiv     s0, s0, s4
00047a88: fsub     s1, s9, s1
00047a8c: fadd     s0, s0, s3
00047a90: str      s0, [x19, #0x3c]
00047a94: ldr      s3, [x5, #0x10]
00047a98: fcvtzs   w22, s0
00047a9c: fdiv     s0, s1, s3
00047aa0: smull    x23, w22, w23
00047aa4: lsr      x23, x23, #0x20
00047aa8: asr      w23, w23, #3
00047aac: sub      w23, w23, w22, asr #31
00047ab0: mov      w1, w23
00047ab4: fadd     s0, s0, s2
00047ab8: fcvtzs   w5, s0
00047abc: str      s0, [x19, #0x40]
00047ac0: smull    x4, w5, w4
00047ac4: lsr      x2, x4, #0x20
00047ac8: asr      w2, w2, #3
00047acc: sub      w22, w2, w5, asr #31
00047ad0: mov      w2, w22
00047ad4: bl       #0x3e870 <_ZN11CGameObject10SetGridPosEiib>
00047ad8: ldr      x25, [x21, #0x80]
00047adc: ldr      w0, [x25, #0xc]
00047ae0: cbz      w0, #0x47b6c
00047ae4: ldr      x1, [x25]
00047ae8: mov      x0, x25
00047aec: ldr      x1, [x1, #0x60]
00047af0: blr      x1
00047af4: uxtb     w0, w0
00047af8: ldr      x24, [x24, #0x770]
00047afc: fcvtzs   w23, s8
00047b00: fcvtzs   w22, s9
00047b04: cbz      w0, #0x47b28
00047b08: ldr      x0, [x24, #0x80]
00047b0c: mov      w1, #-0xff0100
00047b10: str      w1, [x0, #0x24]
00047b14: b        #0x47928
00047b18: ldr      x0, [x24, #0x60]
00047b1c: mov      w1, #-0xffff01
00047b20: str      w1, [x0, #0x24]
00047b24: b        #0x47928
00047b28: ldr      x0, [x24, #0x80]
00047b2c: mov      w1, #-0xffff01
00047b30: str      w1, [x0, #0x24]
00047b34: b        #0x47928
00047b38: mov      x0, x22
00047b3c: mov      w1, w21
00047b40: mov      w2, w23
00047b44: bl       #0x3edf0 <_ZN6CScene10GetMapGridEii>
00047b48: cbz      x0, #0x47b54
00047b4c: ldrb     w0, [x0, #0x20]
00047b50: cbnz     w0, #0x47c64
00047b54: mov      x0, x25
00047b58: mov      w1, #0
00047b5c: bl       #0x3c840 <_ZN5CUnit9SetOnWallEb>
00047b60: ldr      x0, [x24, #0x770]
00047b64: ldr      x25, [x0, #0x60]
00047b68: b        #0x478ac
00047b6c: mov      x0, x21
00047b70: mov      w1, w23
00047b74: mov      w2, w22
00047b78: bl       #0x3edf0 <_ZN6CScene10GetMapGridEii>
00047b7c: cbz      x0, #0x47b88
00047b80: ldrb     w0, [x0, #0x20]
00047b84: cbnz     w0, #0x47c78
00047b88: mov      x0, x25
00047b8c: mov      w1, #0
00047b90: bl       #0x3c840 <_ZN5CUnit9SetOnWallEb>
00047b94: ldr      x0, [x24, #0x770]
00047b98: ldr      x25, [x0, #0x80]
00047b9c: b        #0x47ae4
00047ba0: ldr      x0, [x19, #0x70]
00047ba4: bl       #0x3d480 <_ZN13GUIBuildPanel19GetSelectedItemTypeEv>
00047ba8: cmp      w0, #7
00047bac: mov      w3, w0
00047bb0: b.eq     #0x47be0
00047bb4: sub      w0, w0, #9
00047bb8: cmp      w0, #3
00047bbc: b.ls     #0x47be0
00047bc0: fcvtzs   w23, s8
00047bc4: fcvtzs   w22, s9
00047bc8: b        #0x47928
00047bcc: mov      x0, x21
00047bd0: ldr      w21, [x19, #0x2c]
00047bd4: scvtf    s0, w1
00047bd8: scvtf    s1, w21
00047bdc: b        #0x47914
00047be0: fcvtzs   w23, s8
00047be4: ldr      x24, [x24, #0x770]
00047be8: fcvtzs   w22, s9
00047bec: add      x1, x29, #0x70
00047bf0: add      x2, x29, #0x74
00047bf4: mov      x0, x24
00047bf8: str      x3, [x29, #0x60]
00047bfc: str      w23, [x29, #0x70]
00047c00: str      w22, [x29, #0x74]
00047c04: bl       #0x3f880 <_ZN6CScene12ScreenToGridERiS0_>
00047c08: ldr      x0, [x19, #0x70]
00047c0c: bl       #0x3dee0 <_ZN13GUIBuildPanel20GetSeledtedItemPriceEv>
00047c10: ldr      x21, [x21, #0xea8]
00047c14: ldr      x3, [x29, #0x60]
00047c18: ldr      w1, [x21, #0x64]
00047c1c: cmp      w0, w1
00047c20: b.gt     #0x47928
00047c24: ldr      w1, [x29, #0x70]
00047c28: adrp     x4, #0x106000
00047c2c: ldr      w2, [x29, #0x74]
00047c30: mov      x0, x24
00047c34: add      x4, x4, #0xb40
00047c38: bl       #0x3b750 <_ZN6CScene13AddEditElmentEii16MAP_ELEMENT_TYPEPKc>
00047c3c: uxtb     w0, w0
00047c40: cbz      w0, #0x47928
00047c44: ldr      x0, [x19, #0x70]
00047c48: bl       #0x3dee0 <_ZN13GUIBuildPanel20GetSeledtedItemPriceEv>
00047c4c: ldr      w1, [x21, #0x64]
00047c50: cmp      w0, w1
00047c54: b.gt     #0x47928
00047c58: sub      w1, w1, w0
00047c5c: str      w1, [x21, #0x64]
00047c60: b        #0x47928
00047c64: mov      x0, x25
00047c68: mov      w1, #1
00047c6c: bl       #0x3c840 <_ZN5CUnit9SetOnWallEb>
00047c70: ldr      x25, [x22, #0x60]
00047c74: b        #0x478ac
00047c78: mov      x0, x25
00047c7c: mov      w1, #1
00047c80: bl       #0x3c840 <_ZN5CUnit9SetOnWallEb>
00047c84: ldr      x25, [x21, #0x80]
00047c88: b        #0x47ae4
00047c8c: bl       #0x3fc30 <__stack_chk_fail>
00047c90: str      x1, [x29, #0x60]
00047c94: bl       #0x3eda0 <sqrtf>
00047c98: ldr      x1, [x29, #0x60]
00047c9c: fmov     s10, s0
00047ca0: b        #0x4769c
00047ca4: bl       #0x3eda0 <sqrtf>
00047ca8: fmov     s1, s0
00047cac: b        #0x47994
00047cb0: bl       #0x3eda0 <sqrtf>
00047cb4: fmov     s1, s0
00047cb8: b        #0x476e0
