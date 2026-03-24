	.file	"main.cpp"
	.text
	.section .rdata,"dr"
	.align 8
_ZL2PI:
	.long	1413754136
	.long	1074340347
	.align 8
_ZL12CARRIER_FREQ:
	.long	0
	.long	1079574528
	.align 8
_ZL13SAMPLING_FREQ:
	.long	0
	.long	1083129856
	.text
	.globl	_Z21generate_cover_signalPdi
	.def	_Z21generate_cover_signalPdi;	.scl	2;	.type	32;	.endef
	.seh_proc	_Z21generate_cover_signalPdi
_Z21generate_cover_signalPdi:
.LFB2810:
	pushq	%rbp
	.seh_pushreg	%rbp
	pushq	%rbx
	.seh_pushreg	%rbx
	subq	$56, %rsp
	.seh_stackalloc	56
	leaq	48(%rsp), %rbp
	.seh_setframe	%rbp, 48
	.seh_endprologue
	movq	%rcx, 32(%rbp)
	movl	%edx, 40(%rbp)
	cmpq	$0, 32(%rbp)
	je	.L2
	cmpl	$0, 40(%rbp)
	jg	.L3
.L2:
	movl	$-1, %eax
	jmp	.L4
.L3:
	movl	$0, -4(%rbp)
	jmp	.L5
.L6:
	pxor	%xmm0, %xmm0
	cvtsi2sdl	-4(%rbp), %xmm0
	movsd	.LC0(%rip), %xmm1
	divsd	%xmm1, %xmm0
	movsd	%xmm0, -16(%rbp)
	movsd	-16(%rbp), %xmm1
	movsd	.LC1(%rip), %xmm0
	mulsd	%xmm0, %xmm1
	movq	%xmm1, %rax
	movl	-4(%rbp), %edx
	movslq	%edx, %rdx
	leaq	0(,%rdx,8), %rcx
	movq	32(%rbp), %rdx
	leaq	(%rcx,%rdx), %rbx
	movq	%rax, %xmm0
	call	sin
	movq	%xmm0, %rax
	movq	%rax, (%rbx)
	addl	$1, -4(%rbp)
.L5:
	movl	-4(%rbp), %eax
	cmpl	40(%rbp), %eax
	jl	.L6
	movl	$0, %eax
.L4:
	addq	$56, %rsp
	popq	%rbx
	popq	%rbp
	ret
	.seh_endproc
	.globl	_Z34simulate_digital_modulation_signalPhi
	.def	_Z34simulate_digital_modulation_signalPhi;	.scl	2;	.type	32;	.endef
	.seh_proc	_Z34simulate_digital_modulation_signalPhi
_Z34simulate_digital_modulation_signalPhi:
.LFB2811:
	pushq	%rbp
	.seh_pushreg	%rbp
	movq	%rsp, %rbp
	.seh_setframe	%rbp, 0
	subq	$48, %rsp
	.seh_stackalloc	48
	.seh_endprologue
	movq	%rcx, 16(%rbp)
	movl	%edx, 24(%rbp)
	cmpq	$0, 16(%rbp)
	je	.L8
	cmpl	$0, 24(%rbp)
	jg	.L9
.L8:
	movl	$-1, %eax
	jmp	.L10
.L9:
	movl	$0, %ecx
	call	_time64
	movl	%eax, %ecx
	call	srand
	movl	$0, -4(%rbp)
	jmp	.L11
.L12:
	call	rand
	movl	%eax, %edx
	movl	%edx, %eax
	sarl	$31, %eax
	shrl	$31, %eax
	addl	%eax, %edx
	andl	$1, %edx
	subl	%eax, %edx
	movl	%edx, %ecx
	movl	-4(%rbp), %eax
	movslq	%eax, %rdx
	movq	16(%rbp), %rax
	addq	%rdx, %rax
	movl	%ecx, %edx
	movb	%dl, (%rax)
	addl	$1, -4(%rbp)
