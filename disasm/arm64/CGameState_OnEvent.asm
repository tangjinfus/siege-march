=== _ZN10CGameState7OnEventERK5Event @ 0x48f3c size=0xb3c
00048f3c: stp      x29, x30, [sp, #-0xc0]!
00048f40: mov      x29, sp
00048f44: stp      x19, x20, [sp, #0x10]
00048f48: adrp     x19, #0x149000
00048f4c: mov      x20, x0
00048f50: ldr      w0, [x1]
00048f54: stp      x21, x22, [sp, #0x20]
00048f58: ldr      x2, [x19, #0xc68]
00048f5c: stp      x23, x24, [sp, #0x30]
00048f60: stp      x25, x26, [sp, #0x40]
00048f64: ldr      x2, [x2]
00048f68: str      x27, [sp, #0x50]
00048f6c: str      x2, [x29, #0xb8]
00048f70: str      d8, [sp, #0x58]
00048f74: cbnz     w0, #0x490a8
00048f78: ldr      w0, [x1, #8]
00048f7c: cbnz     w0, #0x490e0
00048f80: ldr      x1, [x1, #0x10]
00048f84: ldr      x0, [x20, #0x50]
00048f88: cmp      x1, x0
00048f8c: b.eq     #0x49340
00048f90: ldr      x0, [x20, #0xb8]
00048f94: cbz      x0, #0x48fd4
00048f98: ldr      x2, [x0, #0x50]
00048f9c: cmp      x1, x2
00048fa0: b.eq     #0x491a0
00048fa4: ldr      x2, [x0, #0x58]
00048fa8: cmp      x1, x2
00048fac: b.eq     #0x49138
00048fb0: ldr      x2, [x0, #0x60]
00048fb4: cmp      x1, x2
00048fb8: b.eq     #0x492cc
00048fbc: ldr      x2, [x0, #0x68]
00048fc0: cmp      x1, x2
00048fc4: b.eq     #0x493b0
00048fc8: ldr      x2, [x0, #0x70]
00048fcc: cmp      x1, x2
00048fd0: b.eq     #0x492dc
00048fd4: ldr      x2, [x20, #0xe0]
00048fd8: cbz      x2, #0x48fe8
00048fdc: ldr      x2, [x2, #0x50]
00048fe0: cmp      x1, x2
00048fe4: b.eq     #0x4928c
00048fe8: ldr      x2, [x20, #0xc0]
00048fec: cbz      x2, #0x49008
00048ff0: ldr      x3, [x2, #0x50]
00048ff4: cmp      x1, x3
00048ff8: b.eq     #0x493cc
00048ffc: ldr      x2, [x2, #0x58]
00049000: cmp      x1, x2
00049004: b.eq     #0x493cc
00049008: ldr      x0, [x20, #0xa0]
0004900c: cmp      x1, x0
00049010: b.eq     #0x49780
00049014: ldr      x0, [x20, #0x78]
00049018: cbz      x0, #0x49034
0004901c: ldr      x2, [x0, #0x50]
00049020: cmp      x1, x2
00049024: b.eq     #0x493dc
00049028: ldr      x0, [x0, #0x58]
0004902c: cmp      x1, x0
00049030: b.eq     #0x4929c
00049034: ldr      x0, [x20, #0x80]
00049038: cbz      x0, #0x49054
0004903c: ldr      x2, [x0, #0x50]
00049040: cmp      x1, x2
00049044: b.eq     #0x49898
00049048: ldr      x0, [x0, #0x58]
0004904c: cmp      x1, x0
00049050: b.eq     #0x498b0
00049054: ldr      x0, [x20, #0x88]
00049058: cbz      x0, #0x49080
0004905c: ldr      x2, [x0, #0x50]
00049060: cmp      x1, x2
00049064: b.eq     #0x498f0
00049068: ldr      x2, [x0, #0x58]
0004906c: cmp      x1, x2
00049070: b.eq     #0x49924
00049074: ldr      x0, [x0, #0x60]
00049078: cmp      x1, x0
0004907c: b.eq     #0x49950
00049080: ldr      x0, [x20, #0xb0]
00049084: cbz      x0, #0x490a8
00049088: ldr      x2, [x0, #0x60]
0004908c: cmp      x1, x2
00049090: b.ne     #0x490a8
00049094: bl       #0x3ba20 <_ZN10GUIElement4HideEv>
00049098: ldr      x0, [x20, #0x48]
0004909c: cbz      x0, #0x490a8
000490a0: strb     wzr, [x0, #0x440]
000490a4: str      xzr, [x20, #0x48]
000490a8: ldr      x19, [x19, #0xc68]
000490ac: mov      w0, #0
000490b0: ldr      x2, [x29, #0xb8]
000490b4: ldr      x1, [x19]
000490b8: cmp      x2, x1
000490bc: b.ne     #0x4998c
000490c0: ldp      x19, x20, [sp, #0x10]
000490c4: ldp      x21, x22, [sp, #0x20]
000490c8: ldp      x23, x24, [sp, #0x30]
000490cc: ldp      x25, x26, [sp, #0x40]
000490d0: ldr      x27, [sp, #0x50]
000490d4: ldr      d8, [sp, #0x58]
000490d8: ldp      x29, x30, [sp], #0xc0
000490dc: ret      
000490e0: cmp      w0, #4
000490e4: b.eq     #0x491b8
000490e8: cmp      w0, #3
000490ec: b.eq     #0x49120
000490f0: cmp      w0, #5
000490f4: b.ne     #0x490a8
000490f8: ldr      w0, [x1, #0x18]
000490fc: cmp      w0, #4
00049100: b.eq     #0x49684
00049104: cmp      w0, #5
00049108: b.eq     #0x492c0
0004910c: cmp      w0, #6
00049110: b.ne     #0x490a8
00049114: ldr      x0, [x20, #0xa8]
00049118: bl       #0x3c340 <_ZN7GUIGold5ShockEv>
0004911c: b        #0x490a8
00049120: ldr      w0, [x1, #0x18]
00049124: cmp      w0, #3
00049128: b.ne     #0x490a8
0004912c: ldr      x0, [x20, #0x68]
00049130: bl       #0x3c870 <_ZN6GUIEnd4PlayEv>
00049134: b        #0x490a8
00049138: bl       #0x3ba20 <_ZN10GUIElement4HideEv>
0004913c: mov      x0, #0xa8
00049140: bl       #0x3f570 <_Znwm>
00049144: mov      x21, x0
00049148: bl       #0x3e090 <_ZN10GUIOptionsC1Ev>
0004914c: str      x21, [x20, #0xc0]
00049150: bl       #0x3c080 <_ZN10ecGraphics8InstanceEv>
00049154: ldr      w0, [x0, #0x10]
00049158: scvtf    s8, w0
0004915c: bl       #0x3c080 <_ZN10ecGraphics8InstanceEv>
00049160: ldr      w3, [x0, #0x14]
00049164: fmov     s1, wzr
00049168: add      x1, x29, #0x88
0004916c: mov      x0, x21
00049170: mov      w2, #0
00049174: scvtf    s0, w3
00049178: str      s8, [x29, #0x90]
0004917c: str      s1, [x29, #0x88]
00049180: str      s1, [x29, #0x8c]
00049184: str      s0, [x29, #0x94]
00049188: bl       #0x3b4f0 <_ZN10GUIOptions4InitERK7GUIRectb>
0004918c: bl       #0x3df10 <_ZN10GUIManager8InstanceEv>
00049190: ldr      x1, [x20, #0xc0]
00049194: mov      w2, #0
00049198: bl       #0x3bb10 <_ZN10GUIElement8AddChildEPS_b>
0004919c: b        #0x490a8
000491a0: adrp     x0, #0x149000
000491a4: mov      w1, #1
000491a8: ldr      x0, [x0, #0xea8]
000491ac: strb     w1, [x20, #0xe9]
000491b0: strb     wzr, [x0]
000491b4: b        #0x490a8
000491b8: ldr      w0, [x1, #0x18]
000491bc: cmp      w0, #0xd
000491c0: b.eq     #0x49410
000491c4: cmp      w0, #0xe
000491c8: b.eq     #0x49538
000491cc: cmp      w0, #0x11
000491d0: b.eq     #0x49208
000491d4: cmp      w0, #0xf
000491d8: b.eq     #0x49690
000491dc: cmp      w0, #5
000491e0: b.eq     #0x496a0
000491e4: cmp      w0, #0x10
000491e8: b.ne     #0x490a8
000491ec: adrp     x0, #0x149000
000491f0: ldr      x0, [x0, #0xea8]
000491f4: bl       #0x3e110 <_ZN12CGameManager8LoadGameEv>
000491f8: bl       #0x3d610 <_ZN13CStateManager8InstanceEv>
000491fc: mov      w1, #3
00049200: bl       #0x3fb60 <_ZN13CStateManager11SetCurStateE6EState>
00049204: b        #0x490a8
00049208: ldr      x0, [x20, #0x60]
0004920c: cbz      x0, #0x49220
00049210: bl       #0x3df10 <_ZN10GUIManager8InstanceEv>
00049214: ldr      x1, [x20, #0x60]
00049218: bl       #0x3b270 <_ZN10GUIElement9FreeChildEPS_>
0004921c: str      xzr, [x20, #0x60]
00049220: mov      x0, #0x138
00049224: bl       #0x3f570 <_Znwm>
00049228: mov      x21, x0
0004922c: bl       #0x3ec90 <_ZN6GUIEndC1Ev>
00049230: str      x21, [x20, #0x68]
00049234: bl       #0x3c080 <_ZN10ecGraphics8InstanceEv>
00049238: ldr      w0, [x0, #0x10]
0004923c: scvtf    s8, w0
00049240: bl       #0x3c080 <_ZN10ecGraphics8InstanceEv>
00049244: ldr      w2, [x0, #0x14]
00049248: fmov     s1, wzr
0004924c: add      x1, x29, #0x88
00049250: mov      x0, x21
00049254: scvtf    s0, w2
00049258: str      s8, [x29, #0x90]
0004925c: str      s1, [x29, #0x88]
00049260: str      s1, [x29, #0x8c]
00049264: str      s0, [x29, #0x94]
00049268: bl       #0x40470 <_ZN6GUIEnd4InitERK7GUIRect>
0004926c: bl       #0x3df10 <_ZN10GUIManager8InstanceEv>
00049270: ldr      x1, [x20, #0x68]
00049274: mov      w2, #0
00049278: bl       #0x3bb10 <_ZN10GUIElement8AddChildEPS_b>
0004927c: bl       #0x3df10 <_ZN10GUIManager8InstanceEv>
00049280: mov      w1, #3
00049284: bl       #0x3cfa0 <_ZN10GUIManager6FadeInEi>
00049288: b        #0x490a8
0004928c: bl       #0x3b730 <_ZN10GUIElement4ShowEv>
00049290: mov      w0, #1
00049294: strb     w0, [x20, #0xeb]
00049298: b        #0x490a8
0004929c: adrp     x0, #0x149000
000492a0: ldr      x0, [x0, #0xea8]
000492a4: ldrb     w0, [x0, #0xc]
000492a8: cbz      w0, #0x496cc
000492ac: adrp     x0, #0x149000
000492b0: ldr      x0, [x0, #0x770]
000492b4: ldr      x1, [x0, #0x80]
000492b8: cbz      x1, #0x49774
000492bc: bl       #0x3f370 <_ZN6CScene14CancelMoveUnitEv>
000492c0: ldr      x0, [x20, #0x78]
000492c4: bl       #0x3ba20 <_ZN10GUIElement4HideEv>
000492c8: b        #0x490a8
000492cc: bl       #0x3df10 <_ZN10GUIManager8InstanceEv>
000492d0: mov      w1, #0x10
000492d4: bl       #0x3c180 <_ZN10GUIManager7FadeOutEi>
000492d8: b        #0x490a8
000492dc: bl       #0x3ba20 <_ZN10GUIElement4HideEv>
000492e0: mov      x0, #0x1d0
000492e4: bl       #0x3f570 <_Znwm>
000492e8: mov      x21, x0
000492ec: bl       #0x3c360 <_ZN11GUIPurchaseC1Ev>
000492f0: str      x21, [x20, #0xe0]
000492f4: bl       #0x3c080 <_ZN10ecGraphics8InstanceEv>
000492f8: ldr      w0, [x0, #0x10]
000492fc: scvtf    s8, w0
00049300: bl       #0x3c080 <_ZN10ecGraphics8InstanceEv>
00049304: ldr      w2, [x0, #0x14]
00049308: fmov     s1, wzr
0004930c: add      x1, x29, #0x88
00049310: mov      x0, x21
00049314: scvtf    s0, w2
00049318: str      s8, [x29, #0x90]
0004931c: str      s1, [x29, #0x88]
00049320: str      s1, [x29, #0x8c]
00049324: str      s0, [x29, #0x94]
00049328: bl       #0x3ba30 <_ZN11GUIPurchase4InitERK7GUIRect>
0004932c: bl       #0x3df10 <_ZN10GUIManager8InstanceEv>
00049330: ldr      x1, [x20, #0xe0]
00049334: mov      w2, #0
00049338: bl       #0x3bb10 <_ZN10GUIElement8AddChildEPS_b>
0004933c: b        #0x490a8
00049340: adrp     x1, #0x149000
00049344: mov      w2, #1
00049348: mov      x0, #0x88
0004934c: ldr      x1, [x1, #0xea8]
00049350: strb     w2, [x1]
00049354: bl       #0x3f570 <_Znwm>
00049358: mov      x21, x0
0004935c: bl       #0x3b560 <_ZN11GUIPauseBoxC1Ev>
00049360: str      x21, [x20, #0xb8]
00049364: bl       #0x3c080 <_ZN10ecGraphics8InstanceEv>
00049368: ldr      w0, [x0, #0x10]
0004936c: scvtf    s8, w0
00049370: bl       #0x3c080 <_ZN10ecGraphics8InstanceEv>
00049374: ldr      w2, [x0, #0x14]
00049378: fmov     s1, wzr
0004937c: add      x1, x29, #0x88
00049380: mov      x0, x21
00049384: scvtf    s0, w2
00049388: str      s8, [x29, #0x90]
0004938c: str      s1, [x29, #0x88]
00049390: str      s1, [x29, #0x8c]
00049394: str      s0, [x29, #0x94]
00049398: bl       #0x3b3f0 <_ZN11GUIPauseBox4InitERK7GUIRect>
0004939c: bl       #0x3df10 <_ZN10GUIManager8InstanceEv>
000493a0: ldr      x1, [x20, #0xb8]
000493a4: mov      w2, #0
000493a8: bl       #0x3bb10 <_ZN10GUIElement8AddChildEPS_b>
000493ac: b        #0x490a8
000493b0: adrp     x0, #0x149000
000493b4: ldr      x0, [x0, #0xea8]
000493b8: bl       #0x3e110 <_ZN12CGameManager8LoadGameEv>
000493bc: bl       #0x3df10 <_ZN10GUIManager8InstanceEv>
000493c0: mov      w1, #5
000493c4: bl       #0x3c180 <_ZN10GUIManager7FadeOutEi>
000493c8: b        #0x490a8
000493cc: bl       #0x3b730 <_ZN10GUIElement4ShowEv>
000493d0: mov      w0, #1
000493d4: strb     w0, [x20, #0xea]
000493d8: b        #0x490a8
000493dc: adrp     x22, #0x149000
000493e0: ldr      x23, [x22, #0xea8]
000493e4: ldrb     w0, [x23, #0xc]
000493e8: cbz      w0, #0x49658
000493ec: adrp     x21, #0x149000
000493f0: ldr      x21, [x21, #0x770]
000493f4: ldr      x0, [x21, #0x80]
000493f8: cbz      x0, #0x49718
000493fc: mov      x0, x21
00049400: bl       #0x3ffd0 <_ZN6CScene15ConfirmMoveUnitEv>
00049404: uxtb     w0, w0
00049408: cbz      w0, #0x490a8
0004940c: b        #0x492c0
00049410: adrp     x22, #0x149000
00049414: bl       #0x3ea00 <_ZN14CObjectManager8InstanceEv>
00049418: bl       #0x404f0 <_ZN14CObjectManager9GetAssetsEv>
0004941c: mov      w25, w0
00049420: mov      x21, #0
00049424: adrp     x27, #0x149000
00049428: ldr      x0, [x22, #0xea8]
0004942c: add      x24, x29, #0x78
00049430: ldr      w1, [x0, #0x98]
00049434: ldr      w2, [x0, #0x64]
00049438: ldr      w26, [x0, #0x3c]
0004943c: add      w1, w25, w1
00049440: add      w2, w25, w2
00049444: add      w2, w26, w2
00049448: add      w1, w26, w1
0004944c: str      w2, [x0, #0x64]
00049450: str      w1, [x0, #0x98]
00049454: ldr      x23, [x22, #0xea8]
00049458: mov      w1, w21
0004945c: ldr      x0, [x27, #0xaf0]
00049460: ldr      w2, [x23, #0x5c]
00049464: add      w2, w2, #1
00049468: bl       #0x3ee80 <_ZN15CUpgradeManager23GetUnlockUpgradeAtLevelE12UPGRADE_TYPEi>
0004946c: str      w0, [x24, x21, lsl #2]
00049470: add      x21, x21, #1
00049474: cmp      x21, #3
00049478: b.ne     #0x49454
0004947c: mov      x0, x23
00049480: bl       #0x3f680 <_ZN12CGameManager9NextLevelEv>
00049484: mov      w1, #0
00049488: mov      x0, x23
0004948c: bl       #0x3dd60 <_ZN12CGameManager8SaveGameEb>
00049490: ldr      x0, [x20, #0x58]
00049494: bl       #0x3c530 <_ZN10GUIVictory11HideVictoryEv>
00049498: mov      x0, #0x118
0004949c: bl       #0x3f570 <_Znwm>
000494a0: mov      x22, x0
000494a4: bl       #0x3f8f0 <_ZN9GUIResultC1Ev>
000494a8: str      x22, [x20, #0x60]
000494ac: mov      x21, #0
000494b0: bl       #0x3c080 <_ZN10ecGraphics8InstanceEv>
000494b4: ldr      w0, [x0, #0x10]
000494b8: scvtf    s8, w0
000494bc: bl       #0x3c080 <_ZN10ecGraphics8InstanceEv>
000494c0: ldr      w2, [x0, #0x14]
000494c4: fmov     s1, wzr
000494c8: add      x1, x29, #0x88
000494cc: mov      x0, x22
000494d0: scvtf    s0, w2
000494d4: str      s8, [x29, #0x90]
000494d8: str      s1, [x29, #0x88]
000494dc: str      s1, [x29, #0x8c]
000494e0: str      s0, [x29, #0x94]
000494e4: bl       #0x3b780 <_ZN9GUIResult4InitERK7GUIRect>
000494e8: bl       #0x3df10 <_ZN10GUIManager8InstanceEv>
000494ec: ldr      x1, [x20, #0x60]
000494f0: mov      w2, #0
000494f4: bl       #0x3bb10 <_ZN10GUIElement8AddChildEPS_b>
000494f8: ldr      x0, [x20, #0x60]
000494fc: mov      w1, w26
00049500: mov      w2, w25
00049504: bl       #0x3f580 <_ZN9GUIResult7SetDataEii>
00049508: ldr      w2, [x24, x21, lsl #2]
0004950c: tbnz     w2, #0x1f, #0x4951c
00049510: ldr      x0, [x20, #0x60]
00049514: mov      w1, w21
00049518: bl       #0x3fff0 <_ZN9GUIResult9AddUnlockE12UPGRADE_TYPEi>
0004951c: add      x21, x21, #1
00049520: cmp      x21, #3
00049524: b.ne     #0x49508
00049528: bl       #0x3df10 <_ZN10GUIManager8InstanceEv>
0004952c: mov      w1, #-1
00049530: bl       #0x3cfa0 <_ZN10GUIManager6FadeInEi>
00049534: b        #0x490a8
00049538: ldr      x0, [x20, #0x58]
0004953c: adrp     x22, #0x149000
00049540: adrp     x21, #0x149000
00049544: bl       #0x3c530 <_ZN10GUIVictory11HideVictoryEv>
00049548: bl       #0x3ea00 <_ZN14CObjectManager8InstanceEv>
0004954c: bl       #0x3c7c0 <_ZN14CObjectManager15ClearEnemyUnitsEv>
00049550: bl       #0x3ea00 <_ZN14CObjectManager8InstanceEv>
00049554: bl       #0x3bc50 <_ZN14CObjectManager18RessetUnitsAIStateEv>
00049558: bl       #0x3ea00 <_ZN14CObjectManager8InstanceEv>
0004955c: bl       #0x3de00 <_ZN14CObjectManager19RecoveryPlayerUnitsEv>
00049560: bl       #0x3ea00 <_ZN14CObjectManager8InstanceEv>
00049564: bl       #0x403c0 <_ZN14CObjectManager17ClearBurningPitchEv>
00049568: ldr      x22, [x22, #0xea8]
0004956c: mov      x0, x22
00049570: bl       #0x3d0b0 <_ZN12CGameManager8NextWaveEv>
00049574: mov      w2, #1
00049578: mov      x0, x22
0004957c: mov      w1, w2
00049580: strb     w2, [x22, #0xc]
00049584: bl       #0x3dd60 <_ZN12CGameManager8SaveGameEb>
00049588: ldr      x0, [x21, #0x888]
0004958c: ldarb    w1, [x0]
00049590: tbz      w1, #0, #0x496f4
00049594: adrp     x22, #0x149000
00049598: ldr      x0, [x21, #0x888]
0004959c: ldr      x1, [x22, #0x7a8]
000495a0: strb     wzr, [x1, #0x3f2]
000495a4: ldarb    w1, [x0]
000495a8: tbz      w1, #0, #0x496e4
000495ac: ldr      x1, [x22, #0x7a8]
000495b0: ldr      x0, [x21, #0x888]
000495b4: strb     wzr, [x1, #0x3f0]
000495b8: ldarb    w1, [x0]
000495bc: tbz      w1, #0, #0x496d4
000495c0: ldr      x0, [x22, #0x7a8]
000495c4: bl       #0x3b250 <_ZN9CActionAI17FindMapKeyElementEv>
000495c8: ldr      x0, [x20, #0xa8]
000495cc: add      x1, x29, #0x74
000495d0: add      x2, x29, #0x88
000495d4: bl       #0x3fa40 <_ZN10GUIElement6GetPosERfS0_>
000495d8: bl       #0x3c080 <_ZN10ecGraphics8InstanceEv>
000495dc: ldr      w0, [x0, #0x1c]
000495e0: ldr      s1, [x29, #0x88]
000495e4: cmp      w0, #3
000495e8: ldr      x0, [x20, #0xa8]
000495ec: b.eq     #0x49704
000495f0: ldr      s0, #0x49a7c
000495f4: ldr      s2, [x29, #0x74]
000495f8: fsub     s0, s2, s0
000495fc: bl       #0x3de10 <_ZN10GUIElement6SetPosEff>
00049600: ldr      x0, [x20, #0xc8]
00049604: bl       #0x3fa90 <_ZN13GUIMagicPanel11ResetSelectEv>
00049608: ldr      x0, [x20, #0xc8]
0004960c: bl       #0x3ba20 <_ZN10GUIElement4HideEv>
00049610: ldr      x0, [x20, #0x78]
00049614: bl       #0x3ba20 <_ZN10GUIElement4HideEv>
00049618: mov      x0, x20
0004961c: bl       #0x3d970 <_ZN10CGameState12CreateEditUIEv>
00049620: bl       #0x3df10 <_ZN10GUIManager8InstanceEv>
00049624: mov      w1, #-1
00049628: bl       #0x3cfa0 <_ZN10GUIManager6FadeInEi>
0004962c: bl       #0x3dc30 <_ZN10CCSoundBox11GetInstanceEv>
00049630: bl       #0x3d360 <_ZN10CCSoundBox11UnloadMusicEv>
00049634: bl       #0x3dc30 <_ZN10CCSoundBox11GetInstanceEv>
00049638: adrp     x1, #0x104000
0004963c: mov      x2, #0
00049640: add      x1, x1, #0x130
00049644: bl       #0x3e880 <_ZN10CCSoundBox9LoadMusicEPKcS1_>
00049648: bl       #0x3dc30 <_ZN10CCSoundBox11GetInstanceEv>
0004964c: mov      w1, #1
00049650: bl       #0x3e350 <_ZN10CCSoundBox9PlayMusicEb>
00049654: b        #0x490a8
00049658: ldr      x0, [x20, #0xc8]
0004965c: ldr      w1, [x0, #0x70]
00049660: cmp      w1, #2
00049664: b.eq     #0x498c8
00049668: cmp      w1, #1
0004966c: b.eq     #0x49910
00049670: cbz      w1, #0x496b0
00049674: bl       #0x3fa90 <_ZN13GUIMagicPanel11ResetSelectEv>
00049678: ldr      x0, [x20, #0x78]
0004967c: bl       #0x3ba20 <_ZN10GUIElement4HideEv>
00049680: b        #0x490a8
00049684: ldr      x0, [x20, #0x78]
00049688: bl       #0x3b730 <_ZN10GUIElement4ShowEv>
0004968c: b        #0x490a8
00049690: bl       #0x3d610 <_ZN13CStateManager8InstanceEv>
00049694: mov      w1, #2
00049698: bl       #0x3fb60 <_ZN13CStateManager11SetCurStateE6EState>
0004969c: b        #0x490a8
000496a0: bl       #0x3d610 <_ZN13CStateManager8InstanceEv>
000496a4: mov      w1, #1
000496a8: bl       #0x3fb60 <_ZN13CStateManager11SetCurStateE6EState>
000496ac: b        #0x490a8
000496b0: adrp     x0, #0x149000
000496b4: ldr      x0, [x0, #0x770]
000496b8: bl       #0x3c040 <_ZN6CScene14StartMagicCureEv>
000496bc: adrp     x0, #0x149000
000496c0: mov      w1, #0
000496c4: ldr      x0, [x0, #0xb00]
000496c8: bl       #0x3e100 <_ZN13CMagicManager8UseMagicE10MAGIC_TYPE>
000496cc: ldr      x0, [x20, #0xc8]
000496d0: b        #0x49674
000496d4: bl       #0x40500 <__cxa_guard_acquire>
000496d8: cbz      w0, #0x495c0
000496dc: bl       #0x47cc0
000496e0: b        #0x495c0
000496e4: bl       #0x40500 <__cxa_guard_acquire>
000496e8: cbz      w0, #0x495ac
000496ec: bl       #0x47cc0
000496f0: b        #0x495ac
000496f4: bl       #0x40500 <__cxa_guard_acquire>
000496f8: cbz      w0, #0x49594
000496fc: bl       #0x47cc0
00049700: b        #0x49594
00049704: ldr      s2, [x29, #0x74]
00049708: ldr      s0, #0x49a78
0004970c: fsub     s0, s2, s0
00049710: bl       #0x3de10 <_ZN10GUIElement6SetPosEff>
00049714: b        #0x49600
00049718: ldr      x0, [x20, #0x70]
0004971c: bl       #0x3d480 <_ZN13GUIBuildPanel19GetSelectedItemTypeEv>
00049720: mov      w24, w0
00049724: cbz      w0, #0x49990
00049728: mov      x0, x21
0004972c: bl       #0x3fdb0 <_ZN6CScene20ConfirmAddEditElmentEv>
00049730: uxtb     w0, w0
00049734: cbz      w0, #0x499bc
00049738: cmp      w24, #6
0004973c: b.eq     #0x499f4
00049740: sub      w0, w24, #0xa
00049744: tst      w0, #0xfffffffd
00049748: b.eq     #0x49774
0004974c: cmp      w24, #7
00049750: b.eq     #0x49774
00049754: ldr      x0, [x20, #0x70]
00049758: bl       #0x3dee0 <_ZN13GUIBuildPanel20GetSeledtedItemPriceEv>
0004975c: ldr      x22, [x22, #0xea8]
00049760: ldr      w21, [x22, #0x64]
00049764: cmp      w0, w21
00049768: b.gt     #0x49774
0004976c: sub      w21, w21, w0
00049770: str      w21, [x22, #0x64]
00049774: ldr      x0, [x20, #0x70]
00049778: bl       #0x3d120 <_ZN13GUIBuildPanel15CancelBuildItemEv>
0004977c: b        #0x492c0
00049780: bl       #0x3c780 <rand>
00049784: asr      w3, w0, #0x1f
00049788: lsr      w3, w3, #0x1e
0004978c: add      x21, x29, #0x98
00049790: add      w2, w0, w3
00049794: adrp     x1, #0x104000
00049798: and      w2, w2, #3
0004979c: add      x1, x1, #0x140
000497a0: sub      w2, w2, w3
000497a4: mov      x0, x21
000497a8: add      w2, w2, #1
000497ac: adrp     x22, #0x149000
000497b0: bl       #0x3c5e0 <sprintf>
000497b4: bl       #0x3dc30 <_ZN10CCSoundBox11GetInstanceEv>
000497b8: bl       #0x3d360 <_ZN10CCSoundBox11UnloadMusicEv>
000497bc: bl       #0x3dc30 <_ZN10CCSoundBox11GetInstanceEv>
000497c0: mov      x2, #0
000497c4: mov      x1, x21
000497c8: adrp     x21, #0x149000
000497cc: bl       #0x3e880 <_ZN10CCSoundBox9LoadMusicEPKcS1_>
000497d0: bl       #0x3dc30 <_ZN10CCSoundBox11GetInstanceEv>
000497d4: mov      w1, #1
000497d8: bl       #0x3e350 <_ZN10CCSoundBox9PlayMusicEb>
000497dc: adrp     x0, #0x149000
000497e0: adrp     x1, #0x104000
000497e4: add      x1, x1, #0x158
000497e8: ldr      x0, [x0, #0x918]
000497ec: bl       #0x3b570 <_ZN9CSoundRes6PlaySEEPKc>
000497f0: ldr      x21, [x21, #0x770]
000497f4: mov      x0, x21
000497f8: bl       #0x3e980 <_ZN6CScene16CancelSellObjectEv>
000497fc: mov      x0, x21
00049800: bl       #0x3d1c0 <_ZN6CScene13DelEditElmentEv>
00049804: mov      x0, x21
00049808: bl       #0x3f370 <_ZN6CScene14CancelMoveUnitEv>
0004980c: ldr      x3, [x22, #0xea8]
00049810: mov      w4, #1
00049814: ldr      x0, [x20, #0xa8]
00049818: add      x1, x29, #0x74
0004981c: add      x2, x29, #0x88
00049820: strb     w4, [x20, #0xe8]
00049824: strb     wzr, [x3, #0xc]
00049828: bl       #0x3fa40 <_ZN10GUIElement6GetPosERfS0_>
0004982c: bl       #0x3c080 <_ZN10ecGraphics8InstanceEv>
00049830: ldr      w0, [x0, #0x1c]
00049834: ldr      s1, [x29, #0x88]
00049838: cmp      w0, #3
0004983c: ldr      x0, [x20, #0xa8]
00049840: b.eq     #0x49978
00049844: ldr      s0, #0x49a7c
00049848: ldr      s2, [x29, #0x74]
0004984c: fadd     s0, s2, s0
00049850: bl       #0x3de10 <_ZN10GUIElement6SetPosEff>
00049854: adrp     x21, #0x149000
00049858: ldr      x21, [x21, #0xb00]
0004985c: mov      x0, x21
00049860: bl       #0x3fd90 <_ZN13CMagicManager4InitEv>
00049864: ldr      x0, [x20, #0x78]
00049868: bl       #0x3ba20 <_ZN10GUIElement4HideEv>
0004986c: mov      x0, x21
00049870: bl       #0x3d800 <_ZN13CMagicManager14HasMagicEnableEv>
00049874: uxtb     w0, w0
00049878: cbnz     w0, #0x4995c
0004987c: ldr      x22, [x22, #0xea8]
00049880: mov      w1, #1
00049884: mov      x0, x22
00049888: str      wzr, [x22, #0x98]
0004988c: str      wzr, [x22, #0x94]
00049890: bl       #0x3dd60 <_ZN12CGameManager8SaveGameEb>
00049894: b        #0x490a8
00049898: adrp     x0, #0x149000
0004989c: ldr      x0, [x0, #0x770]
000498a0: bl       #0x3c240 <_ZN6CScene17ConfirmSellObjectEv>
000498a4: ldr      x0, [x20, #0x80]
000498a8: bl       #0x3ba20 <_ZN10GUIElement4HideEv>
000498ac: b        #0x490a8
000498b0: adrp     x0, #0x149000
000498b4: ldr      x0, [x0, #0x770]
000498b8: bl       #0x3e980 <_ZN6CScene16CancelSellObjectEv>
000498bc: ldr      x0, [x20, #0x80]
000498c0: bl       #0x3ba20 <_ZN10GUIElement4HideEv>
000498c4: b        #0x490a8
000498c8: adrp     x0, #0x149000
000498cc: str      x1, [x29, #0x68]
000498d0: ldr      x0, [x0, #0x770]
000498d4: bl       #0x3e820 <_ZN6CScene14StartMagicFireEv>
000498d8: adrp     x0, #0x149000
000498dc: ldr      x1, [x29, #0x68]
000498e0: ldr      x0, [x0, #0xb00]
000498e4: bl       #0x3e100 <_ZN13CMagicManager8UseMagicE10MAGIC_TYPE>
000498e8: ldr      x0, [x20, #0xc8]
000498ec: b        #0x49674
000498f0: adrp     x0, #0x149000
000498f4: ldr      x0, [x0, #0x770]
000498f8: bl       #0x3e980 <_ZN6CScene16CancelSellObjectEv>
000498fc: ldr      x0, [x20, #0x80]
00049900: bl       #0x3ba20 <_ZN10GUIElement4HideEv>
00049904: ldr      x0, [x20, #0x70]
00049908: bl       #0x3b730 <_ZN10GUIElement4ShowEv>
0004990c: b        #0x490a8
00049910: adrp     x0, #0x149000
00049914: str      x1, [x29, #0x68]
00049918: ldr      x0, [x0, #0x770]
0004991c: bl       #0x3fca0 <_ZN6CScene13StartMagicIceEv>
00049920: b        #0x498d8
00049924: adrp     x21, #0x149000
00049928: ldr      x21, [x21, #0x770]
0004992c: mov      x0, x21
00049930: bl       #0x3e980 <_ZN6CScene16CancelSellObjectEv>
00049934: ldr      x0, [x20, #0x80]
00049938: bl       #0x3ba20 <_ZN10GUIElement4HideEv>
0004993c: mov      x0, x21
00049940: bl       #0x3f370 <_ZN6CScene14CancelMoveUnitEv>
00049944: ldr      x0, [x20, #0x70]
00049948: bl       #0x3ba20 <_ZN10GUIElement4HideEv>
0004994c: b        #0x49774
00049950: adrp     x0, #0x149000
00049954: ldr      x0, [x0, #0x770]
00049958: b        #0x49940
0004995c: bl       #0x3ea00 <_ZN14CObjectManager8InstanceEv>
00049960: ldr      w0, [x0, #0xd8]
00049964: cmp      w0, wzr
00049968: b.le     #0x4987c
0004996c: ldr      x0, [x20, #0xc8]
00049970: bl       #0x3b730 <_ZN10GUIElement4ShowEv>
00049974: b        #0x4987c
00049978: ldr      s2, [x29, #0x74]
0004997c: ldr      s0, #0x49a78
00049980: fadd     s0, s2, s0
00049984: bl       #0x3de10 <_ZN10GUIElement6SetPosEff>
00049988: b        #0x49854
0004998c: bl       #0x3fc30 <__stack_chk_fail>
00049990: bl       #0x3ea00 <_ZN14CObjectManager8InstanceEv>
00049994: bl       #0x3cf00 <_ZN14CObjectManager13GetPopulationEv>
00049998: mov      w23, w0
0004999c: bl       #0x3ea00 <_ZN14CObjectManager8InstanceEv>
000499a0: ldr      w0, [x0, #0xe4]
000499a4: cmp      w23, w0
000499a8: b.gt     #0x499d4
000499ac: mov      x0, x21
000499b0: bl       #0x3fdb0 <_ZN6CScene20ConfirmAddEditElmentEv>
000499b4: uxtb     w0, w0
000499b8: cbnz     w0, #0x49754
000499bc: adrp     x0, #0x149000
000499c0: mov      w1, #0x19
000499c4: mov      w2, #0
000499c8: ldr      x0, [x0, #0x918]
000499cc: bl       #0x3e5f0 <_ZN9CSoundRes6PlaySEE10SND_EFFECTb>
000499d0: b        #0x490a8
000499d4: adrp     x0, #0x149000
000499d8: mov      w1, #0x19
000499dc: mov      w2, #0
000499e0: ldr      x0, [x0, #0x918]
000499e4: bl       #0x3e5f0 <_ZN9CSoundRes6PlaySEE10SND_EFFECTb>
000499e8: ldr      x0, [x20, #0x90]
000499ec: bl       #0x3b290 <_ZN13GUIPopulation5ShockEv>
000499f0: b        #0x490a8
000499f4: ldr      x0, [x20, #0x70]
000499f8: bl       #0x3dee0 <_ZN13GUIBuildPanel20GetSeledtedItemPriceEv>
000499fc: ldr      w1, [x23, #0x64]
00049a00: cmp      w0, w1
00049a04: b.gt     #0x49a10
00049a08: sub      w1, w1, w0
00049a0c: str      w1, [x23, #0x64]
00049a10: ldr      x0, [x20, #0x70]
00049a14: bl       #0x3dee0 <_ZN13GUIBuildPanel20GetSeledtedItemPriceEv>
00049a18: ldr      x22, [x22, #0xea8]
00049a1c: ldr      w1, [x22, #0x64]
00049a20: cmp      w0, w1
00049a24: ldr      x0, [x20, #0x70]
00049a28: b.le     #0x49a50
00049a2c: bl       #0x3d120 <_ZN13GUIBuildPanel15CancelBuildItemEv>
00049a30: ldr      x0, [x20, #0x78]
00049a34: bl       #0x3ba20 <_ZN10GUIElement4HideEv>
00049a38: b        #0x490a8
00049a3c: mov      x19, x0
00049a40: mov      x0, x21
00049a44: bl       #0x3b4e0 <_ZdlPv>
00049a48: mov      x0, x19
00049a4c: bl       #0x101be4
00049a50: bl       #0x3ba60 <_ZN13GUIBuildPanel8ReSelectEv>
00049a54: b        #0x490a8
00049a58: b        #0x49a3c
00049a5c: b        #0x49a3c
00049a60: mov      x19, x0
00049a64: mov      x0, x22
00049a68: bl       #0x3b4e0 <_ZdlPv>
00049a6c: mov      x0, x19
00049a70: bl       #0x101be4
00049a74: b        #0x49a3c
