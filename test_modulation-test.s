	.file	"test.cpp"
	.text
	.section .rdata,"dr"
	.align 4
_ZL11SIGNAL_SIZE:
	.long	1000
	.align 4
_ZL12MESSAGE_SIZE:
	.long	10
.LC0:
	.ascii ": \0"
.LC1:
	.ascii " \0"
.LC2:
	.ascii "...\0"
	.text
	.globl	_Z12print_signalPKcPdii
	.def	_Z12print_signalPKcPdii;	.scl	2;	.type	32;	.endef
	.seh_proc	_Z12print_signalPKcPdii
_Z12print_signalPKcPdii:
.LFB2195:
	pushq	%rbp
	.seh_pushreg	%rbp
	movq	%rsp, %rbp
	.seh_setframe	%rbp, 0
	subq	$48, %rsp
	.seh_stackalloc	48
	.seh_endprologue
	movq	%rcx, 16(%rbp)
	movq	%rdx, 24(%rbp)
	movl	%r8d, 32(%rbp)
	movl	%r9d, 40(%rbp)
	movq	16(%rbp), %rdx
	movq	.refptr._ZSt4cout(%rip), %rax
	movq	%rax, %rcx
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
	movq	%rax, %rcx
	leaq	.LC0(%rip), %rax
	movq	%rax, %rdx
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
	movl	$0, -4(%rbp)
	jmp	.L2
.L4:
	movl	-4(%rbp), %eax
	cltq
	leaq	0(,%rax,8), %rdx
	movq	24(%rbp), %rax
	addq	%rdx, %rax
	movsd	(%rax), %xmm0
	movq	.refptr._ZSt4cout(%rip), %rax
	movapd	%xmm0, %xmm1
	movq	%rax, %rcx
	call	_ZNSolsEd
	movq	%rax, %rcx
	leaq	.LC1(%rip), %rax
	movq	%rax, %rdx
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
	addl	$1, -4(%rbp)
.L2:
	movl	-4(%rbp), %eax
	cmpl	40(%rbp), %eax
	jge	.L3
	movl	-4(%rbp), %eax
	cmpl	32(%rbp), %eax
	jl	.L4
.L3:
	movl	32(%rbp), %eax
	cmpl	40(%rbp), %eax
	jle	.L5
	leaq	.LC2(%rip), %rdx
	movq	.refptr._ZSt4cout(%rip), %rax
	movq	%rax, %rcx
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
.L5:
	movq	.refptr._ZSt4endlIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_(%rip), %rdx
	movq	.refptr._ZSt4cout(%rip), %rax
	movq	%rax, %rcx
	call	_ZNSolsEPFRSoS_E
	nop
	addq	$48, %rsp
	popq	%rbp
	ret
	.seh_endproc
	.globl	_Z21print_digital_messagePKcPhi
	.def	_Z21print_digital_messagePKcPhi;	.scl	2;	.type	32;	.endef
	.seh_proc	_Z21print_digital_messagePKcPhi
_Z21print_digital_messagePKcPhi:
.LFB2196:
	pushq	%rbp
	.seh_pushreg	%rbp
	movq	%rsp, %rbp
	.seh_setframe	%rbp, 0
	subq	$48, %rsp
	.seh_stackalloc	48
	.seh_endprologue
	movq	%rcx, 16(%rbp)
	movq	%rdx, 24(%rbp)
	movl	%r8d, 32(%rbp)
	movq	16(%rbp), %rdx
	movq	.refptr._ZSt4cout(%rip), %rax
	movq	%rax, %rcx
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
	movq	%rax, %rcx
	leaq	.LC0(%rip), %rax
	movq	%rax, %rdx
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
	movl	$0, -4(%rbp)
	jmp	.L7
.L8:
	movl	-4(%rbp), %eax
	movslq	%eax, %rdx
	movq	24(%rbp), %rax
	addq	%rdx, %rax
	movzbl	(%rax), %eax
	movzbl	%al, %edx
	movq	.refptr._ZSt4cout(%rip), %rax
	movq	%rax, %rcx
	call	_ZNSolsEi
	movq	%rax, %rcx
	leaq	.LC1(%rip), %rax
	movq	%rax, %rdx
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
	addl	$1, -4(%rbp)