.L11:
	movl	-4(%rbp), %eax
	cmpl	24(%rbp), %eax
	jl	.L12
	movl	$0, %eax
.L10:
	addq	$48, %rsp
	popq	%rbp
	ret
	.seh_endproc
	.globl	_Z33simulate_analog_modulation_signalPdi
	.def	_Z33simulate_analog_modulation_signalPdi;	.scl	2;	.type	32;	.endef
	.seh_proc	_Z33simulate_analog_modulation_signalPdi
_Z33simulate_analog_modulation_signalPdi:
.LFB2812:
	pushq	%rbp
	.seh_pushreg	%rbp
	movq	%rsp, %rbp
	.seh_setframe	%rbp, 0
	subq	$64, %rsp
	.seh_stackalloc	64
	.seh_endprologue
	movq	%rcx, 16(%rbp)
	movl	%edx, 24(%rbp)
	cmpq	$0, 16(%rbp)
	je	.L14
	cmpl	$0, 24(%rbp)
	jg	.L15
.L14:
	movl	$-1, %eax
	jmp	.L16
.L15:
	movsd	.LC2(%rip), %xmm0
	movsd	%xmm0, -16(%rbp)
	movl	$0, -4(%rbp)
	jmp	.L17
.L18:
	pxor	%xmm0, %xmm0
	cvtsi2sdl	-4(%rbp), %xmm0
	movsd	.LC0(%rip), %xmm1
	divsd	%xmm1, %xmm0
	movsd	%xmm0, -24(%rbp)
	movsd	-16(%rbp), %xmm1
	movsd	.LC3(%rip), %xmm0
	mulsd	%xmm1, %xmm0
	mulsd	-24(%rbp), %xmm0
	movq	%xmm0, %rax
	movq	%rax, %xmm0
	call	sin
	movl	-4(%rbp), %eax
	cltq
	leaq	0(,%rax,8), %rdx
	movq	16(%rbp), %rax
	addq	%rdx, %rax
	movsd	.LC4(%rip), %xmm1
	mulsd	%xmm1, %xmm0
	movsd	%xmm0, (%rax)
	addl	$1, -4(%rbp)
.L17:
	movl	-4(%rbp), %eax
	cmpl	24(%rbp), %eax
	jl	.L18
	movl	$0, %eax
.L16:
	addq	$64, %rsp
	popq	%rbp
	ret
	.seh_endproc
	.globl	_Z26modulate_digital_frequencyPdiPKhi
	.def	_Z26modulate_digital_frequencyPdiPKhi;	.scl	2;	.type	32;	.endef
	.seh_proc	_Z26modulate_digital_frequencyPdiPKhi
_Z26modulate_digital_frequencyPdiPKhi:
.LFB2813:
	pushq	%rbp
	.seh_pushreg	%rbp
	pushq	%rbx
	.seh_pushreg	%rbx
	subq	$88, %rsp
	.seh_stackalloc	88
	leaq	80(%rsp), %rbp
	.seh_setframe	%rbp, 80
	.seh_endprologue
	movq	%rcx, 32(%rbp)
	movl	%edx, 40(%rbp)
	movq	%r8, 48(%rbp)
	movl	%r9d, 56(%rbp)
	cmpq	$0, 32(%rbp)
	je	.L20
	cmpq	$0, 48(%rbp)
	je	.L20
	cmpl	$0, 40(%rbp)
	jle	.L20
	cmpl	$0, 56(%rbp)
	jg	.L21
.L20:
	movl	$-1, %eax
	jmp	.L22
.L21:
	movl	40(%rbp), %eax
	cltd
	idivl	56(%rbp)
	movl	%eax, -12(%rbp)
	movsd	.LC5(%rip), %xmm0
	movsd	%xmm0, -24(%rbp)
	movl	$0, -4(%rbp)
	jmp	.L23
