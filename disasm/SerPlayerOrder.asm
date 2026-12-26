
apk/lib/x86_64/libfortress-under-siege.so:     file format elf64-x86-64


Disassembly of section .text:

000000000007c150 <_ZN9CActionAI14SerPlayerOrderEP5CUnitii@@Base>:
   7c150:	41 57                	push   r15
   7c152:	41 56                	push   r14
   7c154:	41 55                	push   r13
   7c156:	41 54                	push   r12
   7c158:	55                   	push   rbp
   7c159:	53                   	push   rbx
   7c15a:	48 8d 64 24 e8       	lea    rsp,[rsp-0x18]
   7c15f:	48 8b 1f             	mov    rbx,QWORD PTR [rdi]
   7c162:	4c 8b 47 08          	mov    r8,QWORD PTR [rdi+0x8]
   7c166:	48 89 d8             	mov    rax,rbx
   7c169:	4c 39 c3             	cmp    rbx,r8
   7c16c:	74 4a                	je     7c1b8 <_ZN9CActionAI14SerPlayerOrderEP5CUnitii@@Base+0x68>
   7c16e:	45 31 c9             	xor    r9d,r9d
   7c171:	eb 0e                	jmp    7c181 <_ZN9CActionAI14SerPlayerOrderEP5CUnitii@@Base+0x31>
   7c173:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
   7c178:	48 83 c0 10          	add    rax,0x10
   7c17c:	49 39 c0             	cmp    r8,rax
   7c17f:	74 1f                	je     7c1a0 <_ZN9CActionAI14SerPlayerOrderEP5CUnitii@@Base+0x50>
   7c181:	48 3b 70 08          	cmp    rsi,QWORD PTR [rax+0x8]
   7c185:	75 f1                	jne    7c178 <_ZN9CActionAI14SerPlayerOrderEP5CUnitii@@Base+0x28>
   7c187:	89 10                	mov    DWORD PTR [rax],edx
   7c189:	48 83 c0 10          	add    rax,0x10
   7c18d:	89 48 f4             	mov    DWORD PTR [rax-0xc],ecx
   7c190:	49 39 c0             	cmp    r8,rax
   7c193:	41 b9 01 00 00 00    	mov    r9d,0x1
   7c199:	75 e6                	jne    7c181 <_ZN9CActionAI14SerPlayerOrderEP5CUnitii@@Base+0x31>
   7c19b:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
   7c1a0:	48 8d 43 10          	lea    rax,[rbx+0x10]
   7c1a4:	4c 89 c5             	mov    rbp,r8
   7c1a7:	48 29 c5             	sub    rbp,rax
   7c1aa:	48 83 e5 f0          	and    rbp,0xfffffffffffffff0
   7c1ae:	45 84 c9             	test   r9b,r9b
   7c1b1:	48 8d 44 2b 10       	lea    rax,[rbx+rbp*1+0x10]
   7c1b6:	75 1c                	jne    7c1d4 <_ZN9CActionAI14SerPlayerOrderEP5CUnitii@@Base+0x84>
   7c1b8:	48 39 47 10          	cmp    QWORD PTR [rdi+0x10],rax
   7c1bc:	74 2b                	je     7c1e9 <_ZN9CActionAI14SerPlayerOrderEP5CUnitii@@Base+0x99>
   7c1be:	48 85 c0             	test   rax,rax
   7c1c1:	74 09                	je     7c1cc <_ZN9CActionAI14SerPlayerOrderEP5CUnitii@@Base+0x7c>
   7c1c3:	89 10                	mov    DWORD PTR [rax],edx
   7c1c5:	89 48 04             	mov    DWORD PTR [rax+0x4],ecx
   7c1c8:	48 89 70 08          	mov    QWORD PTR [rax+0x8],rsi
   7c1cc:	48 83 c0 10          	add    rax,0x10
   7c1d0:	48 89 47 08          	mov    QWORD PTR [rdi+0x8],rax
   7c1d4:	48 8d 64 24 18       	lea    rsp,[rsp+0x18]
   7c1d9:	b8 01 00 00 00       	mov    eax,0x1
   7c1de:	5b                   	pop    rbx
   7c1df:	5d                   	pop    rbp
   7c1e0:	41 5c                	pop    r12
   7c1e2:	41 5d                	pop    r13
   7c1e4:	41 5e                	pop    r14
   7c1e6:	41 5f                	pop    r15
   7c1e8:	c3                   	ret
   7c1e9:	48 29 d8             	sub    rax,rbx
   7c1ec:	41 89 cf             	mov    r15d,ecx
   7c1ef:	48 c1 f8 04          	sar    rax,0x4
   7c1f3:	49 89 f6             	mov    r14,rsi
   7c1f6:	48 89 fd             	mov    rbp,rdi
   7c1f9:	49 89 d9             	mov    r9,rbx
   7c1fc:	74 79                	je     7c277 <_ZN9CActionAI14SerPlayerOrderEP5CUnitii@@Base+0x127>
   7c1fe:	48 8d 3c 00          	lea    rdi,[rax+rax*1]
   7c202:	48 39 f8             	cmp    rax,rdi
   7c205:	0f 86 87 00 00 00    	jbe    7c292 <_ZN9CActionAI14SerPlayerOrderEP5CUnitii@@Base+0x142>
   7c20b:	48 c7 c3 f0 ff ff ff 	mov    rbx,0xfffffffffffffff0
   7c212:	89 54 24 0c          	mov    DWORD PTR [rsp+0xc],edx
   7c216:	48 89 df             	mov    rdi,rbx
   7c219:	e8 a2 11 fc ff       	call   3d3c0 <_Znwm@plt>
   7c21e:	48 8b 7d 00          	mov    rdi,QWORD PTR [rbp+0x0]
   7c222:	49 89 c4             	mov    r12,rax
   7c225:	4c 8b 45 08          	mov    r8,QWORD PTR [rbp+0x8]
   7c229:	8b 54 24 0c          	mov    edx,DWORD PTR [rsp+0xc]
   7c22d:	49 89 f9             	mov    r9,rdi
   7c230:	4d 29 c8             	sub    r8,r9
   7c233:	4c 89 e0             	mov    rax,r12
   7c236:	4d 89 c1             	mov    r9,r8
   7c239:	4d 89 c5             	mov    r13,r8
   7c23c:	49 c1 f9 04          	sar    r9,0x4
   7c240:	4c 01 c0             	add    rax,r8
   7c243:	74 0a                	je     7c24f <_ZN9CActionAI14SerPlayerOrderEP5CUnitii@@Base+0xff>
   7c245:	89 10                	mov    DWORD PTR [rax],edx
   7c247:	44 89 78 04          	mov    DWORD PTR [rax+0x4],r15d
   7c24b:	4c 89 70 08          	mov    QWORD PTR [rax+0x8],r14
   7c24f:	4d 85 c9             	test   r9,r9
   7c252:	75 2a                	jne    7c27e <_ZN9CActionAI14SerPlayerOrderEP5CUnitii@@Base+0x12e>
   7c254:	48 85 ff             	test   rdi,rdi
   7c257:	4f 8d 6c 2c 10       	lea    r13,[r12+r13*1+0x10]
   7c25c:	74 05                	je     7c263 <_ZN9CActionAI14SerPlayerOrderEP5CUnitii@@Base+0x113>
   7c25e:	e8 6d 0f fc ff       	call   3d1d0 <_ZdlPv@plt>
   7c263:	4c 89 65 00          	mov    QWORD PTR [rbp+0x0],r12
   7c267:	4c 01 e3             	add    rbx,r12
   7c26a:	4c 89 6d 08          	mov    QWORD PTR [rbp+0x8],r13
   7c26e:	48 89 5d 10          	mov    QWORD PTR [rbp+0x10],rbx
   7c272:	e9 5d ff ff ff       	jmp    7c1d4 <_ZN9CActionAI14SerPlayerOrderEP5CUnitii@@Base+0x84>
   7c277:	bb 10 00 00 00       	mov    ebx,0x10
   7c27c:	eb 94                	jmp    7c212 <_ZN9CActionAI14SerPlayerOrderEP5CUnitii@@Base+0xc2>
   7c27e:	48 89 fe             	mov    rsi,rdi
   7c281:	4c 89 ea             	mov    rdx,r13
   7c284:	4c 89 e7             	mov    rdi,r12
   7c287:	e8 d4 2c fc ff       	call   3ef60 <memmove@plt>
   7c28c:	48 8b 7d 00          	mov    rdi,QWORD PTR [rbp+0x0]
   7c290:	eb c2                	jmp    7c254 <_ZN9CActionAI14SerPlayerOrderEP5CUnitii@@Base+0x104>
   7c292:	49 ba ff ff ff ff ff 	movabs r10,0xfffffffffffffff
   7c299:	ff ff 0f 
   7c29c:	4c 39 d7             	cmp    rdi,r10
   7c29f:	0f 87 66 ff ff ff    	ja     7c20b <_ZN9CActionAI14SerPlayerOrderEP5CUnitii@@Base+0xbb>
   7c2a5:	48 c1 e0 05          	shl    rax,0x5
   7c2a9:	48 85 ff             	test   rdi,rdi
   7c2ac:	48 89 c3             	mov    rbx,rax
   7c2af:	0f 85 5d ff ff ff    	jne    7c212 <_ZN9CActionAI14SerPlayerOrderEP5CUnitii@@Base+0xc2>
   7c2b5:	4c 89 cf             	mov    rdi,r9
   7c2b8:	45 31 e4             	xor    r12d,r12d
   7c2bb:	e9 70 ff ff ff       	jmp    7c230 <_ZN9CActionAI14SerPlayerOrderEP5CUnitii@@Base+0xe0>