.L7:
	movl	-4(%rbp), %eax
	cmpl	32(%rbp), %eax
	jl	.L8
	movq	.refptr._ZSt4endlIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_(%rip), %rdx
	movq	.refptr._ZSt4cout(%rip), %rax
	movq	%rax, %rcx
	call	_ZNSolsEPFRSoS_E
	nop
	addq	$48, %rsp
	popq	%rbp
	ret
	.seh_endproc
	.section .rdata,"dr"
.LC3:
	.ascii "\347\224\237\346\210\220\350\275\275\344\275\223\344\277\241\345\217\267\346\210\220\345\212\237\0"
.LC4:
	.ascii "\350\275\275\344\275\223\344\277\241\345\217\267\0"
.LC5:
	.ascii "\347\224\237\346\210\220\350\275\275\344\275\223\344\277\241\345\217\267\345\244\261\350\264\245\0"
	.align 8
.LC6:
	.ascii "\347\224\237\346\210\220\346\225\260\345\255\227\350\260\203\345\210\266\344\277\241\345\217\267\346\210\220\345\212\237\0"
.LC7:
	.ascii "\346\225\260\345\255\227\350\260\203\345\210\266\344\277\241\345\217\267\0"
	.align 8
.LC8:
	.ascii "\347\224\237\346\210\220\346\225\260\345\255\227\350\260\203\345\210\266\344\277\241\345\217\267\345\244\261\350\264\245\0"
	.align 8
.LC9:
	.ascii "\347\224\237\346\210\220\346\250\241\346\213\237\350\260\203\345\210\266\344\277\241\345\217\267\346\210\220\345\212\237\0"
.LC10:
	.ascii "\346\250\241\346\213\237\350\260\203\345\210\266\344\277\241\345\217\267\0"
	.align 8
.LC11:
	.ascii "\347\224\237\346\210\220\346\250\241\346\213\237\350\260\203\345\210\266\344\277\241\345\217\267\345\244\261\350\264\245\0"
.LC12:
	.ascii "\346\225\260\345\255\227\351\242\221\347\216\207\350\260\203\345\210\266\346\210\220\345\212\237\0"
.LC13:
	.ascii "\346\225\260\345\255\227\350\260\203\351\242\221\344\277\241\345\217\267\0"
.LC14:
	.ascii "\346\225\260\345\255\227\351\242\221\347\216\207\350\260\203\345\210\266\345\244\261\350\264\245\0"
.LC15:
	.ascii "\346\250\241\346\213\237\351\242\221\347\216\207\350\260\203\345\210\266\346\210\220\345\212\237\0"
.LC16:
	.ascii "\346\250\241\346\213\237\350\260\203\351\242\221\344\277\241\345\217\267\0"
.LC17:
	.ascii "\346\250\241\346\213\237\351\242\221\347\216\207\350\260\203\345\210\266\345\244\261\350\264\245\0"
.LC18:
	.ascii "\346\225\260\345\255\227\345\271\205\345\272\246\350\260\203\345\210\266\346\210\220\345\212\237\0"
.LC19:
	.ascii "\346\225\260\345\255\227\350\260\203\345\271\205\344\277\241\345\217\267\0"
.LC20:
	.ascii "\346\225\260\345\255\227\345\271\205\345\272\246\350\260\203\345\210\266\345\244\261\350\264\245\0"
.LC21:
	.ascii "\346\250\241\346\213\237\345\271\205\345\272\246\350\260\203\345\210\266\346\210\220\345\212\237\0"
.LC22:
	.ascii "\346\250\241\346\213\237\350\260\203\345\271\205\344\277\241\345\217\267\0"
.LC23:
	.ascii "\346\250\241\346\213\237\345\271\205\345\272\246\350\260\203\345\210\266\345\244\261\350\264\245\0"
.LC24:
	.ascii "\346\225\260\345\255\227\347\233\270\344\275\215\350\260\203\345\210\266\346\210\220\345\212\237\0"
.LC25:
	.ascii "\346\225\260\345\255\227\350\260\203\347\233\270\344\277\241\345\217\267\0"
.LC26:
	.ascii "\346\225\260\345\255\227\347\233\270\344\275\215\350\260\203\345\210\266\345\244\261\350\264\245\0"
.LC27:
	.ascii "\346\250\241\346\213\237\347\233\270\344\275\215\350\260\203\345\210\266\346\210\220\345\212\237\0"
