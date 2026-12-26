
apk/lib/x86_64/libfortress-under-siege.so:     file format elf64-x86-64


Disassembly of section .text:

0000000000080040 <_ZN9CActionAI12UnitMainCoreEP5CUnit@@Base>:
   80040:	41 57                	push   r15
   80042:	41 56                	push   r14
   80044:	41 55                	push   r13
   80046:	41 54                	push   r12
   80048:	55                   	push   rbp
   80049:	48 89 fd             	mov    rbp,rdi
   8004c:	53                   	push   rbx
   8004d:	48 89 f3             	mov    rbx,rsi
   80050:	48 8d 64 24 d8       	lea    rsp,[rsp-0x28]
   80055:	44 8b 66 10          	mov    r12d,DWORD PTR [rsi+0x10]
   80059:	83 7e 50 01          	cmp    DWORD PTR [rsi+0x50],0x1
   8005d:	44 8b 6e 14          	mov    r13d,DWORD PTR [rsi+0x14]
   80061:	44 88 66 72          	mov    BYTE PTR [rsi+0x72],r12b
   80065:	44 88 6e 73          	mov    BYTE PTR [rsi+0x73],r13b
   80069:	74 54                	je     800bf <_ZN9CActionAI12UnitMainCoreEP5CUnit@@Base+0x7f>
   8006b:	44 8b bf 1c 04 00 00 	mov    r15d,DWORD PTR [rdi+0x41c]
   80072:	44 8b b7 18 04 00 00 	mov    r14d,DWORD PTR [rdi+0x418]
   80079:	e8 d2 0c fc ff       	call   40d50 <_ZN11CPathFinder8InstanceEv@plt>
   8007e:	48 89 c7             	mov    rdi,rax
   80081:	41 0f b6 d5          	movzx  edx,r13b
   80085:	41 0f b6 f4          	movzx  esi,r12b
   80089:	45 89 f8             	mov    r8d,r15d
   8008c:	44 89 f1             	mov    ecx,r14d
   8008f:	e8 ec 0c fc ff       	call   40d80 <_ZN11CPathFinder11GetDistanceEiiii@plt>
   80094:	f3 0f 2a c0          	cvtsi2ss xmm0,eax
   80098:	f3 0f 10 4b 40       	movss  xmm1,DWORD PTR [rbx+0x40]
   8009d:	0f 2e c8             	ucomiss xmm1,xmm0
   800a0:	0f 86 d2 01 00 00    	jbe    80278 <_ZN9CActionAI12UnitMainCoreEP5CUnit@@Base+0x238>
   800a6:	8b 83 d8 02 00 00    	mov    eax,DWORD PTR [rbx+0x2d8]
   800ac:	83 e8 04             	sub    eax,0x4
   800af:	83 f8 01             	cmp    eax,0x1
   800b2:	0f 87 c0 01 00 00    	ja     80278 <_ZN9CActionAI12UnitMainCoreEP5CUnit@@Base+0x238>
   800b8:	c7 45 48 00 00 00 00 	mov    DWORD PTR [rbp+0x48],0x0
   800bf:	8b 43 64             	mov    eax,DWORD PTR [rbx+0x64]
   800c2:	c7 45 18 ff ff ff ff 	mov    DWORD PTR [rbp+0x18],0xffffffff
   800c9:	c7 45 1c 00 00 00 00 	mov    DWORD PTR [rbp+0x1c],0x0
   800d0:	48 c7 45 28 00 00 00 	mov    QWORD PTR [rbp+0x28],0x0
   800d7:	00 
   800d8:	8d 50 fe             	lea    edx,[rax-0x2]
   800db:	c6 45 20 00          	mov    BYTE PTR [rbp+0x20],0x0
   800df:	83 e2 fd             	and    edx,0xfffffffd
   800e2:	c6 45 21 00          	mov    BYTE PTR [rbp+0x21],0x0
   800e6:	0f 85 3c 03 00 00    	jne    80428 <_ZN9CActionAI12UnitMainCoreEP5CUnit@@Base+0x3e8>
   800ec:	8b 4b 68             	mov    ecx,DWORD PTR [rbx+0x68]
   800ef:	83 f9 ff             	cmp    ecx,0xffffffff
   800f2:	0f 84 08 01 00 00    	je     80200 <_ZN9CActionAI12UnitMainCoreEP5CUnit@@Base+0x1c0>
   800f8:	8b 53 60             	mov    edx,DWORD PTR [rbx+0x60]
   800fb:	83 fa 63             	cmp    edx,0x63
   800fe:	0f 8f 9c 06 00 00    	jg     807a0 <_ZN9CActionAI12UnitMainCoreEP5CUnit@@Base+0x760>
   80104:	8d 72 c3             	lea    esi,[rdx-0x3d]
   80107:	83 fe 26             	cmp    esi,0x26
   8010a:	0f 87 00 08 00 00    	ja     80910 <_ZN9CActionAI12UnitMainCoreEP5CUnit@@Base+0x8d0>
   80110:	83 ea 02             	sub    edx,0x2
   80113:	48 63 73 6c          	movsxd rsi,DWORD PTR [rbx+0x6c]
   80117:	8d 7e 01             	lea    edi,[rsi+0x1]
   8011a:	89 7b 6c             	mov    DWORD PTR [rbx+0x6c],edi
   8011d:	39 f9                	cmp    ecx,edi
   8011f:	0f 8e 90 06 00 00    	jle    807b5 <_ZN9CActionAI12UnitMainCoreEP5CUnit@@Base+0x775>
   80125:	44 8b 6b 50          	mov    r13d,DWORD PTR [rbx+0x50]
   80129:	4c 8d 04 73          	lea    r8,[rbx+rsi*2]
   8012d:	41 0f b6 70 76       	movzx  esi,BYTE PTR [r8+0x76]
   80132:	44 0f b6 53 72       	movzx  r10d,BYTE PTR [rbx+0x72]
   80137:	44 0f b6 5b 73       	movzx  r11d,BYTE PTR [rbx+0x73]
   8013c:	41 83 fd 01          	cmp    r13d,0x1
   80140:	44 0f b6 63 70       	movzx  r12d,BYTE PTR [rbx+0x70]
   80145:	44 0f b6 f6          	movzx  r14d,sil
   80149:	44 0f b6 4b 71       	movzx  r9d,BYTE PTR [rbx+0x71]
   8014e:	45 0f b6 40 77       	movzx  r8d,BYTE PTR [r8+0x77]
   80153:	0f 84 07 08 00 00    	je     80960 <_ZN9CActionAI12UnitMainCoreEP5CUnit@@Base+0x920>
   80159:	44 3b b5 00 04 00 00 	cmp    r14d,DWORD PTR [rbp+0x400]
   80160:	0f 8d 52 07 00 00    	jge    808b8 <_ZN9CActionAI12UnitMainCoreEP5CUnit@@Base+0x878>
   80166:	41 0f b6 c8          	movzx  ecx,r8b
   8016a:	3b 8d 04 04 00 00    	cmp    ecx,DWORD PTR [rbp+0x404]
   80170:	0f 8d 42 07 00 00    	jge    808b8 <_ZN9CActionAI12UnitMainCoreEP5CUnit@@Base+0x878>
   80176:	48 8b 8d f8 03 00 00 	mov    rcx,QWORD PTR [rbp+0x3f8]
   8017d:	48 8d 3c b6          	lea    rdi,[rsi+rsi*4]
   80181:	4a 8b 0c c1          	mov    rcx,QWORD PTR [rcx+r8*8]
   80185:	48 8d 0c f9          	lea    rcx,[rcx+rdi*8]
   80189:	48 85 c9             	test   rcx,rcx
   8018c:	0f 84 56 0f 00 00    	je     810e8 <_ZN9CActionAI12UnitMainCoreEP5CUnit@@Base+0x10a8>
   80192:	48 8b 71 10          	mov    rsi,QWORD PTR [rcx+0x10]
   80196:	48 8d 79 10          	lea    rdi,[rcx+0x10]
   8019a:	48 39 fe             	cmp    rsi,rdi
   8019d:	0f 84 f6 0a 00 00    	je     80c99 <_ZN9CActionAI12UnitMainCoreEP5CUnit@@Base+0xc59>
   801a3:	48 8b 7e 10          	mov    rdi,QWORD PTR [rsi+0x10]
   801a7:	48 89 ce             	mov    rsi,rcx
   801aa:	44 3b 6f 50          	cmp    r13d,DWORD PTR [rdi+0x50]
   801ae:	74 0b                	je     801bb <_ZN9CActionAI12UnitMainCoreEP5CUnit@@Base+0x17b>
   801b0:	83 ea 32             	sub    edx,0x32
   801b3:	85 d2                	test   edx,edx
   801b5:	0f 8e d4 0a 00 00    	jle    80c8f <_ZN9CActionAI12UnitMainCoreEP5CUnit@@Base+0xc4f>
   801bb:	0f b6 49 20          	movzx  ecx,BYTE PTR [rcx+0x20]
   801bf:	80 bb 3e 04 00 00 00 	cmp    BYTE PTR [rbx+0x43e],0x0
   801c6:	0f 85 04 08 00 00    	jne    809d0 <_ZN9CActionAI12UnitMainCoreEP5CUnit@@Base+0x990>
   801cc:	8b 36                	mov    esi,DWORD PTR [rsi]
   801ce:	81 e6 00 08 00 00    	and    esi,0x800
   801d4:	75 04                	jne    801da <_ZN9CActionAI12UnitMainCoreEP5CUnit@@Base+0x19a>
   801d6:	84 c9                	test   cl,cl
   801d8:	75 26                	jne    80200 <_ZN9CActionAI12UnitMainCoreEP5CUnit@@Base+0x1c0>
   801da:	c6 45 20 01          	mov    BYTE PTR [rbp+0x20],0x1
   801de:	89 45 1c             	mov    DWORD PTR [rbp+0x1c],eax
   801e1:	89 55 18             	mov    DWORD PTR [rbp+0x18],edx
   801e4:	44 88 55 24          	mov    BYTE PTR [rbp+0x24],r10b
   801e8:	44 88 5d 25          	mov    BYTE PTR [rbp+0x25],r11b
   801ec:	44 88 65 22          	mov    BYTE PTR [rbp+0x22],r12b
   801f0:	44 88 4d 23          	mov    BYTE PTR [rbp+0x23],r9b
   801f4:	66 90                	xchg   ax,ax
   801f6:	66 2e 0f 1f 84 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
   801fd:	00 00 00 
   80200:	4c 8b 2d d9 af 0d 00 	mov    r13,QWORD PTR [rip+0xdafd9]        # 15b1e0 <_ZGVZN9CActionAI8InstanceEvE10s_ActionAI@@Base-0x4e38>
   80207:	41 0f b6 45 00       	movzx  eax,BYTE PTR [r13+0x0]
   8020c:	84 c0                	test   al,al
   8020e:	0f 84 e4 03 00 00    	je     805f8 <_ZN9CActionAI12UnitMainCoreEP5CUnit@@Base+0x5b8>
   80214:	4c 8b 25 cd af 0d 00 	mov    r12,QWORD PTR [rip+0xdafcd]        # 15b1e8 <_ZZN9CActionAI8InstanceEvE10s_ActionAI@@Base-0x4818>
   8021b:	48 89 de             	mov    rsi,rbx
   8021e:	4c 89 e7             	mov    rdi,r12
   80221:	e8 ea 0b fc ff       	call   40e10 <_ZN9CActionAI19PlayerNodeListOrderEP5CUnit@plt>
   80226:	8b 83 d8 02 00 00    	mov    eax,DWORD PTR [rbx+0x2d8]
   8022c:	83 f8 02             	cmp    eax,0x2
   8022f:	76 7f                	jbe    802b0 <_ZN9CActionAI12UnitMainCoreEP5CUnit@@Base+0x270>
   80231:	8d 50 fc             	lea    edx,[rax-0x4]
   80234:	83 fa 01             	cmp    edx,0x1
   80237:	0f 86 6b 06 00 00    	jbe    808a8 <_ZN9CActionAI12UnitMainCoreEP5CUnit@@Base+0x868>
   8023d:	83 f8 03             	cmp    eax,0x3
   80240:	0f 84 ba 06 00 00    	je     80900 <_ZN9CActionAI12UnitMainCoreEP5CUnit@@Base+0x8c0>
   80246:	83 f8 06             	cmp    eax,0x6
   80249:	0f 84 79 06 00 00    	je     808c8 <_ZN9CActionAI12UnitMainCoreEP5CUnit@@Base+0x888>
   8024f:	83 f8 09             	cmp    eax,0x9
   80252:	0f 84 68 07 00 00    	je     809c0 <_ZN9CActionAI12UnitMainCoreEP5CUnit@@Base+0x980>
   80258:	83 f8 0a             	cmp    eax,0xa
   8025b:	0f 84 4f 07 00 00    	je     809b0 <_ZN9CActionAI12UnitMainCoreEP5CUnit@@Base+0x970>
   80261:	83 f8 07             	cmp    eax,0x7
   80264:	0f 84 32 07 00 00    	je     8099c <_ZN9CActionAI12UnitMainCoreEP5CUnit@@Base+0x95c>
   8026a:	31 c0                	xor    eax,eax
   8026c:	e9 a2 01 00 00       	jmp    80413 <_ZN9CActionAI12UnitMainCoreEP5CUnit@@Base+0x3d3>
   80271:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
   80278:	8b 85 18 04 00 00    	mov    eax,DWORD PTR [rbp+0x418]
   8027e:	83 f8 ff             	cmp    eax,0xffffffff
   80281:	0f 84 31 fe ff ff    	je     800b8 <_ZN9CActionAI12UnitMainCoreEP5CUnit@@Base+0x78>
   80287:	0f b6 53 72          	movzx  edx,BYTE PTR [rbx+0x72]
   8028b:	39 c2                	cmp    edx,eax
   8028d:	0f 84 25 fe ff ff    	je     800b8 <_ZN9CActionAI12UnitMainCoreEP5CUnit@@Base+0x78>
   80293:	0f 8c 3f 06 00 00    	jl     808d8 <_ZN9CActionAI12UnitMainCoreEP5CUnit@@Base+0x898>
   80299:	0f 8e 20 fe ff ff    	jle    800bf <_ZN9CActionAI12UnitMainCoreEP5CUnit@@Base+0x7f>
   8029f:	c7 45 48 ff ff ff ff 	mov    DWORD PTR [rbp+0x48],0xffffffff
   802a6:	e9 14 fe ff ff       	jmp    800bf <_ZN9CActionAI12UnitMainCoreEP5CUnit@@Base+0x7f>
   802ab:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
   802b0:	48 89 de             	mov    rsi,rbx
   802b3:	48 89 ef             	mov    rdi,rbp
   802b6:	e8 65 0b fc ff       	call   40e20 <_ZN9CActionAI17FootMain_UnitCoreEP5CUnit@plt>
   802bb:	48 89 de             	mov    rsi,rbx
   802be:	48 89 ef             	mov    rdi,rbp
   802c1:	e8 6a 0b fc ff       	call   40e30 <_ZN9CActionAI12VoidSameGridEP5CUnit@plt>
   802c6:	48 89 de             	mov    rsi,rbx
   802c9:	48 89 ef             	mov    rdi,rbp
   802cc:	e8 6f 0b fc ff       	call   40e40 <_ZN9CActionAI12VoidGateGridEP5CUnit@plt>
   802d1:	48 89 de             	mov    rsi,rbx
   802d4:	48 89 ef             	mov    rdi,rbp
   802d7:	e8 74 0b fc ff       	call   40e50 <_ZN9CActionAI7RetreatEP5CUnit@plt>
   802dc:	8b 4b 68             	mov    ecx,DWORD PTR [rbx+0x68]
   802df:	83 f9 ff             	cmp    ecx,0xffffffff
   802e2:	0f 84 78 03 00 00    	je     80660 <_ZN9CActionAI12UnitMainCoreEP5CUnit@@Base+0x620>
   802e8:	44 0f b6 65 24       	movzx  r12d,BYTE PTR [rbp+0x24]
   802ed:	44 0f b6 7d 25       	movzx  r15d,BYTE PTR [rbp+0x25]
   802f2:	44 0f b6 55 22       	movzx  r10d,BYTE PTR [rbp+0x22]
   802f7:	44 0f b6 4d 23       	movzx  r9d,BYTE PTR [rbp+0x23]
   802fc:	44 3b a5 00 04 00 00 	cmp    r12d,DWORD PTR [rbp+0x400]
   80303:	4d 89 e5             	mov    r13,r12
   80306:	4d 89 fe             	mov    r14,r15
   80309:	0f b6 75 20          	movzx  esi,BYTE PTR [rbp+0x20]
   8030d:	44 89 d2             	mov    edx,r10d
   80310:	44 89 c8             	mov    eax,r9d
   80313:	7d 15                	jge    8032a <_ZN9CActionAI12UnitMainCoreEP5CUnit@@Base+0x2ea>
   80315:	44 39 bd 04 04 00 00 	cmp    DWORD PTR [rbp+0x404],r15d
   8031c:	7e 0c                	jle    8032a <_ZN9CActionAI12UnitMainCoreEP5CUnit@@Base+0x2ea>
   8031e:	45 0f b6 dd          	movzx  r11d,r13b
   80322:	4f 8d 1c 9b          	lea    r11,[r11+r11*4]
   80326:	4c 89 1c 24          	mov    QWORD PTR [rsp],r11
   8032a:	40 84 f6             	test   sil,sil
   8032d:	8b 75 1c             	mov    esi,DWORD PTR [rbp+0x1c]
   80330:	0f 84 42 01 00 00    	je     80478 <_ZN9CActionAI12UnitMainCoreEP5CUnit@@Base+0x438>
   80336:	8d 4e fe             	lea    ecx,[rsi-0x2]
   80339:	83 e1 fd             	and    ecx,0xfffffffd
   8033c:	0f 85 66 01 00 00    	jne    804a8 <_ZN9CActionAI12UnitMainCoreEP5CUnit@@Base+0x468>
   80342:	8b 45 18             	mov    eax,DWORD PTR [rbp+0x18]
   80345:	89 73 64             	mov    DWORD PTR [rbx+0x64],esi
   80348:	89 43 60             	mov    DWORD PTR [rbx+0x60],eax
   8034b:	48 8b 45 28          	mov    rax,QWORD PTR [rbp+0x28]
   8034f:	48 89 83 d0 02 00 00 	mov    QWORD PTR [rbx+0x2d0],rax
   80356:	48 63 43 6c          	movsxd rax,DWORD PTR [rbx+0x6c]
   8035a:	44 88 6b 72          	mov    BYTE PTR [rbx+0x72],r13b
   8035e:	44 88 73 73          	mov    BYTE PTR [rbx+0x73],r14b
   80362:	48 8d 04 43          	lea    rax,[rbx+rax*2]
   80366:	0f b6 50 74          	movzx  edx,BYTE PTR [rax+0x74]
   8036a:	88 53 70             	mov    BYTE PTR [rbx+0x70],dl
   8036d:	0f b6 40 75          	movzx  eax,BYTE PTR [rax+0x75]
   80371:	88 43 71             	mov    BYTE PTR [rbx+0x71],al
   80374:	8b b5 00 04 00 00    	mov    esi,DWORD PTR [rbp+0x400]
   8037a:	8b 43 50             	mov    eax,DWORD PTR [rbx+0x50]
   8037d:	41 39 f4             	cmp    r12d,esi
   80380:	7d 4e                	jge    803d0 <_ZN9CActionAI12UnitMainCoreEP5CUnit@@Base+0x390>
   80382:	44 39 bd 04 04 00 00 	cmp    DWORD PTR [rbp+0x404],r15d
   80389:	7e 45                	jle    803d0 <_ZN9CActionAI12UnitMainCoreEP5CUnit@@Base+0x390>
   8038b:	48 8b 95 f8 03 00 00 	mov    rdx,QWORD PTR [rbp+0x3f8]
   80392:	4f 8d 64 ad 00       	lea    r12,[r13+r13*4+0x0]
   80397:	4a 8b 14 f2          	mov    rdx,QWORD PTR [rdx+r14*8]
   8039b:	4a 8d 14 e2          	lea    rdx,[rdx+r12*8]
   8039f:	48 85 d2             	test   rdx,rdx
   803a2:	74 2c                	je     803d0 <_ZN9CActionAI12UnitMainCoreEP5CUnit@@Base+0x390>
   803a4:	f6 02 06             	test   BYTE PTR [rdx],0x6
   803a7:	0f 84 7b 01 00 00    	je     80528 <_ZN9CActionAI12UnitMainCoreEP5CUnit@@Base+0x4e8>
   803ad:	8b 7b 64             	mov    edi,DWORD PTR [rbx+0x64]
   803b0:	8d 57 fe             	lea    edx,[rdi-0x2]
   803b3:	83 e2 fd             	and    edx,0xfffffffd
   803b6:	0f 85 6c 01 00 00    	jne    80528 <_ZN9CActionAI12UnitMainCoreEP5CUnit@@Base+0x4e8>
   803bc:	c7 43 64 02 00 00 00 	mov    DWORD PTR [rbx+0x64],0x2
   803c3:	0f 1f 00             	nop    DWORD PTR [rax]
   803c6:	66 2e 0f 1f 84 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
   803cd:	00 00 00 
   803d0:	83 f8 02             	cmp    eax,0x2
   803d3:	0f 84 87 01 00 00    	je     80560 <_ZN9CActionAI12UnitMainCoreEP5CUnit@@Base+0x520>
   803d9:	0f b6 83 cc 02 00 00 	movzx  eax,BYTE PTR [rbx+0x2cc]
   803e0:	3c ff                	cmp    al,0xff
   803e2:	0f 84 8f 01 00 00    	je     80577 <_ZN9CActionAI12UnitMainCoreEP5CUnit@@Base+0x537>
   803e8:	3c 63                	cmp    al,0x63
   803ea:	74 18                	je     80404 <_ZN9CActionAI12UnitMainCoreEP5CUnit@@Base+0x3c4>
   803ec:	0f b6 83 cd 02 00 00 	movzx  eax,BYTE PTR [rbx+0x2cd]
   803f3:	83 e8 01             	sub    eax,0x1
   803f6:	84 c0                	test   al,al
   803f8:	0f 8e ea 04 00 00    	jle    808e8 <_ZN9CActionAI12UnitMainCoreEP5CUnit@@Base+0x8a8>
   803fe:	88 83 cd 02 00 00    	mov    BYTE PTR [rbx+0x2cd],al
   80404:	83 7b 64 01          	cmp    DWORD PTR [rbx+0x64],0x1
   80408:	0f 84 da 00 00 00    	je     804e8 <_ZN9CActionAI12UnitMainCoreEP5CUnit@@Base+0x4a8>
   8040e:	b8 01 00 00 00       	mov    eax,0x1
   80413:	48 8d 64 24 28       	lea    rsp,[rsp+0x28]
   80418:	5b                   	pop    rbx
   80419:	5d                   	pop    rbp
   8041a:	41 5c                	pop    r12
   8041c:	41 5d                	pop    r13
   8041e:	41 5e                	pop    r14
   80420:	41 5f                	pop    r15
   80422:	c3                   	ret
   80423:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
   80428:	83 f8 10             	cmp    eax,0x10
   8042b:	0f 84 97 03 00 00    	je     807c8 <_ZN9CActionAI12UnitMainCoreEP5CUnit@@Base+0x788>
   80431:	83 f8 01             	cmp    eax,0x1
   80434:	0f 85 c6 fd ff ff    	jne    80200 <_ZN9CActionAI12UnitMainCoreEP5CUnit@@Base+0x1c0>
   8043a:	8b 43 60             	mov    eax,DWORD PTR [rbx+0x60]
   8043d:	83 f8 14             	cmp    eax,0x14
   80440:	0f 8e ba fd ff ff    	jle    80200 <_ZN9CActionAI12UnitMainCoreEP5CUnit@@Base+0x1c0>
   80446:	0f b6 7b 72          	movzx  edi,BYTE PTR [rbx+0x72]
   8044a:	83 e8 14             	sub    eax,0x14
   8044d:	0f b6 73 73          	movzx  esi,BYTE PTR [rbx+0x73]
   80451:	0f b6 4b 70          	movzx  ecx,BYTE PTR [rbx+0x70]
   80455:	0f b6 53 71          	movzx  edx,BYTE PTR [rbx+0x71]
   80459:	c7 45 1c 01 00 00 00 	mov    DWORD PTR [rbp+0x1c],0x1
   80460:	89 45 18             	mov    DWORD PTR [rbp+0x18],eax
   80463:	40 88 7d 24          	mov    BYTE PTR [rbp+0x24],dil
   80467:	40 88 75 25          	mov    BYTE PTR [rbp+0x25],sil
   8046b:	88 4d 22             	mov    BYTE PTR [rbp+0x22],cl
   8046e:	88 55 23             	mov    BYTE PTR [rbp+0x23],dl
   80471:	e9 8a fd ff ff       	jmp    80200 <_ZN9CActionAI12UnitMainCoreEP5CUnit@@Base+0x1c0>
   80476:	66 90                	xchg   ax,ax
   80478:	44 8d 46 fe          	lea    r8d,[rsi-0x2]
   8047c:	41 83 e0 fd          	and    r8d,0xfffffffd
   80480:	75 26                	jne    804a8 <_ZN9CActionAI12UnitMainCoreEP5CUnit@@Base+0x468>
   80482:	83 f9 ff             	cmp    ecx,0xffffffff
   80485:	0f 84 17 02 00 00    	je     806a2 <_ZN9CActionAI12UnitMainCoreEP5CUnit@@Base+0x662>
   8048b:	8b 45 18             	mov    eax,DWORD PTR [rbp+0x18]
   8048e:	89 73 64             	mov    DWORD PTR [rbx+0x64],esi
   80491:	89 43 60             	mov    DWORD PTR [rbx+0x60],eax
   80494:	48 c7 83 d0 02 00 00 	mov    QWORD PTR [rbx+0x2d0],0x0
   8049b:	00 00 00 00 
   8049f:	e9 b2 fe ff ff       	jmp    80356 <_ZN9CActionAI12UnitMainCoreEP5CUnit@@Base+0x316>
   804a4:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
   804a8:	8b 4d 18             	mov    ecx,DWORD PTR [rbp+0x18]
   804ab:	89 73 64             	mov    DWORD PTR [rbx+0x64],esi
   804ae:	89 4b 60             	mov    DWORD PTR [rbx+0x60],ecx
   804b1:	48 8b 4d 28          	mov    rcx,QWORD PTR [rbp+0x28]
   804b5:	88 43 71             	mov    BYTE PTR [rbx+0x71],al
   804b8:	44 88 6b 72          	mov    BYTE PTR [rbx+0x72],r13b
   804bc:	44 88 73 73          	mov    BYTE PTR [rbx+0x73],r14b
   804c0:	88 53 70             	mov    BYTE PTR [rbx+0x70],dl
   804c3:	48 89 8b d0 02 00 00 	mov    QWORD PTR [rbx+0x2d0],rcx
   804ca:	c7 43 6c 00 00 00 00 	mov    DWORD PTR [rbx+0x6c],0x0
   804d1:	c7 43 68 ff ff ff ff 	mov    DWORD PTR [rbx+0x68],0xffffffff
   804d8:	8b 43 50             	mov    eax,DWORD PTR [rbx+0x50]
   804db:	8b b5 00 04 00 00    	mov    esi,DWORD PTR [rbp+0x400]
   804e1:	e9 97 fe ff ff       	jmp    8037d <_ZN9CActionAI12UnitMainCoreEP5CUnit@@Base+0x33d>
   804e6:	66 90                	xchg   ax,ax
   804e8:	80 bd f0 03 00 00 00 	cmp    BYTE PTR [rbp+0x3f0],0x0
   804ef:	0f 85 19 ff ff ff    	jne    8040e <_ZN9CActionAI12UnitMainCoreEP5CUnit@@Base+0x3ce>
   804f5:	e8 46 de fb ff       	call   3e340 <rand@plt>
   804fa:	ba 67 66 66 66       	mov    edx,0x66666667
   804ff:	89 c1                	mov    ecx,eax
   80501:	f7 ea                	imul   edx
   80503:	89 c8                	mov    eax,ecx
   80505:	c1 f8 1f             	sar    eax,0x1f
   80508:	c1 fa 03             	sar    edx,0x3
   8050b:	29 c2                	sub    edx,eax
   8050d:	8d 04 92             	lea    eax,[rdx+rdx*4]
   80510:	c1 e0 02             	shl    eax,0x2
   80513:	39 c1                	cmp    ecx,eax
   80515:	0f 85 f3 fe ff ff    	jne    8040e <_ZN9CActionAI12UnitMainCoreEP5CUnit@@Base+0x3ce>
   8051b:	c7 43 64 00 10 00 00 	mov    DWORD PTR [rbx+0x64],0x1000
   80522:	e9 e7 fe ff ff       	jmp    8040e <_ZN9CActionAI12UnitMainCoreEP5CUnit@@Base+0x3ce>
   80527:	90                   	nop
   80528:	48 8b 93 20 04 00 00 	mov    rdx,QWORD PTR [rbx+0x420]
   8052f:	8b 52 4c             	mov    edx,DWORD PTR [rdx+0x4c]
   80532:	8d 4a ff             	lea    ecx,[rdx-0x1]
   80535:	83 f9 01             	cmp    ecx,0x1
   80538:	0f 86 e2 03 00 00    	jbe    80920 <_ZN9CActionAI12UnitMainCoreEP5CUnit@@Base+0x8e0>
   8053e:	83 ea 03             	sub    edx,0x3
   80541:	83 fa 01             	cmp    edx,0x1
   80544:	0f 87 86 fe ff ff    	ja     803d0 <_ZN9CActionAI12UnitMainCoreEP5CUnit@@Base+0x390>
   8054a:	83 f8 02             	cmp    eax,0x2
   8054d:	0f 85 86 fe ff ff    	jne    803d9 <_ZN9CActionAI12UnitMainCoreEP5CUnit@@Base+0x399>
   80553:	83 7b 64 04          	cmp    DWORD PTR [rbx+0x64],0x4
   80557:	75 07                	jne    80560 <_ZN9CActionAI12UnitMainCoreEP5CUnit@@Base+0x520>
   80559:	c7 43 64 02 00 00 00 	mov    DWORD PTR [rbx+0x64],0x2
   80560:	0f b6 83 cc 02 00 00 	movzx  eax,BYTE PTR [rbx+0x2cc]
   80567:	3c 63                	cmp    al,0x63
   80569:	0f 84 01 03 00 00    	je     80870 <_ZN9CActionAI12UnitMainCoreEP5CUnit@@Base+0x830>
   8056f:	3c ff                	cmp    al,0xff
   80571:	0f 85 75 fe ff ff    	jne    803ec <_ZN9CActionAI12UnitMainCoreEP5CUnit@@Base+0x3ac>
   80577:	81 7b 30 c8 00 00 00 	cmp    DWORD PTR [rbx+0x30],0xc8
   8057e:	0f 8e 80 fe ff ff    	jle    80404 <_ZN9CActionAI12UnitMainCoreEP5CUnit@@Base+0x3c4>
   80584:	e8 b7 dd fb ff       	call   3e340 <rand@plt>
   80589:	ba 1f 85 eb 51       	mov    edx,0x51eb851f
   8058e:	89 c1                	mov    ecx,eax
   80590:	f7 ea                	imul   edx
   80592:	89 c8                	mov    eax,ecx
   80594:	c1 f8 1f             	sar    eax,0x1f
   80597:	c1 fa 06             	sar    edx,0x6
   8059a:	29 c2                	sub    edx,eax
   8059c:	69 d2 c8 00 00 00    	imul   edx,edx,0xc8
   805a2:	39 d1                	cmp    ecx,edx
   805a4:	0f 85 5a fe ff ff    	jne    80404 <_ZN9CActionAI12UnitMainCoreEP5CUnit@@Base+0x3c4>
   805aa:	e8 91 dd fb ff       	call   3e340 <rand@plt>
   805af:	ba 67 66 66 66       	mov    edx,0x66666667
   805b4:	89 c1                	mov    ecx,eax
   805b6:	f7 ea                	imul   edx
   805b8:	89 c8                	mov    eax,ecx
   805ba:	c1 f8 1f             	sar    eax,0x1f
   805bd:	c1 fa 02             	sar    edx,0x2
   805c0:	29 c2                	sub    edx,eax
   805c2:	8d 04 92             	lea    eax,[rdx+rdx*4]
   805c5:	01 c0                	add    eax,eax
   805c7:	29 c1                	sub    ecx,eax
   805c9:	88 8b cc 02 00 00    	mov    BYTE PTR [rbx+0x2cc],cl
   805cf:	e8 6c dd fb ff       	call   3e340 <rand@plt>
   805d4:	ba 56 55 55 55       	mov    edx,0x55555556
   805d9:	89 c1                	mov    ecx,eax
   805db:	f7 ea                	imul   edx
   805dd:	89 c8                	mov    eax,ecx
   805df:	c1 f8 1f             	sar    eax,0x1f
   805e2:	29 c2                	sub    edx,eax
   805e4:	8d 04 52             	lea    eax,[rdx+rdx*2]
   805e7:	29 c1                	sub    ecx,eax
   805e9:	83 c1 03             	add    ecx,0x3
   805ec:	88 8b cd 02 00 00    	mov    BYTE PTR [rbx+0x2cd],cl
   805f2:	e9 0d fe ff ff       	jmp    80404 <_ZN9CActionAI12UnitMainCoreEP5CUnit@@Base+0x3c4>
   805f7:	90                   	nop
   805f8:	4c 89 ef             	mov    rdi,r13
   805fb:	e8 a0 d4 fb ff       	call   3daa0 <__cxa_guard_acquire@plt>
   80600:	4c 8b 25 e1 ab 0d 00 	mov    r12,QWORD PTR [rip+0xdabe1]        # 15b1e8 <_ZZN9CActionAI8InstanceEvE10s_ActionAI@@Base-0x4818>
   80607:	85 c0                	test   eax,eax
   80609:	0f 84 0c fc ff ff    	je     8021b <_ZN9CActionAI12UnitMainCoreEP5CUnit@@Base+0x1db>
   8060f:	49 c7 04 24 00 00 00 	mov    QWORD PTR [r12],0x0
   80616:	00 
   80617:	4c 89 ef             	mov    rdi,r13
   8061a:	49 c7 44 24 08 00 00 	mov    QWORD PTR [r12+0x8],0x0
   80621:	00 00 
   80623:	49 c7 44 24 10 00 00 	mov    QWORD PTR [r12+0x10],0x0
   8062a:	00 00 
   8062c:	41 c7 44 24 48 00 00 	mov    DWORD PTR [r12+0x48],0x0
   80633:	00 00 
   80635:	41 c6 84 24 f0 03 00 	mov    BYTE PTR [r12+0x3f0],0x0
   8063c:	00 00 
   8063e:	e8 6d d4 fb ff       	call   3dab0 <__cxa_guard_release@plt>
   80643:	48 8b 3d a6 ab 0d 00 	mov    rdi,QWORD PTR [rip+0xdaba6]        # 15b1f0 <_ZN9CActionAID1Ev@@Base+0x113280>
   8064a:	48 8d 15 af e9 0d 00 	lea    rdx,[rip+0xde9af]        # 15f000 <_ZTVN10__cxxabiv119__foreign_exceptionE@@Base+0x42c0>
   80651:	4c 89 e6             	mov    rsi,r12
   80654:	e8 c7 c7 fb ff       	call   3ce20 <__cxa_atexit@plt>
   80659:	e9 bd fb ff ff       	jmp    8021b <_ZN9CActionAI12UnitMainCoreEP5CUnit@@Base+0x1db>
   8065e:	66 90                	xchg   ax,ax
   80660:	44 0f b6 65 24       	movzx  r12d,BYTE PTR [rbp+0x24]
   80665:	31 f6                	xor    esi,esi
   80667:	44 0f b6 7d 25       	movzx  r15d,BYTE PTR [rbp+0x25]
   8066c:	44 0f b6 55 22       	movzx  r10d,BYTE PTR [rbp+0x22]
   80671:	44 0f b6 4d 23       	movzx  r9d,BYTE PTR [rbp+0x23]
   80676:	44 39 a5 00 04 00 00 	cmp    DWORD PTR [rbp+0x400],r12d
   8067d:	c6 45 20 00          	mov    BYTE PTR [rbp+0x20],0x0
   80681:	4d 89 e5             	mov    r13,r12
   80684:	4d 89 fe             	mov    r14,r15
   80687:	44 89 d2             	mov    edx,r10d
   8068a:	44 89 c8             	mov    eax,r9d
   8068d:	0f 8f 82 fc ff ff    	jg     80315 <_ZN9CActionAI12UnitMainCoreEP5CUnit@@Base+0x2d5>
   80693:	8b 75 1c             	mov    esi,DWORD PTR [rbp+0x1c]
   80696:	8d 4e fe             	lea    ecx,[rsi-0x2]
   80699:	83 e1 fd             	and    ecx,0xfffffffd
   8069c:	0f 85 06 fe ff ff    	jne    804a8 <_ZN9CActionAI12UnitMainCoreEP5CUnit@@Base+0x468>
   806a2:	80 7d 21 00          	cmp    BYTE PTR [rbp+0x21],0x0
   806a6:	74 0a                	je     806b2 <_ZN9CActionAI12UnitMainCoreEP5CUnit@@Base+0x672>
   806a8:	83 7b 50 01          	cmp    DWORD PTR [rbx+0x50],0x1
   806ac:	0f 84 98 04 00 00    	je     80b4a <_ZN9CActionAI12UnitMainCoreEP5CUnit@@Base+0xb0a>
   806b2:	45 89 c8             	mov    r8d,r9d
   806b5:	44 89 d1             	mov    ecx,r10d
   806b8:	44 89 fa             	mov    edx,r15d
   806bb:	44 89 e6             	mov    esi,r12d
   806be:	44 89 4c 24 08       	mov    DWORD PTR [rsp+0x8],r9d
   806c3:	48 89 ef             	mov    rdi,rbp
   806c6:	44 89 14 24          	mov    DWORD PTR [rsp],r10d
   806ca:	e8 c1 06 fc ff       	call   40d90 <_ZN9CActionAI14FindAccessLineEiiii@plt>
   806cf:	44 8b 14 24          	mov    r10d,DWORD PTR [rsp]
   806d3:	80 bd c8 03 00 00 00 	cmp    BYTE PTR [rbp+0x3c8],0x0
   806da:	44 8b 4c 24 08       	mov    r9d,DWORD PTR [rsp+0x8]
   806df:	0f 84 03 03 00 00    	je     809e8 <_ZN9CActionAI12UnitMainCoreEP5CUnit@@Base+0x9a8>
   806e5:	80 bd dc 03 00 00 00 	cmp    BYTE PTR [rbp+0x3dc],0x0
   806ec:	0f 84 83 04 00 00    	je     80b75 <_ZN9CActionAI12UnitMainCoreEP5CUnit@@Base+0xb35>
   806f2:	8b 8d d0 03 00 00    	mov    ecx,DWORD PTR [rbp+0x3d0]
   806f8:	8b 95 cc 03 00 00    	mov    edx,DWORD PTR [rbp+0x3cc]
   806fe:	89 c8                	mov    eax,ecx
   80700:	c1 e8 1f             	shr    eax,0x1f
   80703:	0f 85 32 07 00 00    	jne    80e3b <_ZN9CActionAI12UnitMainCoreEP5CUnit@@Base+0xdfb>
   80709:	89 d0                	mov    eax,edx
   8070b:	c1 e8 1f             	shr    eax,0x1f
   8070e:	0f 85 27 07 00 00    	jne    80e3b <_ZN9CActionAI12UnitMainCoreEP5CUnit@@Base+0xdfb>
   80714:	8b b5 00 04 00 00    	mov    esi,DWORD PTR [rbp+0x400]
   8071a:	39 f2                	cmp    edx,esi
   8071c:	0f 8d 61 07 00 00    	jge    80e83 <_ZN9CActionAI12UnitMainCoreEP5CUnit@@Base+0xe43>
   80722:	3b 8d 04 04 00 00    	cmp    ecx,DWORD PTR [rbp+0x404]
   80728:	0f 8d 55 07 00 00    	jge    80e83 <_ZN9CActionAI12UnitMainCoreEP5CUnit@@Base+0xe43>
   8072e:	4c 8b 85 f8 03 00 00 	mov    r8,QWORD PTR [rbp+0x3f8]
   80735:	48 63 c1             	movsxd rax,ecx
   80738:	48 63 fa             	movsxd rdi,edx
   8073b:	48 8d 3c bf          	lea    rdi,[rdi+rdi*4]
   8073f:	49 8b 04 c0          	mov    rax,QWORD PTR [r8+rax*8]
   80743:	48 8d 04 f8          	lea    rax,[rax+rdi*8]
   80747:	48 85 c0             	test   rax,rax
   8074a:	0f 84 33 07 00 00    	je     80e83 <_ZN9CActionAI12UnitMainCoreEP5CUnit@@Base+0xe43>
   80750:	f6 00 01             	test   BYTE PTR [rax],0x1
   80753:	0f 84 74 09 00 00    	je     810cd <_ZN9CActionAI12UnitMainCoreEP5CUnit@@Base+0x108d>
   80759:	0f 1f 80 00 00 00 00 	nop    DWORD PTR [rax+0x0]
   80760:	8b 43 50             	mov    eax,DWORD PTR [rbx+0x50]
   80763:	83 f8 02             	cmp    eax,0x2
   80766:	0f 84 35 05 00 00    	je     80ca1 <_ZN9CActionAI12UnitMainCoreEP5CUnit@@Base+0xc61>
   8076c:	44 0f b6 6b 72       	movzx  r13d,BYTE PTR [rbx+0x72]
   80771:	44 0f b6 73 73       	movzx  r14d,BYTE PTR [rbx+0x73]
   80776:	41 0f b6 d5          	movzx  edx,r13b
   8077a:	39 95 00 04 00 00    	cmp    DWORD PTR [rbp+0x400],edx
   80780:	0f 8e 53 fc ff ff    	jle    803d9 <_ZN9CActionAI12UnitMainCoreEP5CUnit@@Base+0x399>
   80786:	41 0f b6 d6          	movzx  edx,r14b
   8078a:	3b 95 04 04 00 00    	cmp    edx,DWORD PTR [rbp+0x404]
   80790:	0f 8c f5 fb ff ff    	jl     8038b <_ZN9CActionAI12UnitMainCoreEP5CUnit@@Base+0x34b>
   80796:	e9 3e fc ff ff       	jmp    803d9 <_ZN9CActionAI12UnitMainCoreEP5CUnit@@Base+0x399>
   8079b:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
   807a0:	48 63 73 6c          	movsxd rsi,DWORD PTR [rbx+0x6c]
   807a4:	83 ea 0a             	sub    edx,0xa
   807a7:	8d 7e 01             	lea    edi,[rsi+0x1]
   807aa:	89 7b 6c             	mov    DWORD PTR [rbx+0x6c],edi
   807ad:	39 f9                	cmp    ecx,edi
   807af:	0f 8f 70 f9 ff ff    	jg     80125 <_ZN9CActionAI12UnitMainCoreEP5CUnit@@Base+0xe5>
   807b5:	c7 43 6c 00 00 00 00 	mov    DWORD PTR [rbx+0x6c],0x0
   807bc:	c7 43 68 ff ff ff ff 	mov    DWORD PTR [rbx+0x68],0xffffffff
   807c3:	e9 38 fa ff ff       	jmp    80200 <_ZN9CActionAI12UnitMainCoreEP5CUnit@@Base+0x1c0>
   807c8:	48 8b 83 d0 02 00 00 	mov    rax,QWORD PTR [rbx+0x2d0]
   807cf:	8b 73 60             	mov    esi,DWORD PTR [rbx+0x60]
   807d2:	48 85 c0             	test   rax,rax
   807d5:	0f 84 25 fa ff ff    	je     80200 <_ZN9CActionAI12UnitMainCoreEP5CUnit@@Base+0x1c0>
   807db:	8b 50 30             	mov    edx,DWORD PTR [rax+0x30]
   807de:	44 8b 5b 10          	mov    r11d,DWORD PTR [rbx+0x10]
   807e2:	44 8b 4b 14          	mov    r9d,DWORD PTR [rbx+0x14]
   807e6:	44 8b 50 10          	mov    r10d,DWORD PTR [rax+0x10]
   807ea:	85 d2                	test   edx,edx
   807ec:	44 8b 40 14          	mov    r8d,DWORD PTR [rax+0x14]
   807f0:	0f 8e 0a fa ff ff    	jle    80200 <_ZN9CActionAI12UnitMainCoreEP5CUnit@@Base+0x1c0>
   807f6:	8b b8 dc 02 00 00    	mov    edi,DWORD PTR [rax+0x2dc]
   807fc:	8d 97 00 e0 ff ff    	lea    edx,[rdi-0x2000]
   80802:	81 e2 ff df ff ff    	and    edx,0xffffdfff
   80808:	0f 84 f2 f9 ff ff    	je     80200 <_ZN9CActionAI12UnitMainCoreEP5CUnit@@Base+0x1c0>
   8080e:	48 8b 93 20 04 00 00 	mov    rdx,QWORD PTR [rbx+0x420]
   80815:	44 89 df             	mov    edi,r11d
   80818:	44 29 d7             	sub    edi,r10d
   8081b:	0f af ff             	imul   edi,edi
   8081e:	f3 0f 10 42 30       	movss  xmm0,DWORD PTR [rdx+0x30]
   80823:	44 89 ca             	mov    edx,r9d
   80826:	f3 0f 59 c0          	mulss  xmm0,xmm0
   8082a:	44 29 c2             	sub    edx,r8d
   8082d:	0f af d2             	imul   edx,edx
   80830:	f3 0f 2c c8          	cvttss2si ecx,xmm0
   80834:	01 fa                	add    edx,edi
   80836:	39 d1                	cmp    ecx,edx
   80838:	0f 8c c2 f9 ff ff    	jl     80200 <_ZN9CActionAI12UnitMainCoreEP5CUnit@@Base+0x1c0>
   8083e:	83 ee 05             	sub    esi,0x5
   80841:	ba 00 00 00 00       	mov    edx,0x0
   80846:	c7 45 1c 10 00 00 00 	mov    DWORD PTR [rbp+0x1c],0x10
   8084d:	44 88 5d 24          	mov    BYTE PTR [rbp+0x24],r11b
   80851:	0f 48 f2             	cmovs  esi,edx
   80854:	44 88 4d 25          	mov    BYTE PTR [rbp+0x25],r9b
   80858:	44 88 55 22          	mov    BYTE PTR [rbp+0x22],r10b
   8085c:	44 88 45 23          	mov    BYTE PTR [rbp+0x23],r8b
   80860:	48 89 45 28          	mov    QWORD PTR [rbp+0x28],rax
   80864:	89 75 18             	mov    DWORD PTR [rbp+0x18],esi
   80867:	e9 94 f9 ff ff       	jmp    80200 <_ZN9CActionAI12UnitMainCoreEP5CUnit@@Base+0x1c0>
   8086c:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
   80870:	0f b6 93 cd 02 00 00 	movzx  edx,BYTE PTR [rbx+0x2cd]
   80877:	84 d2                	test   dl,dl
   80879:	0f 85 f9 00 00 00    	jne    80978 <_ZN9CActionAI12UnitMainCoreEP5CUnit@@Base+0x938>
   8087f:	8b 43 64             	mov    eax,DWORD PTR [rbx+0x64]
   80882:	c6 83 cc 02 00 00 00 	mov    BYTE PTR [rbx+0x2cc],0x0
   80889:	c6 83 cd 02 00 00 ff 	mov    BYTE PTR [rbx+0x2cd],0xff
   80890:	83 e8 02             	sub    eax,0x2
   80893:	83 e0 fd             	and    eax,0xfffffffd
   80896:	0f 85 50 fb ff ff    	jne    803ec <_ZN9CActionAI12UnitMainCoreEP5CUnit@@Base+0x3ac>
   8089c:	31 c0                	xor    eax,eax
   8089e:	e9 ed 00 00 00       	jmp    80990 <_ZN9CActionAI12UnitMainCoreEP5CUnit@@Base+0x950>
   808a3:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
   808a8:	48 89 de             	mov    rsi,rbx
   808ab:	48 89 ef             	mov    rdi,rbp
   808ae:	e8 ad 05 fc ff       	call   40e60 <_ZN9CActionAI15Archer_UnitCoreEP5CUnit@plt>
   808b3:	e9 03 fa ff ff       	jmp    802bb <_ZN9CActionAI12UnitMainCoreEP5CUnit@@Base+0x27b>
   808b8:	0f b6 04 25 20 00 00 	movzx  eax,BYTE PTR ds:0x20
   808bf:	00 
   808c0:	0f 0b                	ud2
   808c2:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
   808c8:	48 89 de             	mov    rsi,rbx
   808cb:	48 89 ef             	mov    rdi,rbp
   808ce:	e8 9d 05 fc ff       	call   40e70 <_ZN9CActionAI15Hammer_UnitCoreEP5CUnit@plt>
   808d3:	e9 e3 f9 ff ff       	jmp    802bb <_ZN9CActionAI12UnitMainCoreEP5CUnit@@Base+0x27b>
   808d8:	c7 45 48 01 00 00 00 	mov    DWORD PTR [rbp+0x48],0x1
   808df:	e9 db f7 ff ff       	jmp    800bf <_ZN9CActionAI12UnitMainCoreEP5CUnit@@Base+0x7f>
   808e4:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
   808e8:	c6 83 cd 02 00 00 00 	mov    BYTE PTR [rbx+0x2cd],0x0
   808ef:	c6 83 cc 02 00 00 ff 	mov    BYTE PTR [rbx+0x2cc],0xff
   808f6:	e9 09 fb ff ff       	jmp    80404 <_ZN9CActionAI12UnitMainCoreEP5CUnit@@Base+0x3c4>
   808fb:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
   80900:	48 89 de             	mov    rsi,rbx
   80903:	48 89 ef             	mov    rdi,rbp
   80906:	e8 75 05 fc ff       	call   40e80 <_ZN9CActionAI16Cavalry_UnitCoreEP5CUnit@plt>
   8090b:	e9 ab f9 ff ff       	jmp    802bb <_ZN9CActionAI12UnitMainCoreEP5CUnit@@Base+0x27b>
   80910:	8d 72 e1             	lea    esi,[rdx-0x1f]
   80913:	83 fe 1d             	cmp    esi,0x1d
   80916:	83 da 00             	sbb    edx,0x0
   80919:	e9 f5 f7 ff ff       	jmp    80113 <_ZN9CActionAI12UnitMainCoreEP5CUnit@@Base+0xd3>
   8091e:	66 90                	xchg   ax,ax
   80920:	83 7b 64 02          	cmp    DWORD PTR [rbx+0x64],0x2
   80924:	0f 85 a6 fa ff ff    	jne    803d0 <_ZN9CActionAI12UnitMainCoreEP5CUnit@@Base+0x390>
   8092a:	8b 53 68             	mov    edx,DWORD PTR [rbx+0x68]
   8092d:	83 fa ff             	cmp    edx,0xffffffff
   80930:	0f 84 9a fa ff ff    	je     803d0 <_ZN9CActionAI12UnitMainCoreEP5CUnit@@Base+0x390>
   80936:	83 f8 02             	cmp    eax,0x2
   80939:	0f 84 1a 05 00 00    	je     80e59 <_ZN9CActionAI12UnitMainCoreEP5CUnit@@Base+0xe19>
   8093f:	83 f8 01             	cmp    eax,0x1
   80942:	0f 85 91 fa ff ff    	jne    803d9 <_ZN9CActionAI12UnitMainCoreEP5CUnit@@Base+0x399>
   80948:	2b 53 6c             	sub    edx,DWORD PTR [rbx+0x6c]
   8094b:	85 d2                	test   edx,edx
   8094d:	0f 8e 86 fa ff ff    	jle    803d9 <_ZN9CActionAI12UnitMainCoreEP5CUnit@@Base+0x399>
   80953:	c7 43 64 04 00 00 00 	mov    DWORD PTR [rbx+0x64],0x4
   8095a:	e9 7a fa ff ff       	jmp    803d9 <_ZN9CActionAI12UnitMainCoreEP5CUnit@@Base+0x399>
   8095f:	90                   	nop
   80960:	29 f9                	sub    ecx,edi
   80962:	83 c1 02             	add    ecx,0x2
   80965:	83 f9 04             	cmp    ecx,0x4
   80968:	b9 14 00 00 00       	mov    ecx,0x14
   8096d:	0f 46 d1             	cmovbe edx,ecx
   80970:	e9 e4 f7 ff ff       	jmp    80159 <_ZN9CActionAI12UnitMainCoreEP5CUnit@@Base+0x119>
   80975:	0f 1f 00             	nop    DWORD PTR [rax]
   80978:	8b 4b 64             	mov    ecx,DWORD PTR [rbx+0x64]
   8097b:	83 ea 01             	sub    edx,0x1
   8097e:	88 93 cd 02 00 00    	mov    BYTE PTR [rbx+0x2cd],dl
   80984:	8d 51 fe             	lea    edx,[rcx-0x2]
   80987:	83 e2 fd             	and    edx,0xfffffffd
   8098a:	0f 85 74 fa ff ff    	jne    80404 <_ZN9CActionAI12UnitMainCoreEP5CUnit@@Base+0x3c4>
   80990:	c7 43 64 01 00 00 00 	mov    DWORD PTR [rbx+0x64],0x1
   80997:	e9 4c fa ff ff       	jmp    803e8 <_ZN9CActionAI12UnitMainCoreEP5CUnit@@Base+0x3a8>
   8099c:	48 89 de             	mov    rsi,rbx
   8099f:	48 89 ef             	mov    rdi,rbp
   809a2:	e8 e9 04 fc ff       	call   40e90 <_ZN9CActionAI14Bugle_UnitCoreEP5CUnit@plt>
   809a7:	e9 0f f9 ff ff       	jmp    802bb <_ZN9CActionAI12UnitMainCoreEP5CUnit@@Base+0x27b>
   809ac:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
   809b0:	48 89 de             	mov    rsi,rbx
   809b3:	48 89 ef             	mov    rdi,rbp
   809b6:	e8 e5 04 fc ff       	call   40ea0 <_ZN9CActionAI18Battleram_UnitCoreEP5CUnit@plt>
   809bb:	e9 fb f8 ff ff       	jmp    802bb <_ZN9CActionAI12UnitMainCoreEP5CUnit@@Base+0x27b>
   809c0:	48 89 de             	mov    rsi,rbx
   809c3:	48 89 ef             	mov    rdi,rbp
   809c6:	e8 e5 04 fc ff       	call   40eb0 <_ZN9CActionAI17Catapult_UnitCoreEP5CUnit@plt>
   809cb:	e9 eb f8 ff ff       	jmp    802bb <_ZN9CActionAI12UnitMainCoreEP5CUnit@@Base+0x27b>
   809d0:	84 c9                	test   cl,cl
   809d2:	0f 84 28 f8 ff ff    	je     80200 <_ZN9CActionAI12UnitMainCoreEP5CUnit@@Base+0x1c0>
   809d8:	0f 1f 84 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]
   809df:	00 
   809e0:	e9 f5 f7 ff ff       	jmp    801da <_ZN9CActionAI12UnitMainCoreEP5CUnit@@Base+0x19a>
   809e5:	0f 1f 00             	nop    DWORD PTR [rax]
   809e8:	80 bd dc 03 00 00 00 	cmp    BYTE PTR [rbp+0x3dc],0x0
   809ef:	90                   	nop
   809f0:	0f 85 14 03 00 00    	jne    80d0a <_ZN9CActionAI12UnitMainCoreEP5CUnit@@Base+0xcca>
   809f6:	45 89 d3             	mov    r11d,r10d
   809f9:	44 89 ca             	mov    edx,r9d
   809fc:	45 29 e3             	sub    r11d,r12d
   809ff:	44 29 fa             	sub    edx,r15d
   80a02:	c7 44 24 08 01 00 00 	mov    DWORD PTR [rsp+0x8],0x1
   80a09:	00 
   80a0a:	45 85 db             	test   r11d,r11d
   80a0d:	0f 8e a7 06 00 00    	jle    810ba <_ZN9CActionAI12UnitMainCoreEP5CUnit@@Base+0x107a>
   80a13:	85 d2                	test   edx,edx
   80a15:	0f 8e 56 04 00 00    	jle    80e71 <_ZN9CActionAI12UnitMainCoreEP5CUnit@@Base+0xe31>
   80a1b:	c7 04 24 01 00 00 00 	mov    DWORD PTR [rsp],0x1
   80a22:	45 39 cf             	cmp    r15d,r9d
   80a25:	75 09                	jne    80a30 <_ZN9CActionAI12UnitMainCoreEP5CUnit@@Base+0x9f0>
   80a27:	45 39 d4             	cmp    r12d,r10d
   80a2a:	0f 84 30 fd ff ff    	je     80760 <_ZN9CActionAI12UnitMainCoreEP5CUnit@@Base+0x720>
   80a30:	c7 43 6c 00 00 00 00 	mov    DWORD PTR [rbx+0x6c],0x0
   80a37:	44 89 d8             	mov    eax,r11d
   80a3a:	c1 f8 1f             	sar    eax,0x1f
   80a3d:	c7 43 68 00 00 00 00 	mov    DWORD PTR [rbx+0x68],0x0
   80a44:	41 31 c3             	xor    r11d,eax
   80a47:	41 29 c3             	sub    r11d,eax
   80a4a:	89 d0                	mov    eax,edx
   80a4c:	c1 f8 1f             	sar    eax,0x1f
   80a4f:	31 c2                	xor    edx,eax
   80a51:	29 c2                	sub    edx,eax
   80a53:	41 39 d3             	cmp    r11d,edx
   80a56:	0f 8c b2 05 00 00    	jl     8100e <_ZN9CActionAI12UnitMainCoreEP5CUnit@@Base+0xfce>
   80a5c:	44 8d 14 12          	lea    r10d,[rdx+rdx*1]
   80a60:	44 89 d1             	mov    ecx,r10d
   80a63:	44 29 d9             	sub    ecx,r11d
   80a66:	45 85 db             	test   r11d,r11d
   80a69:	0f 84 71 06 00 00    	je     810e0 <_ZN9CActionAI12UnitMainCoreEP5CUnit@@Base+0x10a0>
   80a6f:	44 29 da             	sub    edx,r11d
   80a72:	44 89 e6             	mov    esi,r12d
   80a75:	44 89 64 24 10       	mov    DWORD PTR [rsp+0x10],r12d
   80a7a:	8d 04 12             	lea    eax,[rdx+rdx*1]
   80a7d:	41 8d 53 ff          	lea    edx,[r11-0x1]
   80a81:	89 c7                	mov    edi,eax
   80a83:	48 8d 54 53 76       	lea    rdx,[rbx+rdx*2+0x76]
   80a88:	48 8d 43 74          	lea    rax,[rbx+0x74]
   80a8c:	49 89 d1             	mov    r9,rdx
   80a8f:	41 89 fc             	mov    r12d,edi
   80a92:	44 89 5c 24 14       	mov    DWORD PTR [rsp+0x14],r11d
   80a97:	44 89 fa             	mov    edx,r15d
   80a9a:	48 89 5c 24 18       	mov    QWORD PTR [rsp+0x18],rbx
   80a9f:	44 8b 1c 24          	mov    r11d,DWORD PTR [rsp]
   80aa3:	8b 5c 24 08          	mov    ebx,DWORD PTR [rsp+0x8]
   80aa7:	48 89 2c 24          	mov    QWORD PTR [rsp],rbp
   80aab:	4c 89 cd             	mov    rbp,r9
   80aae:	0f 1f 84 00 00 00 00 	nop    DWORD PTR [rax+rax*1+0x0]
   80ab5:	00 
   80ab6:	66 2e 0f 1f 84 00 00 	cs nop WORD PTR [rax+rax*1+0x0]
   80abd:	00 00 00 
   80ac0:	01 de                	add    esi,ebx
   80ac2:	85 c9                	test   ecx,ecx
   80ac4:	46 8d 0c 1a          	lea    r9d,[rdx+r11*1]
   80ac8:	46 8d 04 21          	lea    r8d,[rcx+r12*1]
   80acc:	41 0f 49 d1          	cmovns edx,r9d
   80ad0:	41 8d 3c 0a          	lea    edi,[r10+rcx*1]
   80ad4:	40 88 30             	mov    BYTE PTR [rax],sil
   80ad7:	41 0f 49 f8          	cmovns edi,r8d
   80adb:	88 50 01             	mov    BYTE PTR [rax+0x1],dl
   80ade:	48 83 c0 02          	add    rax,0x2
   80ae2:	48 39 e8             	cmp    rax,rbp
   80ae5:	89 f9                	mov    ecx,edi
   80ae7:	75 d7                	jne    80ac0 <_ZN9CActionAI12UnitMainCoreEP5CUnit@@Base+0xa80>
   80ae9:	44 8b 5c 24 14       	mov    r11d,DWORD PTR [rsp+0x14]
   80aee:	48 8b 5c 24 18       	mov    rbx,QWORD PTR [rsp+0x18]
   80af3:	44 8b 64 24 10       	mov    r12d,DWORD PTR [rsp+0x10]
   80af8:	48 8b 2c 24          	mov    rbp,QWORD PTR [rsp]
   80afc:	44 89 5b 68          	mov    DWORD PTR [rbx+0x68],r11d
   80b00:	4d 63 db             	movsxd r11,r11d
   80b03:	4a 8d 04 5b          	lea    rax,[rbx+r11*2]
   80b07:	c6 40 74 ff          	mov    BYTE PTR [rax+0x74],0xff
   80b0b:	c6 40 75 ff          	mov    BYTE PTR [rax+0x75],0xff
   80b0f:	8b 45 18             	mov    eax,DWORD PTR [rbp+0x18]
   80b12:	89 43 60             	mov    DWORD PTR [rbx+0x60],eax
   80b15:	8b 45 1c             	mov    eax,DWORD PTR [rbp+0x1c]
   80b18:	44 88 6b 72          	mov    BYTE PTR [rbx+0x72],r13b
   80b1c:	44 88 73 73          	mov    BYTE PTR [rbx+0x73],r14b
   80b20:	89 43 64             	mov    DWORD PTR [rbx+0x64],eax
   80b23:	0f b6 43 74          	movzx  eax,BYTE PTR [rbx+0x74]
   80b27:	48 c7 83 d0 02 00 00 	mov    QWORD PTR [rbx+0x2d0],0x0
   80b2e:	00 00 00 00 
   80b32:	88 43 70             	mov    BYTE PTR [rbx+0x70],al
   80b35:	0f b6 43 75          	movzx  eax,BYTE PTR [rbx+0x75]
   80b39:	88 43 71             	mov    BYTE PTR [rbx+0x71],al
   80b3c:	8b b5 00 04 00 00    	mov    esi,DWORD PTR [rbp+0x400]
   80b42:	8b 43 50             	mov    eax,DWORD PTR [rbx+0x50]
   80b45:	e9 33 f8 ff ff       	jmp    8037d <_ZN9CActionAI12UnitMainCoreEP5CUnit@@Base+0x33d>
   80b4a:	44 89 c9             	mov    ecx,r9d
   80b4d:	44 89 d2             	mov    edx,r10d
   80b50:	48 89 de             	mov    rsi,rbx
   80b53:	48 89 ef             	mov    rdi,rbp
   80b56:	e8 45 02 fc ff       	call   40da0 <_ZN9CActionAI12UnitFindRoadEP5CUnitii@plt>
   80b5b:	83 f8 ff             	cmp    eax,0xffffffff
   80b5e:	0f 84 fc fb ff ff    	je     80760 <_ZN9CActionAI12UnitMainCoreEP5CUnit@@Base+0x720>
   80b64:	8b 45 18             	mov    eax,DWORD PTR [rbp+0x18]
   80b67:	89 43 60             	mov    DWORD PTR [rbx+0x60],eax
   80b6a:	8b 45 1c             	mov    eax,DWORD PTR [rbp+0x1c]
   80b6d:	89 43 64             	mov    DWORD PTR [rbx+0x64],eax
   80b70:	e9 1f f9 ff ff       	jmp    80494 <_ZN9CActionAI12UnitMainCoreEP5CUnit@@Base+0x454>
   80b75:	8b 95 cc 03 00 00    	mov    edx,DWORD PTR [rbp+0x3cc]
   80b7b:	8b 85 d0 03 00 00    	mov    eax,DWORD PTR [rbp+0x3d0]
   80b81:	c7 04 24 01 00 00 00 	mov    DWORD PTR [rsp],0x1
   80b88:	41 89 d0             	mov    r8d,edx
   80b8b:	89 c6                	mov    esi,eax
   80b8d:	45 29 e0             	sub    r8d,r12d
   80b90:	44 29 fe             	sub    esi,r15d
   80b93:	45 85 c0             	test   r8d,r8d
   80b96:	0f 8e 9d 03 00 00    	jle    80f39 <_ZN9CActionAI12UnitMainCoreEP5CUnit@@Base+0xef9>
   80b9c:	85 f6                	test   esi,esi
   80b9e:	41 b9 01 00 00 00    	mov    r9d,0x1
   80ba4:	7f 0d                	jg     80bb3 <_ZN9CActionAI12UnitMainCoreEP5CUnit@@Base+0xb73>
   80ba6:	31 c9                	xor    ecx,ecx
   80ba8:	41 39 c7             	cmp    r15d,eax
   80bab:	0f 95 c1             	setne  cl
   80bae:	f7 d9                	neg    ecx
   80bb0:	41 89 c9             	mov    r9d,ecx
   80bb3:	41 39 c7             	cmp    r15d,eax
   80bb6:	75 09                	jne    80bc1 <_ZN9CActionAI12UnitMainCoreEP5CUnit@@Base+0xb81>
   80bb8:	41 39 d4             	cmp    r12d,edx
   80bbb:	0f 84 9f fb ff ff    	je     80760 <_ZN9CActionAI12UnitMainCoreEP5CUnit@@Base+0x720>
   80bc1:	c7 43 6c 00 00 00 00 	mov    DWORD PTR [rbx+0x6c],0x0
   80bc8:	44 89 c0             	mov    eax,r8d
   80bcb:	c1 f8 1f             	sar    eax,0x1f
   80bce:	c7 43 68 00 00 00 00 	mov    DWORD PTR [rbx+0x68],0x0
   80bd5:	41 31 c0             	xor    r8d,eax
   80bd8:	41 29 c0             	sub    r8d,eax
   80bdb:	89 f0                	mov    eax,esi
   80bdd:	c1 f8 1f             	sar    eax,0x1f
   80be0:	31 c6                	xor    esi,eax
   80be2:	29 c6                	sub    esi,eax
   80be4:	41 39 f0             	cmp    r8d,esi
   80be7:	0f 8c ae 02 00 00    	jl     80e9b <_ZN9CActionAI12UnitMainCoreEP5CUnit@@Base+0xe5b>
   80bed:	44 8d 1c 36          	lea    r11d,[rsi+rsi*1]
   80bf1:	44 89 d9             	mov    ecx,r11d
   80bf4:	44 29 c1             	sub    ecx,r8d
   80bf7:	45 85 c0             	test   r8d,r8d
   80bfa:	0f 84 d8 04 00 00    	je     810d8 <_ZN9CActionAI12UnitMainCoreEP5CUnit@@Base+0x1098>
   80c00:	44 29 c6             	sub    esi,r8d
   80c03:	48 8d 53 74          	lea    rdx,[rbx+0x74]
   80c07:	8d 04 36             	lea    eax,[rsi+rsi*1]
   80c0a:	44 89 ff             	mov    edi,r15d
   80c0d:	44 89 64 24 08       	mov    DWORD PTR [rsp+0x8],r12d
   80c12:	41 89 c2             	mov    r10d,eax
   80c15:	44 88 74 24 14       	mov    BYTE PTR [rsp+0x14],r14b
   80c1a:	41 8d 40 ff          	lea    eax,[r8-0x1]
   80c1e:	44 89 44 24 10       	mov    DWORD PTR [rsp+0x10],r8d
   80c23:	48 8d 44 43 76       	lea    rax,[rbx+rax*2+0x76]
   80c28:	48 89 c6             	mov    rsi,rax
   80c2b:	44 89 e0             	mov    eax,r12d
   80c2e:	44 8b 24 24          	mov    r12d,DWORD PTR [rsp]
   80c32:	49 89 f6             	mov    r14,rsi
   80c35:	44 88 2c 24          	mov    BYTE PTR [rsp],r13b
   80c39:	45 89 cd             	mov    r13d,r9d
   80c3c:	0f 1f 40 00          	nop    DWORD PTR [rax+0x0]
   80c40:	44 01 e0             	add    eax,r12d
   80c43:	85 c9                	test   ecx,ecx
   80c45:	46 8d 0c 2f          	lea    r9d,[rdi+r13*1]
   80c49:	41 8d 34 0b          	lea    esi,[r11+rcx*1]
   80c4d:	41 0f 49 f9          	cmovns edi,r9d
   80c51:	46 8d 04 11          	lea    r8d,[rcx+r10*1]
   80c55:	88 02                	mov    BYTE PTR [rdx],al
   80c57:	89 f1                	mov    ecx,esi
   80c59:	40 88 7a 01          	mov    BYTE PTR [rdx+0x1],dil
   80c5d:	41 0f 49 c8          	cmovns ecx,r8d
   80c61:	48 83 c2 02          	add    rdx,0x2
   80c65:	4c 39 f2             	cmp    rdx,r14
   80c68:	75 d6                	jne    80c40 <_ZN9CActionAI12UnitMainCoreEP5CUnit@@Base+0xc00>
   80c6a:	44 8b 44 24 10       	mov    r8d,DWORD PTR [rsp+0x10]
   80c6f:	44 8b 64 24 08       	mov    r12d,DWORD PTR [rsp+0x8]
   80c74:	44 0f b6 2c 24       	movzx  r13d,BYTE PTR [rsp]
   80c79:	44 0f b6 74 24 14    	movzx  r14d,BYTE PTR [rsp+0x14]
   80c7f:	44 89 43 68          	mov    DWORD PTR [rbx+0x68],r8d
   80c83:	4d 63 c0             	movsxd r8,r8d
   80c86:	4a 8d 04 43          	lea    rax,[rbx+r8*2]
   80c8a:	e9 78 fe ff ff       	jmp    80b07 <_ZN9CActionAI12UnitMainCoreEP5CUnit@@Base+0xac7>
   80c8f:	ba 01 00 00 00       	mov    edx,0x1
   80c94:	e9 22 f5 ff ff       	jmp    801bb <_ZN9CActionAI12UnitMainCoreEP5CUnit@@Base+0x17b>
   80c99:	48 89 ce             	mov    rsi,rcx
   80c9c:	e9 1a f5 ff ff       	jmp    801bb <_ZN9CActionAI12UnitMainCoreEP5CUnit@@Base+0x17b>
   80ca1:	c7 43 60 01 00 00 00 	mov    DWORD PTR [rbx+0x60],0x1
   80ca8:	c7 43 64 01 00 00 00 	mov    DWORD PTR [rbx+0x64],0x1
   80caf:	48 c7 83 d0 02 00 00 	mov    QWORD PTR [rbx+0x2d0],0x0
   80cb6:	00 00 00 00 
   80cba:	44 0f b6 6d 24       	movzx  r13d,BYTE PTR [rbp+0x24]
   80cbf:	44 88 6b 72          	mov    BYTE PTR [rbx+0x72],r13b
   80cc3:	0f b6 4d 25          	movzx  ecx,BYTE PTR [rbp+0x25]
   80cc7:	88 4b 73             	mov    BYTE PTR [rbx+0x73],cl
   80cca:	49 89 ce             	mov    r14,rcx
   80ccd:	0f b6 55 24          	movzx  edx,BYTE PTR [rbp+0x24]
   80cd1:	88 53 70             	mov    BYTE PTR [rbx+0x70],dl
   80cd4:	0f b6 55 25          	movzx  edx,BYTE PTR [rbp+0x25]
   80cd8:	c7 43 6c 00 00 00 00 	mov    DWORD PTR [rbx+0x6c],0x0
   80cdf:	c7 43 68 ff ff ff ff 	mov    DWORD PTR [rbx+0x68],0xffffffff
   80ce6:	88 53 71             	mov    BYTE PTR [rbx+0x71],dl
   80ce9:	41 0f b6 d5          	movzx  edx,r13b
   80ced:	3b 95 00 04 00 00    	cmp    edx,DWORD PTR [rbp+0x400]
   80cf3:	0f 8d 67 f8 ff ff    	jge    80560 <_ZN9CActionAI12UnitMainCoreEP5CUnit@@Base+0x520>
   80cf9:	39 8d 04 04 00 00    	cmp    DWORD PTR [rbp+0x404],ecx
   80cff:	0f                   	.byte 0xf
