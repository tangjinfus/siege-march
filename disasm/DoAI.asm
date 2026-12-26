
apk/lib/x86_64/libfortress-under-siege.so:     file format elf64-x86-64


Disassembly of section .text:

0000000000078f60 <_ZN5CUnit4DoAIEv@@Base>:
   78f60:	80 bf 3d 04 00 00 00 	cmp    BYTE PTR [rdi+0x43d],0x0
   78f67:	74 59                	je     78fc2 <_ZN5CUnit4DoAIEv@@Base+0x62>
   78f69:	41 54                	push   r12
   78f6b:	48 8b 05 de 21 0e 00 	mov    rax,QWORD PTR [rip+0xe21de]        # 15b150 <g_GameManager@@Base-0x47f0>
   78f72:	55                   	push   rbp
   78f73:	53                   	push   rbx
   78f74:	48 89 fb             	mov    rbx,rdi
   78f77:	80 78 0c 00          	cmp    BYTE PTR [rax+0xc],0x0
   78f7b:	75 4b                	jne    78fc8 <_ZN5CUnit4DoAIEv@@Base+0x68>
   78f7d:	80 bf 5c 03 00 00 00 	cmp    BYTE PTR [rdi+0x35c],0x0
   78f84:	0f 84 b6 00 00 00    	je     79040 <_ZN5CUnit4DoAIEv@@Base+0xe0>
   78f8a:	8b 43 64             	mov    eax,DWORD PTR [rbx+0x64]
   78f8d:	83 f8 10             	cmp    eax,0x10
   78f90:	0f 84 dc 00 00 00    	je     79072 <_ZN5CUnit4DoAIEv@@Base+0x112>
   78f96:	83 f8 02             	cmp    eax,0x2
   78f99:	0f 84 21 01 00 00    	je     790c0 <_ZN5CUnit4DoAIEv@@Base+0x160>
   78f9f:	83 f8 04             	cmp    eax,0x4
   78fa2:	74 3c                	je     78fe0 <_ZN5CUnit4DoAIEv@@Base+0x80>
   78fa4:	83 f8 01             	cmp    eax,0x1
   78fa7:	74 1f                	je     78fc8 <_ZN5CUnit4DoAIEv@@Base+0x68>
   78fa9:	83 f8 20             	cmp    eax,0x20
   78fac:	be 20 00 00 00       	mov    esi,0x20
   78fb1:	74 1a                	je     78fcd <_ZN5CUnit4DoAIEv@@Base+0x6d>
   78fb3:	3d 00 10 00 00       	cmp    eax,0x1000
   78fb8:	0f 84 e2 01 00 00    	je     791a0 <_ZN5CUnit4DoAIEv@@Base+0x240>
   78fbe:	5b                   	pop    rbx
   78fbf:	5d                   	pop    rbp
   78fc0:	41 5c                	pop    r12
   78fc2:	c3                   	ret
   78fc3:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
   78fc8:	be 01 00 00 00       	mov    esi,0x1
   78fcd:	48 89 df             	mov    rdi,rbx
   78fd0:	5b                   	pop    rbx
   78fd1:	5d                   	pop    rbp
   78fd2:	41 5c                	pop    r12
   78fd4:	e9 97 69 fc ff       	jmp    3f970 <_ZN5CUnit11ChangeStateE10UNIT_STATE@plt>
   78fd9:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
   78fe0:	83 7b 50 01          	cmp    DWORD PTR [rbx+0x50],0x1
   78fe4:	0f 84 f6 01 00 00    	je     791e0 <_ZN5CUnit4DoAIEv@@Base+0x280>
   78fea:	0f b6 43 70          	movzx  eax,BYTE PTR [rbx+0x70]
   78fee:	f3 0f 10 15 62 d8 0a 	movss  xmm2,DWORD PTR [rip+0xad862]        # 126858 <__cxa_current_exception_type@@Base+0x8828>
   78ff5:	00 
   78ff6:	8d 04 80             	lea    eax,[rax+rax*4]
   78ff9:	c1 e0 02             	shl    eax,0x2
   78ffc:	f3 0f 2a c0          	cvtsi2ss xmm0,eax
   79000:	0f b6 43 71          	movzx  eax,BYTE PTR [rbx+0x71]
   79004:	8d 04 80             	lea    eax,[rax+rax*4]
   79007:	f3 0f 58 c2          	addss  xmm0,xmm2
   7900b:	c1 e0 02             	shl    eax,0x2
   7900e:	f3 0f 2a c8          	cvtsi2ss xmm1,eax
   79012:	48 8b 83 20 04 00 00 	mov    rax,QWORD PTR [rbx+0x420]
   79019:	f3 0f 58 ca          	addss  xmm1,xmm2
   7901d:	f3 0f 10 15 1f d8 0a 	movss  xmm2,DWORD PTR [rip+0xad81f]        # 126844 <__cxa_current_exception_type@@Base+0x8814>
   79024:	00 
   79025:	0f 2e 50 64          	ucomiss xmm2,DWORD PTR [rax+0x64]
   79029:	0f 8a 09 01 00 00    	jp     79138 <_ZN5CUnit4DoAIEv@@Base+0x1d8>
   7902f:	0f 85 03 01 00 00    	jne    79138 <_ZN5CUnit4DoAIEv@@Base+0x1d8>
   79035:	31 f6                	xor    esi,esi
   79037:	e9 bc 00 00 00       	jmp    790f8 <_ZN5CUnit4DoAIEv@@Base+0x198>
   7903c:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
   79040:	4c 8b 25 99 21 0e 00 	mov    r12,QWORD PTR [rip+0xe2199]        # 15b1e0 <_ZGVZN9CActionAI8InstanceEvE10s_ActionAI@@Base-0x4e38>
   79047:	41 0f b6 04 24       	movzx  eax,BYTE PTR [r12]
   7904c:	84 c0                	test   al,al
   7904e:	0f 84 ec 00 00 00    	je     79140 <_ZN5CUnit4DoAIEv@@Base+0x1e0>
   79054:	48 8b 2d 8d 21 0e 00 	mov    rbp,QWORD PTR [rip+0xe218d]        # 15b1e8 <_ZZN9CActionAI8InstanceEvE10s_ActionAI@@Base-0x4818>
   7905b:	48 89 de             	mov    rsi,rbx
   7905e:	48 89 ef             	mov    rdi,rbp
   79061:	e8 ea 77 fc ff       	call   40850 <_ZN9CActionAI12UnitMainCoreEP5CUnit@plt>
   79066:	8b 43 64             	mov    eax,DWORD PTR [rbx+0x64]
   79069:	83 f8 10             	cmp    eax,0x10
   7906c:	0f 85 24 ff ff ff    	jne    78f96 <_ZN5CUnit4DoAIEv@@Base+0x36>
   79072:	f3 0f 10 83 58 03 00 	movss  xmm0,DWORD PTR [rbx+0x358]
   79079:	00 
   7907a:	0f 2e 83 54 03 00 00 	ucomiss xmm0,DWORD PTR [rbx+0x354]
   79081:	0f 82 81 00 00 00    	jb     79108 <_ZN5CUnit4DoAIEv@@Base+0x1a8>
   79087:	c6 83 5c 03 00 00 00 	mov    BYTE PTR [rbx+0x35c],0x0
   7908e:	48 89 df             	mov    rdi,rbx
   79091:	c7 83 58 03 00 00 00 	mov    DWORD PTR [rbx+0x358],0x0
   79098:	00 00 00 
   7909b:	e8 c0 77 fc ff       	call   40860 <_ZN5CUnit6AttackEv@plt>
   790a0:	0f b6 43 70          	movzx  eax,BYTE PTR [rbx+0x70]
   790a4:	3b 43 10             	cmp    eax,DWORD PTR [rbx+0x10]
   790a7:	7c 7f                	jl     79128 <_ZN5CUnit4DoAIEv@@Base+0x1c8>
   790a9:	0f 8e 0f ff ff ff    	jle    78fbe <_ZN5CUnit4DoAIEv@@Base+0x5e>
   790af:	c7 83 1c 03 00 00 00 	mov    DWORD PTR [rbx+0x31c],0x3f800000
   790b6:	00 80 3f 
   790b9:	e9 00 ff ff ff       	jmp    78fbe <_ZN5CUnit4DoAIEv@@Base+0x5e>
   790be:	66 90                	xchg   ax,ax
   790c0:	83 7b 50 01          	cmp    DWORD PTR [rbx+0x50],0x1
   790c4:	0f 84 e6 00 00 00    	je     791b0 <_ZN5CUnit4DoAIEv@@Base+0x250>
   790ca:	0f b6 43 71          	movzx  eax,BYTE PTR [rbx+0x71]
   790ce:	31 f6                	xor    esi,esi
   790d0:	f3 0f 10 15 80 d7 0a 	movss  xmm2,DWORD PTR [rip+0xad780]        # 126858 <__cxa_current_exception_type@@Base+0x8828>
   790d7:	00 
   790d8:	8d 04 80             	lea    eax,[rax+rax*4]
   790db:	c1 e0 02             	shl    eax,0x2
   790de:	f3 0f 2a c8          	cvtsi2ss xmm1,eax
   790e2:	0f b6 43 70          	movzx  eax,BYTE PTR [rbx+0x70]
   790e6:	8d 04 80             	lea    eax,[rax+rax*4]
   790e9:	f3 0f 58 ca          	addss  xmm1,xmm2
   790ed:	c1 e0 02             	shl    eax,0x2
   790f0:	f3 0f 2a c0          	cvtsi2ss xmm0,eax
   790f4:	f3 0f 58 c2          	addss  xmm0,xmm2
   790f8:	48 89 df             	mov    rdi,rbx
   790fb:	5b                   	pop    rbx
   790fc:	5d                   	pop    rbp
   790fd:	41 5c                	pop    r12
   790ff:	e9 6c 49 fc ff       	jmp    3da70 <_ZN5CUnit6MoveToEffb@plt>
   79104:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
   79108:	c6 83 5c 03 00 00 01 	mov    BYTE PTR [rbx+0x35c],0x1
   7910f:	be 01 00 00 00       	mov    esi,0x1
   79114:	48 89 df             	mov    rdi,rbx
   79117:	e8 54 68 fc ff       	call   3f970 <_ZN5CUnit11ChangeStateE10UNIT_STATE@plt>
   7911c:	e9 7f ff ff ff       	jmp    790a0 <_ZN5CUnit4DoAIEv@@Base+0x140>
   79121:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
   79128:	c7 83 1c 03 00 00 00 	mov    DWORD PTR [rbx+0x31c],0xbf800000
   7912f:	00 80 bf 
   79132:	e9 87 fe ff ff       	jmp    78fbe <_ZN5CUnit4DoAIEv@@Base+0x5e>
   79137:	90                   	nop
   79138:	be 01 00 00 00       	mov    esi,0x1
   7913d:	eb b9                	jmp    790f8 <_ZN5CUnit4DoAIEv@@Base+0x198>
   7913f:	90                   	nop
   79140:	4c 89 e7             	mov    rdi,r12
   79143:	e8 58 49 fc ff       	call   3daa0 <__cxa_guard_acquire@plt>
   79148:	48 8b 2d 99 20 0e 00 	mov    rbp,QWORD PTR [rip+0xe2099]        # 15b1e8 <_ZZN9CActionAI8InstanceEvE10s_ActionAI@@Base-0x4818>
   7914f:	85 c0                	test   eax,eax
   79151:	0f 84 04 ff ff ff    	je     7905b <_ZN5CUnit4DoAIEv@@Base+0xfb>
   79157:	48 c7 45 00 00 00 00 	mov    QWORD PTR [rbp+0x0],0x0
   7915e:	00 
   7915f:	4c 89 e7             	mov    rdi,r12
   79162:	48 c7 45 08 00 00 00 	mov    QWORD PTR [rbp+0x8],0x0
   79169:	00 
   7916a:	48 c7 45 10 00 00 00 	mov    QWORD PTR [rbp+0x10],0x0
   79171:	00 
   79172:	c7 45 48 00 00 00 00 	mov    DWORD PTR [rbp+0x48],0x0
   79179:	c6 85 f0 03 00 00 00 	mov    BYTE PTR [rbp+0x3f0],0x0
   79180:	e8 2b 49 fc ff       	call   3dab0 <__cxa_guard_release@plt>
   79185:	48 8b 3d 64 20 0e 00 	mov    rdi,QWORD PTR [rip+0xe2064]        # 15b1f0 <_ZN9CActionAID1Ev@@Base+0x113280>
   7918c:	48 8d 15 6d 5e 0e 00 	lea    rdx,[rip+0xe5e6d]        # 15f000 <_ZTVN10__cxxabiv119__foreign_exceptionE@@Base+0x42c0>
   79193:	48 89 ee             	mov    rsi,rbp
   79196:	e8 85 3c fc ff       	call   3ce20 <__cxa_atexit@plt>
   7919b:	e9 bb fe ff ff       	jmp    7905b <_ZN5CUnit4DoAIEv@@Base+0xfb>
   791a0:	be 00 10 00 00       	mov    esi,0x1000
   791a5:	e9 23 fe ff ff       	jmp    78fcd <_ZN5CUnit4DoAIEv@@Base+0x6d>
   791aa:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
   791b0:	e8 0b 45 fc ff       	call   3d6c0 <_ZN14CObjectManager8InstanceEv@plt>
   791b5:	8b 90 d4 00 00 00    	mov    edx,DWORD PTR [rax+0xd4]
   791bb:	48 8b 83 20 04 00 00 	mov    rax,QWORD PTR [rbx+0x420]
   791c2:	85 d2                	test   edx,edx
   791c4:	7e 4a                	jle    79210 <_ZN5CUnit4DoAIEv@@Base+0x2b0>
   791c6:	f3 0f 10 05 c2 d8 0a 	movss  xmm0,DWORD PTR [rip+0xad8c2]        # 126a90 <__cxa_current_exception_type@@Base+0x8a60>
   791cd:	00 
   791ce:	48 89 df             	mov    rdi,rbx
   791d1:	f3 0f 59 40 28       	mulss  xmm0,DWORD PTR [rax+0x28]
   791d6:	e8 e5 75 fc ff       	call   407c0 <_ZN5CUnit12SetMoveSpeedEf@plt>
   791db:	e9 ea fe ff ff       	jmp    790ca <_ZN5CUnit4DoAIEv@@Base+0x16a>
   791e0:	e8 db 44 fc ff       	call   3d6c0 <_ZN14CObjectManager8InstanceEv@plt>
   791e5:	8b 80 d4 00 00 00    	mov    eax,DWORD PTR [rax+0xd4]
   791eb:	85 c0                	test   eax,eax
   791ed:	48 8b 83 20 04 00 00 	mov    rax,QWORD PTR [rbx+0x420]
   791f4:	7e 2c                	jle    79222 <_ZN5CUnit4DoAIEv@@Base+0x2c2>
   791f6:	f3 0f 10 05 92 d8 0a 	movss  xmm0,DWORD PTR [rip+0xad892]        # 126a90 <__cxa_current_exception_type@@Base+0x8a60>
   791fd:	00 
   791fe:	48 89 df             	mov    rdi,rbx
   79201:	f3 0f 59 40 28       	mulss  xmm0,DWORD PTR [rax+0x28]
   79206:	e8 b5 75 fc ff       	call   407c0 <_ZN5CUnit12SetMoveSpeedEf@plt>
   7920b:	e9 da fd ff ff       	jmp    78fea <_ZN5CUnit4DoAIEv@@Base+0x8a>
   79210:	f3 0f 10 40 28       	movss  xmm0,DWORD PTR [rax+0x28]
   79215:	48 89 df             	mov    rdi,rbx
   79218:	e8 a3 75 fc ff       	call   407c0 <_ZN5CUnit12SetMoveSpeedEf@plt>
   7921d:	e9 a8 fe ff ff       	jmp    790ca <_ZN5CUnit4DoAIEv@@Base+0x16a>
   79222:	f3 0f 10 40 28       	movss  xmm0,DWORD PTR [rax+0x28]
   79227:	48 89 df             	mov    rdi,rbx
   7922a:	e8 91 75 fc ff       	call   407c0 <_ZN5CUnit12SetMoveSpeedEf@plt>
   7922f:	e9 b6 fd ff ff       	jmp    78fea <_ZN5CUnit4DoAIEv@@Base+0x8a>
