
apk/lib/x86_64/libfortress-under-siege.so:     file format elf64-x86-64


Disassembly of section .text:

000000000007b690 <_ZN9CActionAI19PlayerNodeListOrderEP5CUnit@@Base>:
   7b690:	41 57                	push   r15
   7b692:	41 56                	push   r14
   7b694:	41 55                	push   r13
   7b696:	41 54                	push   r12
   7b698:	55                   	push   rbp
   7b699:	53                   	push   rbx
   7b69a:	48 8d 64 24 98       	lea    rsp,[rsp-0x68]
   7b69f:	48 8b 07             	mov    rax,QWORD PTR [rdi]
   7b6a2:	48 8b 4f 08          	mov    rcx,QWORD PTR [rdi+0x8]
   7b6a6:	48 39 c8             	cmp    rax,rcx
   7b6a9:	75 0e                	jne    7b6b9 <_ZN9CActionAI19PlayerNodeListOrderEP5CUnit@@Base+0x29>
   7b6ab:	e9 80 00 00 00       	jmp    7b730 <_ZN9CActionAI19PlayerNodeListOrderEP5CUnit@@Base+0xa0>
   7b6b0:	48 83 c0 10          	add    rax,0x10
   7b6b4:	48 39 c8             	cmp    rax,rcx
   7b6b7:	74 77                	je     7b730 <_ZN9CActionAI19PlayerNodeListOrderEP5CUnit@@Base+0xa0>
   7b6b9:	48 39 70 08          	cmp    QWORD PTR [rax+0x8],rsi
   7b6bd:	75 f1                	jne    7b6b0 <_ZN9CActionAI19PlayerNodeListOrderEP5CUnit@@Base+0x20>
   7b6bf:	48 89 f3             	mov    rbx,rsi
   7b6c2:	48 8d 70 10          	lea    rsi,[rax+0x10]
   7b6c6:	48 39 ce             	cmp    rsi,rcx
   7b6c9:	48 89 fd             	mov    rbp,rdi
   7b6cc:	44 8b 28             	mov    r13d,DWORD PTR [rax]
   7b6cf:	44 8b 70 04          	mov    r14d,DWORD PTR [rax+0x4]
   7b6d3:	74 1b                	je     7b6f0 <_ZN9CActionAI19PlayerNodeListOrderEP5CUnit@@Base+0x60>
   7b6d5:	48 89 ca             	mov    rdx,rcx
   7b6d8:	48 29 f2             	sub    rdx,rsi
   7b6db:	48 89 d7             	mov    rdi,rdx
   7b6de:	48 c1 ef 04          	shr    rdi,0x4
   7b6e2:	74 0c                	je     7b6f0 <_ZN9CActionAI19PlayerNodeListOrderEP5CUnit@@Base+0x60>
   7b6e4:	48 89 c7             	mov    rdi,rax
   7b6e7:	e8 74 38 fc ff       	call   3ef60 <memmove@plt>
   7b6ec:	48 8b 4d 08          	mov    rcx,QWORD PTR [rbp+0x8]
   7b6f0:	48 83 e9 10          	sub    rcx,0x10
   7b6f4:	48 83 fb a0          	cmp    rbx,0xffffffffffffffa0
   7b6f8:	48 89 4d 08          	mov    QWORD PTR [rbp+0x8],rcx
   7b6fc:	74 32                	je     7b730 <_ZN9CActionAI19PlayerNodeListOrderEP5CUnit@@Base+0xa0>
   7b6fe:	83 7b 50 02          	cmp    DWORD PTR [rbx+0x50],0x2
   7b702:	74 2c                	je     7b730 <_ZN9CActionAI19PlayerNodeListOrderEP5CUnit@@Base+0xa0>
   7b704:	44 0f b6 63 73       	movzx  r12d,BYTE PTR [rbx+0x73]
   7b709:	0f b6 4b 72          	movzx  ecx,BYTE PTR [rbx+0x72]
   7b70d:	45 39 e6             	cmp    r14d,r12d
   7b710:	44 89 e7             	mov    edi,r12d
   7b713:	89 ce                	mov    esi,ecx
   7b715:	75 29                	jne    7b740 <_ZN9CActionAI19PlayerNodeListOrderEP5CUnit@@Base+0xb0>
   7b717:	41 39 cd             	cmp    r13d,ecx
   7b71a:	75 24                	jne    7b740 <_ZN9CActionAI19PlayerNodeListOrderEP5CUnit@@Base+0xb0>
   7b71c:	c7 43 68 ff ff ff ff 	mov    DWORD PTR [rbx+0x68],0xffffffff
   7b723:	c7 43 6c 00 00 00 00 	mov    DWORD PTR [rbx+0x6c],0x0
   7b72a:	66 0f 1f 44 00 00    	nop    WORD PTR [rax+rax*1+0x0]
   7b730:	48 8d 64 24 68       	lea    rsp,[rsp+0x68]
   7b735:	5b                   	pop    rbx
   7b736:	5d                   	pop    rbp
   7b737:	41 5c                	pop    r12
   7b739:	41 5d                	pop    r13
   7b73b:	41 5e                	pop    r14
   7b73d:	41 5f                	pop    r15
   7b73f:	c3                   	ret
   7b740:	8b 85 00 04 00 00    	mov    eax,DWORD PTR [rbp+0x400]
   7b746:	45 31 d2             	xor    r10d,r10d
   7b749:	39 c1                	cmp    ecx,eax
   7b74b:	7d 2e                	jge    7b77b <_ZN9CActionAI19PlayerNodeListOrderEP5CUnit@@Base+0xeb>
   7b74d:	44 3b a5 04 04 00 00 	cmp    r12d,DWORD PTR [rbp+0x404]
   7b754:	7d 25                	jge    7b77b <_ZN9CActionAI19PlayerNodeListOrderEP5CUnit@@Base+0xeb>
   7b756:	4c 8b 8d f8 03 00 00 	mov    r9,QWORD PTR [rbp+0x3f8]
   7b75d:	40 0f b6 d7          	movzx  edx,dil
   7b761:	44 0f b6 c6          	movzx  r8d,sil
   7b765:	4f 8d 04 80          	lea    r8,[r8+r8*4]
   7b769:	49 8b 14 d1          	mov    rdx,QWORD PTR [r9+rdx*8]
   7b76d:	4a 8d 14 c2          	lea    rdx,[rdx+r8*8]
   7b771:	48 85 d2             	test   rdx,rdx
   7b774:	74 05                	je     7b77b <_ZN9CActionAI19PlayerNodeListOrderEP5CUnit@@Base+0xeb>
   7b776:	44 0f b6 52 20       	movzx  r10d,BYTE PTR [rdx+0x20]
   7b77b:	45 89 f0             	mov    r8d,r14d
   7b77e:	44 89 ea             	mov    edx,r13d
   7b781:	41 c1 e8 1f          	shr    r8d,0x1f
   7b785:	c1 ea 1f             	shr    edx,0x1f
   7b788:	45 89 c3             	mov    r11d,r8d
   7b78b:	41 08 d3             	or     r11b,dl
   7b78e:	0f 85 9c 01 00 00    	jne    7b930 <_ZN9CActionAI19PlayerNodeListOrderEP5CUnit@@Base+0x2a0>
   7b794:	41 39 c5             	cmp    r13d,eax
   7b797:	0f 8d 93 01 00 00    	jge    7b930 <_ZN9CActionAI19PlayerNodeListOrderEP5CUnit@@Base+0x2a0>
   7b79d:	44 3b b5 04 04 00 00 	cmp    r14d,DWORD PTR [rbp+0x404]
   7b7a4:	0f 8d 86 01 00 00    	jge    7b930 <_ZN9CActionAI19PlayerNodeListOrderEP5CUnit@@Base+0x2a0>
   7b7aa:	4c 8b 85 f8 03 00 00 	mov    r8,QWORD PTR [rbp+0x3f8]
   7b7b1:	49 63 c6             	movsxd rax,r14d
   7b7b4:	49 63 d5             	movsxd rdx,r13d
   7b7b7:	48 8d 14 92          	lea    rdx,[rdx+rdx*4]
   7b7bb:	49 8b 04 c0          	mov    rax,QWORD PTR [r8+rax*8]
   7b7bf:	4c 8d 3c d0          	lea    r15,[rax+rdx*8]
   7b7c3:	4d 85 ff             	test   r15,r15
   7b7c6:	0f 84 d4 00 00 00    	je     7b8a0 <_ZN9CActionAI19PlayerNodeListOrderEP5CUnit@@Base+0x210>
   7b7cc:	41 f6 07 01          	test   BYTE PTR [r15],0x1
   7b7d0:	0f 85 84 03 00 00    	jne    7bb5a <_ZN9CActionAI19PlayerNodeListOrderEP5CUnit@@Base+0x4ca>
   7b7d6:	41 0f b6 47 20       	movzx  eax,BYTE PTR [r15+0x20]
   7b7db:	88 44 24 32          	mov    BYTE PTR [rsp+0x32],al
   7b7df:	3a 83 3e 04 00 00    	cmp    al,BYTE PTR [rbx+0x43e]
   7b7e5:	0f 87 64 02 00 00    	ja     7ba4f <_ZN9CActionAI19PlayerNodeListOrderEP5CUnit@@Base+0x3bf>
   7b7eb:	0f b6 44 24 32       	movzx  eax,BYTE PTR [rsp+0x32]
   7b7f0:	83 f0 01             	xor    eax,0x1
   7b7f3:	41 38 c2             	cmp    r10b,al
   7b7f6:	0f 83 56 03 00 00    	jae    7bb52 <_ZN9CActionAI19PlayerNodeListOrderEP5CUnit@@Base+0x4c2>
   7b7fc:	41 8b 07             	mov    eax,DWORD PTR [r15]
   7b7ff:	a9 60 1e 00 00       	test   eax,0x1e60
   7b804:	0f 85 46 04 00 00    	jne    7bc50 <_ZN9CActionAI19PlayerNodeListOrderEP5CUnit@@Base+0x5c0>
   7b80a:	c1 e8 03             	shr    eax,0x3
   7b80d:	49 83 c7 10          	add    r15,0x10
   7b811:	41 89 c3             	mov    r11d,eax
   7b814:	49 8b 07             	mov    rax,QWORD PTR [r15]
   7b817:	41 83 e3 01          	and    r11d,0x1
   7b81b:	4c 39 f8             	cmp    rax,r15
   7b81e:	0f 84 04 04 00 00    	je     7bc28 <_ZN9CActionAI19PlayerNodeListOrderEP5CUnit@@Base+0x598>
   7b824:	4c 8b 40 10          	mov    r8,QWORD PTR [rax+0x10]
   7b828:	41 bf 01 00 00 00    	mov    r15d,0x1
   7b82e:	8b 83 d8 02 00 00    	mov    eax,DWORD PTR [rbx+0x2d8]
   7b834:	45 8b 48 50          	mov    r9d,DWORD PTR [r8+0x50]
   7b838:	85 c0                	test   eax,eax
   7b83a:	0f 85 0c 01 00 00    	jne    7b94c <_ZN9CActionAI19PlayerNodeListOrderEP5CUnit@@Base+0x2bc>
   7b840:	41 83 f9 02          	cmp    r9d,0x2
   7b844:	75 5a                	jne    7b8a0 <_ZN9CActionAI19PlayerNodeListOrderEP5CUnit@@Base+0x210>
   7b846:	48 8b 83 20 04 00 00 	mov    rax,QWORD PTR [rbx+0x420]
   7b84d:	44 29 e9             	sub    ecx,r13d
   7b850:	45 29 f4             	sub    r12d,r14d
   7b853:	0f af c9             	imul   ecx,ecx
   7b856:	45 0f af e4          	imul   r12d,r12d
   7b85a:	f3 0f 10 40 30       	movss  xmm0,DWORD PTR [rax+0x30]
   7b85f:	f3 0f 59 c0          	mulss  xmm0,xmm0
   7b863:	41 01 cc             	add    r12d,ecx
   7b866:	44 3a 54 24 32       	cmp    r10b,BYTE PTR [rsp+0x32]
   7b86b:	f3 0f 2c c0          	cvttss2si eax,xmm0
   7b86f:	76 0a                	jbe    7b87b <_ZN9CActionAI19PlayerNodeListOrderEP5CUnit@@Base+0x1eb>
   7b871:	41 83 ff 08          	cmp    r15d,0x8
   7b875:	0f 84 39 01 00 00    	je     7b9b4 <_ZN9CActionAI19PlayerNodeListOrderEP5CUnit@@Base+0x324>
   7b87b:	44 3a 54 24 32       	cmp    r10b,BYTE PTR [rsp+0x32]
   7b880:	74 06                	je     7b888 <_ZN9CActionAI19PlayerNodeListOrderEP5CUnit@@Base+0x1f8>
   7b882:	41 83 ff 02          	cmp    r15d,0x2
   7b886:	75 18                	jne    7b8a0 <_ZN9CActionAI19PlayerNodeListOrderEP5CUnit@@Base+0x210>
   7b888:	44 39 e0             	cmp    eax,r12d
   7b88b:	0f 8d 2c 01 00 00    	jge    7b9bd <_ZN9CActionAI19PlayerNodeListOrderEP5CUnit@@Base+0x32d>
   7b891:	41 83 ff 02          	cmp    r15d,0x2
   7b895:	0f 84 b4 01 00 00    	je     7ba4f <_ZN9CActionAI19PlayerNodeListOrderEP5CUnit@@Base+0x3bf>
   7b89b:	0f 1f 44 00 00       	nop    DWORD PTR [rax+rax*1+0x0]
   7b8a0:	c6 43 74 ff          	mov    BYTE PTR [rbx+0x74],0xff
   7b8a4:	c6 43 75 ff          	mov    BYTE PTR [rbx+0x75],0xff
   7b8a8:	c7 43 68 ff ff ff ff 	mov    DWORD PTR [rbx+0x68],0xffffffff
   7b8af:	81 7d 18 c2 00 00 00 	cmp    DWORD PTR [rbp+0x18],0xc2
   7b8b6:	c7 43 6c 00 00 00 00 	mov    DWORD PTR [rbx+0x6c],0x0
   7b8bd:	c6 45 38 00          	mov    BYTE PTR [rbp+0x38],0x0
   7b8c1:	c7 45 34 02 00 00 00 	mov    DWORD PTR [rbp+0x34],0x2
   7b8c8:	c7 45 30 c3 00 00 00 	mov    DWORD PTR [rbp+0x30],0xc3
   7b8cf:	40 88 75 3c          	mov    BYTE PTR [rbp+0x3c],sil
   7b8d3:	40 88 7d 3d          	mov    BYTE PTR [rbp+0x3d],dil
   7b8d7:	44 88 6d 3a          	mov    BYTE PTR [rbp+0x3a],r13b
   7b8db:	44 88 75 3b          	mov    BYTE PTR [rbp+0x3b],r14b
   7b8df:	48 c7 45 40 00 00 00 	mov    QWORD PTR [rbp+0x40],0x0
   7b8e6:	00 
   7b8e7:	c6 45 39 01          	mov    BYTE PTR [rbp+0x39],0x1
   7b8eb:	0f 8f 3f fe ff ff    	jg     7b730 <_ZN9CActionAI19PlayerNodeListOrderEP5CUnit@@Base+0xa0>
   7b8f1:	c6 45 20 00          	mov    BYTE PTR [rbp+0x20],0x0
   7b8f5:	c7 45 1c 02 00 00 00 	mov    DWORD PTR [rbp+0x1c],0x2
   7b8fc:	c7 45 18 c3 00 00 00 	mov    DWORD PTR [rbp+0x18],0xc3
   7b903:	40 88 75 24          	mov    BYTE PTR [rbp+0x24],sil
   7b907:	40 88 7d 25          	mov    BYTE PTR [rbp+0x25],dil
   7b90b:	44 88 6d 22          	mov    BYTE PTR [rbp+0x22],r13b
   7b90f:	44 88 75 23          	mov    BYTE PTR [rbp+0x23],r14b
   7b913:	48 c7 45 28 00 00 00 	mov    QWORD PTR [rbp+0x28],0x0
   7b91a:	00 
   7b91b:	c6 45 21 01          	mov    BYTE PTR [rbp+0x21],0x1
   7b91f:	48 8d 64 24 68       	lea    rsp,[rsp+0x68]
   7b924:	5b                   	pop    rbx
   7b925:	5d                   	pop    rbp
   7b926:	41 5c                	pop    r12
   7b928:	41 5d                	pop    r13
   7b92a:	41 5e                	pop    r14
   7b92c:	41 5f                	pop    r15
   7b92e:	c3                   	ret
   7b92f:	90                   	nop
   7b930:	8b 83 d8 02 00 00    	mov    eax,DWORD PTR [rbx+0x2d8]
   7b936:	85 c0                	test   eax,eax
   7b938:	0f 84 62 ff ff ff    	je     7b8a0 <_ZN9CActionAI19PlayerNodeListOrderEP5CUnit@@Base+0x210>
   7b93e:	45 31 c0             	xor    r8d,r8d
   7b941:	45 31 db             	xor    r11d,r11d
   7b944:	c6 44 24 32 00       	mov    BYTE PTR [rsp+0x32],0x0
   7b949:	45 31 c9             	xor    r9d,r9d
   7b94c:	8d 50 ff             	lea    edx,[rax-0x1]
   7b94f:	41 bf 01 00 00 00    	mov    r15d,0x1
   7b955:	83 fa 01             	cmp    edx,0x1
   7b958:	0f 86 e2 fe ff ff    	jbe    7b840 <_ZN9CActionAI19PlayerNodeListOrderEP5CUnit@@Base+0x1b0>
   7b95e:	8d 50 fc             	lea    edx,[rax-0x4]
   7b961:	83 fa 01             	cmp    edx,0x1
   7b964:	0f 86 16 01 00 00    	jbe    7ba80 <_ZN9CActionAI19PlayerNodeListOrderEP5CUnit@@Base+0x3f0>
   7b96a:	83 f8 03             	cmp    eax,0x3
   7b96d:	41 bf 04 00 00 00    	mov    r15d,0x4
   7b973:	0f 84 c7 fe ff ff    	je     7b840 <_ZN9CActionAI19PlayerNodeListOrderEP5CUnit@@Base+0x1b0>
   7b979:	83 f8 06             	cmp    eax,0x6
   7b97c:	41 bf 08 00 00 00    	mov    r15d,0x8
   7b982:	0f 84 b8 fe ff ff    	je     7b840 <_ZN9CActionAI19PlayerNodeListOrderEP5CUnit@@Base+0x1b0>
   7b988:	83 f8 09             	cmp    eax,0x9
   7b98b:	41 b7 10             	mov    r15b,0x10
   7b98e:	0f 84 ac fe ff ff    	je     7b840 <_ZN9CActionAI19PlayerNodeListOrderEP5CUnit@@Base+0x1b0>
   7b994:	83 f8 0a             	cmp    eax,0xa
   7b997:	41 b7 20             	mov    r15b,0x20
   7b99a:	0f 84 a0 fe ff ff    	je     7b840 <_ZN9CActionAI19PlayerNodeListOrderEP5CUnit@@Base+0x1b0>
   7b9a0:	83 f8 07             	cmp    eax,0x7
   7b9a3:	41 b7 00             	mov    r15b,0x0
   7b9a6:	b8 40 00 00 00       	mov    eax,0x40
   7b9ab:	44 0f 44 f8          	cmove  r15d,eax
   7b9af:	e9 8c fe ff ff       	jmp    7b840 <_ZN9CActionAI19PlayerNodeListOrderEP5CUnit@@Base+0x1b0>
   7b9b4:	44 39 e0             	cmp    eax,r12d
   7b9b7:	0f 8c e3 fe ff ff    	jl     7b8a0 <_ZN9CActionAI19PlayerNodeListOrderEP5CUnit@@Base+0x210>
   7b9bd:	4d 85 c0             	test   r8,r8
   7b9c0:	44 89 e9             	mov    ecx,r13d
   7b9c3:	c6 45 38 00          	mov    BYTE PTR [rbp+0x38],0x0
   7b9c7:	44 89 f2             	mov    edx,r14d
   7b9ca:	c7 45 34 10 00 00 00 	mov    DWORD PTR [rbp+0x34],0x10
   7b9d1:	c7 45 30 c3 00 00 00 	mov    DWORD PTR [rbp+0x30],0xc3
   7b9d8:	40 88 75 3c          	mov    BYTE PTR [rbp+0x3c],sil
   7b9dc:	40 88 7d 3d          	mov    BYTE PTR [rbp+0x3d],dil
   7b9e0:	44 88 6d 3a          	mov    BYTE PTR [rbp+0x3a],r13b
   7b9e4:	44 88 75 3b          	mov    BYTE PTR [rbp+0x3b],r14b
   7b9e8:	4c 89 45 40          	mov    QWORD PTR [rbp+0x40],r8
   7b9ec:	c6 45 39 00          	mov    BYTE PTR [rbp+0x39],0x0
   7b9f0:	74 23                	je     7ba15 <_ZN9CActionAI19PlayerNodeListOrderEP5CUnit@@Base+0x385>
   7b9f2:	41 8b 40 30          	mov    eax,DWORD PTR [r8+0x30]
   7b9f6:	85 c0                	test   eax,eax
   7b9f8:	0f 8e 32 fd ff ff    	jle    7b730 <_ZN9CActionAI19PlayerNodeListOrderEP5CUnit@@Base+0xa0>
   7b9fe:	41 8b 80 dc 02 00 00 	mov    eax,DWORD PTR [r8+0x2dc]
   7ba05:	2d 00 20 00 00       	sub    eax,0x2000
   7ba0a:	a9 ff df ff ff       	test   eax,0xffffdfff
   7ba0f:	0f 84 1b fd ff ff    	je     7b730 <_ZN9CActionAI19PlayerNodeListOrderEP5CUnit@@Base+0xa0>
   7ba15:	81 7d 18 c2 00 00 00 	cmp    DWORD PTR [rbp+0x18],0xc2
   7ba1c:	0f 8f 0e fd ff ff    	jg     7b730 <_ZN9CActionAI19PlayerNodeListOrderEP5CUnit@@Base+0xa0>
   7ba22:	c6 45 20 00          	mov    BYTE PTR [rbp+0x20],0x0
   7ba26:	c7 45 1c 10 00 00 00 	mov    DWORD PTR [rbp+0x1c],0x10
   7ba2d:	c7 45 18 c3 00 00 00 	mov    DWORD PTR [rbp+0x18],0xc3
   7ba34:	40 88 75 24          	mov    BYTE PTR [rbp+0x24],sil
   7ba38:	40 88 7d 25          	mov    BYTE PTR [rbp+0x25],dil
   7ba3c:	88 4d 22             	mov    BYTE PTR [rbp+0x22],cl
   7ba3f:	88 55 23             	mov    BYTE PTR [rbp+0x23],dl
   7ba42:	4c 89 45 28          	mov    QWORD PTR [rbp+0x28],r8
   7ba46:	c6 45 21 00          	mov    BYTE PTR [rbp+0x21],0x0
   7ba4a:	e9 e1 fc ff ff       	jmp    7b730 <_ZN9CActionAI19PlayerNodeListOrderEP5CUnit@@Base+0xa0>
   7ba4f:	c6 83 cc 02 00 00 0b 	mov    BYTE PTR [rbx+0x2cc],0xb
   7ba56:	e8 e5 28 fc ff       	call   3e340 <rand@plt>
   7ba5b:	ba 56 55 55 55       	mov    edx,0x55555556
   7ba60:	89 c1                	mov    ecx,eax
   7ba62:	f7 ea                	imul   edx
   7ba64:	89 c8                	mov    eax,ecx
   7ba66:	c1 f8 1f             	sar    eax,0x1f
   7ba69:	29 c2                	sub    edx,eax
   7ba6b:	8d 04 52             	lea    eax,[rdx+rdx*2]
   7ba6e:	29 c1                	sub    ecx,eax
   7ba70:	89 c8                	mov    eax,ecx
   7ba72:	83 c0 03             	add    eax,0x3
   7ba75:	88 83 cd 02 00 00    	mov    BYTE PTR [rbx+0x2cd],al
   7ba7b:	e9 b0 fc ff ff       	jmp    7b730 <_ZN9CActionAI19PlayerNodeListOrderEP5CUnit@@Base+0xa0>
   7ba80:	45 84 db             	test   r11b,r11b
   7ba83:	41 bf 02 00 00 00    	mov    r15d,0x2
   7ba89:	0f 84 b1 fd ff ff    	je     7b840 <_ZN9CActionAI19PlayerNodeListOrderEP5CUnit@@Base+0x1b0>
   7ba8f:	48 8b 83 20 04 00 00 	mov    rax,QWORD PTR [rbx+0x420]
   7ba96:	f3 44 0f 2c 78 30    	cvttss2si r15d,DWORD PTR [rax+0x30]
   7ba9c:	44 89 e0             	mov    eax,r12d
   7ba9f:	44 29 f0             	sub    eax,r14d
   7baa2:	f3 0f 2a c8          	cvtsi2ss xmm1,eax
   7baa6:	89 c8                	mov    eax,ecx
   7baa8:	44 29 e8             	sub    eax,r13d
   7baab:	f3 0f 2a c0          	cvtsi2ss xmm0,eax
   7baaf:	f3 0f 5a c9          	cvtss2sd xmm1,xmm1
   7bab3:	f3 0f 5a c0          	cvtss2sd xmm0,xmm0
   7bab7:	f2 0f 59 c9          	mulsd  xmm1,xmm1
   7babb:	f2 0f 59 c0          	mulsd  xmm0,xmm0
   7babf:	f2 0f 58 c8          	addsd  xmm1,xmm0
   7bac3:	f2 0f 51 c1          	sqrtsd xmm0,xmm1
   7bac7:	66 0f 2e c0          	ucomisd xmm0,xmm0
   7bacb:	0f 8a 27 06 00 00    	jp     7c0f8 <_ZN9CActionAI19PlayerNodeListOrderEP5CUnit@@Base+0xa68>
   7bad1:	f2 0f 2c c0          	cvttsd2si eax,xmm0
   7bad5:	41 39 c7             	cmp    r15d,eax
   7bad8:	0f 8c d6 00 00 00    	jl     7bbb4 <_ZN9CActionAI19PlayerNodeListOrderEP5CUnit@@Base+0x524>
   7bade:	81 7d 18 c2 00 00 00 	cmp    DWORD PTR [rbp+0x18],0xc2
   7bae5:	41 bf 02 00 00 00    	mov    r15d,0x2
   7baeb:	c6 45 38 00          	mov    BYTE PTR [rbp+0x38],0x0
   7baef:	c7 45 34 10 00 00 00 	mov    DWORD PTR [rbp+0x34],0x10
   7baf6:	c7 45 30 c3 00 00 00 	mov    DWORD PTR [rbp+0x30],0xc3
   7bafd:	40 88 75 3c          	mov    BYTE PTR [rbp+0x3c],sil
   7bb01:	40 88 7d 3d          	mov    BYTE PTR [rbp+0x3d],dil
   7bb05:	44 88 6d 3a          	mov    BYTE PTR [rbp+0x3a],r13b
   7bb09:	44 88 75 3b          	mov    BYTE PTR [rbp+0x3b],r14b
   7bb0d:	48 c7 45 40 00 00 00 	mov    QWORD PTR [rbp+0x40],0x0
   7bb14:	00 
   7bb15:	c6 45 39 00          	mov    BYTE PTR [rbp+0x39],0x0
   7bb19:	0f 8f 21 fd ff ff    	jg     7b840 <_ZN9CActionAI19PlayerNodeListOrderEP5CUnit@@Base+0x1b0>
   7bb1f:	c6 45 20 00          	mov    BYTE PTR [rbp+0x20],0x0
   7bb23:	c7 45 1c 10 00 00 00 	mov    DWORD PTR [rbp+0x1c],0x10
   7bb2a:	c7 45 18 c3 00 00 00 	mov    DWORD PTR [rbp+0x18],0xc3
   7bb31:	40 88 75 24          	mov    BYTE PTR [rbp+0x24],sil
   7bb35:	40 88 7d 25          	mov    BYTE PTR [rbp+0x25],dil
   7bb39:	44 88 6d 22          	mov    BYTE PTR [rbp+0x22],r13b
   7bb3d:	44 88 75 23          	mov    BYTE PTR [rbp+0x23],r14b
   7bb41:	48 c7 45 28 00 00 00 	mov    QWORD PTR [rbp+0x28],0x0
   7bb48:	00 
   7bb49:	c6 45 21 00          	mov    BYTE PTR [rbp+0x21],0x0
   7bb4d:	e9 ee fc ff ff       	jmp    7b840 <_ZN9CActionAI19PlayerNodeListOrderEP5CUnit@@Base+0x1b0>
   7bb52:	41 8b 07             	mov    eax,DWORD PTR [r15]
   7bb55:	e9 b0 fc ff ff       	jmp    7b80a <_ZN9CActionAI19PlayerNodeListOrderEP5CUnit@@Base+0x17a>
   7bb5a:	c6 83 cc 02 00 00 0b 	mov    BYTE PTR [rbx+0x2cc],0xb
   7bb61:	40 88 7c 24 08       	mov    BYTE PTR [rsp+0x8],dil
   7bb66:	89 4c 24 04          	mov    DWORD PTR [rsp+0x4],ecx
   7bb6a:	40 88 34 24          	mov    BYTE PTR [rsp],sil
   7bb6e:	44 88 54 24 32       	mov    BYTE PTR [rsp+0x32],r10b
   7bb73:	e8 c8 27 fc ff       	call   3e340 <rand@plt>
   7bb78:	ba 56 55 55 55       	mov    edx,0x55555556
   7bb7d:	41 89 c0             	mov    r8d,eax
   7bb80:	f7 ea                	imul   edx
   7bb82:	44 89 c0             	mov    eax,r8d
   7bb85:	c1 f8 1f             	sar    eax,0x1f
   7bb88:	0f b6 7c 24 08       	movzx  edi,BYTE PTR [rsp+0x8]
   7bb8d:	8b 4c 24 04          	mov    ecx,DWORD PTR [rsp+0x4]
   7bb91:	29 c2                	sub    edx,eax
   7bb93:	0f b6 34 24          	movzx  esi,BYTE PTR [rsp]
   7bb97:	8d 04 52             	lea    eax,[rdx+rdx*2]
   7bb9a:	44 0f b6 54 24 32    	movzx  r10d,BYTE PTR [rsp+0x32]
   7bba0:	41 29 c0             	sub    r8d,eax
   7bba3:	44 89 c0             	mov    eax,r8d
   7bba6:	83 c0 03             	add    eax,0x3
   7bba9:	88 83 cd 02 00 00    	mov    BYTE PTR [rbx+0x2cd],al
   7bbaf:	e9 22 fc ff ff       	jmp    7b7d6 <_ZN9CActionAI19PlayerNodeListOrderEP5CUnit@@Base+0x146>
   7bbb4:	c6 83 cc 02 00 00 0b 	mov    BYTE PTR [rbx+0x2cc],0xb
   7bbbb:	41 bf 02 00 00 00    	mov    r15d,0x2
   7bbc1:	44 89 4c 24 18       	mov    DWORD PTR [rsp+0x18],r9d
   7bbc6:	4c 89 44 24 10       	mov    QWORD PTR [rsp+0x10],r8
   7bbcb:	40 88 7c 24 0c       	mov    BYTE PTR [rsp+0xc],dil
   7bbd0:	89 4c 24 08          	mov    DWORD PTR [rsp+0x8],ecx
   7bbd4:	40 88 74 24 04       	mov    BYTE PTR [rsp+0x4],sil
   7bbd9:	44 88 14 24          	mov    BYTE PTR [rsp],r10b
   7bbdd:	e8 5e 27 fc ff       	call   3e340 <rand@plt>
   7bbe2:	ba 56 55 55 55       	mov    edx,0x55555556
   7bbe7:	41 89 c3             	mov    r11d,eax
   7bbea:	f7 ea                	imul   edx
   7bbec:	44 89 d8             	mov    eax,r11d
   7bbef:	c1 f8 1f             	sar    eax,0x1f
   7bbf2:	44 0f b6 14 24       	movzx  r10d,BYTE PTR [rsp]
   7bbf7:	0f b6 74 24 04       	movzx  esi,BYTE PTR [rsp+0x4]
   7bbfc:	29 c2                	sub    edx,eax
   7bbfe:	8b 4c 24 08          	mov    ecx,DWORD PTR [rsp+0x8]
   7bc02:	8d 04 52             	lea    eax,[rdx+rdx*2]
   7bc05:	0f b6 7c 24 0c       	movzx  edi,BYTE PTR [rsp+0xc]
   7bc0a:	41 29 c3             	sub    r11d,eax
   7bc0d:	4c 8b 44 24 10       	mov    r8,QWORD PTR [rsp+0x10]
   7bc12:	44 89 d8             	mov    eax,r11d
   7bc15:	44 8b 4c 24 18       	mov    r9d,DWORD PTR [rsp+0x18]
   7bc1a:	83 c0 03             	add    eax,0x3
   7bc1d:	88 83 cd 02 00 00    	mov    BYTE PTR [rbx+0x2cd],al
   7bc23:	e9 18 fc ff ff       	jmp    7b840 <_ZN9CActionAI19PlayerNodeListOrderEP5CUnit@@Base+0x1b0>
   7bc28:	8b 83 d8 02 00 00    	mov    eax,DWORD PTR [rbx+0x2d8]
   7bc2e:	83 e8 04             	sub    eax,0x4
   7bc31:	83 f8 01             	cmp    eax,0x1
   7bc34:	0f 87 66 fc ff ff    	ja     7b8a0 <_ZN9CActionAI19PlayerNodeListOrderEP5CUnit@@Base+0x210>
   7bc3a:	45 84 db             	test   r11b,r11b
   7bc3d:	0f 84 5d fc ff ff    	je     7b8a0 <_ZN9CActionAI19PlayerNodeListOrderEP5CUnit@@Base+0x210>
   7bc43:	45 31 c0             	xor    r8d,r8d
   7bc46:	45 31 c9             	xor    r9d,r9d
   7bc49:	e9 41 fe ff ff       	jmp    7ba8f <_ZN9CActionAI19PlayerNodeListOrderEP5CUnit@@Base+0x3ff>
   7bc4e:	66 90                	xchg   ax,ax
   7bc50:	45 89 e9             	mov    r9d,r13d
   7bc53:	44 89 f2             	mov    edx,r14d
   7bc56:	41 29 c9             	sub    r9d,ecx
   7bc59:	44 29 e2             	sub    edx,r12d
   7bc5c:	c7 44 24 08 01 00 00 	mov    DWORD PTR [rsp+0x8],0x1
   7bc63:	00 
   7bc64:	45 85 c9             	test   r9d,r9d
   7bc67:	7f 12                	jg     7bc7b <_ZN9CActionAI19PlayerNodeListOrderEP5CUnit@@Base+0x5eb>
   7bc69:	45 31 db             	xor    r11d,r11d
   7bc6c:	41 39 cd             	cmp    r13d,ecx
   7bc6f:	41 0f 95 c3          	setne  r11b
   7bc73:	41 f7 db             	neg    r11d
   7bc76:	44 89 5c 24 08       	mov    DWORD PTR [rsp+0x8],r11d
   7bc7b:	85 d2                	test   edx,edx
   7bc7d:	0f 8e 96 01 00 00    	jle    7be19 <_ZN9CActionAI19PlayerNodeListOrderEP5CUnit@@Base+0x789>
   7bc83:	c7 44 24 04 01 00 00 	mov    DWORD PTR [rsp+0x4],0x1
   7bc8a:	00 
   7bc8b:	45 89 c8             	mov    r8d,r9d
   7bc8e:	41 c1 f8 1f          	sar    r8d,0x1f
   7bc92:	45 31 c1             	xor    r9d,r8d
   7bc95:	45 29 c1             	sub    r9d,r8d
   7bc98:	41 89 d0             	mov    r8d,edx
   7bc9b:	41 c1 f8 1f          	sar    r8d,0x1f
   7bc9f:	44 31 c2             	xor    edx,r8d
   7bca2:	44 29 c2             	sub    edx,r8d
   7bca5:	89 54 24 0c          	mov    DWORD PTR [rsp+0xc],edx
   7bca9:	41 39 d1             	cmp    r9d,edx
   7bcac:	0f 8c 7e 01 00 00    	jl     7be30 <_ZN9CActionAI19PlayerNodeListOrderEP5CUnit@@Base+0x7a0>
   7bcb2:	41 89 d3             	mov    r11d,edx
   7bcb5:	01 d2                	add    edx,edx
   7bcb7:	89 54 24 18          	mov    DWORD PTR [rsp+0x18],edx
   7bcbb:	44 29 ca             	sub    edx,r9d
   7bcbe:	89 54 24 10          	mov    DWORD PTR [rsp+0x10],edx
   7bcc2:	45 85 c9             	test   r9d,r9d
   7bcc5:	0f 84 74 04 00 00    	je     7c13f <_ZN9CActionAI19PlayerNodeListOrderEP5CUnit@@Base+0xaaf>
   7bccb:	40 88 74 24 33       	mov    BYTE PTR [rsp+0x33],sil
   7bcd0:	44 89 da             	mov    edx,r11d
   7bcd3:	44 8b 5c 24 08       	mov    r11d,DWORD PTR [rsp+0x8]
   7bcd8:	44 29 ca             	sub    edx,r9d
   7bcdb:	89 4c 24 34          	mov    DWORD PTR [rsp+0x34],ecx
   7bcdf:	8d 04 12             	lea    eax,[rdx+rdx*1]
   7bce2:	89 44 24 1c          	mov    DWORD PTR [rsp+0x1c],eax
   7bce6:	c7 44 24 0c 00 00 00 	mov    DWORD PTR [rsp+0xc],0x0
   7bced:	00 
   7bcee:	4d 63 c3             	movsxd r8,r11d
   7bcf1:	c7 04 24 00 00 00 00 	mov    DWORD PTR [rsp],0x0
   7bcf8:	4b 8d 14 80          	lea    rdx,[r8+r8*4]
   7bcfc:	44                   	rex.R
   7bcfd:	88                   	.byte 0x88
   7bcfe:	54                   	push   rsp
   7bcff:	24                   	.byte 0x24
