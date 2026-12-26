
apk/lib/x86_64/libfortress-under-siege.so:     file format elf64-x86-64


Disassembly of section .text:

000000000004b9b0 <_ZN10CGameState8TouchEndEffi@@Base>:
   4b9b0:	41 57                	push   r15
   4b9b2:	41 56                	push   r14
   4b9b4:	41 55                	push   r13
   4b9b6:	41 54                	push   r12
   4b9b8:	55                   	push   rbp
   4b9b9:	53                   	push   rbx
   4b9ba:	48 89 fb             	mov    rbx,rdi
   4b9bd:	48 8d 64 24 c8       	lea    rsp,[rsp-0x38]
   4b9c2:	64 48 8b 04 25 28 00 	mov    rax,QWORD PTR fs:0x28
   4b9c9:	00 00 
   4b9cb:	48 89 44 24 28       	mov    QWORD PTR [rsp+0x28],rax
   4b9d0:	31 c0                	xor    eax,eax
   4b9d2:	80 7f 21 00          	cmp    BYTE PTR [rdi+0x21],0x0
   4b9d6:	75 06                	jne    4b9de <_ZN10CGameState8TouchEndEffi@@Base+0x2e>
   4b9d8:	80 7f 22 00          	cmp    BYTE PTR [rdi+0x22],0x0
   4b9dc:	74 0e                	je     4b9ec <_ZN10CGameState8TouchEndEffi@@Base+0x3c>
   4b9de:	39 73 34             	cmp    DWORD PTR [rbx+0x34],esi
   4b9e1:	74 2d                	je     4ba10 <_ZN10CGameState8TouchEndEffi@@Base+0x60>
   4b9e3:	39 73 38             	cmp    DWORD PTR [rbx+0x38],esi
   4b9e6:	0f 84 84 00 00 00    	je     4ba70 <_ZN10CGameState8TouchEndEffi@@Base+0xc0>
   4b9ec:	48 8b 44 24 28       	mov    rax,QWORD PTR [rsp+0x28]
   4b9f1:	64 48 33 04 25 28 00 	xor    rax,QWORD PTR fs:0x28
   4b9f8:	00 00 
   4b9fa:	0f 85 2e 05 00 00    	jne    4bf2e <_ZN10CGameState8TouchEndEffi@@Base+0x57e>
   4ba00:	48 8d 64 24 38       	lea    rsp,[rsp+0x38]
   4ba05:	5b                   	pop    rbx
   4ba06:	5d                   	pop    rbp
   4ba07:	41 5c                	pop    r12
   4ba09:	41 5d                	pop    r13
   4ba0b:	41 5e                	pop    r14
   4ba0d:	41 5f                	pop    r15
   4ba0f:	c3                   	ret
   4ba10:	3b 73 38             	cmp    esi,DWORD PTR [rbx+0x38]
   4ba13:	b8 01 00 00 00       	mov    eax,0x1
   4ba18:	c6 43 21 00          	mov    BYTE PTR [rbx+0x21],0x0
   4ba1c:	c7 43 34 00 00 00 00 	mov    DWORD PTR [rbx+0x34],0x0
   4ba23:	74 4d                	je     4ba72 <_ZN10CGameState8TouchEndEffi@@Base+0xc2>
   4ba25:	38 43 20             	cmp    BYTE PTR [rbx+0x20],al
   4ba28:	73 c2                	jae    4b9ec <_ZN10CGameState8TouchEndEffi@@Base+0x3c>
   4ba2a:	48 8b 2d 1f f7 10 00 	mov    rbp,QWORD PTR [rip+0x10f71f]        # 15b150 <g_GameManager@@Base-0x47f0>
   4ba31:	80 7d 0c 00          	cmp    BYTE PTR [rbp+0xc],0x0
   4ba35:	75 49                	jne    4ba80 <_ZN10CGameState8TouchEndEffi@@Base+0xd0>
   4ba37:	48 8b 43 48          	mov    rax,QWORD PTR [rbx+0x48]
   4ba3b:	48 85 c0             	test   rax,rax
   4ba3e:	0f 84 9c 02 00 00    	je     4bce0 <_ZN10CGameState8TouchEndEffi@@Base+0x330>
   4ba44:	83 78 50 01          	cmp    DWORD PTR [rax+0x50],0x1
   4ba48:	0f 84 8a 01 00 00    	je     4bbd8 <_ZN10CGameState8TouchEndEffi@@Base+0x228>
   4ba4e:	c6 80 40 04 00 00 00 	mov    BYTE PTR [rax+0x440],0x0
   4ba55:	48 8b bb b0 00 00 00 	mov    rdi,QWORD PTR [rbx+0xb0]
   4ba5c:	48 c7 43 48 00 00 00 	mov    QWORD PTR [rbx+0x48],0x0
   4ba63:	00 
   4ba64:	e8 97 1b ff ff       	call   3d600 <_ZN10GUIElement4HideEv@plt>
   4ba69:	e9 7e ff ff ff       	jmp    4b9ec <_ZN10CGameState8TouchEndEffi@@Base+0x3c>
   4ba6e:	66 90                	xchg   ax,ax
   4ba70:	31 c0                	xor    eax,eax
   4ba72:	c6 43 22 00          	mov    BYTE PTR [rbx+0x22],0x0
   4ba76:	c7 43 38 00 00 00 00 	mov    DWORD PTR [rbx+0x38],0x0
   4ba7d:	eb a6                	jmp    4ba25 <_ZN10CGameState8TouchEndEffi@@Base+0x75>
   4ba7f:	90                   	nop
   4ba80:	48 8b 83 88 00 00 00 	mov    rax,QWORD PTR [rbx+0x88]
   4ba87:	8b 40 68             	mov    eax,DWORD PTR [rax+0x68]
   4ba8a:	85 c0                	test   eax,eax
   4ba8c:	0f 84 b6 00 00 00    	je     4bb48 <_ZN10CGameState8TouchEndEffi@@Base+0x198>
   4ba92:	83 f8 01             	cmp    eax,0x1
   4ba95:	0f 85 51 ff ff ff    	jne    4b9ec <_ZN10CGameState8TouchEndEffi@@Base+0x3c>
   4ba9b:	f3 0f 2c d0          	cvttss2si edx,xmm0
   4ba9f:	48 8d 74 24 20       	lea    rsi,[rsp+0x20]
   4baa4:	48 8b 1d 15 f7 10 00 	mov    rbx,QWORD PTR [rip+0x10f715]        # 15b1c0 <g_Scene@@Base-0x6040>
   4baab:	f3 0f 2c c9          	cvttss2si ecx,xmm1
   4baaf:	89 54 24 20          	mov    DWORD PTR [rsp+0x20],edx
   4bab3:	48 89 df             	mov    rdi,rbx
   4bab6:	48 8d 54 24 24       	lea    rdx,[rsp+0x24]
   4babb:	89 4c 24 24          	mov    DWORD PTR [rsp+0x24],ecx
   4babf:	e8 ec 1a ff ff       	call   3d5b0 <_ZN6CScene12ScreenToGridERiS0_@plt>
   4bac4:	8b 54 24 24          	mov    edx,DWORD PTR [rsp+0x24]
   4bac8:	48 89 df             	mov    rdi,rbx
   4bacb:	8b 74 24 20          	mov    esi,DWORD PTR [rsp+0x20]
   4bacf:	e8 5c 1a ff ff       	call   3d530 <_ZN6CScene10GetMapGridEii@plt>
   4bad4:	48 85 c0             	test   rax,rax
   4bad7:	48 89 c3             	mov    rbx,rax
   4bada:	0f 84 0c ff ff ff    	je     4b9ec <_ZN10CGameState8TouchEndEffi@@Base+0x3c>
   4bae0:	48 8b 78 08          	mov    rdi,QWORD PTR [rax+0x8]
   4bae4:	48 85 ff             	test   rdi,rdi
   4bae7:	0f 84 ff fe ff ff    	je     4b9ec <_ZN10CGameState8TouchEndEffi@@Base+0x3c>
   4baed:	48 8b 07             	mov    rax,QWORD PTR [rdi]
   4baf0:	ff 50 40             	call   QWORD PTR [rax+0x40]
   4baf3:	84 c0                	test   al,al
   4baf5:	0f 84 f1 fe ff ff    	je     4b9ec <_ZN10CGameState8TouchEndEffi@@Base+0x3c>
   4bafb:	48 8b 7b 08          	mov    rdi,QWORD PTR [rbx+0x8]
   4baff:	48 8b 07             	mov    rax,QWORD PTR [rdi]
   4bb02:	ff 50 48             	call   QWORD PTR [rax+0x48]
   4bb05:	3b 45 64             	cmp    eax,DWORD PTR [rbp+0x64]
   4bb08:	41 89 c4             	mov    r12d,eax
   4bb0b:	0f 8f 57 03 00 00    	jg     4be68 <_ZN10CGameState8TouchEndEffi@@Base+0x4b8>
   4bb11:	48 8b 7b 08          	mov    rdi,QWORD PTR [rbx+0x8]
   4bb15:	48 8b 07             	mov    rax,QWORD PTR [rdi]
   4bb18:	ff 50 50             	call   QWORD PTR [rax+0x50]
   4bb1b:	8b 45 64             	mov    eax,DWORD PTR [rbp+0x64]
   4bb1e:	44 39 e0             	cmp    eax,r12d
   4bb21:	7c 06                	jl     4bb29 <_ZN10CGameState8TouchEndEffi@@Base+0x179>
   4bb23:	44 29 e0             	sub    eax,r12d
   4bb26:	89 45 64             	mov    DWORD PTR [rbp+0x64],eax
   4bb29:	48 8b 3d 78 f6 10 00 	mov    rdi,QWORD PTR [rip+0x10f678]        # 15b1a8 <g_SoundRes@@Base-0x6118>
   4bb30:	31 d2                	xor    edx,edx
   4bb32:	be 18 00 00 00       	mov    esi,0x18
   4bb37:	e8 94 23 ff ff       	call   3ded0 <_ZN9CSoundRes6PlaySEE10SND_EFFECTb@plt>
   4bb3c:	e9 ab fe ff ff       	jmp    4b9ec <_ZN10CGameState8TouchEndEffi@@Base+0x3c>
   4bb41:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
   4bb48:	48 8b 7b 70          	mov    rdi,QWORD PTR [rbx+0x70]
   4bb4c:	f3 0f 11 4c 24 10    	movss  DWORD PTR [rsp+0x10],xmm1
   4bb52:	f3 0f 11 44 24 08    	movss  DWORD PTR [rsp+0x8],xmm0
   4bb58:	e8 a3 19 ff ff       	call   3d500 <_ZN13GUIBuildPanel15HasItemSelectedEv@plt>
   4bb5d:	84 c0                	test   al,al
   4bb5f:	0f 85 87 fe ff ff    	jne    4b9ec <_ZN10CGameState8TouchEndEffi@@Base+0x3c>
   4bb65:	48 8b 2d 54 f6 10 00 	mov    rbp,QWORD PTR [rip+0x10f654]        # 15b1c0 <g_Scene@@Base-0x6040>
   4bb6c:	f3 0f 10 44 24 08    	movss  xmm0,DWORD PTR [rsp+0x8]
   4bb72:	f3 0f 10 4c 24 10    	movss  xmm1,DWORD PTR [rsp+0x10]
   4bb78:	48 83 bd 80 00 00 00 	cmp    QWORD PTR [rbp+0x80],0x0
   4bb7f:	00 
   4bb80:	0f 85 66 fe ff ff    	jne    4b9ec <_ZN10CGameState8TouchEndEffi@@Base+0x3c>
   4bb86:	48 89 ef             	mov    rdi,rbp
   4bb89:	e8 c2 1a ff ff       	call   3d650 <_ZN6CScene10SelectUnitEff@plt>
   4bb8e:	48 85 c0             	test   rax,rax
   4bb91:	49 89 c4             	mov    r12,rax
   4bb94:	0f 84 52 fe ff ff    	je     4b9ec <_ZN10CGameState8TouchEndEffi@@Base+0x3c>
   4bb9a:	48 8b 80 20 04 00 00 	mov    rax,QWORD PTR [rax+0x420]
   4bba1:	83 78 08 0b          	cmp    DWORD PTR [rax+0x8],0xb
   4bba5:	0f 84 41 fe ff ff    	je     4b9ec <_ZN10CGameState8TouchEndEffi@@Base+0x3c>
   4bbab:	48 8b 3d f6 f5 10 00 	mov    rdi,QWORD PTR [rip+0x10f5f6]        # 15b1a8 <g_SoundRes@@Base-0x6118>
   4bbb2:	31 d2                	xor    edx,edx
   4bbb4:	be 17 00 00 00       	mov    esi,0x17
   4bbb9:	e8 12 23 ff ff       	call   3ded0 <_ZN9CSoundRes6PlaySEE10SND_EFFECTb@plt>
   4bbbe:	48 89 ef             	mov    rdi,rbp
   4bbc1:	4c 89 e6             	mov    rsi,r12
   4bbc4:	e8 17 23 ff ff       	call   3dee0 <_ZN6CScene11SetMoveUnitEP5CUnit@plt>
   4bbc9:	48 8b 7b 78          	mov    rdi,QWORD PTR [rbx+0x78]
   4bbcd:	e8 6e 1a ff ff       	call   3d640 <_ZN10GUIElement4ShowEv@plt>
   4bbd2:	e9 15 fe ff ff       	jmp    4b9ec <_ZN10CGameState8TouchEndEffi@@Base+0x3c>
   4bbd7:	90                   	nop
   4bbd8:	f3 0f 2c d0          	cvttss2si edx,xmm0
   4bbdc:	48 8d 74 24 20       	lea    rsi,[rsp+0x20]
   4bbe1:	48 8b 2d d8 f5 10 00 	mov    rbp,QWORD PTR [rip+0x10f5d8]        # 15b1c0 <g_Scene@@Base-0x6040>
   4bbe8:	f3 0f 2c c9          	cvttss2si ecx,xmm1
   4bbec:	89 54 24 20          	mov    DWORD PTR [rsp+0x20],edx
   4bbf0:	48 89 ef             	mov    rdi,rbp
   4bbf3:	48 8d 54 24 24       	lea    rdx,[rsp+0x24]
   4bbf8:	89 4c 24 24          	mov    DWORD PTR [rsp+0x24],ecx
   4bbfc:	e8 ef 22 ff ff       	call   3def0 <_ZN6CScene13GetTargetGridERiS0_@plt>
   4bc01:	8b 54 24 24          	mov    edx,DWORD PTR [rsp+0x24]
   4bc05:	48 89 ef             	mov    rdi,rbp
   4bc08:	8b 74 24 20          	mov    esi,DWORD PTR [rsp+0x20]
   4bc0c:	e8 1f 19 ff ff       	call   3d530 <_ZN6CScene10GetMapGridEii@plt>
   4bc11:	4c 8b 73 48          	mov    r14,QWORD PTR [rbx+0x48]
   4bc15:	49 89 c4             	mov    r12,rax
   4bc18:	41 83 7e 50 01       	cmp    DWORD PTR [r14+0x50],0x1
   4bc1d:	0f 84 a6 01 00 00    	je     4bdc9 <_ZN10CGameState8TouchEndEffi@@Base+0x419>
   4bc23:	e8 98 1a ff ff       	call   3d6c0 <_ZN14CObjectManager8InstanceEv@plt>
   4bc28:	48 89 c7             	mov    rdi,rax
   4bc2b:	4c 89 f6             	mov    rsi,r14
   4bc2e:	e8 cd 22 ff ff       	call   3df00 <_ZN14CObjectManager11MoveToFrontEP11CGameObject@plt>
   4bc33:	4c 8b 35 a6 f5 10 00 	mov    r14,QWORD PTR [rip+0x10f5a6]        # 15b1e0 <_ZGVZN9CActionAI8InstanceEvE10s_ActionAI@@Base-0x4e38>
   4bc3a:	45 31 ed             	xor    r13d,r13d
   4bc3d:	8b 4c 24 24          	mov    ecx,DWORD PTR [rsp+0x24]
   4bc41:	44 8b 7c 24 20       	mov    r15d,DWORD PTR [rsp+0x20]
   4bc46:	4c 8b 43 48          	mov    r8,QWORD PTR [rbx+0x48]
   4bc4a:	41 0f b6 06          	movzx  eax,BYTE PTR [r14]
   4bc4e:	84 c0                	test   al,al
   4bc50:	0f 84 df 00 00 00    	je     4bd35 <_ZN10CGameState8TouchEndEffi@@Base+0x385>
   4bc56:	4c 8b 0d 8b f5 10 00 	mov    r9,QWORD PTR [rip+0x10f58b]        # 15b1e8 <_ZZN9CActionAI8InstanceEvE10s_ActionAI@@Base-0x4818>
   4bc5d:	44 89 fa             	mov    edx,r15d
   4bc60:	4c 89 c6             	mov    rsi,r8
   4bc63:	4c 89 cf             	mov    rdi,r9
   4bc66:	e8 a5 22 ff ff       	call   3df10 <_ZN9CActionAI14SerPlayerOrderEP5CUnitii@plt>
   4bc6b:	48 8b 53 48          	mov    rdx,QWORD PTR [rbx+0x48]
   4bc6f:	4d 85 e4             	test   r12,r12
   4bc72:	c6 82 40 04 00 00 00 	mov    BYTE PTR [rdx+0x440],0x0
   4bc79:	0f 84 d6 fd ff ff    	je     4ba55 <_ZN10CGameState8TouchEndEffi@@Base+0xa5>
   4bc7f:	8b 44 24 20          	mov    eax,DWORD PTR [rsp+0x20]
   4bc83:	f3 0f 10 15 cd ab 0d 	movss  xmm2,DWORD PTR [rip+0xdabcd]        # 126858 <__cxa_current_exception_type@@Base+0x8828>
   4bc8a:	00 
   4bc8b:	8d 04 80             	lea    eax,[rax+rax*4]
   4bc8e:	c1 e0 02             	shl    eax,0x2
   4bc91:	f3 0f 2a c0          	cvtsi2ss xmm0,eax
   4bc95:	8b 44 24 24          	mov    eax,DWORD PTR [rsp+0x24]
   4bc99:	8d 04 80             	lea    eax,[rax+rax*4]
   4bc9c:	f3 0f 58 c2          	addss  xmm0,xmm2
   4bca0:	c1 e0 02             	shl    eax,0x2
   4bca3:	41 83 fd 01          	cmp    r13d,0x1
   4bca7:	f3 0f 2a c8          	cvtsi2ss xmm1,eax
   4bcab:	f3 0f 58 ca          	addss  xmm1,xmm2
   4bcaf:	0f 84 fd 01 00 00    	je     4beb2 <_ZN10CGameState8TouchEndEffi@@Base+0x502>
   4bcb5:	80 ba 3e 04 00 00 00 	cmp    BYTE PTR [rdx+0x43e],0x0
   4bcbc:	0f 85 93 fd ff ff    	jne    4ba55 <_ZN10CGameState8TouchEndEffi@@Base+0xa5>
   4bcc2:	41 f7 04 24 61 1e 00 	test   DWORD PTR [r12],0x1e61
   4bcc9:	00 
   4bcca:	0f 85 85 fd ff ff    	jne    4ba55 <_ZN10CGameState8TouchEndEffi@@Base+0xa5>
   4bcd0:	31 f6                	xor    esi,esi
   4bcd2:	48 89 ef             	mov    rdi,rbp
   4bcd5:	e8 46 22 ff ff       	call   3df20 <_ZN6CScene10ShowTargetEiff@plt>
   4bcda:	e9 76 fd ff ff       	jmp    4ba55 <_ZN10CGameState8TouchEndEffi@@Base+0xa5>
   4bcdf:	90                   	nop
   4bce0:	48 8b 3d d9 f4 10 00 	mov    rdi,QWORD PTR [rip+0x10f4d9]        # 15b1c0 <g_Scene@@Base-0x6040>
   4bce7:	e8 44 22 ff ff       	call   3df30 <_ZN6CScene25SelectUnitPlayerUnitFirstEff@plt>
   4bcec:	48 89 43 48          	mov    QWORD PTR [rbx+0x48],rax
   4bcf0:	48 85 c0             	test   rax,rax
   4bcf3:	0f 84 f3 fc ff ff    	je     4b9ec <_ZN10CGameState8TouchEndEffi@@Base+0x3c>
   4bcf9:	48 8b 3d a8 f4 10 00 	mov    rdi,QWORD PTR [rip+0x10f4a8]        # 15b1a8 <g_SoundRes@@Base-0x6118>
   4bd00:	31 d2                	xor    edx,edx
   4bd02:	be 17 00 00 00       	mov    esi,0x17
   4bd07:	e8 c4 21 ff ff       	call   3ded0 <_ZN9CSoundRes6PlaySEE10SND_EFFECTb@plt>
   4bd0c:	48 8b 43 48          	mov    rax,QWORD PTR [rbx+0x48]
   4bd10:	48 8b bb b0 00 00 00 	mov    rdi,QWORD PTR [rbx+0xb0]
   4bd17:	c6 80 40 04 00 00 01 	mov    BYTE PTR [rax+0x440],0x1
   4bd1e:	83 78 50 01          	cmp    DWORD PTR [rax+0x50],0x1
   4bd22:	0f 84 58 01 00 00    	je     4be80 <_ZN10CGameState8TouchEndEffi@@Base+0x4d0>
   4bd28:	e8 d3 18 ff ff       	call   3d600 <_ZN10GUIElement4HideEv@plt>
   4bd2d:	e9 ba fc ff ff       	jmp    4b9ec <_ZN10CGameState8TouchEndEffi@@Base+0x3c>
   4bd32:	45 31 ed             	xor    r13d,r13d
   4bd35:	4c 89 44 24 10       	mov    QWORD PTR [rsp+0x10],r8
   4bd3a:	4c 89 f7             	mov    rdi,r14
   4bd3d:	89 4c 24 08          	mov    DWORD PTR [rsp+0x8],ecx
   4bd41:	e8 5a 1d ff ff       	call   3daa0 <__cxa_guard_acquire@plt>
   4bd46:	8b 4c 24 08          	mov    ecx,DWORD PTR [rsp+0x8]
   4bd4a:	85 c0                	test   eax,eax
   4bd4c:	4c 8b 44 24 10       	mov    r8,QWORD PTR [rsp+0x10]
   4bd51:	0f 84 ff fe ff ff    	je     4bc56 <_ZN10CGameState8TouchEndEffi@@Base+0x2a6>
   4bd57:	4c 8b 0d 8a f4 10 00 	mov    r9,QWORD PTR [rip+0x10f48a]        # 15b1e8 <_ZZN9CActionAI8InstanceEvE10s_ActionAI@@Base-0x4818>
   4bd5e:	4c 89 f7             	mov    rdi,r14
   4bd61:	4c 89 44 24 18       	mov    QWORD PTR [rsp+0x18],r8
   4bd66:	89 4c 24 10          	mov    DWORD PTR [rsp+0x10],ecx
   4bd6a:	49 c7 01 00 00 00 00 	mov    QWORD PTR [r9],0x0
   4bd71:	49 c7 41 08 00 00 00 	mov    QWORD PTR [r9+0x8],0x0
   4bd78:	00 
   4bd79:	49 c7 41 10 00 00 00 	mov    QWORD PTR [r9+0x10],0x0
   4bd80:	00 
   4bd81:	41 c7 41 48 00 00 00 	mov    DWORD PTR [r9+0x48],0x0
   4bd88:	00 
   4bd89:	41 c6 81 f0 03 00 00 	mov    BYTE PTR [r9+0x3f0],0x0
   4bd90:	00 
   4bd91:	4c 89 4c 24 08       	mov    QWORD PTR [rsp+0x8],r9
   4bd96:	e8 15 1d ff ff       	call   3dab0 <__cxa_guard_release@plt>
   4bd9b:	4c 8b 4c 24 08       	mov    r9,QWORD PTR [rsp+0x8]
   4bda0:	48 8d 15 59 32 11 00 	lea    rdx,[rip+0x113259]        # 15f000 <_ZTVN10__cxxabiv119__foreign_exceptionE@@Base+0x42c0>
   4bda7:	48 8b 3d 42 f4 10 00 	mov    rdi,QWORD PTR [rip+0x10f442]        # 15b1f0 <_ZN9CActionAID1Ev@@Base+0x113280>
   4bdae:	4c 89 ce             	mov    rsi,r9
   4bdb1:	e8 6a 10 ff ff       	call   3ce20 <__cxa_atexit@plt>
   4bdb6:	4c 8b 4c 24 08       	mov    r9,QWORD PTR [rsp+0x8]
   4bdbb:	8b 4c 24 10          	mov    ecx,DWORD PTR [rsp+0x10]
   4bdbf:	4c 8b 44 24 18       	mov    r8,QWORD PTR [rsp+0x18]
   4bdc4:	e9 94 fe ff ff       	jmp    4bc5d <_ZN10CGameState8TouchEndEffi@@Base+0x2ad>
   4bdc9:	41 8b 86 d8 02 00 00 	mov    eax,DWORD PTR [r14+0x2d8]
   4bdd0:	83 e8 04             	sub    eax,0x4
   4bdd3:	83 f8 01             	cmp    eax,0x1
   4bdd6:	0f 87 47 fe ff ff    	ja     4bc23 <_ZN10CGameState8TouchEndEffi@@Base+0x273>
   4bddc:	4d 85 e4             	test   r12,r12
   4bddf:	0f 84 f7 00 00 00    	je     4bedc <_ZN10CGameState8TouchEndEffi@@Base+0x52c>
   4bde5:	45 31 ed             	xor    r13d,r13d
   4bde8:	41 f6 04 24 08       	test   BYTE PTR [r12],0x8
   4bded:	74 21                	je     4be10 <_ZN10CGameState8TouchEndEffi@@Base+0x460>
   4bdef:	8b 44 24 24          	mov    eax,DWORD PTR [rsp+0x24]
   4bdf3:	41 b5 01             	mov    r13b,0x1
   4bdf6:	8b 54 24 20          	mov    edx,DWORD PTR [rsp+0x20]
   4bdfa:	41 c6 86 3c 04 00 00 	mov    BYTE PTR [r14+0x43c],0x1
   4be01:	01 
   4be02:	41 89 86 38 04 00 00 	mov    DWORD PTR [r14+0x438],eax
   4be09:	41 89 96 34 04 00 00 	mov    DWORD PTR [r14+0x434],edx
   4be10:	e8 ab 18 ff ff       	call   3d6c0 <_ZN14CObjectManager8InstanceEv@plt>
   4be15:	48 89 c7             	mov    rdi,rax
   4be18:	4c 89 f6             	mov    rsi,r14
   4be1b:	e8 e0 20 ff ff       	call   3df00 <_ZN14CObjectManager11MoveToFrontEP11CGameObject@plt>
   4be20:	4c 8b 35 b9 f3 10 00 	mov    r14,QWORD PTR [rip+0x10f3b9]        # 15b1e0 <_ZGVZN9CActionAI8InstanceEvE10s_ActionAI@@Base-0x4e38>
   4be27:	8b 4c 24 24          	mov    ecx,DWORD PTR [rsp+0x24]
   4be2b:	44 8b 7c 24 20       	mov    r15d,DWORD PTR [rsp+0x20]
   4be30:	4c 8b 43 48          	mov    r8,QWORD PTR [rbx+0x48]
   4be34:	41 0f b6 06          	movzx  eax,BYTE PTR [r14]
   4be38:	84 c0                	test   al,al
   4be3a:	0f 84 f5 fe ff ff    	je     4bd35 <_ZN10CGameState8TouchEndEffi@@Base+0x385>
   4be40:	48 8b 3d a1 f3 10 00 	mov    rdi,QWORD PTR [rip+0x10f3a1]        # 15b1e8 <_ZZN9CActionAI8InstanceEvE10s_ActionAI@@Base-0x4818>
   4be47:	44 89 fa             	mov    edx,r15d
   4be4a:	4c 89 c6             	mov    rsi,r8
   4be4d:	e8 be 20 ff ff       	call   3df10 <_ZN9CActionAI14SerPlayerOrderEP5CUnitii@plt>
   4be52:	48 8b 53 48          	mov    rdx,QWORD PTR [rbx+0x48]
   4be56:	c6 82 40 04 00 00 00 	mov    BYTE PTR [rdx+0x440],0x0
   4be5d:	e9 1d fe ff ff       	jmp    4bc7f <_ZN10CGameState8TouchEndEffi@@Base+0x2cf>
   4be62:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
   4be68:	48 8b 3d 39 f3 10 00 	mov    rdi,QWORD PTR [rip+0x10f339]        # 15b1a8 <g_SoundRes@@Base-0x6118>
   4be6f:	31 d2                	xor    edx,edx
   4be71:	be 19 00 00 00       	mov    esi,0x19
   4be76:	e8 55 20 ff ff       	call   3ded0 <_ZN9CSoundRes6PlaySEE10SND_EFFECTb@plt>
   4be7b:	e9 6c fb ff ff       	jmp    4b9ec <_ZN10CGameState8TouchEndEffi@@Base+0x3c>
   4be80:	e8 bb 17 ff ff       	call   3d640 <_ZN10GUIElement4ShowEv@plt>
   4be85:	48 8b 7b 48          	mov    rdi,QWORD PTR [rbx+0x48]
   4be89:	48 8b 07             	mov    rax,QWORD PTR [rdi]
   4be8c:	ff 50 78             	call   QWORD PTR [rax+0x78]
   4be8f:	83 f8 63             	cmp    eax,0x63
   4be92:	74 30                	je     4bec4 <_ZN10CGameState8TouchEndEffi@@Base+0x514>
   4be94:	48 8b 7b 48          	mov    rdi,QWORD PTR [rbx+0x48]
   4be98:	48 8b 07             	mov    rax,QWORD PTR [rdi]
   4be9b:	ff 50 70             	call   QWORD PTR [rax+0x70]
   4be9e:	48 8b bb b0 00 00 00 	mov    rdi,QWORD PTR [rbx+0xb0]
   4bea5:	48 89 c6             	mov    rsi,rax
   4bea8:	e8 93 20 ff ff       	call   3df40 <_ZN10GUISelUnit11SetUnitNameEPKc@plt>
   4bead:	e9 3a fb ff ff       	jmp    4b9ec <_ZN10CGameState8TouchEndEffi@@Base+0x3c>
   4beb2:	be 01 00 00 00       	mov    esi,0x1
   4beb7:	48 89 ef             	mov    rdi,rbp
   4beba:	e8 61 20 ff ff       	call   3df20 <_ZN6CScene10ShowTargetEiff@plt>
   4bebf:	e9 91 fb ff ff       	jmp    4ba55 <_ZN10CGameState8TouchEndEffi@@Base+0xa5>
   4bec4:	48 8b bb b0 00 00 00 	mov    rdi,QWORD PTR [rbx+0xb0]
   4becb:	48 8d 35 fa 6f 0d 00 	lea    rsi,[rip+0xd6ffa]        # 122ecc <__cxa_current_exception_type@@Base+0x4e9c>
   4bed2:	e8 69 20 ff ff       	call   3df40 <_ZN10GUISelUnit11SetUnitNameEPKc@plt>
   4bed7:	e9 10 fb ff ff       	jmp    4b9ec <_ZN10CGameState8TouchEndEffi@@Base+0x3c>
   4bedc:	e8 df 17 ff ff       	call   3d6c0 <_ZN14CObjectManager8InstanceEv@plt>
   4bee1:	48 89 c7             	mov    rdi,rax
   4bee4:	4c 89 f6             	mov    rsi,r14
   4bee7:	e8 14 20 ff ff       	call   3df00 <_ZN14CObjectManager11MoveToFrontEP11CGameObject@plt>
   4beec:	4c 8b 35 ed f2 10 00 	mov    r14,QWORD PTR [rip+0x10f2ed]        # 15b1e0 <_ZGVZN9CActionAI8InstanceEvE10s_ActionAI@@Base-0x4e38>
   4bef3:	8b 4c 24 24          	mov    ecx,DWORD PTR [rsp+0x24]
   4bef7:	44 8b 7c 24 20       	mov    r15d,DWORD PTR [rsp+0x20]
   4befc:	4c 8b 43 48          	mov    r8,QWORD PTR [rbx+0x48]
   4bf00:	41 0f b6 06          	movzx  eax,BYTE PTR [r14]
   4bf04:	84 c0                	test   al,al
   4bf06:	0f 84 26 fe ff ff    	je     4bd32 <_ZN10CGameState8TouchEndEffi@@Base+0x382>
   4bf0c:	48 8b 3d d5 f2 10 00 	mov    rdi,QWORD PTR [rip+0x10f2d5]        # 15b1e8 <_ZZN9CActionAI8InstanceEvE10s_ActionAI@@Base-0x4818>
   4bf13:	44 89 fa             	mov    edx,r15d
   4bf16:	4c 89 c6             	mov    rsi,r8
   4bf19:	e8 f2 1f ff ff       	call   3df10 <_ZN9CActionAI14SerPlayerOrderEP5CUnitii@plt>
   4bf1e:	48 8b 43 48          	mov    rax,QWORD PTR [rbx+0x48]
   4bf22:	c6 80 40 04 00 00 00 	mov    BYTE PTR [rax+0x440],0x0
   4bf29:	e9 27 fb ff ff       	jmp    4ba55 <_ZN10CGameState8TouchEndEffi@@Base+0xa5>
   4bf2e:	e8 0d 0f ff ff       	call   3ce40 <__stack_chk_fail@plt>
   4bf33:	66 66 66 66 2e 0f 1f 	data16 data16 data16 cs nop WORD PTR [rax+rax*1+0x0]
   4bf3a:	84 00 00 00 00 00 