.L29:
	movl	-4(%rbp), %eax
	movslq	%eax, %rdx
	movq	48(%rbp), %rax
	addq	%rdx, %rax
	movzbl	(%rax), %eax
	testb	%al, %al
	jne	.L24
	movsd	-24(%rbp), %xmm0
	movq	.LC6(%rip), %xmm1
	xorpd	%xmm1, %xmm0
	jmp	.L25
.L24:
	movsd	-24(%rbp), %xmm0
.L25:
	movsd	.LC7(%rip), %xmm1
	addsd	%xmm1, %xmm0
	movsd	%xmm0, -32(%rbp)
	movl	$0, -8(%rbp)
	jmp	.L26
.L28:
	movl	-4(%rbp), %eax
	imull	-12(%rbp), %eax
	movl	%eax, %edx
	movl	-8(%rbp), %eax
	addl	%edx, %eax
	pxor	%xmm0, %xmm0
	cvtsi2sdl	%eax, %xmm0
	movsd	.LC0(%rip), %xmm1
	divsd	%xmm1, %xmm0
	movsd	%xmm0, -40(%rbp)
	movsd	-32(%rbp), %xmm1
	movsd	.LC3(%rip), %xmm0
	mulsd	%xmm1, %xmm0
	mulsd	-40(%rbp), %xmm0
	movq	%xmm0, %rax
	movl	-4(%rbp), %edx
	movl	%edx, %ecx
	imull	-12(%rbp), %ecx
	movl	-8(%rbp), %edx
	addl	%ecx, %edx
	movslq	%edx, %rdx
	leaq	0(,%rdx,8), %rcx
	movq	32(%rbp), %rdx
	leaq	(%rcx,%rdx), %rbx
	movq	%rax, %xmm0
	call	sin
	movq	%xmm0, %rax
	movq	%rax, (%rbx)
	addl	$1, -8(%rbp)
.L26:
	movl	-8(%rbp), %eax
	cmpl	-12(%rbp), %eax
	jge	.L27
	movl	-4(%rbp), %eax
	imull	-12(%rbp), %eax
	movl	%eax, %edx
	movl	-8(%rbp), %eax
	addl	%edx, %eax
	cmpl	%eax, 40(%rbp)
	jg	.L28
.L27:
	addl	$1, -4(%rbp)
.L23:
	movl	-4(%rbp), %eax
	cmpl	56(%rbp), %eax
	jl	.L29
	movl	$0, %eax
.L22:
	addq	$88, %rsp
	popq	%rbx
	popq	%rbp
	ret
	.seh_endproc
	.globl	_Z25modulate_analog_frequencyPdiPKdi
	.def	_Z25modulate_analog_frequencyPdiPKdi;	.scl	2;	.type	32;	.endef
	.seh_proc	_Z25modulate_analog_frequencyPdiPKdi
_Z25modulate_analog_frequencyPdiPKdi:
.LFB2814:
	pushq	%rbp
	.seh_pushreg	%rbp
	pushq	%rbx
	.seh_pushreg	%rbx
	subq	$88, %rsp
	.seh_stackalloc	88
	leaq	80(%rsp), %rbp
	.seh_setframe	%rbp, 80
	.seh_endprologue
	movq	%rcx, 32(%rbp)
	movl	%edx, 40(%rbp)
	movq	%r8, 48(%rbp)
	movl	%r9d, 56(%rbp)
	cmpq	$0, 32(%rbp)
	je	.L31
	cmpq	$0, 48(%rbp)
	je	.L31
	cmpl	$0, 40(%rbp)
	jle	.L31
	cmpl	$0, 56(%rbp)
	jg	.L32
.L31:
	movl	$-1, %eax
	jmp	.L33
.L32:
	movsd	.LC5(%rip), %xmm0
	movsd	%xmm0, -16(%rbp)
	movl	$0, -4(%rbp)
	jmp	.L34
