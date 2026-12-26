
apk/lib/x86_64/libfortress-under-siege.so:     file format elf64-x86-64


Disassembly of section .text:

000000000004dbf0 <_ZN10CGameState6UpdateEf@@Base>:
   4dbf0:	41 55                	push   r13
   4dbf2:	41 54                	push   r12
   4dbf4:	55                   	push   rbp
   4dbf5:	53                   	push   rbx
   4dbf6:	48 89 fb             	mov    rbx,rdi
   4dbf9:	48 8d 64 24 d8       	lea    rsp,[rsp-0x28]
   4dbfe:	f3 0f 11 44 24 08    	movss  DWORD PTR [rsp+0x8],xmm0
   4dc04:	80 bf e8 00 00 00 00 	cmp    BYTE PTR [rdi+0xe8],0x0
   4dc0b:	0f 85 6f 02 00 00    	jne    4de80 <_ZN10CGameState6UpdateEf@@Base+0x290>
   4dc11:	80 bb e9 00 00 00 00 	cmp    BYTE PTR [rbx+0xe9],0x0
   4dc18:	0f 85 32 02 00 00    	jne    4de50 <_ZN10CGameState6UpdateEf@@Base+0x260>
   4dc1e:	80 bb ea 00 00 00 00 	cmp    BYTE PTR [rbx+0xea],0x0
   4dc25:	0f 85 f5 01 00 00    	jne    4de20 <_ZN10CGameState6UpdateEf@@Base+0x230>
   4dc2b:	80 bb eb 00 00 00 00 	cmp    BYTE PTR [rbx+0xeb],0x0
   4dc32:	0f 85 b8 01 00 00    	jne    4ddf0 <_ZN10CGameState6UpdateEf@@Base+0x200>
   4dc38:	48 8b 2d 11 d5 10 00 	mov    rbp,QWORD PTR [rip+0x10d511]        # 15b150 <g_GameManager@@Base-0x47f0>
   4dc3f:	80 7d 00 00          	cmp    BYTE PTR [rbp+0x0],0x0
   4dc43:	74 13                	je     4dc58 <_ZN10CGameState6UpdateEf@@Base+0x68>
   4dc45:	48 8d 64 24 28       	lea    rsp,[rsp+0x28]
   4dc4a:	5b                   	pop    rbx
   4dc4b:	5d                   	pop    rbp
   4dc4c:	41 5c                	pop    r12
   4dc4e:	41 5d                	pop    r13
   4dc50:	c3                   	ret
   4dc51:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
   4dc58:	48 8b 05 c1 d5 10 00 	mov    rax,QWORD PTR [rip+0x10d5c1]        # 15b220 <g_GameSettings@@Base-0x6230>
   4dc5f:	f3 0f 10 0d 49 8c 0d 	movss  xmm1,DWORD PTR [rip+0xd8c49]        # 1268b0 <__cxa_current_exception_type@@Base+0x8880>
   4dc66:	00 
   4dc67:	8b 75 64             	mov    esi,DWORD PTR [rbp+0x64]
   4dc6a:	f3 0f 2a 40 08       	cvtsi2ss xmm0,DWORD PTR [rax+0x8]
   4dc6f:	48 8b bb a8 00 00 00 	mov    rdi,QWORD PTR [rbx+0xa8]
   4dc76:	f3 0f 58 c1          	addss  xmm0,xmm1
   4dc7a:	f3 0f 5e c1          	divss  xmm0,xmm1
   4dc7e:	f3 0f 59 44 24 08    	mulss  xmm0,DWORD PTR [rsp+0x8]
   4dc84:	f3 0f 11 44 24 08    	movss  DWORD PTR [rsp+0x8],xmm0
   4dc8a:	e8 51 07 ff ff       	call   3e3e0 <_ZN7GUIGold8SetMoneyEi@plt>
   4dc8f:	48 8b 3d 12 d5 10 00 	mov    rdi,QWORD PTR [rip+0x10d512]        # 15b1a8 <g_SoundRes@@Base-0x6118>
   4dc96:	f3 0f 10 44 24 08    	movss  xmm0,DWORD PTR [rsp+0x8]
   4dc9c:	e8 4f 07 ff ff       	call   3e3f0 <_ZN9CSoundRes6UpdateEf@plt>
   4dca1:	80 7d 0c 00          	cmp    BYTE PTR [rbp+0xc],0x0
   4dca5:	0f 85 ed 01 00 00    	jne    4de98 <_ZN10CGameState6UpdateEf@@Base+0x2a8>
   4dcab:	48 8b 43 48          	mov    rax,QWORD PTR [rbx+0x48]
   4dcaf:	48 85 c0             	test   rax,rax
   4dcb2:	74 36                	je     4dcea <_ZN10CGameState6UpdateEf@@Base+0xfa>
   4dcb4:	8b 70 30             	mov    esi,DWORD PTR [rax+0x30]
   4dcb7:	85 f6                	test   esi,esi
   4dcb9:	7e 14                	jle    4dccf <_ZN10CGameState6UpdateEf@@Base+0xdf>
   4dcbb:	8b 88 dc 02 00 00    	mov    ecx,DWORD PTR [rax+0x2dc]
   4dcc1:	8d 91 00 e0 ff ff    	lea    edx,[rcx-0x2000]
   4dcc7:	81 e2 ff df ff ff    	and    edx,0xffffdfff
   4dccd:	75 1b                	jne    4dcea <_ZN10CGameState6UpdateEf@@Base+0xfa>
   4dccf:	48 8b bb b0 00 00 00 	mov    rdi,QWORD PTR [rbx+0xb0]
   4dcd6:	c6 80 40 04 00 00 00 	mov    BYTE PTR [rax+0x440],0x0
   4dcdd:	48 c7 43 48 00 00 00 	mov    QWORD PTR [rbx+0x48],0x0
   4dce4:	00 
   4dce5:	e8 16 f9 fe ff       	call   3d600 <_ZN10GUIElement4HideEv@plt>
   4dcea:	48 8b 3d 27 d5 10 00 	mov    rdi,QWORD PTR [rip+0x10d527]        # 15b218 <g_MagicManager@@Base-0x5e88>
   4dcf1:	f3 0f 10 44 24 08    	movss  xmm0,DWORD PTR [rsp+0x8]
   4dcf7:	e8 04 07 ff ff       	call   3e400 <_ZN13CMagicManager6UpdateEf@plt>
   4dcfc:	80 7b 21 00          	cmp    BYTE PTR [rbx+0x21],0x0
   4dd00:	0f 84 c2 01 00 00    	je     4dec8 <_ZN10CGameState6UpdateEf@@Base+0x2d8>
   4dd06:	80 7b 22 00          	cmp    BYTE PTR [rbx+0x22],0x0
   4dd0a:	0f 85 b8 01 00 00    	jne    4dec8 <_ZN10CGameState6UpdateEf@@Base+0x2d8>
   4dd10:	48 8b 83 c8 00 00 00 	mov    rax,QWORD PTR [rbx+0xc8]
   4dd17:	48 85 c0             	test   rax,rax
   4dd1a:	0f 84 a8 01 00 00    	je     4dec8 <_ZN10CGameState6UpdateEf@@Base+0x2d8>
   4dd20:	8b 48 70             	mov    ecx,DWORD PTR [rax+0x70]
   4dd23:	4c 8b 25 96 d4 10 00 	mov    r12,QWORD PTR [rip+0x10d496]        # 15b1c0 <g_Scene@@Base-0x6040>
   4dd2a:	85 c9                	test   ecx,ecx
   4dd2c:	0f 88 9d 01 00 00    	js     4decf <_ZN10CGameState6UpdateEf@@Base+0x2df>
   4dd32:	49 8b 44 24 08       	mov    rax,QWORD PTR [r12+0x8]
   4dd37:	f3 0f 2a 43 24       	cvtsi2ss xmm0,DWORD PTR [rbx+0x24]
   4dd3c:	f3 0f 10 15 10 8b 0d 	movss  xmm2,DWORD PTR [rip+0xd8b10]        # 126854 <__cxa_current_exception_type@@Base+0x8824>
   4dd43:	00 
   4dd44:	f3 0f 10 38          	movss  xmm7,DWORD PTR [rax]
   4dd48:	f3 0f 11 7c 24 0c    	movss  DWORD PTR [rsp+0xc],xmm7
   4dd4e:	0f 2e d0             	ucomiss xmm2,xmm0
   4dd51:	f3 0f 10 78 04       	movss  xmm7,DWORD PTR [rax+0x4]
   4dd56:	f3 0f 11 7c 24 10    	movss  DWORD PTR [rsp+0x10],xmm7
   4dd5c:	0f 86 76 04 00 00    	jbe    4e1d8 <_ZN10CGameState6UpdateEf@@Base+0x5e8>
   4dd62:	f3 0f 10 5c 24 08    	movss  xmm3,DWORD PTR [rsp+0x8]
   4dd68:	f3 0f 10 05 40 8e 0d 	movss  xmm0,DWORD PTR [rip+0xd8e40]        # 126bb0 <_ZTS10CEditState@@Base+0xf>
   4dd6f:	00 
   4dd70:	0f 57 c3             	xorps  xmm0,xmm3
   4dd73:	4c 89 e7             	mov    rdi,r12
   4dd76:	f3 0f 59 05 ce 8a 0d 	mulss  xmm0,DWORD PTR [rip+0xd8ace]        # 12684c <__cxa_current_exception_type@@Base+0x881c>
   4dd7d:	00 
   4dd7e:	0f 57 c9             	xorps  xmm1,xmm1
   4dd81:	f3 0f 11 54 24 14    	movss  DWORD PTR [rsp+0x14],xmm2
   4dd87:	e8 84 f7 fe ff       	call   3d510 <_ZN6CScene4MoveEff@plt>
   4dd8c:	f3 0f 10 54 24 14    	movss  xmm2,DWORD PTR [rsp+0x14]
   4dd92:	f3 0f 2a 43 2c       	cvtsi2ss xmm0,DWORD PTR [rbx+0x2c]
   4dd97:	0f 2e d0             	ucomiss xmm2,xmm0
   4dd9a:	0f 86 e8 03 00 00    	jbe    4e188 <_ZN10CGameState6UpdateEf@@Base+0x598>
   4dda0:	f3 0f 10 7c 24 08    	movss  xmm7,DWORD PTR [rsp+0x8]
   4dda6:	f3 0f 10 0d 02 8e 0d 	movss  xmm1,DWORD PTR [rip+0xd8e02]        # 126bb0 <_ZTS10CEditState@@Base+0xf>
   4ddad:	00 
   4ddae:	0f 57 cf             	xorps  xmm1,xmm7
   4ddb1:	4c 89 e7             	mov    rdi,r12
   4ddb4:	f3 0f 59 0d 90 8a 0d 	mulss  xmm1,DWORD PTR [rip+0xd8a90]        # 12684c <__cxa_current_exception_type@@Base+0x881c>
   4ddbb:	00 
   4ddbc:	0f 57 c0             	xorps  xmm0,xmm0
   4ddbf:	e8 4c f7 fe ff       	call   3d510 <_ZN6CScene4MoveEff@plt>
   4ddc4:	49 8b 44 24 08       	mov    rax,QWORD PTR [r12+0x8]
   4ddc9:	49 8b 7c 24 18       	mov    rdi,QWORD PTR [r12+0x18]
   4ddce:	f3 0f 10 48 04       	movss  xmm1,DWORD PTR [rax+0x4]
   4ddd3:	f3 0f 10 00          	movss  xmm0,DWORD PTR [rax]
   4ddd7:	f3 0f 5c 4c 24 10    	subss  xmm1,DWORD PTR [rsp+0x10]
   4dddd:	f3 0f 5c 44 24 0c    	subss  xmm0,DWORD PTR [rsp+0xc]
   4dde3:	e8 b8 00 ff ff       	call   3dea0 <_ZN11CMagicSpell4MoveEff@plt>
   4dde8:	e9 e2 00 00 00       	jmp    4decf <_ZN10CGameState6UpdateEf@@Base+0x2df>
   4dded:	0f 1f 00             	nop    DWORD PTR [rax]
   4ddf0:	48 8b ab e0 00 00 00 	mov    rbp,QWORD PTR [rbx+0xe0]
   4ddf7:	e8 34 f3 fe ff       	call   3d130 <_ZN10GUIManager8InstanceEv@plt>
   4ddfc:	48 89 c7             	mov    rdi,rax
   4ddff:	48 89 ee             	mov    rsi,rbp
   4de02:	e8 a9 03 ff ff       	call   3e1b0 <_ZN10GUIElement9FreeChildEPS_@plt>
   4de07:	48 c7 83 e0 00 00 00 	mov    QWORD PTR [rbx+0xe0],0x0
   4de0e:	00 00 00 00 
   4de12:	c6 83 eb 00 00 00 00 	mov    BYTE PTR [rbx+0xeb],0x0
   4de19:	e9 1a fe ff ff       	jmp    4dc38 <_ZN10CGameState6UpdateEf@@Base+0x48>
   4de1e:	66 90                	xchg   ax,ax
   4de20:	48 8b ab c0 00 00 00 	mov    rbp,QWORD PTR [rbx+0xc0]
   4de27:	e8 04 f3 fe ff       	call   3d130 <_ZN10GUIManager8InstanceEv@plt>
   4de2c:	48 89 c7             	mov    rdi,rax
   4de2f:	48 89 ee             	mov    rsi,rbp
   4de32:	e8 79 03 ff ff       	call   3e1b0 <_ZN10GUIElement9FreeChildEPS_@plt>
   4de37:	48 c7 83 c0 00 00 00 	mov    QWORD PTR [rbx+0xc0],0x0
   4de3e:	00 00 00 00 
   4de42:	c6 83 ea 00 00 00 00 	mov    BYTE PTR [rbx+0xea],0x0
   4de49:	e9 dd fd ff ff       	jmp    4dc2b <_ZN10CGameState6UpdateEf@@Base+0x3b>
   4de4e:	66 90                	xchg   ax,ax
   4de50:	48 8b ab b8 00 00 00 	mov    rbp,QWORD PTR [rbx+0xb8]
   4de57:	e8 d4 f2 fe ff       	call   3d130 <_ZN10GUIManager8InstanceEv@plt>
   4de5c:	48 89 c7             	mov    rdi,rax
   4de5f:	48 89 ee             	mov    rsi,rbp
   4de62:	e8 49 03 ff ff       	call   3e1b0 <_ZN10GUIElement9FreeChildEPS_@plt>
   4de67:	48 c7 83 b8 00 00 00 	mov    QWORD PTR [rbx+0xb8],0x0
   4de6e:	00 00 00 00 
   4de72:	c6 83 e9 00 00 00 00 	mov    BYTE PTR [rbx+0xe9],0x0
   4de79:	e9 a0 fd ff ff       	jmp    4dc1e <_ZN10CGameState6UpdateEf@@Base+0x2e>
   4de7e:	66 90                	xchg   ax,ax
   4de80:	e8 8b 05 ff ff       	call   3e410 <_ZN10CGameState9DelEditUIEv@plt>
   4de85:	c6 83 e8 00 00 00 00 	mov    BYTE PTR [rbx+0xe8],0x0
   4de8c:	e9 80 fd ff ff       	jmp    4dc11 <_ZN10CGameState6UpdateEf@@Base+0x21>
   4de91:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
   4de98:	80 7b 21 00          	cmp    BYTE PTR [rbx+0x21],0x0
   4de9c:	74 0a                	je     4dea8 <_ZN10CGameState6UpdateEf@@Base+0x2b8>
   4de9e:	80 7b 22 00          	cmp    BYTE PTR [rbx+0x22],0x0
   4dea2:	0f 84 68 01 00 00    	je     4e010 <_ZN10CGameState6UpdateEf@@Base+0x420>
   4dea8:	4c 8b 25 11 d3 10 00 	mov    r12,QWORD PTR [rip+0x10d311]        # 15b1c0 <g_Scene@@Base-0x6040>
   4deaf:	f3 0f 10 44 24 08    	movss  xmm0,DWORD PTR [rsp+0x8]
   4deb5:	48 8d 64 24 28       	lea    rsp,[rsp+0x28]
   4deba:	5b                   	pop    rbx
   4debb:	4c 89 e7             	mov    rdi,r12
   4debe:	5d                   	pop    rbp
   4debf:	41 5c                	pop    r12
   4dec1:	41 5d                	pop    r13
   4dec3:	e9 88 f6 fe ff       	jmp    3d550 <_ZN6CScene6UpdateEf@plt>
   4dec8:	4c 8b 25 f1 d2 10 00 	mov    r12,QWORD PTR [rip+0x10d2f1]        # 15b1c0 <g_Scene@@Base-0x6040>
   4decf:	f3 0f 10 44 24 08    	movss  xmm0,DWORD PTR [rsp+0x8]
   4ded5:	4c 89 e7             	mov    rdi,r12
   4ded8:	e8 73 f6 fe ff       	call   3d550 <_ZN6CScene6UpdateEf@plt>
   4dedd:	f3 0f 10 44 24 08    	movss  xmm0,DWORD PTR [rsp+0x8]
   4dee3:	48 89 ef             	mov    rdi,rbp
   4dee6:	e8 35 05 ff ff       	call   3e420 <_ZN12CGameManager6UpdateEf@plt>
   4deeb:	48 8b 83 c8 00 00 00 	mov    rax,QWORD PTR [rbx+0xc8]
   4def2:	f6 40 46 02          	test   BYTE PTR [rax+0x46],0x2
   4def6:	0f 85 d4 00 00 00    	jne    4dfd0 <_ZN10CGameState6UpdateEf@@Base+0x3e0>
   4defc:	48 8b 43 58          	mov    rax,QWORD PTR [rbx+0x58]
   4df00:	f6 40 46 02          	test   BYTE PTR [rax+0x46],0x2
   4df04:	0f 85 3b fd ff ff    	jne    4dc45 <_ZN10CGameState6UpdateEf@@Base+0x55>
   4df0a:	48 8b 43 60          	mov    rax,QWORD PTR [rbx+0x60]
   4df0e:	48 85 c0             	test   rax,rax
   4df11:	74 0a                	je     4df1d <_ZN10CGameState6UpdateEf@@Base+0x32d>
   4df13:	f6 40 46 02          	test   BYTE PTR [rax+0x46],0x2
   4df17:	0f 85 28 fd ff ff    	jne    4dc45 <_ZN10CGameState6UpdateEf@@Base+0x55>
   4df1d:	48 8b 43 68          	mov    rax,QWORD PTR [rbx+0x68]
   4df21:	48 85 c0             	test   rax,rax
   4df24:	74 0a                	je     4df30 <_ZN10CGameState6UpdateEf@@Base+0x340>
   4df26:	f6 40 46 02          	test   BYTE PTR [rax+0x46],0x2
   4df2a:	0f 85 15 fd ff ff    	jne    4dc45 <_ZN10CGameState6UpdateEf@@Base+0x55>
   4df30:	80 7d 14 00          	cmp    BYTE PTR [rbp+0x14],0x0
   4df34:	0f 84 0b fd ff ff    	je     4dc45 <_ZN10CGameState6UpdateEf@@Base+0x55>
   4df3a:	e8 b1 f1 fe ff       	call   3d0f0 <_ZN10CCSoundBox11GetInstanceEv@plt>
   4df3f:	48 89 c7             	mov    rdi,rax
   4df42:	e8 49 00 ff ff       	call   3df90 <_ZN10CCSoundBox11UnloadMusicEv@plt>
   4df47:	80 7d 15 00          	cmp    BYTE PTR [rbp+0x15],0x0
   4df4b:	0f 84 b2 03 00 00    	je     4e303 <_ZN10CGameState6UpdateEf@@Base+0x713>
   4df51:	e8 9a f1 fe ff       	call   3d0f0 <_ZN10CCSoundBox11GetInstanceEv@plt>
   4df56:	48 89 c7             	mov    rdi,rax
   4df59:	31 d2                	xor    edx,edx
   4df5b:	48 8d 35 00 50 0d 00 	lea    rsi,[rip+0xd5000]        # 122f62 <__cxa_current_exception_type@@Base+0x4f32>
   4df62:	e8 c9 01 ff ff       	call   3e130 <_ZN10CCSoundBox9LoadMusicEPKcS1_@plt>
   4df67:	e8 84 f1 fe ff       	call   3d0f0 <_ZN10CCSoundBox11GetInstanceEv@plt>
   4df6c:	48 89 c7             	mov    rdi,rax
   4df6f:	31 f6                	xor    esi,esi
   4df71:	e8 ca 01 ff ff       	call   3e140 <_ZN10CCSoundBox9PlayMusicEb@plt>
   4df76:	4c 8b 63 58          	mov    r12,QWORD PTR [rbx+0x58]
   4df7a:	e8 b1 f1 fe ff       	call   3d130 <_ZN10GUIManager8InstanceEv@plt>
   4df7f:	48 89 c7             	mov    rdi,rax
   4df82:	4c 89 e6             	mov    rsi,r12
   4df85:	e8 a6 04 ff ff       	call   3e430 <_ZN10GUIElement11MoveToFrontEPS_@plt>
   4df8a:	0f b6 75 15          	movzx  esi,BYTE PTR [rbp+0x15]
   4df8e:	48 8b 7b 58          	mov    rdi,QWORD PTR [rbx+0x58]
   4df92:	e8 a9 04 ff ff       	call   3e440 <_ZN10GUIVictory11ShowVictoryEb@plt>
   4df97:	48 8b 7b 78          	mov    rdi,QWORD PTR [rbx+0x78]
   4df9b:	e8 60 f6 fe ff       	call   3d600 <_ZN10GUIElement4HideEv@plt>
   4dfa0:	48 83 7b 48 00       	cmp    QWORD PTR [rbx+0x48],0x0
   4dfa5:	0f 84 9a fc ff ff    	je     4dc45 <_ZN10CGameState6UpdateEf@@Base+0x55>
   4dfab:	48 8b bb b0 00 00 00 	mov    rdi,QWORD PTR [rbx+0xb0]
   4dfb2:	e8 49 f6 fe ff       	call   3d600 <_ZN10GUIElement4HideEv@plt>
   4dfb7:	48 8b 43 48          	mov    rax,QWORD PTR [rbx+0x48]
   4dfbb:	c6 80 40 04 00 00 00 	mov    BYTE PTR [rax+0x440],0x0
   4dfc2:	48 c7 43 48 00 00 00 	mov    QWORD PTR [rbx+0x48],0x0
   4dfc9:	00 
   4dfca:	e9 76 fc ff ff       	jmp    4dc45 <_ZN10CGameState6UpdateEf@@Base+0x55>
   4dfcf:	90                   	nop
   4dfd0:	e8 eb f6 fe ff       	call   3d6c0 <_ZN14CObjectManager8InstanceEv@plt>
   4dfd5:	8b 90 d8 00 00 00    	mov    edx,DWORD PTR [rax+0xd8]
   4dfdb:	85 d2                	test   edx,edx
   4dfdd:	0f 8f 19 ff ff ff    	jg     4defc <_ZN10CGameState6UpdateEf@@Base+0x30c>
   4dfe3:	48 8b bb c8 00 00 00 	mov    rdi,QWORD PTR [rbx+0xc8]
   4dfea:	8b 47 70             	mov    eax,DWORD PTR [rdi+0x70]
   4dfed:	85 c0                	test   eax,eax
   4dfef:	78 10                	js     4e001 <_ZN10CGameState6UpdateEf@@Base+0x411>
   4dff1:	48 8b 7b 78          	mov    rdi,QWORD PTR [rbx+0x78]
   4dff5:	e8 06 f6 fe ff       	call   3d600 <_ZN10GUIElement4HideEv@plt>
   4dffa:	48 8b bb c8 00 00 00 	mov    rdi,QWORD PTR [rbx+0xc8]
   4e001:	e8 fa f5 fe ff       	call   3d600 <_ZN10GUIElement4HideEv@plt>
   4e006:	e9 f1 fe ff ff       	jmp    4defc <_ZN10CGameState6UpdateEf@@Base+0x30c>
   4e00b:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
   4e010:	48 8b 7b 70          	mov    rdi,QWORD PTR [rbx+0x70]
   4e014:	e8 e7 f4 fe ff       	call   3d500 <_ZN13GUIBuildPanel15HasItemSelectedEv@plt>
   4e019:	4c 8b 25 a0 d1 10 00 	mov    r12,QWORD PTR [rip+0x10d1a0]        # 15b1c0 <g_Scene@@Base-0x6040>
   4e020:	84 c0                	test   al,al
   4e022:	75 0f                	jne    4e033 <_ZN10CGameState6UpdateEf@@Base+0x443>
   4e024:	49 83 bc 24 80 00 00 	cmp    QWORD PTR [r12+0x80],0x0
   4e02b:	00 00 
   4e02d:	0f 84 7c fe ff ff    	je     4deaf <_ZN10CGameState6UpdateEf@@Base+0x2bf>
   4e033:	49 8b 44 24 08       	mov    rax,QWORD PTR [r12+0x8]
   4e038:	f3 0f 10 28          	movss  xmm5,DWORD PTR [rax]
   4e03c:	f3 0f 10 70 04       	movss  xmm6,DWORD PTR [rax+0x4]
   4e041:	f3 0f 11 6c 24 0c    	movss  DWORD PTR [rsp+0xc],xmm5
   4e047:	f3 0f 11 74 24 10    	movss  DWORD PTR [rsp+0x10],xmm6
   4e04d:	e8 fe ef fe ff       	call   3d050 <_ZN10ecGraphics8InstanceEv@plt>
   4e052:	f3 0f 10 0d 26 88 0d 	movss  xmm1,DWORD PTR [rip+0xd8826]        # 126880 <__cxa_current_exception_type@@Base+0x8850>
   4e059:	00 
   4e05a:	83 78 1c 03          	cmp    DWORD PTR [rax+0x1c],0x3
   4e05e:	0f 84 dc 01 00 00    	je     4e240 <_ZN10CGameState6UpdateEf@@Base+0x650>
   4e064:	f3 0f 2a 5b 24       	cvtsi2ss xmm3,DWORD PTR [rbx+0x24]
   4e069:	f3 0f 10 15 e3 87 0d 	movss  xmm2,DWORD PTR [rip+0xd87e3]        # 126854 <__cxa_current_exception_type@@Base+0x8824>
   4e070:	00 
   4e071:	0f 2e d3             	ucomiss xmm2,xmm3
   4e074:	0f 86 d3 01 00 00    	jbe    4e24d <_ZN10CGameState6UpdateEf@@Base+0x65d>
   4e07a:	f3 0f 10 6c 24 08    	movss  xmm5,DWORD PTR [rsp+0x8]
   4e080:	f3 0f 10 05 28 8b 0d 	movss  xmm0,DWORD PTR [rip+0xd8b28]        # 126bb0 <_ZTS10CEditState@@Base+0xf>
   4e087:	00 
   4e088:	0f 57 c5             	xorps  xmm0,xmm5
   4e08b:	4c 89 e7             	mov    rdi,r12
   4e08e:	f3 0f 59 05 b6 87 0d 	mulss  xmm0,DWORD PTR [rip+0xd87b6]        # 12684c <__cxa_current_exception_type@@Base+0x881c>
   4e095:	00 
   4e096:	0f 57 c9             	xorps  xmm1,xmm1
   4e099:	f3 0f 11 54 24 14    	movss  DWORD PTR [rsp+0x14],xmm2
   4e09f:	e8 6c f4 fe ff       	call   3d510 <_ZN6CScene4MoveEff@plt>
   4e0a4:	f3 0f 10 54 24 14    	movss  xmm2,DWORD PTR [rsp+0x14]
   4e0aa:	f3 0f 2a 43 2c       	cvtsi2ss xmm0,DWORD PTR [rbx+0x2c]
   4e0af:	0f 2e d0             	ucomiss xmm2,xmm0
   4e0b2:	0f 86 fe 01 00 00    	jbe    4e2b6 <_ZN10CGameState6UpdateEf@@Base+0x6c6>
   4e0b8:	f3 0f 10 74 24 08    	movss  xmm6,DWORD PTR [rsp+0x8]
   4e0be:	f3 0f 10 0d ea 8a 0d 	movss  xmm1,DWORD PTR [rip+0xd8aea]        # 126bb0 <_ZTS10CEditState@@Base+0xf>
   4e0c5:	00 
   4e0c6:	0f 57 ce             	xorps  xmm1,xmm6
   4e0c9:	4c 89 e7             	mov    rdi,r12
   4e0cc:	f3 0f 59 0d 78 87 0d 	mulss  xmm1,DWORD PTR [rip+0xd8778]        # 12684c <__cxa_current_exception_type@@Base+0x881c>
   4e0d3:	00 
   4e0d4:	0f 57 c0             	xorps  xmm0,xmm0
   4e0d7:	e8 34 f4 fe ff       	call   3d510 <_ZN6CScene4MoveEff@plt>
   4e0dc:	49 8b 7c 24 60       	mov    rdi,QWORD PTR [r12+0x60]
   4e0e1:	48 85 ff             	test   rdi,rdi
   4e0e4:	0f 84 34 02 00 00    	je     4e31e <_ZN10CGameState6UpdateEf@@Base+0x72e>
   4e0ea:	49 8b 44 24 08       	mov    rax,QWORD PTR [r12+0x8]
   4e0ef:	be 67 66 66 66       	mov    esi,0x66666667
   4e0f4:	f3 0f 10 08          	movss  xmm1,DWORD PTR [rax]
   4e0f8:	f3 0f 5c 4c 24 0c    	subss  xmm1,DWORD PTR [rsp+0xc]
   4e0fe:	f3 0f 58 4b 3c       	addss  xmm1,DWORD PTR [rbx+0x3c]
   4e103:	f3 0f 2c c9          	cvttss2si ecx,xmm1
   4e107:	f3 0f 11 4b 3c       	movss  DWORD PTR [rbx+0x3c],xmm1
   4e10c:	f3 0f 10 40 04       	movss  xmm0,DWORD PTR [rax+0x4]
   4e111:	f3 0f 5c 44 24 10    	subss  xmm0,DWORD PTR [rsp+0x10]
   4e117:	89 c8                	mov    eax,ecx
   4e119:	f7 ee                	imul   esi
   4e11b:	c1 f9 1f             	sar    ecx,0x1f
   4e11e:	f3 0f 58 43 40       	addss  xmm0,DWORD PTR [rbx+0x40]
   4e123:	c1 fa 03             	sar    edx,0x3
   4e126:	f3 0f 11 43 40       	movss  DWORD PTR [rbx+0x40],xmm0
   4e12b:	29 ca                	sub    edx,ecx
   4e12d:	f3 0f 2c c8          	cvttss2si ecx,xmm0
   4e131:	89 d3                	mov    ebx,edx
   4e133:	89 c8                	mov    eax,ecx
   4e135:	f7 ee                	imul   esi
   4e137:	c1 f9 1f             	sar    ecx,0x1f
   4e13a:	89 de                	mov    esi,ebx
   4e13c:	c1 fa 03             	sar    edx,0x3
   4e13f:	29 ca                	sub    edx,ecx
   4e141:	b9 01 00 00 00       	mov    ecx,0x1
   4e146:	89 d5                	mov    ebp,edx
   4e148:	e8 d3 f3 fe ff       	call   3d520 <_ZN11CGameObject10SetGridPosEiib@plt>
   4e14d:	4d 8b 6c 24 60       	mov    r13,QWORD PTR [r12+0x60]
   4e152:	41 8b 7d 0c          	mov    edi,DWORD PTR [r13+0xc]
   4e156:	85 ff                	test   edi,edi
   4e158:	0f 84 87 02 00 00    	je     4e3e5 <_ZN10CGameState6UpdateEf@@Base+0x7f5>
   4e15e:	49 8b 45 00          	mov    rax,QWORD PTR [r13+0x0]
   4e162:	4c 89 ef             	mov    rdi,r13
   4e165:	ff 50 60             	call   QWORD PTR [rax+0x60]
   4e168:	84 c0                	test   al,al
   4e16a:	49 8b 44 24 60       	mov    rax,QWORD PTR [r12+0x60]
   4e16f:	0f 84 64 02 00 00    	je     4e3d9 <_ZN10CGameState6UpdateEf@@Base+0x7e9>
   4e175:	c7 40 24 00 ff 00 ff 	mov    DWORD PTR [rax+0x24],0xff00ff00
   4e17c:	e9 2e fd ff ff       	jmp    4deaf <_ZN10CGameState6UpdateEf@@Base+0x2bf>
   4e181:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
   4e188:	f3 0f 11 54 24 18    	movss  DWORD PTR [rsp+0x18],xmm2
   4e18e:	f3 0f 11 44 24 14    	movss  DWORD PTR [rsp+0x14],xmm0
   4e194:	e8 b7 ee fe ff       	call   3d050 <_ZN10ecGraphics8InstanceEv@plt>
   4e199:	f3 0f 2a 48 14       	cvtsi2ss xmm1,DWORD PTR [rax+0x14]
   4e19e:	f3 0f 10 54 24 18    	movss  xmm2,DWORD PTR [rsp+0x18]
   4e1a4:	f3 0f 10 44 24 14    	movss  xmm0,DWORD PTR [rsp+0x14]
   4e1aa:	f3 0f 5c ca          	subss  xmm1,xmm2
   4e1ae:	0f 2e c1             	ucomiss xmm0,xmm1
   4e1b1:	0f 86 0d fc ff ff    	jbe    4ddc4 <_ZN10CGameState6UpdateEf@@Base+0x1d4>
   4e1b7:	f3 0f 10 4c 24 08    	movss  xmm1,DWORD PTR [rsp+0x8]
   4e1bd:	4c 89 e7             	mov    rdi,r12
   4e1c0:	f3 0f 59 0d 84 86 0d 	mulss  xmm1,DWORD PTR [rip+0xd8684]        # 12684c <__cxa_current_exception_type@@Base+0x881c>
   4e1c7:	00 
   4e1c8:	0f 57 c0             	xorps  xmm0,xmm0
   4e1cb:	e8 40 f3 fe ff       	call   3d510 <_ZN6CScene4MoveEff@plt>
   4e1d0:	e9 ef fb ff ff       	jmp    4ddc4 <_ZN10CGameState6UpdateEf@@Base+0x1d4>
   4e1d5:	0f 1f 00             	nop    DWORD PTR [rax]
   4e1d8:	f3 0f 11 54 24 18    	movss  DWORD PTR [rsp+0x18],xmm2
   4e1de:	f3 0f 11 44 24 14    	movss  DWORD PTR [rsp+0x14],xmm0
   4e1e4:	e8 67 ee fe ff       	call   3d050 <_ZN10ecGraphics8InstanceEv@plt>
   4e1e9:	f3 0f 2a 48 10       	cvtsi2ss xmm1,DWORD PTR [rax+0x10]
   4e1ee:	f3 0f 10 54 24 18    	movss  xmm2,DWORD PTR [rsp+0x18]
   4e1f4:	f3 0f 10 44 24 14    	movss  xmm0,DWORD PTR [rsp+0x14]
   4e1fa:	f3 0f 5c 0d 4e 86 0d 	subss  xmm1,DWORD PTR [rip+0xd864e]        # 126850 <__cxa_current_exception_type@@Base+0x8820>
   4e201:	00 
   4e202:	f3 0f 5c ca          	subss  xmm1,xmm2
   4e206:	0f 2e c1             	ucomiss xmm0,xmm1
   4e209:	0f 86 83 fb ff ff    	jbe    4dd92 <_ZN10CGameState6UpdateEf@@Base+0x1a2>
   4e20f:	f3 0f 10 44 24 08    	movss  xmm0,DWORD PTR [rsp+0x8]
   4e215:	4c 89 e7             	mov    rdi,r12
   4e218:	f3 0f 59 05 2c 86 0d 	mulss  xmm0,DWORD PTR [rip+0xd862c]        # 12684c <__cxa_current_exception_type@@Base+0x881c>
   4e21f:	00 
   4e220:	0f 57 c9             	xorps  xmm1,xmm1
   4e223:	f3 0f 11 54 24 14    	movss  DWORD PTR [rsp+0x14],xmm2
   4e229:	e8 e2 f2 fe ff       	call   3d510 <_ZN6CScene4MoveEff@plt>
   4e22e:	f3 0f 10 54 24 14    	movss  xmm2,DWORD PTR [rsp+0x14]
   4e234:	e9 59 fb ff ff       	jmp    4dd92 <_ZN10CGameState6UpdateEf@@Base+0x1a2>
   4e239:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
   4e240:	f3 0f 10 0d 14 86 0d 	movss  xmm1,DWORD PTR [rip+0xd8614]        # 12685c <__cxa_current_exception_type@@Base+0x882c>
   4e247:	00 
   4e248:	e9 17 fe ff ff       	jmp    4e064 <_ZN10CGameState6UpdateEf@@Base+0x474>
   4e24d:	f3 0f 11 54 24 1c    	movss  DWORD PTR [rsp+0x1c],xmm2
   4e253:	f3 0f 11 5c 24 18    	movss  DWORD PTR [rsp+0x18],xmm3
   4e259:	f3 0f 11 4c 24 14    	movss  DWORD PTR [rsp+0x14],xmm1
   4e25f:	e8 ec ed fe ff       	call   3d050 <_ZN10ecGraphics8InstanceEv@plt>
   4e264:	f3 0f 2a 40 10       	cvtsi2ss xmm0,DWORD PTR [rax+0x10]
   4e269:	f3 0f 10 4c 24 14    	movss  xmm1,DWORD PTR [rsp+0x14]
   4e26f:	f3 0f 10 54 24 1c    	movss  xmm2,DWORD PTR [rsp+0x1c]
   4e275:	f3 0f 10 5c 24 18    	movss  xmm3,DWORD PTR [rsp+0x18]
   4e27b:	f3 0f 5c c1          	subss  xmm0,xmm1
   4e27f:	f3 0f 5c c2          	subss  xmm0,xmm2
   4e283:	0f 2e d8             	ucomiss xmm3,xmm0
   4e286:	0f 86 1e fe ff ff    	jbe    4e0aa <_ZN10CGameState6UpdateEf@@Base+0x4ba>
   4e28c:	f3 0f 10 44 24 08    	movss  xmm0,DWORD PTR [rsp+0x8]
   4e292:	4c 89 e7             	mov    rdi,r12
   4e295:	f3 0f 59 05 af 85 0d 	mulss  xmm0,DWORD PTR [rip+0xd85af]        # 12684c <__cxa_current_exception_type@@Base+0x881c>
   4e29c:	00 
   4e29d:	0f 57 c9             	xorps  xmm1,xmm1
   4e2a0:	f3 0f 11 54 24 14    	movss  DWORD PTR [rsp+0x14],xmm2
   4e2a6:	e8 65 f2 fe ff       	call   3d510 <_ZN6CScene4MoveEff@plt>
   4e2ab:	f3 0f 10 54 24 14    	movss  xmm2,DWORD PTR [rsp+0x14]
   4e2b1:	e9 f4 fd ff ff       	jmp    4e0aa <_ZN10CGameState6UpdateEf@@Base+0x4ba>
   4e2b6:	f3 0f 11 54 24 18    	movss  DWORD PTR [rsp+0x18],xmm2
   4e2bc:	f3 0f 11 44 24 14    	movss  DWORD PTR [rsp+0x14],xmm0
   4e2c2:	e8 89 ed fe ff       	call   3d050 <_ZN10ecGraphics8InstanceEv@plt>
   4e2c7:	f3 0f 2a 48 14       	cvtsi2ss xmm1,DWORD PTR [rax+0x14]
   4e2cc:	f3 0f 10 54 24 18    	movss  xmm2,DWORD PTR [rsp+0x18]
   4e2d2:	f3 0f 10 44 24 14    	movss  xmm0,DWORD PTR [rsp+0x14]
   4e2d8:	f3 0f 5c ca          	subss  xmm1,xmm2
   4e2dc:	0f 2e c1             	ucomiss xmm0,xmm1
   4e2df:	0f 86 f7 fd ff ff    	jbe    4e0dc <_ZN10CGameState6UpdateEf@@Base+0x4ec>
   4e2e5:	f3 0f 10 4c 24 08    	movss  xmm1,DWORD PTR [rsp+0x8]
   4e2eb:	4c 89 e7             	mov    rdi,r12
   4e2ee:	f3 0f 59 0d 56 85 0d 	mulss  xmm1,DWORD PTR [rip+0xd8556]        # 12684c <__cxa_current_exception_type@@Base+0x881c>
   4e2f5:	00 
   4e2f6:	0f 57 c0             	xorps  xmm0,xmm0
   4e2f9:	e8 12 f2 fe ff       	call   3d510 <_ZN6CScene4MoveEff@plt>
   4e2fe:	e9 d9 fd ff ff       	jmp    4e0dc <_ZN10CGameState6UpdateEf@@Base+0x4ec>
   4e303:	e8 e8 ed fe ff       	call   3d0f0 <_ZN10CCSoundBox11GetInstanceEv@plt>
   4e308:	48 89 c7             	mov    rdi,rax
   4e30b:	31 d2                	xor    edx,edx
   4e30d:	48 8d 35 5e 4c 0d 00 	lea    rsi,[rip+0xd4c5e]        # 122f72 <__cxa_current_exception_type@@Base+0x4f42>
   4e314:	e8 17 fe fe ff       	call   3e130 <_ZN10CCSoundBox9LoadMusicEPKcS1_@plt>
   4e319:	e9 49 fc ff ff       	jmp    4df67 <_ZN10CGameState6UpdateEf@@Base+0x377>
   4e31e:	49 8b bc 24 80 00 00 	mov    rdi,QWORD PTR [r12+0x80]
   4e325:	00 
   4e326:	48 85 ff             	test   rdi,rdi
   4e329:	0f 84 80 fb ff ff    	je     4deaf <_ZN10CGameState6UpdateEf@@Base+0x2bf>
   4e32f:	49 8b 44 24 08       	mov    rax,QWORD PTR [r12+0x8]
   4e334:	f3 0f 10 08          	movss  xmm1,DWORD PTR [rax]
   4e338:	f3 0f 5c 4c 24 0c    	subss  xmm1,DWORD PTR [rsp+0xc]
   4e33e:	f3 0f 58 4b 3c       	addss  xmm1,DWORD PTR [rbx+0x3c]
   4e343:	f3 0f 11 4b 3c       	movss  DWORD PTR [rbx+0x3c],xmm1
   4e348:	f3 0f 10 40 04       	movss  xmm0,DWORD PTR [rax+0x4]
   4e34d:	f3 0f 5c 44 24 10    	subss  xmm0,DWORD PTR [rsp+0x10]
   4e353:	f3 0f 2c c9          	cvttss2si ecx,xmm1
   4e357:	f3 0f 58 43 40       	addss  xmm0,DWORD PTR [rbx+0x40]
   4e35c:	89 c8                	mov    eax,ecx
   4e35e:	c1 f9 1f             	sar    ecx,0x1f
   4e361:	f3 0f 11 43 40       	movss  DWORD PTR [rbx+0x40],xmm0
   4e366:	bb 67 66 66 66       	mov    ebx,0x66666667
   4e36b:	f7 eb                	imul   ebx
   4e36d:	c1 fa 03             	sar    edx,0x3
   4e370:	89 d5                	mov    ebp,edx
   4e372:	29 cd                	sub    ebp,ecx
   4e374:	f3 0f 2c c8          	cvttss2si ecx,xmm0
   4e378:	89 ee                	mov    esi,ebp
   4e37a:	89 c8                	mov    eax,ecx
   4e37c:	f7 eb                	imul   ebx
   4e37e:	c1 f9 1f             	sar    ecx,0x1f
   4e381:	c1 fa 03             	sar    edx,0x3
   4e384:	29 ca                	sub    edx,ecx
   4e386:	b9 01 00 00 00       	mov    ecx,0x1
   4e38b:	89 d3                	mov    ebx,edx
   4e38d:	e8 8e f1 fe ff       	call   3d520 <_ZN11CGameObject10SetGridPosEiib@plt>
   4e392:	89 da                	mov    edx,ebx
   4e394:	89 ee                	mov    esi,ebp
   4e396:	4d 8b ac 24 80 00 00 	mov    r13,QWORD PTR [r12+0x80]
   4e39d:	00 
   4e39e:	4c 89 e7             	mov    rdi,r12
   4e3a1:	e8 8a f1 fe ff       	call   3d530 <_ZN6CScene10GetMapGridEii@plt>
   4e3a6:	48 85 c0             	test   rax,rax
   4e3a9:	74 06                	je     4e3b1 <_ZN10CGameState6UpdateEf@@Base+0x7c1>
   4e3ab:	80 78 20 00          	cmp    BYTE PTR [rax+0x20],0x0
   4e3af:	75 5f                	jne    4e410 <_ZN10CGameState6UpdateEf@@Base+0x820>
   4e3b1:	31 f6                	xor    esi,esi
   4e3b3:	4c 89 ef             	mov    rdi,r13
   4e3b6:	e8 85 f1 fe ff       	call   3d540 <_ZN5CUnit9SetOnWallEb@plt>
   4e3bb:	49 8b bc 24 80 00 00 	mov    rdi,QWORD PTR [r12+0x80]
   4e3c2:	00 
   4e3c3:	48 8b 07             	mov    rax,QWORD PTR [rdi]
   4e3c6:	ff 50 60             	call   QWORD PTR [rax+0x60]
   4e3c9:	84 c0                	test   al,al
   4e3cb:	49 8b 84 24 80 00 00 	mov    rax,QWORD PTR [r12+0x80]
   4e3d2:	00 
   4e3d3:	0f 85 9c fd ff ff    	jne    4e175 <_ZN10CGameState6UpdateEf@@Base+0x585>
   4e3d9:	c7 40 24 ff 00 00 ff 	mov    DWORD PTR [rax+0x24],0xff0000ff
   4e3e0:	e9 ca fa ff ff       	jmp    4deaf <_ZN10CGameState6UpdateEf@@Base+0x2bf>
   4e3e5:	89 ea                	mov    edx,ebp
   4e3e7:	89 de                	mov    esi,ebx
   4e3e9:	4c 89 e7             	mov    rdi,r12
   4e3ec:	e8 3f f1 fe ff       	call   3d530 <_ZN6CScene10GetMapGridEii@plt>
   4e3f1:	48 85 c0             	test   rax,rax
   4e3f4:	74 06                	je     4e3fc <_ZN10CGameState6UpdateEf@@Base+0x80c>
   4e3f6:	80 78 20 00          	cmp    BYTE PTR [rax+0x20],0x0
   4e3fa:	75 23                	jne    4e41f <_ZN10CGameState6UpdateEf@@Base+0x82f>
   4e3fc:	4c 89 ef             	mov    rdi,r13
   4e3ff:	31 f6                	xor    esi,esi
   4e401:	e8 3a f1 fe ff       	call   3d540 <_ZN5CUnit9SetOnWallEb@plt>
   4e406:	4d 8b 6c 24 60       	mov    r13,QWORD PTR [r12+0x60]
   4e40b:	e9 4e fd ff ff       	jmp    4e15e <_ZN10CGameState6UpdateEf@@Base+0x56e>
   4e410:	be 01 00 00 00       	mov    esi,0x1
   4e415:	4c 89 ef             	mov    rdi,r13
   4e418:	e8 23 f1 fe ff       	call   3d540 <_ZN5CUnit9SetOnWallEb@plt>
   4e41d:	eb 9c                	jmp    4e3bb <_ZN10CGameState6UpdateEf@@Base+0x7cb>
   4e41f:	4c 89 ef             	mov    rdi,r13
   4e422:	be 01 00 00 00       	mov    esi,0x1
   4e427:	e8 14 f1 fe ff       	call   3d540 <_ZN5CUnit9SetOnWallEb@plt>
   4e42c:	4d 8b 6c 24 60       	mov    r13,QWORD PTR [r12+0x60]
   4e431:	e9 28 fd ff ff       	jmp    4e15e <_ZN10CGameState6UpdateEf@@Base+0x56e>
   4e436:	66 2e 0f 1f 84 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
   4e43d:	00 00 00 