.LC28:
	.ascii "\346\250\241\346\213\237\350\260\203\347\233\270\344\277\241\345\217\267\0"
.LC29:
	.ascii "\346\250\241\346\213\237\347\233\270\344\275\215\350\260\203\345\210\266\345\244\261\350\264\245\0"
	.text
	.globl	main
	.def	main;	.scl	2;	.type	32;	.endef
	.seh_proc	main
main:
.LFB2197:
	pushq	%rbp
	.seh_pushreg	%rbp
	movl	$64080, %eax
	call	___chkstk_ms
	subq	%rax, %rsp
	.seh_stackalloc	64080
	leaq	128(%rsp), %rbp
	.seh_setframe	%rbp, 128
	.seh_endprologue
	call	__main
	leaq	55920(%rbp), %rax
	movl	$1000, %edx
	movq	%rax, %rcx
	call	_Z21generate_cover_signalPdi
	movl	%eax, 63924(%rbp)
	cmpl	$0, 63924(%rbp)
	jne	.L10
	leaq	.LC3(%rip), %rdx
	movq	.refptr._ZSt4cout(%rip), %rax
	movq	%rax, %rcx
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
	movq	%rax, %rcx
	movq	.refptr._ZSt4endlIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_(%rip), %rax
	movq	%rax, %rdx
	call	_ZNSolsEPFRSoS_E
	leaq	55920(%rbp), %rax
	leaq	.LC4(%rip), %rcx
	movl	$20, %r9d
	movl	$1000, %r8d
	movq	%rax, %rdx
	call	_Z12print_signalPKcPdii
	jmp	.L11
.L10:
	leaq	.LC5(%rip), %rdx
	movq	.refptr._ZSt4cout(%rip), %rax
	movq	%rax, %rcx
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
	movq	%rax, %rcx
	movq	.refptr._ZSt4endlIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_(%rip), %rax
	movq	%rax, %rdx
	call	_ZNSolsEPFRSoS_E
.L11:
	leaq	55910(%rbp), %rax
	movl	$10, %edx
	movq	%rax, %rcx
	call	_Z34simulate_digital_modulation_signalPhi
	movl	%eax, 63924(%rbp)
	cmpl	$0, 63924(%rbp)
	jne	.L12
	leaq	.LC6(%rip), %rdx
	movq	.refptr._ZSt4cout(%rip), %rax
	movq	%rax, %rcx
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
	movq	%rax, %rcx
	movq	.refptr._ZSt4endlIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_(%rip), %rax
	movq	%rax, %rdx
	call	_ZNSolsEPFRSoS_E
	leaq	55910(%rbp), %rax
	leaq	.LC7(%rip), %rcx
	movl	$10, %r8d
	movq	%rax, %rdx
	call	_Z21print_digital_messagePKcPhi
	jmp	.L13
.L12:
	leaq	.LC8(%rip), %rdx
	movq	.refptr._ZSt4cout(%rip), %rax
	movq	%rax, %rcx
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
	movq	%rax, %rcx
	movq	.refptr._ZSt4endlIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_(%rip), %rax
	movq	%rax, %rdx
	call	_ZNSolsEPFRSoS_E
.L13:
	leaq	47904(%rbp), %rax
	movl	$1000, %edx
	movq	%rax, %rcx
	call	_Z33simulate_analog_modulation_signalPdi
	movl	%eax, 63924(%rbp)
	cmpl	$0, 63924(%rbp)
	jne	.L14
	leaq	.LC9(%rip), %rdx
	movq	.refptr._ZSt4cout(%rip), %rax
	movq	%rax, %rcx
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
	movq	%rax, %rcx
	movq	.refptr._ZSt4endlIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_(%rip), %rax
	movq	%rax, %rdx
	call	_ZNSolsEPFRSoS_E
	leaq	47904(%rbp), %rax
	leaq	.LC10(%rip), %rcx
	movl	$20, %r9d
	movl	$1000, %r8d
	movq	%rax, %rdx
	call	_Z12print_signalPKcPdii
	jmp	.L15
.L14:
	leaq	.LC11(%rip), %rdx
	movq	.refptr._ZSt4cout(%rip), %rax
	movq	%rax, %rcx
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
	movq	%rax, %rcx
	movq	.refptr._ZSt4endlIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_(%rip), %rax
	movq	%rax, %rdx
	call	_ZNSolsEPFRSoS_E