.L35:
	movl	-4(%rbp), %eax
	imull	56(%rbp), %eax
	cltd
	idivl	40(%rbp)
	movl	%eax, -20(%rbp)
	movl	-20(%rbp), %eax
	cltq
	leaq	0(,%rax,8), %rdx
	movq	48(%rbp), %rax
	addq	%rdx, %rax
	movsd	(%rax), %xmm0
	movapd	%xmm0, %xmm1
	mulsd	-16(%rbp), %xmm1
	movsd	.LC7(%rip), %xmm0
	addsd	%xmm1, %xmm0
	movsd	%xmm0, -32(%rbp)
	pxor	%xmm0, %xmm0
	cvtsi2sdl	-4(%rbp), %xmm0
	movsd	.LC0(%rip), %xmm1
	divsd	%xmm1, %xmm0
	movsd	%xmm0, -40(%rbp)
	movsd	-32(%rbp), %xmm1
	movsd	.LC3(%rip), %xmm0
	mulsd	%xmm1, %xmm0
	mulsd	-40(%rbp), %xmm0
	movq	%xmm0, %rax
	movl	-4(%rbp), %edx
	movslq	%edx, %rdx
	leaq	0(,%rdx,8), %rcx
	movq	32(%rbp), %rdx
	leaq	(%rcx,%rdx), %rbx
	movq	%rax, %xmm0
	call	sin
	movq	%xmm0, %rax
	movq	%rax, (%rbx)
	addl	$1, -4(%rbp)
.L34:
	movl	-4(%rbp), %eax
	cmpl	40(%rbp), %eax
	jl	.L35
	movl	$0, %eax
.L33:
	addq	$88, %rsp
	popq	%rbx
	popq	%rbp
	ret
	.seh_endproc
	.globl	_Z26modulate_digital_amplitudePdiPKhi
	.def	_Z26modulate_digital_amplitudePdiPKhi;	.scl	2;	.type	32;	.endef
	.seh_proc	_Z26modulate_digital_amplitudePdiPKhi
_Z26modulate_digital_amplitudePdiPKhi:
.LFB2815:
	pushq	%rbp
	.seh_pushreg	%rbp
	movq	%rsp, %rbp
	.seh_setframe	%rbp, 0
	subq	$64, %rsp
	.seh_stackalloc	64
	.seh_endprologue
	movq	%rcx, 16(%rbp)
	movl	%edx, 24(%rbp)
	movq	%r8, 32(%rbp)
	movl	%r9d, 40(%rbp)
	cmpq	$0, 16(%rbp)
	je	.L37
	cmpq	$0, 32(%rbp)
	je	.L37
	cmpl	$0, 24(%rbp)
	jle	.L37
	cmpl	$0, 40(%rbp)
	jg	.L38
.L37:
	movl	$-1, %eax
	jmp	.L39
.L38:
	movl	24(%rbp), %eax
	cltd
	idivl	40(%rbp)
	movl	%eax, -24(%rbp)
	movl	$0, -4(%rbp)
	jmp	.L40
.L46:
	movl	-4(%rbp), %eax
	movslq	%eax, %rdx
	movq	32(%rbp), %rax
	addq	%rdx, %rax
	movzbl	(%rax), %eax
	testb	%al, %al
	je	.L41
	movsd	.LC8(%rip), %xmm0
	movsd	%xmm0, -16(%rbp)
	jmp	.L42
.L41:
	movsd	.LC9(%rip), %xmm0
	movsd	%xmm0, -16(%rbp)
.L42:
	movl	$0, -20(%rbp)
	jmp	.L43
.L45:
	movl	-4(%rbp), %eax
	imull	-24(%rbp), %eax
	movl	%eax, %edx
	movl	-20(%rbp), %eax
	addl	%edx, %eax
	pxor	%xmm0, %xmm0
	cvtsi2sdl	%eax, %xmm0
	movsd	.LC0(%rip), %xmm1
	divsd	%xmm1, %xmm0
	movsd	%xmm0, -32(%rbp)
	movsd	-32(%rbp), %xmm1
	movsd	.LC1(%rip), %xmm0
	mulsd	%xmm0, %xmm1
	movq	%xmm1, %rax
	movq	%rax, %xmm0
	call	sin
	movq	%xmm0, %rax
	movl	-4(%rbp), %edx
	movl	%edx, %ecx
	imull	-24(%rbp), %ecx
	movl	-20(%rbp), %edx
	addl	%ecx, %edx
	movslq	%edx, %rdx
	leaq	0(,%rdx,8), %rcx
	movq	16(%rbp), %rdx
	addq	%rcx, %rdx
	movq	%rax, %xmm0
	mulsd	-16(%rbp), %xmm0
	movsd	%xmm0, (%rdx)
	addl	$1, -20(%rbp)
