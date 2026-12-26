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