.L15:
	movl	$0, 63948(%rbp)
	jmp	.L16
.L17:
	movl	63948(%rbp), %eax
	cltq
	movsd	55920(%rbp,%rax,8), %xmm0
	movl	63948(%rbp), %eax
	cltq
	movsd	%xmm0, 39904(%rbp,%rax,8)
	addl	$1, 63948(%rbp)
.L16:
	cmpl	$999, 63948(%rbp)
	jle	.L17
	leaq	55910(%rbp), %rdx
	leaq	39904(%rbp), %rax
	movl	$10, %r9d
	movq	%rdx, %r8
	movl	$1000, %edx
	movq	%rax, %rcx
	call	_Z26modulate_digital_frequencyPdiPKhi
	movl	%eax, 63924(%rbp)
	cmpl	$0, 63924(%rbp)
	jne	.L18
	leaq	.LC12(%rip), %rdx
	movq	.refptr._ZSt4cout(%rip), %rax
	movq	%rax, %rcx
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
	movq	%rax, %rcx
	movq	.refptr._ZSt4endlIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_(%rip), %rax
	movq	%rax, %rdx
	call	_ZNSolsEPFRSoS_E
	leaq	39904(%rbp), %rax
	leaq	.LC13(%rip), %rcx
	movl	$20, %r9d
	movl	$1000, %r8d
	movq	%rax, %rdx
	call	_Z12print_signalPKcPdii
	jmp	.L19
.L18:
	leaq	.LC14(%rip), %rdx
	movq	.refptr._ZSt4cout(%rip), %rax
	movq	%rax, %rcx
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
	movq	%rax, %rcx
	movq	.refptr._ZSt4endlIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_(%rip), %rax
	movq	%rax, %rdx
	call	_ZNSolsEPFRSoS_E
.L19:
	movl	$0, 63944(%rbp)
	jmp	.L20
.L21:
	movl	63944(%rbp), %eax
	cltq
	movsd	55920(%rbp,%rax,8), %xmm0
	movl	63944(%rbp), %eax
	cltq
	movsd	%xmm0, 31904(%rbp,%rax,8)
	addl	$1, 63944(%rbp)
.L20:
	cmpl	$999, 63944(%rbp)
	jle	.L21
	leaq	47904(%rbp), %rdx
	leaq	31904(%rbp), %rax
	movl	$1000, %r9d
	movq	%rdx, %r8
	movl	$1000, %edx
	movq	%rax, %rcx
	call	_Z25modulate_analog_frequencyPdiPKdi
	movl	%eax, 63924(%rbp)
	cmpl	$0, 63924(%rbp)
	jne	.L22
	leaq	.LC15(%rip), %rdx
	movq	.refptr._ZSt4cout(%rip), %rax
	movq	%rax, %rcx
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
	movq	%rax, %rcx
	movq	.refptr._ZSt4endlIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_(%rip), %rax
	movq	%rax, %rdx
	call	_ZNSolsEPFRSoS_E
	leaq	31904(%rbp), %rax
	leaq	.LC16(%rip), %rcx
	movl	$20, %r9d
	movl	$1000, %r8d
	movq	%rax, %rdx
	call	_Z12print_signalPKcPdii
	jmp	.L23
.L22:
	leaq	.LC17(%rip), %rdx
	movq	.refptr._ZSt4cout(%rip), %rax
	movq	%rax, %rcx
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
	movq	%rax, %rcx
	movq	.refptr._ZSt4endlIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_(%rip), %rax
	movq	%rax, %rdx
	call	_ZNSolsEPFRSoS_E
.L23:
	movl	$0, 63940(%rbp)
	jmp	.L24
.L25:
	movl	63940(%rbp), %eax
	cltq
	movsd	55920(%rbp,%rax,8), %xmm0
	movl	63940(%rbp), %eax
	cltq
	movsd	%xmm0, 23904(%rbp,%rax,8)
	addl	$1, 63940(%rbp)