.L43:
	movl	-20(%rbp), %eax
	cmpl	-24(%rbp), %eax
	jge	.L44
	movl	-4(%rbp), %eax
	imull	-24(%rbp), %eax
	movl	%eax, %edx
	movl	-20(%rbp), %eax
	addl	%edx, %eax
	cmpl	%eax, 24(%rbp)
	jg	.L45
.L44:
	addl	$1, -4(%rbp)
.L40:
	movl	-4(%rbp), %eax
	cmpl	40(%rbp), %eax
	jl	.L46
	movl	$0, %eax
.L39:
	addq	$64, %rsp
	popq	%rbp
	ret
	.seh_endproc
	.globl	_Z25modulate_analog_amplitudePdiPKdi
	.def	_Z25modulate_analog_amplitudePdiPKdi;	.scl	2;	.type	32;	.endef
	.seh_proc	_Z25modulate_analog_amplitudePdiPKdi
_Z25modulate_analog_amplitudePdiPKdi:
.LFB2816:
	pushq	%rbp
	.seh_pushreg	%rbp
	movq	%rsp, %rbp
	.seh_setframe	%rbp, 0
	subq	$64, %rsp
	.seh_stackalloc	64
	.seh_endprologue
	movq	%rcx, 16(%rbp)
	movl	%edx, 24(%rbp)
	movq	%r8, 32(%rbp)
	movl	%r9d, 40(%rbp)
	cmpq	$0, 16(%rbp)
	je	.L48
	cmpq	$0, 32(%rbp)
	je	.L48
	cmpl	$0, 24(%rbp)
	jle	.L48
	cmpl	$0, 40(%rbp)
	jg	.L49
.L48:
	movl	$-1, %eax
	jmp	.L50
.L49:
	movl	$0, -4(%rbp)
	jmp	.L51
.L52:
	movl	-4(%rbp), %eax
	imull	40(%rbp), %eax
	cltd
	idivl	24(%rbp)
	movl	%eax, -8(%rbp)
	movl	-8(%rbp), %eax
	cltq
	leaq	0(,%rax,8), %rdx
	movq	32(%rbp), %rax
	addq	%rdx, %rax
	movsd	(%rax), %xmm1
	movsd	.LC4(%rip), %xmm0
	mulsd	%xmm0, %xmm1
	movsd	.LC4(%rip), %xmm0
	addsd	%xmm1, %xmm0
	movsd	%xmm0, -16(%rbp)
	pxor	%xmm0, %xmm0
	cvtsi2sdl	-4(%rbp), %xmm0
	movsd	.LC0(%rip), %xmm1
	divsd	%xmm1, %xmm0
	movsd	%xmm0, -24(%rbp)
	movsd	-24(%rbp), %xmm1
	movsd	.LC1(%rip), %xmm0
	mulsd	%xmm0, %xmm1
	movq	%xmm1, %rax
	movq	%rax, %xmm0
	call	sin
	movq	%xmm0, %rax
	movl	-4(%rbp), %edx
	movslq	%edx, %rdx
	leaq	0(,%rdx,8), %rcx
	movq	16(%rbp), %rdx
	addq	%rcx, %rdx
	movq	%rax, %xmm0
	mulsd	-16(%rbp), %xmm0
	movsd	%xmm0, (%rdx)
	addl	$1, -4(%rbp)
