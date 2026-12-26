=== _ZN10CGameState7OnEnterEv @ 0x488f0 size=0x5e0
000488f0: stp      x29, x30, [sp, #-0x60]!
000488f4: mov      x29, sp
000488f8: stp      x21, x22, [sp, #0x20]
000488fc: stp      d8, d9, [sp, #0x30]
00048900: adrp     x22, #0x149000
00048904: stp      x19, x20, [sp, #0x10]
00048908: add      x20, x0, #0x10
0004890c: mov      x19, x0
00048910: ldr      x0, [x22, #0xc68]
00048914: ldr      x0, [x0]
00048918: str      x0, [x29, #0x58]
0004891c: bl       #0x3df10 <_ZN10GUIManager8InstanceEv>
00048920: str      x20, [x0, #0x50]
00048924: bl       #0x3daf0 <_ZN16GUIMotionManager8InstanceEv>
00048928: str      x20, [x0, #0x390]
0004892c: bl       #0x3c080 <_ZN10ecGraphics8InstanceEv>
00048930: ldr      w0, [x0, #0x1c]
00048934: cmp      w0, #3
00048938: b.eq     #0x48df0
0004893c: bl       #0x3df10 <_ZN10GUIManager8InstanceEv>
00048940: add      x20, x29, #0x48
00048944: fmov     s0, #3.00000000
00048948: mov      x21, x0
0004894c: str      s0, [x29, #0x48]
00048950: str      s0, [x29, #0x4c]
00048954: fmov     s0, #23.00000000
00048958: str      s0, [x29, #0x50]
0004895c: fmov     s0, #27.00000000
00048960: str      s0, [x29, #0x54]
00048964: bl       #0x3df10 <_ZN10GUIManager8InstanceEv>
00048968: mov      x4, x0
0004896c: adrp     x1, #0x104000
00048970: adrp     x2, #0x104000
00048974: mov      x0, x21
00048978: add      x1, x1, #0x100
0004897c: add      x2, x2, #0x118
00048980: mov      x3, x20
00048984: mov      x5, #0
00048988: bl       #0x3f9a0 <_ZN10GUIManager9AddButtonEPKcS1_RK7GUIRectP10GUIElementP9ecUniFont>
0004898c: str      x0, [x19, #0x50]
00048990: mov      x0, #0xd8
00048994: bl       #0x3f570 <_Znwm>
00048998: mov      x21, x0
0004899c: bl       #0x3e5e0 <_ZN10GUIVictoryC1Ev>
000489a0: str      x21, [x19, #0x58]
000489a4: bl       #0x3c080 <_ZN10ecGraphics8InstanceEv>
000489a8: ldr      w0, [x0, #0x10]
000489ac: scvtf    s8, w0
000489b0: bl       #0x3c080 <_ZN10ecGraphics8InstanceEv>
000489b4: ldr      w2, [x0, #0x14]
000489b8: fmov     s1, wzr
000489bc: mov      x1, x20
000489c0: mov      x0, x21
000489c4: scvtf    s0, w2
000489c8: str      s8, [x29, #0x50]
000489cc: str      s1, [x29, #0x48]
000489d0: str      s1, [x29, #0x4c]
000489d4: str      s0, [x29, #0x54]
000489d8: bl       #0x3f5e0 <_ZN10GUIVictory4InitERK7GUIRect>
000489dc: bl       #0x3df10 <_ZN10GUIManager8InstanceEv>
000489e0: ldr      x1, [x19, #0x58]
000489e4: mov      w2, #1
000489e8: bl       #0x3bb10 <_ZN10GUIElement8AddChildEPS_b>
000489ec: bl       #0x3c080 <_ZN10ecGraphics8InstanceEv>
000489f0: ldr      w0, [x0, #0x1c]
000489f4: cmp      w0, #3
000489f8: b.eq     #0x48cf4
000489fc: bl       #0x3c080 <_ZN10ecGraphics8InstanceEv>
00048a00: ldr      w1, [x0, #0x10]
00048a04: ldr      s8, #0x48ef4
00048a08: mov      x0, #0x98
00048a0c: scvtf    s0, w1
00048a10: fsub     s8, s0, s8
00048a14: bl       #0x3f570 <_Znwm>
00048a18: mov      x21, x0
00048a1c: bl       #0x3c400 <_ZN7GUIGoldC1Ev>
00048a20: ldr      s0, #0x48ef8
00048a24: mov      x1, x20
00048a28: ldr      w2, #0x48ed8
00048a2c: mov      x0, x21
00048a30: fadd     s8, s8, s0
00048a34: str      x21, [x19, #0xa8]
00048a38: fmov     s0, #6.00000000
00048a3c: str      s0, [x29, #0x4c]
00048a40: fmov     s0, #30.00000000
00048a44: str      s8, [x29, #0x48]
00048a48: str      s0, [x29, #0x54]
00048a4c: str      w2, [x29, #0x50]
00048a50: bl       #0x3b1e0 <_ZN7GUIGold4InitERK7GUIRect>
00048a54: bl       #0x3df10 <_ZN10GUIManager8InstanceEv>
00048a58: ldr      x1, [x19, #0xa8]
00048a5c: mov      w2, #1
00048a60: bl       #0x3bb10 <_ZN10GUIElement8AddChildEPS_b>
00048a64: mov      x0, #0x68
00048a68: bl       #0x3f570 <_Znwm>
00048a6c: mov      x21, x0
00048a70: bl       #0x3f0c0 <_ZN10GUISelUnitC1Ev>
00048a74: str      x21, [x19, #0xb0]
00048a78: bl       #0x3c080 <_ZN10ecGraphics8InstanceEv>
00048a7c: ldr      w0, [x0, #0x10]
00048a80: ldr      s9, #0x48efc
00048a84: scvtf    s8, w0
00048a88: fsub     s8, s8, s9
00048a8c: bl       #0x3c080 <_ZN10ecGraphics8InstanceEv>
00048a90: ldr      w2, [x0, #0x14]
00048a94: ldr      s1, #0x48f00
00048a98: mov      x1, x20
00048a9c: mov      x0, x21
00048aa0: scvtf    s0, w2
00048aa4: str      s9, [x29, #0x50]
00048aa8: str      s8, [x29, #0x48]
00048aac: str      s1, [x29, #0x54]
00048ab0: fsub     s0, s0, s1
00048ab4: str      s0, [x29, #0x4c]
00048ab8: bl       #0x3e460 <_ZN10GUISelUnit4InitERK7GUIRect>
00048abc: bl       #0x3df10 <_ZN10GUIManager8InstanceEv>
00048ac0: ldr      x1, [x19, #0xb0]
00048ac4: mov      w2, #0
00048ac8: bl       #0x3bb10 <_ZN10GUIElement8AddChildEPS_b>
00048acc: ldr      x0, [x19, #0xb0]
00048ad0: bl       #0x3ba20 <_ZN10GUIElement4HideEv>
00048ad4: mov      x0, #0x60
00048ad8: bl       #0x3f570 <_Znwm>
00048adc: mov      x21, x0
00048ae0: bl       #0x3f9e0 <_ZN15GUIBuildConfirmC1Ev>
00048ae4: ldr      w2, #0x48f04
00048ae8: mov      x1, x20
00048aec: mov      x0, x21
00048af0: str      x21, [x19, #0x78]
00048af4: str      w2, [x29, #0x48]
00048af8: ldr      w2, #0x48f08
00048afc: str      w2, [x29, #0x4c]
00048b00: ldr      w2, #0x48f0c
00048b04: str      w2, [x29, #0x50]
00048b08: ldr      w2, #0x48f10
00048b0c: str      w2, [x29, #0x54]
00048b10: bl       #0x3fe40 <_ZN15GUIBuildConfirm4InitERK7GUIRect>
00048b14: bl       #0x3df10 <_ZN10GUIManager8InstanceEv>
00048b18: ldr      x1, [x19, #0x78]
00048b1c: mov      w2, #0
00048b20: bl       #0x3bb10 <_ZN10GUIElement8AddChildEPS_b>
00048b24: ldr      x0, [x19, #0x78]
00048b28: bl       #0x3ba20 <_ZN10GUIElement4HideEv>
00048b2c: str      xzr, [x19, #0x60]
00048b30: mov      x0, #0x78
00048b34: str      xzr, [x19, #0x68]
00048b38: str      xzr, [x19, #0xb8]
00048b3c: str      xzr, [x19, #0xc0]
00048b40: bl       #0x3f570 <_Znwm>
00048b44: mov      x21, x0
00048b48: bl       #0x3e180 <_ZN13GUIMagicPanelC1Ev>
00048b4c: ldr      w2, #0x48f14
00048b50: mov      x1, x20
00048b54: fmov     s0, wzr
00048b58: mov      x0, x21
00048b5c: str      x21, [x19, #0xc8]
00048b60: str      w2, [x29, #0x48]
00048b64: ldr      w2, #0x48f18
00048b68: str      s0, [x29, #0x4c]
00048b6c: str      w2, [x29, #0x50]
00048b70: ldr      w2, #0x48f1c
00048b74: str      w2, [x29, #0x54]
00048b78: bl       #0x3fc90 <_ZN13GUIMagicPanel4InitERK7GUIRect>
00048b7c: bl       #0x3df10 <_ZN10GUIManager8InstanceEv>
00048b80: ldr      x1, [x19, #0xc8]
00048b84: mov      w2, #1
00048b88: bl       #0x3bb10 <_ZN10GUIElement8AddChildEPS_b>
00048b8c: ldr      x0, [x19, #0xc8]
00048b90: bl       #0x3ba20 <_ZN10GUIElement4HideEv>
00048b94: bl       #0x3c080 <_ZN10ecGraphics8InstanceEv>
00048b98: ldr      w0, [x0, #0x1c]
00048b9c: cmp      w0, #3
00048ba0: mov      x0, #0xa8
00048ba4: b.eq     #0x48cbc
00048ba8: bl       #0x3f570 <_Znwm>
00048bac: mov      x21, x0
00048bb0: bl       #0x3f480 <_ZN11GUIDialogueC1Ev>
00048bb4: ldr      w2, #0x48f2c
00048bb8: mov      x1, x20
00048bbc: mov      x0, x21
00048bc0: str      x21, [x19, #0xd0]
00048bc4: str      w2, [x29, #0x48]
00048bc8: ldr      w2, #0x48f30
00048bcc: str      w2, [x29, #0x4c]
00048bd0: ldr      w2, #0x48f34
00048bd4: str      w2, [x29, #0x50]
00048bd8: ldr      w2, #0x48f38
00048bdc: str      w2, [x29, #0x54]
00048be0: bl       #0x3b4b0 <_ZN11GUIDialogue4InitERK7GUIRect>
00048be4: bl       #0x3df10 <_ZN10GUIManager8InstanceEv>
00048be8: adrp     x21, #0x149000
00048bec: ldr      x1, [x19, #0xd0]
00048bf0: mov      w2, #1
00048bf4: bl       #0x3bb10 <_ZN10GUIElement8AddChildEPS_b>
00048bf8: ldr      x0, [x19, #0xd0]
00048bfc: bl       #0x3ba20 <_ZN10GUIElement4HideEv>
00048c00: str      xzr, [x19, #0x70]
00048c04: mov      x0, x19
00048c08: str      xzr, [x19, #0x88]
00048c0c: str      xzr, [x19, #0xa0]
00048c10: str      xzr, [x19, #0x80]
00048c14: bl       #0x3d970 <_ZN10CGameState12CreateEditUIEv>
00048c18: ldr      x21, [x21, #0xea8]
00048c1c: mov      w1, #1
00048c20: str      xzr, [x19, #0xd8]
00048c24: ldr      w0, [x21, #0x10]
00048c28: strb     w1, [x21, #0xc]
00048c2c: cbnz     w0, #0x48c3c
00048c30: ldr      w0, [x21, #0x5c]
00048c34: cmp      w0, #1
00048c38: b.eq     #0x48e1c
00048c3c: str      xzr, [x19, #0xe0]
00048c40: str      xzr, [x19, #0x48]
00048c44: strb     wzr, [x19, #0x20]
00048c48: strb     wzr, [x19, #0x21]
00048c4c: strb     wzr, [x19, #0x22]
00048c50: str      wzr, [x19, #0x34]
00048c54: str      wzr, [x19, #0x38]
00048c58: strb     wzr, [x19, #0xe8]
00048c5c: strb     wzr, [x19, #0xe9]
00048c60: strb     wzr, [x19, #0xea]
00048c64: strb     wzr, [x19, #0xeb]
00048c68: bl       #0x3dc30 <_ZN10CCSoundBox11GetInstanceEv>
00048c6c: adrp     x1, #0x104000
00048c70: mov      x2, #0
00048c74: add      x1, x1, #0x130
00048c78: bl       #0x3e880 <_ZN10CCSoundBox9LoadMusicEPKcS1_>
00048c7c: bl       #0x3dc30 <_ZN10CCSoundBox11GetInstanceEv>
00048c80: mov      w1, #1
00048c84: bl       #0x3e350 <_ZN10CCSoundBox9PlayMusicEb>
00048c88: bl       #0x3df10 <_ZN10GUIManager8InstanceEv>
00048c8c: mov      w1, #2
00048c90: bl       #0x3cfa0 <_ZN10GUIManager6FadeInEi>
00048c94: ldr      x22, [x22, #0xc68]
00048c98: ldr      x21, [x29, #0x58]
00048c9c: ldr      x0, [x22]
00048ca0: cmp      x21, x0
00048ca4: b.ne     #0x48e90
00048ca8: ldp      x19, x20, [sp, #0x10]
00048cac: ldp      d8, d9, [sp, #0x30]
00048cb0: ldp      x21, x22, [sp, #0x20]
00048cb4: ldp      x29, x30, [sp], #0x60
00048cb8: ret      
00048cbc: bl       #0x3f570 <_Znwm>
00048cc0: mov      x21, x0
00048cc4: bl       #0x3f480 <_ZN11GUIDialogueC1Ev>
00048cc8: ldr      w2, #0x48f20
00048ccc: mov      x1, x20
00048cd0: mov      x0, x21
00048cd4: str      x21, [x19, #0xd0]
00048cd8: str      w2, [x29, #0x48]
00048cdc: ldr      w2, #0x48f24
00048ce0: str      w2, [x29, #0x4c]
00048ce4: ldr      w2, #0x48f28
00048ce8: str      w2, [x29, #0x50]
00048cec: ldr      w2, #0x48f00
00048cf0: b        #0x48bdc
00048cf4: mov      x0, #0x98
00048cf8: bl       #0x3f570 <_Znwm>
00048cfc: mov      x21, x0
00048d00: bl       #0x3c400 <_ZN7GUIGoldC1Ev>
00048d04: ldr      w2, #0x48ed4
00048d08: mov      x1, x20
00048d0c: fmov     s0, #10.00000000
00048d10: mov      x0, x21
00048d14: str      x21, [x19, #0xa8]
00048d18: str      s0, [x29, #0x4c]
00048d1c: str      w2, [x29, #0x48]
00048d20: ldr      w2, #0x48ed8
00048d24: fmov     s0, #30.00000000
00048d28: str      s0, [x29, #0x54]
00048d2c: str      w2, [x29, #0x50]
00048d30: bl       #0x3b1e0 <_ZN7GUIGold4InitERK7GUIRect>
00048d34: bl       #0x3df10 <_ZN10GUIManager8InstanceEv>
00048d38: ldr      x1, [x19, #0xa8]
00048d3c: mov      w2, #1
00048d40: bl       #0x3bb10 <_ZN10GUIElement8AddChildEPS_b>
00048d44: mov      x0, #0x68
00048d48: bl       #0x3f570 <_Znwm>
00048d4c: mov      x21, x0
00048d50: bl       #0x3f0c0 <_ZN10GUISelUnitC1Ev>
00048d54: str      x21, [x19, #0xb0]
00048d58: bl       #0x3c080 <_ZN10ecGraphics8InstanceEv>
00048d5c: ldr      w0, [x0, #0x10]
00048d60: ldr      s9, #0x48edc
00048d64: scvtf    s8, w0
00048d68: fsub     s8, s8, s9
00048d6c: bl       #0x3c080 <_ZN10ecGraphics8InstanceEv>
00048d70: ldr      w2, [x0, #0x14]
00048d74: ldr      s1, #0x48ee0
00048d78: mov      x1, x20
00048d7c: mov      x0, x21
00048d80: scvtf    s0, w2
00048d84: str      s9, [x29, #0x50]
00048d88: str      s8, [x29, #0x48]
00048d8c: str      s1, [x29, #0x54]
00048d90: fsub     s0, s0, s1
00048d94: str      s0, [x29, #0x4c]
00048d98: bl       #0x3e460 <_ZN10GUISelUnit4InitERK7GUIRect>
00048d9c: bl       #0x3df10 <_ZN10GUIManager8InstanceEv>
00048da0: ldr      x1, [x19, #0xb0]
00048da4: mov      w2, #0
00048da8: bl       #0x3bb10 <_ZN10GUIElement8AddChildEPS_b>
00048dac: ldr      x0, [x19, #0xb0]
00048db0: bl       #0x3ba20 <_ZN10GUIElement4HideEv>
00048db4: mov      x0, #0x60
00048db8: bl       #0x3f570 <_Znwm>
00048dbc: mov      x21, x0
00048dc0: bl       #0x3f9e0 <_ZN15GUIBuildConfirmC1Ev>
00048dc4: ldr      w2, #0x48ee4
00048dc8: mov      x1, x20
00048dcc: mov      x0, x21
00048dd0: str      x21, [x19, #0x78]
00048dd4: str      w2, [x29, #0x48]
00048dd8: ldr      w2, #0x48ee8
00048ddc: str      w2, [x29, #0x4c]
00048de0: ldr      w2, #0x48eec
00048de4: str      w2, [x29, #0x50]
00048de8: ldr      w2, #0x48ef0
00048dec: b        #0x48b0c
00048df0: bl       #0x3df10 <_ZN10GUIManager8InstanceEv>
00048df4: mov      x21, x0
00048df8: fmov     s0, #3.00000000
00048dfc: add      x20, x29, #0x48
00048e00: ldr      w0, #0x48ed0
00048e04: str      s0, [x29, #0x48]
00048e08: str      s0, [x29, #0x4c]
00048e0c: fmov     s0, #30.00000000
00048e10: str      w0, [x29, #0x54]
00048e14: str      s0, [x29, #0x50]
00048e18: b        #0x48964
00048e1c: mov      x0, x21
00048e20: bl       #0x3c6a0 <_ZN12CGameManager10GetCurWaveEv>
00048e24: cbnz     w0, #0x48c3c
00048e28: ldr      w0, [x21, #0x68]
00048e2c: cbnz     w0, #0x48c3c
00048e30: mov      x0, #0xa8
00048e34: bl       #0x3f570 <_Znwm>
00048e38: mov      x21, x0
00048e3c: bl       #0x3e430 <_ZN6GUITipC1Ev>
00048e40: str      x21, [x19, #0xd8]
00048e44: bl       #0x3c080 <_ZN10ecGraphics8InstanceEv>
00048e48: ldr      w0, [x0, #0x10]
00048e4c: scvtf    s8, w0
00048e50: bl       #0x3c080 <_ZN10ecGraphics8InstanceEv>
00048e54: ldr      w2, [x0, #0x14]
00048e58: fmov     s1, wzr
00048e5c: mov      x1, x20
00048e60: mov      x0, x21
00048e64: scvtf    s0, w2
00048e68: str      s8, [x29, #0x50]
00048e6c: str      s1, [x29, #0x48]
00048e70: str      s1, [x29, #0x4c]
00048e74: str      s0, [x29, #0x54]
00048e78: bl       #0x3c740 <_ZN6GUITip4InitERK7GUIRect>
00048e7c: bl       #0x3df10 <_ZN10GUIManager8InstanceEv>
00048e80: ldr      x1, [x19, #0xd8]
00048e84: mov      w2, #0
00048e88: bl       #0x3bb10 <_ZN10GUIElement8AddChildEPS_b>
00048e8c: b        #0x48c3c
00048e90: bl       #0x3fc30 <__stack_chk_fail>
00048e94: mov      x19, x0
00048e98: mov      x0, x21
00048e9c: bl       #0x3b4e0 <_ZdlPv>
00048ea0: mov      x0, x19
00048ea4: bl       #0x101be4
00048ea8: b        #0x48e94
00048eac: b        #0x48e94
00048eb0: b        #0x48e94
00048eb4: b        #0x48e94
00048eb8: b        #0x48e94
00048ebc: b        #0x48e94
00048ec0: b        #0x48e94
00048ec4: b        #0x48e94
00048ec8: b        #0x48e94
00048ecc: b        #0x48e94