.L24:
	cmpl	$999, 63940(%rbp)
	jle	.L25
	leaq	55910(%rbp), %rdx
	leaq	23904(%rbp), %rax
	movl	$10, %r9d
	movq	%rdx, %r8
	movl	$1000, %edx
	movq	%rax, %rcx
	call	_Z26modulate_digital_amplitudePdiPKhi
	movl	%eax, 63924(%rbp)
	cmpl	$0, 63924(%rbp)
	jne	.L26
	leaq	.LC18(%rip), %rdx
	movq	.refptr._ZSt4cout(%rip), %rax
	movq	%rax, %rcx
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
	movq	%rax, %rcx
	movq	.refptr._ZSt4endlIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_(%rip), %rax
	movq	%rax, %rdx
	call	_ZNSolsEPFRSoS_E
	leaq	23904(%rbp), %rax
	leaq	.LC19(%rip), %rcx
	movl	$20, %r9d
	movl	$1000, %r8d
	movq	%rax, %rdx
	call	_Z12print_signalPKcPdii
	jmp	.L27
.L26:
	leaq	.LC20(%rip), %rdx
	movq	.refptr._ZSt4cout(%rip), %rax
	movq	%rax, %rcx
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
	movq	%rax, %rcx
	movq	.refptr._ZSt4endlIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_(%rip), %rax
	movq	%rax, %rdx
	call	_ZNSolsEPFRSoS_E
.L27:
	movl	$0, 63936(%rbp)
	jmp	.L28
.L29:
	movl	63936(%rbp), %eax
	cltq
	movsd	55920(%rbp,%rax,8), %xmm0
	movl	63936(%rbp), %eax
	cltq
	movsd	%xmm0, 15904(%rbp,%rax,8)
	addl	$1, 63936(%rbp)
.L28:
	cmpl	$999, 63936(%rbp)
	jle	.L29
	leaq	47904(%rbp), %rdx
	leaq	15904(%rbp), %rax
	movl	$1000, %r9d
	movq	%rdx, %r8
	movl	$1000, %edx
	movq	%rax, %rcx
	call	_Z25modulate_analog_amplitudePdiPKdi
	movl	%eax, 63924(%rbp)
	cmpl	$0, 63924(%rbp)
	jne	.L30
	leaq	.LC21(%rip), %rdx
	movq	.refptr._ZSt4cout(%rip), %rax
	movq	%rax, %rcx
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
	movq	%rax, %rcx
	movq	.refptr._ZSt4endlIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_(%rip), %rax
	movq	%rax, %rdx
	call	_ZNSolsEPFRSoS_E
	leaq	15904(%rbp), %rax
	leaq	.LC22(%rip), %rcx
	movl	$20, %r9d
	movl	$1000, %r8d
	movq	%rax, %rdx
	call	_Z12print_signalPKcPdii
	jmp	.L31
.L30:
	leaq	.LC23(%rip), %rdx
	movq	.refptr._ZSt4cout(%rip), %rax
	movq	%rax, %rcx
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
	movq	%rax, %rcx
	movq	.refptr._ZSt4endlIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_(%rip), %rax
	movq	%rax, %rdx
	call	_ZNSolsEPFRSoS_E
.L31:
	movl	$0, 63932(%rbp)
	jmp	.L32
.L33:
	movl	63932(%rbp), %eax
	cltq
	movsd	55920(%rbp,%rax,8), %xmm0
	movl	63932(%rbp), %eax
	cltq
	movsd	%xmm0, 7904(%rbp,%rax,8)
	addl	$1, 63932(%rbp)
.L32:
	cmpl	$999, 63932(%rbp)
	jle	.L33
	leaq	55910(%rbp), %rdx
	leaq	7904(%rbp), %rax
	movl	$10, %r9d
	movq	%rdx, %r8
	movl	$1000, %edx
	movq	%rax, %rcx
	call	_Z22modulate_digital_phasePdiPKhi
	movl	%eax, 63924(%rbp)
	cmpl	$0, 63924(%rbp)
	jne	.L34
	leaq	.LC24(%rip), %rdx
	movq	.refptr._ZSt4cout(%rip), %rax
	movq	%rax, %rcx
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
	movq	%rax, %rcx
	movq	.refptr._ZSt4endlIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_(%rip), %rax
	movq	%rax, %rdx
	call	_ZNSolsEPFRSoS_E
	leaq	7904(%rbp), %rax
	leaq	.LC25(%rip), %rcx
	movl	$20, %r9d
	movl	$1000, %r8d
	movq	%rax, %rdx
	call	_Z12print_signalPKcPdii
	jmp	.L35