.L51:
	movl	-4(%rbp), %eax
	cmpl	24(%rbp), %eax
	jl	.L52
	movl	$0, %eax
.L50:
	addq	$64, %rsp
	popq	%rbp
	ret
	.seh_endproc
	.globl	_Z22modulate_digital_phasePdiPKhi
	.def	_Z22modulate_digital_phasePdiPKhi;	.scl	2;	.type	32;	.endef
	.seh_proc	_Z22modulate_digital_phasePdiPKhi
_Z22modulate_digital_phasePdiPKhi:
.LFB2817:
	pushq	%rbp
	.seh_pushreg	%rbp
	pushq	%rbx
	.seh_pushreg	%rbx
	subq	$72, %rsp
	.seh_stackalloc	72
	leaq	64(%rsp), %rbp
	.seh_setframe	%rbp, 64
	.seh_endprologue
	movq	%rcx, 32(%rbp)
	movl	%edx, 40(%rbp)
	movq	%r8, 48(%rbp)
	movl	%r9d, 56(%rbp)
	cmpq	$0, 32(%rbp)
	je	.L54
	cmpq	$0, 48(%rbp)
	je	.L54
	cmpl	$0, 40(%rbp)
	jle	.L54
	cmpl	$0, 56(%rbp)
	jg	.L55
.L54:
	movl	$-1, %eax
	jmp	.L56
.L55:
	movl	40(%rbp), %eax
	cltd
	idivl	56(%rbp)
	movl	%eax, -24(%rbp)
	movl	$0, -4(%rbp)
	jmp	.L57
.L63:
	movl	-4(%rbp), %eax
	movslq	%eax, %rdx
	movq	48(%rbp), %rax
	addq	%rdx, %rax
	movzbl	(%rax), %eax
	testb	%al, %al
	je	.L58
	movsd	.LC10(%rip), %xmm0
	movsd	%xmm0, -16(%rbp)
	jmp	.L59
.L58:
	pxor	%xmm0, %xmm0
	movsd	%xmm0, -16(%rbp)
.L59:
	movl	$0, -20(%rbp)
	jmp	.L60
.L62:
	movl	-4(%rbp), %eax
	imull	-24(%rbp), %eax
	movl	%eax, %edx
	movl	-20(%rbp), %eax
	addl	%edx, %eax
	pxor	%xmm0, %xmm0
	cvtsi2sdl	%eax, %xmm0
	movsd	.LC0(%rip), %xmm1
	divsd	%xmm1, %xmm0
	movsd	%xmm0, -32(%rbp)
	movsd	-32(%rbp), %xmm1
	movsd	.LC1(%rip), %xmm0
	mulsd	%xmm1, %xmm0
	addsd	-16(%rbp), %xmm0
	movq	%xmm0, %rax
	movl	-4(%rbp), %edx
	movl	%edx, %ecx
	imull	-24(%rbp), %ecx
	movl	-20(%rbp), %edx
	addl	%ecx, %edx
	movslq	%edx, %rdx
	leaq	0(,%rdx,8), %rcx
	movq	32(%rbp), %rdx
	leaq	(%rcx,%rdx), %rbx
	movq	%rax, %xmm0
	call	sin
	movq	%xmm0, %rax
	movq	%rax, (%rbx)
	addl	$1, -20(%rbp)
.L60:
	movl	-20(%rbp), %eax
	cmpl	-24(%rbp), %eax
	jge	.L61
	movl	-4(%rbp), %eax
	imull	-24(%rbp), %eax
	movl	%eax, %edx
	movl	-20(%rbp), %eax
	addl	%edx, %eax
	cmpl	%eax, 40(%rbp)
	jg	.L62
.L61:
	addl	$1, -4(%rbp)
.L57:
	movl	-4(%rbp), %eax
	cmpl	56(%rbp), %eax
	jl	.L63
	movl	$0, %eax