000000000004bf40 <_ZN10CGameStateC1Ev@@Base>:
   4bf40:	48 8b 05 c9 f2 10 00 	mov    rax,QWORD PTR [rip+0x10f2c9]        # 15b210 <_ZTV10CGameState@@Base+0x3150>
   4bf47:	c7 47 08 04 00 00 00 	mov    DWORD PTR [rdi+0x8],0x4
   4bf4e:	c6 47 0c 01          	mov    BYTE PTR [rdi+0xc],0x1
   4bf52:	48 8d 50 10          	lea    rdx,[rax+0x10]
   4bf56:	48 8d 80 80 00 00 00 	lea    rax,[rax+0x80]
   4bf5d:	48 89 17             	mov    QWORD PTR [rdi],rdx
   4bf60:	48 89 47 10          	mov    QWORD PTR [rdi+0x10],rax
   4bf64:	c3                   	ret
   4bf65:	66 66 2e 0f 1f 84 00 	data16 cs nop WORD PTR [rax+rax*1+0x0]
   4bf6c:	00 00 00 00 

000000000004bf70 <_ZN10CGameState8InitGameEv@@Base>:
   4bf70:	55                   	push   rbp
   4bf71:	53                   	push   rbx
   4bf72:	48 8d 64 24 c8       	lea    rsp,[rsp-0x38]
   4bf77:	48 8b 3d 2a f2 10 00 	mov    rdi,QWORD PTR [rip+0x10f22a]        # 15b1a8 <g_SoundRes@@Base-0x6118>
   4bf7e:	64 48 8b 04 25 28 00 	mov    rax,QWORD PTR fs:0x28
   4bf85:	00 00 
   4bf87:	48 89 44 24 28       	mov    QWORD PTR [rsp+0x28],rax
   4bf8c:	31 c0                	xor    eax,eax
   4bf8e:	e8 bd 1f ff ff       	call   3df50 <_ZN9CSoundRes4LoadEv@plt>
   4bf93:	48 8b 3d 36 f2 10 00 	mov    rdi,QWORD PTR [rip+0x10f236]        # 15b1d0 <g_GameRes@@Base-0x4e70>
   4bf9a:	e8 11 17 ff ff       	call   3d6b0 <_ZN8CGameRes4LoadEv@plt>
   4bf9f:	e8 1c 17 ff ff       	call   3d6c0 <_ZN14CObjectManager8InstanceEv@plt>
   4bfa4:	48 89 c7             	mov    rdi,rax
   4bfa7:	e8 24 17 ff ff       	call   3d6d0 <_ZN14CObjectManager4InitEv@plt>
   4bfac:	48 8b 1d 9d f1 10 00 	mov    rbx,QWORD PTR [rip+0x10f19d]        # 15b150 <g_GameManager@@Base-0x47f0>
   4bfb3:	48 89 df             	mov    rdi,rbx
   4bfb6:	e8 45 17 ff ff       	call   3d700 <_ZN12CGameManager4InitEv@plt>
   4bfbb:	8b 43 10             	mov    eax,DWORD PTR [rbx+0x10]
   4bfbe:	85 c0                	test   eax,eax
   4bfc0:	75 6e                	jne    4c030 <_ZN10CGameState8InitGameEv@@Base+0xc0>
   4bfc2:	80 7b 58 00          	cmp    BYTE PTR [rbx+0x58],0x0
   4bfc6:	0f 84 84 00 00 00    	je     4c050 <_ZN10CGameState8InitGameEv@@Base+0xe0>
   4bfcc:	8b 53 38             	mov    edx,DWORD PTR [rbx+0x38]
   4bfcf:	48 8d 35 fd 6e 0d 00 	lea    rsi,[rip+0xd6efd]        # 122ed3 <__cxa_current_exception_type@@Base+0x4ea3>
   4bfd6:	48 89 e7             	mov    rdi,rsp
   4bfd9:	31 c0                	xor    eax,eax
   4bfdb:	83 c2 01             	add    edx,0x1
   4bfde:	e8 dd 11 ff ff       	call   3d1c0 <sprintf@plt>
   4bfe3:	48 8b 2d d6 f1 10 00 	mov    rbp,QWORD PTR [rip+0x10f1d6]        # 15b1c0 <g_Scene@@Base-0x6040>
   4bfea:	31 d2                	xor    edx,edx
   4bfec:	48 89 e6             	mov    rsi,rsp
   4bfef:	48 89 ef             	mov    rdi,rbp
   4bff2:	e8 69 1f ff ff       	call   3df60 <_ZN6CScene10LoadBinMapEPKcb@plt>
   4bff7:	48 89 ef             	mov    rdi,rbp
   4bffa:	e8 f1 16 ff ff       	call   3d6f0 <_ZN6CScene4InitEv@plt>
   4bfff:	48                   	rex.W