.L34:
	leaq	.LC26(%rip), %rdx
	movq	.refptr._ZSt4cout(%rip), %rax
	movq	%rax, %rcx
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
	movq	%rax, %rcx
	movq	.refptr._ZSt4endlIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_(%rip), %rax
	movq	%rax, %rdx
	call	_ZNSolsEPFRSoS_E
.L35:
	movl	$0, 63928(%rbp)
	jmp	.L36
.L37:
	movl	63928(%rbp), %eax
	cltq
	movsd	55920(%rbp,%rax,8), %xmm0
	movl	63928(%rbp), %eax
	cltq
	movsd	%xmm0, -96(%rbp,%rax,8)
	addl	$1, 63928(%rbp)
.L36:
	cmpl	$999, 63928(%rbp)
	jle	.L37
	leaq	47904(%rbp), %rdx
	leaq	-96(%rbp), %rax
	movl	$1000, %r9d
	movq	%rdx, %r8
	movl	$1000, %edx
	movq	%rax, %rcx
	call	_Z21modulate_analog_phasePdiPKdi
	movl	%eax, 63924(%rbp)
	cmpl	$0, 63924(%rbp)
	jne	.L38
	leaq	.LC27(%rip), %rdx
	movq	.refptr._ZSt4cout(%rip), %rax
	movq	%rax, %rcx
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
	movq	%rax, %rcx
	movq	.refptr._ZSt4endlIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_(%rip), %rax
	movq	%rax, %rdx
	call	_ZNSolsEPFRSoS_E
	leaq	-96(%rbp), %rax
	leaq	.LC28(%rip), %rcx
	movl	$20, %r9d
	movl	$1000, %r8d
	movq	%rax, %rdx
	call	_Z12print_signalPKcPdii
	jmp	.L39
.L38:
	leaq	.LC29(%rip), %rdx
	movq	.refptr._ZSt4cout(%rip), %rax
	movq	%rax, %rcx
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
	movq	%rax, %rcx
	movq	.refptr._ZSt4endlIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_(%rip), %rax
	movq	%rax, %rdx
	call	_ZNSolsEPFRSoS_E
.L39:
	movl	$0, %eax
	addq	$64080, %rsp
	popq	%rbp
	ret
	.seh_endproc
	.def	__main;	.scl	2;	.type	32;	.endef
	.ident	"GCC: (Rev8, Built by MSYS2 project) 15.2.0"
	.def	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc;	.scl	2;	.type	32;	.endef
	.def	_ZNSolsEd;	.scl	2;	.type	32;	.endef
	.def	_ZNSolsEPFRSoS_E;	.scl	2;	.type	32;	.endef
	.def	_ZNSolsEi;	.scl	2;	.type	32;	.endef
	.def	_Z21generate_cover_signalPdi;	.scl	2;	.type	32;	.endef
	.def	_Z34simulate_digital_modulation_signalPhi;	.scl	2;	.type	32;	.endef
	.def	_Z33simulate_analog_modulation_signalPdi;	.scl	2;	.type	32;	.endef
	.def	_Z26modulate_digital_frequencyPdiPKhi;	.scl	2;	.type	32;	.endef
	.def	_Z25modulate_analog_frequencyPdiPKdi;	.scl	2;	.type	32;	.endef
	.def	_Z26modulate_digital_amplitudePdiPKhi;	.scl	2;	.type	32;	.endef
	.def	_Z25modulate_analog_amplitudePdiPKdi;	.scl	2;	.type	32;	.endef
	.def	_Z22modulate_digital_phasePdiPKhi;	.scl	2;	.type	32;	.endef
	.def	_Z21modulate_analog_phasePdiPKdi;	.scl	2;	.type	32;	.endef
	.section	.rdata$.refptr._ZSt4endlIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_, "dr"
	.p2align	3, 0
	.globl	.refptr._ZSt4endlIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_
	.linkonce	discard
.refptr._ZSt4endlIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_:
	.quad	_ZSt4endlIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_
	.section	.rdata$.refptr._ZSt4cout, "dr"
	.p2align	3, 0
	.globl	.refptr._ZSt4cout
	.linkonce	discard
.refptr._ZSt4cout:
	.quad	_ZSt4cout