.L56:
	addq	$72, %rsp
	popq	%rbx
	popq	%rbp
	ret
	.seh_endproc
	.globl	_Z21modulate_analog_phasePdiPKdi
	.def	_Z21modulate_analog_phasePdiPKdi;	.scl	2;	.type	32;	.endef
	.seh_proc	_Z21modulate_analog_phasePdiPKdi
_Z21modulate_analog_phasePdiPKdi:
.LFB2818:
	pushq	%rbp
	.seh_pushreg	%rbp
	pushq	%rbx
	.seh_pushreg	%rbx
	subq	$72, %rsp
	.seh_stackalloc	72
	leaq	64(%rsp), %rbp
	.seh_setframe	%rbp, 64
	.seh_endprologue
	movq	%rcx, 32(%rbp)
	movl	%edx, 40(%rbp)
	movq	%r8, 48(%rbp)
	movl	%r9d, 56(%rbp)
	cmpq	$0, 32(%rbp)
	je	.L65
	cmpq	$0, 48(%rbp)
	je	.L65
	cmpl	$0, 40(%rbp)
	jle	.L65
	cmpl	$0, 56(%rbp)
	jg	.L66
.L65:
	movl	$-1, %eax
	jmp	.L67
.L66:
	movl	$0, -4(%rbp)
	jmp	.L68
.L69:
	movl	-4(%rbp), %eax
	imull	56(%rbp), %eax
	cltd
	idivl	40(%rbp)
	movl	%eax, -8(%rbp)
	movl	-8(%rbp), %eax
	cltq
	leaq	0(,%rax,8), %rdx
	movq	48(%rbp), %rax
	addq	%rdx, %rax
	movsd	(%rax), %xmm1
	movsd	.LC10(%rip), %xmm0
	mulsd	%xmm1, %xmm0
	movsd	%xmm0, -16(%rbp)
	pxor	%xmm0, %xmm0
	cvtsi2sdl	-4(%rbp), %xmm0
	movsd	.LC0(%rip), %xmm1
	divsd	%xmm1, %xmm0
	movsd	%xmm0, -24(%rbp)
	movsd	-24(%rbp), %xmm1
	movsd	.LC1(%rip), %xmm0
	mulsd	%xmm1, %xmm0
	addsd	-16(%rbp), %xmm0
	movq	%xmm0, %rax
	movl	-4(%rbp), %edx
	movslq	%edx, %rdx
	leaq	0(,%rdx,8), %rcx
	movq	32(%rbp), %rdx
	leaq	(%rcx,%rdx), %rbx
	movq	%rax, %xmm0
	call	sin
	movq	%xmm0, %rax
	movq	%rax, (%rbx)
	addl	$1, -4(%rbp)
.L68:
	movl	-4(%rbp), %eax
	cmpl	40(%rbp), %eax
	jl	.L69
	movl	$0, %eax
.L67:
	addq	$72, %rsp
	popq	%rbx
	popq	%rbp
	ret
	.seh_endproc
	.section .rdata,"dr"
	.align 8
.LC0:
	.long	0
	.long	1083129856
	.align 8
.LC1:
	.long	1507148603
	.long	1082368652
	.align 8
.LC2:
	.long	0
	.long	1075052544
	.align 8
.LC3:
	.long	1413754136
	.long	1075388923
	.align 8
.LC4:
	.long	0
	.long	1071644672
	.align 8
.LC5:
	.long	0
	.long	1077149696
	.align 16
.LC6:
	.long	0
	.long	-2147483648
	.long	0
	.long	0
	.align 8
.LC7:
	.long	0
	.long	1079574528
	.align 8
.LC8:
	.long	0
	.long	1072693248
	.align 8
.LC9:
	.long	-1717986918
	.long	1069128089
	.align 8
.LC10:
	.long	1413754136
	.long	1074340347
	.ident	"GCC: (Rev8, Built by MSYS2 project) 15.2.0"
	.def	sin;	.scl	2;	.type	32;	.endef
	.def	srand;	.scl	2;	.type	32;	.endef
	.def	rand;	.scl	2;	.type	32;	.endef
