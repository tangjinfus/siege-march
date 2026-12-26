
apk/lib/x86_64/libfortress-under-siege.so:     file format elf64-x86-64


Disassembly of section .text:

000000000007d100 <_ZN9CActionAI16GeneralOffensiveEP5CUnit@@Base>:
   7d100:	41 55                	push   r13
   7d102:	41 54                	push   r12
   7d104:	55                   	push   rbp
   7d105:	53                   	push   rbx
   7d106:	48 8d 64 24 f8       	lea    rsp,[rsp-0x8]
   7d10b:	0f b6 46 72          	movzx  eax,BYTE PTR [rsi+0x72]
   7d10f:	44 0f b6 66 73       	movzx  r12d,BYTE PTR [rsi+0x73]
   7d114:	89 c2                	mov    edx,eax
   7d116:	89 c5                	mov    ebp,eax
   7d118:	2b 97 10 04 00 00    	sub    edx,DWORD PTR [rdi+0x410]
   7d11e:	83 c2 01             	add    edx,0x1
   7d121:	83 fa 02             	cmp    edx,0x2
   7d124:	77 16                	ja     7d13c <_ZN9CActionAI16GeneralOffensiveEP5CUnit@@Base+0x3c>
   7d126:	41 0f b6 d4          	movzx  edx,r12b
   7d12a:	2b 97 14 04 00 00    	sub    edx,DWORD PTR [rdi+0x414]
   7d130:	83 c2 01             	add    edx,0x1
   7d133:	83 fa 02             	cmp    edx,0x2
   7d136:	0f 86 44 01 00 00    	jbe    7d280 <_ZN9CActionAI16GeneralOffensiveEP5CUnit@@Base+0x180>
   7d13c:	f3 0f 2a 8f 00 04 00 	cvtsi2ss xmm1,DWORD PTR [rdi+0x400]
   7d143:	00 
   7d144:	48 89 f3             	mov    rbx,rsi
   7d147:	f3 0f 2a c0          	cvtsi2ss xmm0,eax
   7d14b:	49 89 fd             	mov    r13,rdi
   7d14e:	f3 0f 5e c1          	divss  xmm0,xmm1
   7d152:	0f 57 c9             	xorps  xmm1,xmm1
   7d155:	0f 2e c1             	ucomiss xmm0,xmm1
   7d158:	0f 8a 32 01 00 00    	jp     7d290 <_ZN9CActionAI16GeneralOffensiveEP5CUnit@@Base+0x190>
   7d15e:	b8 00 00 00 00       	mov    eax,0x0
   7d163:	0f 85 27 01 00 00    	jne    7d290 <_ZN9CActionAI16GeneralOffensiveEP5CUnit@@Base+0x190>
   7d169:	83 7b 50 01          	cmp    DWORD PTR [rbx+0x50],0x1
   7d16d:	ba 00 00 00 00       	mov    edx,0x0
   7d172:	0f 44 c2             	cmove  eax,edx
   7d175:	48 8b 93 20 04 00 00 	mov    rdx,QWORD PTR [rbx+0x420]
   7d17c:	8b 52 4c             	mov    edx,DWORD PTR [rdx+0x4c]
   7d17f:	83 fa 01             	cmp    edx,0x1
   7d182:	0f 84 50 01 00 00    	je     7d2d8 <_ZN9CActionAI16GeneralOffensiveEP5CUnit@@Base+0x1d8>
   7d188:	83 fa 02             	cmp    edx,0x2
   7d18b:	0f 84 5f 01 00 00    	je     7d2f0 <_ZN9CActionAI16GeneralOffensiveEP5CUnit@@Base+0x1f0>
   7d191:	83 fa 03             	cmp    edx,0x3
   7d194:	0f 84 7e 01 00 00    	je     7d318 <_ZN9CActionAI16GeneralOffensiveEP5CUnit@@Base+0x218>
   7d19a:	84 c0                	test   al,al
   7d19c:	0f 84 de 00 00 00    	je     7d280 <_ZN9CActionAI16GeneralOffensiveEP5CUnit@@Base+0x180>
   7d1a2:	83 7b 68 ff          	cmp    DWORD PTR [rbx+0x68],0xffffffff
   7d1a6:	0f 85 d4 00 00 00    	jne    7d280 <_ZN9CActionAI16GeneralOffensiveEP5CUnit@@Base+0x180>
   7d1ac:	41 80 bd 10 06 00 00 	cmp    BYTE PTR [r13+0x610],0x0
   7d1b3:	00 
   7d1b4:	0f 84 46 01 00 00    	je     7d300 <_ZN9CActionAI16GeneralOffensiveEP5CUnit@@Base+0x200>
   7d1ba:	41 8b 8d 14 04 00 00 	mov    ecx,DWORD PTR [r13+0x414]
   7d1c1:	48 89 de             	mov    rsi,rbx
   7d1c4:	41 8b 95 10 04 00 00 	mov    edx,DWORD PTR [r13+0x410]
   7d1cb:	4c 89 ef             	mov    rdi,r13
   7d1ce:	e8 cd 3b fc ff       	call   40da0 <_ZN9CActionAI12UnitFindRoadEP5CUnitii@plt>
   7d1d3:	83 f8 ff             	cmp    eax,0xffffffff
   7d1d6:	0f 84 24 01 00 00    	je     7d300 <_ZN9CActionAI16GeneralOffensiveEP5CUnit@@Base+0x200>
   7d1dc:	48 8b 83 20 04 00 00 	mov    rax,QWORD PTR [rbx+0x420]
   7d1e3:	8b 40 4c             	mov    eax,DWORD PTR [rax+0x4c]
   7d1e6:	83 f8 01             	cmp    eax,0x1
   7d1e9:	0f 84 aa 01 00 00    	je     7d399 <_ZN9CActionAI16GeneralOffensiveEP5CUnit@@Base+0x299>
   7d1ef:	83 f8 02             	cmp    eax,0x2
   7d1f2:	0f 84 06 02 00 00    	je     7d3fe <_ZN9CActionAI16GeneralOffensiveEP5CUnit@@Base+0x2fe>
   7d1f8:	83 f8 03             	cmp    eax,0x3
   7d1fb:	0f 84 62 02 00 00    	je     7d463 <_ZN9CActionAI16GeneralOffensiveEP5CUnit@@Base+0x363>
   7d201:	83 f8 04             	cmp    eax,0x4
   7d204:	75 7a                	jne    7d280 <_ZN9CActionAI16GeneralOffensiveEP5CUnit@@Base+0x180>
   7d206:	41 8b 4d 18          	mov    ecx,DWORD PTR [r13+0x18]
   7d20a:	41 8b 85 14 04 00 00 	mov    eax,DWORD PTR [r13+0x414]
   7d211:	41 8b 95 10 04 00 00 	mov    edx,DWORD PTR [r13+0x410]
   7d218:	41 c6 45 38 00       	mov    BYTE PTR [r13+0x38],0x0
   7d21d:	85 c9                	test   ecx,ecx
   7d21f:	41 c7 45 34 02 00 00 	mov    DWORD PTR [r13+0x34],0x2
   7d226:	00 
   7d227:	41 c7 45 30 01 00 00 	mov    DWORD PTR [r13+0x30],0x1
   7d22e:	00 
   7d22f:	41 88 6d 3c          	mov    BYTE PTR [r13+0x3c],bpl
   7d233:	45 88 65 3d          	mov    BYTE PTR [r13+0x3d],r12b
   7d237:	41 88 45 3b          	mov    BYTE PTR [r13+0x3b],al
   7d23b:	49 c7 45 40 00 00 00 	mov    QWORD PTR [r13+0x40],0x0
   7d242:	00 
   7d243:	41 c6 45 39 00       	mov    BYTE PTR [r13+0x39],0x0
   7d248:	41 88 55 3a          	mov    BYTE PTR [r13+0x3a],dl
   7d24c:	7f 32                	jg     7d280 <_ZN9CActionAI16GeneralOffensiveEP5CUnit@@Base+0x180>
   7d24e:	41 c6 45 20 00       	mov    BYTE PTR [r13+0x20],0x0
   7d253:	41 c7 45 1c 02 00 00 	mov    DWORD PTR [r13+0x1c],0x2
   7d25a:	00 
   7d25b:	41 c7 45 18 01 00 00 	mov    DWORD PTR [r13+0x18],0x1
   7d262:	00 
   7d263:	41 88 6d 24          	mov    BYTE PTR [r13+0x24],bpl
   7d267:	45 88 65 25          	mov    BYTE PTR [r13+0x25],r12b
   7d26b:	41 88 55 22          	mov    BYTE PTR [r13+0x22],dl
   7d26f:	41 88 45 23          	mov    BYTE PTR [r13+0x23],al
   7d273:	49 c7 45 28 00 00 00 	mov    QWORD PTR [r13+0x28],0x0
   7d27a:	00 
   7d27b:	41 c6 45 21 00       	mov    BYTE PTR [r13+0x21],0x0
   7d280:	48 8d 64 24 08       	lea    rsp,[rsp+0x8]
   7d285:	5b                   	pop    rbx
   7d286:	5d                   	pop    rbp
   7d287:	41 5c                	pop    r12
   7d289:	41 5d                	pop    r13
   7d28b:	c3                   	ret
   7d28c:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
   7d290:	0f 2e c1             	ucomiss xmm0,xmm1
   7d293:	76 13                	jbe    7d2a8 <_ZN9CActionAI16GeneralOffensiveEP5CUnit@@Base+0x1a8>
   7d295:	f3 0f 10 0d bb 97 0a 	movss  xmm1,DWORD PTR [rip+0xa97bb]        # 126a58 <__cxa_current_exception_type@@Base+0x8a28>
   7d29c:	00 
   7d29d:	31 c0                	xor    eax,eax
   7d29f:	0f 2e c8             	ucomiss xmm1,xmm0
   7d2a2:	0f 83 c1 fe ff ff    	jae    7d169 <_ZN9CActionAI16GeneralOffensiveEP5CUnit@@Base+0x69>
   7d2a8:	0f 2e 05 a9 97 0a 00 	ucomiss xmm0,DWORD PTR [rip+0xa97a9]        # 126a58 <__cxa_current_exception_type@@Base+0x8a28>
   7d2af:	76 77                	jbe    7d328 <_ZN9CActionAI16GeneralOffensiveEP5CUnit@@Base+0x228>
   7d2b1:	f3 0f 10 0d 5b 97 0a 	movss  xmm1,DWORD PTR [rip+0xa975b]        # 126a14 <__cxa_current_exception_type@@Base+0x89e4>
   7d2b8:	00 
   7d2b9:	0f 2e c8             	ucomiss xmm1,xmm0
   7d2bc:	72 6a                	jb     7d328 <_ZN9CActionAI16GeneralOffensiveEP5CUnit@@Base+0x228>
   7d2be:	e8 7d 10 fc ff       	call   3e340 <rand@plt>
   7d2c3:	83 e0 01             	and    eax,0x1
   7d2c6:	83 f0 01             	xor    eax,0x1
   7d2c9:	83 e0 01             	and    eax,0x1
   7d2cc:	e9 98 fe ff ff       	jmp    7d169 <_ZN9CActionAI16GeneralOffensiveEP5CUnit@@Base+0x69>
   7d2d1:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
   7d2d8:	41 83 7d 18 45       	cmp    DWORD PTR [r13+0x18],0x45
   7d2dd:	0f 8e b7 fe ff ff    	jle    7d19a <_ZN9CActionAI16GeneralOffensiveEP5CUnit@@Base+0x9a>
   7d2e3:	48 8d 64 24 08       	lea    rsp,[rsp+0x8]
   7d2e8:	5b                   	pop    rbx
   7d2e9:	5d                   	pop    rbp
   7d2ea:	41 5c                	pop    r12
   7d2ec:	41 5d                	pop    r13
   7d2ee:	c3                   	ret
   7d2ef:	90                   	nop
   7d2f0:	41 83 7d 18 22       	cmp    DWORD PTR [r13+0x18],0x22
   7d2f5:	7f 89                	jg     7d280 <_ZN9CActionAI16GeneralOffensiveEP5CUnit@@Base+0x180>
   7d2f7:	e9 9e fe ff ff       	jmp    7d19a <_ZN9CActionAI16GeneralOffensiveEP5CUnit@@Base+0x9a>
   7d2fc:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
   7d300:	48 8d 64 24 08       	lea    rsp,[rsp+0x8]
   7d305:	48 89 de             	mov    rsi,rbx
   7d308:	5b                   	pop    rbx
   7d309:	4c 89 ef             	mov    rdi,r13
   7d30c:	5d                   	pop    rbp
   7d30d:	41 5c                	pop    r12
   7d30f:	41 5d                	pop    r13
   7d311:	e9 9a 3a fc ff       	jmp    40db0 <_ZN9CActionAI12UnitFindWallEP5CUnit@plt>
   7d316:	66 90                	xchg   ax,ax
   7d318:	41 83 7d 18 09       	cmp    DWORD PTR [r13+0x18],0x9
   7d31d:	0f 8f 5d ff ff ff    	jg     7d280 <_ZN9CActionAI16GeneralOffensiveEP5CUnit@@Base+0x180>
   7d323:	e9 72 fe ff ff       	jmp    7d19a <_ZN9CActionAI16GeneralOffensiveEP5CUnit@@Base+0x9a>
   7d328:	0f 2e 05 e5 96 0a 00 	ucomiss xmm0,DWORD PTR [rip+0xa96e5]        # 126a14 <__cxa_current_exception_type@@Base+0x89e4>
   7d32f:	76 37                	jbe    7d368 <_ZN9CActionAI16GeneralOffensiveEP5CUnit@@Base+0x268>
   7d331:	f3 0f 10 0d 5f 97 0a 	movss  xmm1,DWORD PTR [rip+0xa975f]        # 126a98 <__cxa_current_exception_type@@Base+0x8a68>
   7d338:	00 
   7d339:	0f 2e c8             	ucomiss xmm1,xmm0
   7d33c:	72 2a                	jb     7d368 <_ZN9CActionAI16GeneralOffensiveEP5CUnit@@Base+0x268>
   7d33e:	e8 fd 0f fc ff       	call   3e340 <rand@plt>
   7d343:	ba 1f 85 eb 51       	mov    edx,0x51eb851f
   7d348:	89 c1                	mov    ecx,eax
   7d34a:	f7 ea                	imul   edx
   7d34c:	89 c8                	mov    eax,ecx
   7d34e:	c1 f8 1f             	sar    eax,0x1f
   7d351:	c1 fa 05             	sar    edx,0x5
   7d354:	29 c2                	sub    edx,eax
   7d356:	6b d2 64             	imul   edx,edx,0x64
   7d359:	29 d1                	sub    ecx,edx
   7d35b:	83 f9 14             	cmp    ecx,0x14
   7d35e:	0f 9f c0             	setg   al
   7d361:	e9 03 fe ff ff       	jmp    7d169 <_ZN9CActionAI16GeneralOffensiveEP5CUnit@@Base+0x69>
   7d366:	66 90                	xchg   ax,ax
   7d368:	0f 2e 05 29 97 0a 00 	ucomiss xmm0,DWORD PTR [rip+0xa9729]        # 126a98 <__cxa_current_exception_type@@Base+0x8a68>
   7d36f:	0f 97 c0             	seta   al
   7d372:	76 0d                	jbe    7d381 <_ZN9CActionAI16GeneralOffensiveEP5CUnit@@Base+0x281>
   7d374:	f3 0f 10 0d f4 94 0a 	movss  xmm1,DWORD PTR [rip+0xa94f4]        # 126870 <__cxa_current_exception_type@@Base+0x8840>
   7d37b:	00 
   7d37c:	0f 2e c8             	ucomiss xmm1,xmm0
   7d37f:	73 bd                	jae    7d33e <_ZN9CActionAI16GeneralOffensiveEP5CUnit@@Base+0x23e>
   7d381:	f3 0f 10 0d bb 94 0a 	movss  xmm1,DWORD PTR [rip+0xa94bb]        # 126844 <__cxa_current_exception_type@@Base+0x8814>
   7d388:	00 
   7d389:	0f 2e c8             	ucomiss xmm1,xmm0
   7d38c:	72 04                	jb     7d392 <_ZN9CActionAI16GeneralOffensiveEP5CUnit@@Base+0x292>
   7d38e:	84 c0                	test   al,al
   7d390:	75 ac                	jne    7d33e <_ZN9CActionAI16GeneralOffensiveEP5CUnit@@Base+0x23e>
   7d392:	31 c0                	xor    eax,eax
   7d394:	e9 d0 fd ff ff       	jmp    7d169 <_ZN9CActionAI16GeneralOffensiveEP5CUnit@@Base+0x69>
   7d399:	41 8b 85 14 04 00 00 	mov    eax,DWORD PTR [r13+0x414]
   7d3a0:	41 83 7d 18 45       	cmp    DWORD PTR [r13+0x18],0x45
   7d3a5:	41 8b 95 10 04 00 00 	mov    edx,DWORD PTR [r13+0x410]
   7d3ac:	41 c6 45 38 00       	mov    BYTE PTR [r13+0x38],0x0
   7d3b1:	41 c7 45 34 02 00 00 	mov    DWORD PTR [r13+0x34],0x2
   7d3b8:	00 
   7d3b9:	41 c7 45 30 46 00 00 	mov    DWORD PTR [r13+0x30],0x46
   7d3c0:	00 
   7d3c1:	41 88 6d 3c          	mov    BYTE PTR [r13+0x3c],bpl
   7d3c5:	45 88 65 3d          	mov    BYTE PTR [r13+0x3d],r12b
   7d3c9:	41 88 45 3b          	mov    BYTE PTR [r13+0x3b],al
   7d3cd:	49 c7 45 40 00 00 00 	mov    QWORD PTR [r13+0x40],0x0
   7d3d4:	00 
   7d3d5:	41 c6 45 39 00       	mov    BYTE PTR [r13+0x39],0x0
   7d3da:	41 88 55 3a          	mov    BYTE PTR [r13+0x3a],dl
   7d3de:	0f 8f 9c fe ff ff    	jg     7d280 <_ZN9CActionAI16GeneralOffensiveEP5CUnit@@Base+0x180>
   7d3e4:	41 c6 45 20 00       	mov    BYTE PTR [r13+0x20],0x0
   7d3e9:	41 c7 45 1c 02 00 00 	mov    DWORD PTR [r13+0x1c],0x2
   7d3f0:	00 
   7d3f1:	41 c7 45 18 46 00 00 	mov    DWORD PTR [r13+0x18],0x46
   7d3f8:	00 
   7d3f9:	e9 65 fe ff ff       	jmp    7d263 <_ZN9CActionAI16GeneralOffensiveEP5CUnit@@Base+0x163>
   7d3fe:	41 8b 85 14 04 00 00 	mov    eax,DWORD PTR [r13+0x414]
   7d405:	41 83 7d 18 22       	cmp    DWORD PTR [r13+0x18],0x22
   7d40a:	41 8b 95 10 04 00 00 	mov    edx,DWORD PTR [r13+0x410]
   7d411:	41 c6 45 38 00       	mov    BYTE PTR [r13+0x38],0x0
   7d416:	41 c7 45 34 02 00 00 	mov    DWORD PTR [r13+0x34],0x2
   7d41d:	00 
   7d41e:	41 c7 45 30 23 00 00 	mov    DWORD PTR [r13+0x30],0x23
   7d425:	00 
   7d426:	41 88 6d 3c          	mov    BYTE PTR [r13+0x3c],bpl
   7d42a:	45 88 65 3d          	mov    BYTE PTR [r13+0x3d],r12b
   7d42e:	41 88 45 3b          	mov    BYTE PTR [r13+0x3b],al
   7d432:	49 c7 45 40 00 00 00 	mov    QWORD PTR [r13+0x40],0x0
   7d439:	00 
   7d43a:	41 c6 45 39 00       	mov    BYTE PTR [r13+0x39],0x0
   7d43f:	41 88 55 3a          	mov    BYTE PTR [r13+0x3a],dl
   7d443:	0f 8f 37 fe ff ff    	jg     7d280 <_ZN9CActionAI16GeneralOffensiveEP5CUnit@@Base+0x180>
   7d449:	41 c6 45 20 00       	mov    BYTE PTR [r13+0x20],0x0
   7d44e:	41 c7 45 1c 02 00 00 	mov    DWORD PTR [r13+0x1c],0x2
   7d455:	00 
   7d456:	41 c7 45 18 23 00 00 	mov    DWORD PTR [r13+0x18],0x23
   7d45d:	00 
   7d45e:	e9 00 fe ff ff       	jmp    7d263 <_ZN9CActionAI16GeneralOffensiveEP5CUnit@@Base+0x163>
   7d463:	41 8b 85 14 04 00 00 	mov    eax,DWORD PTR [r13+0x414]
   7d46a:	41 83 7d 18 09       	cmp    DWORD PTR [r13+0x18],0x9
   7d46f:	41 8b 95 10 04 00 00 	mov    edx,DWORD PTR [r13+0x410]
   7d476:	41 c6 45 38 00       	mov    BYTE PTR [r13+0x38],0x0
   7d47b:	41 c7 45 34 02 00 00 	mov    DWORD PTR [r13+0x34],0x2
   7d482:	00 
   7d483:	41 c7 45 30 0a 00 00 	mov    DWORD PTR [r13+0x30],0xa
   7d48a:	00 
   7d48b:	41 88 6d 3c          	mov    BYTE PTR [r13+0x3c],bpl
   7d48f:	45 88 65 3d          	mov    BYTE PTR [r13+0x3d],r12b
   7d493:	41 88 45 3b          	mov    BYTE PTR [r13+0x3b],al
   7d497:	49 c7 45 40 00 00 00 	mov    QWORD PTR [r13+0x40],0x0
   7d49e:	00 
   7d49f:	41 c6 45 39 00       	mov    BYTE PTR [r13+0x39],0x0
   7d4a4:	41 88 55 3a          	mov    BYTE PTR [r13+0x3a],dl
   7d4a8:	0f 8f d2 fd ff ff    	jg     7d280 <_ZN9CActionAI16GeneralOffensiveEP5CUnit@@Base+0x180>
   7d4ae:	41 c6 45 20 00       	mov    BYTE PTR [r13+0x20],0x0
   7d4b3:	41 c7 45 1c 02 00 00 	mov    DWORD PTR [r13+0x1c],0x2
   7d4ba:	00 
   7d4bb:	41 c7 45 18 0a 00 00 	mov    DWORD PTR [r13+0x18],0xa
   7d4c2:	00 
   7d4c3:	e9 9b fd ff ff       	jmp    7d263 <_ZN9CActionAI16GeneralOffensiveEP5CUnit@@Base+0x163>
   7d4c8:	0f 1f 84 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]
   7d4cf:	00 
