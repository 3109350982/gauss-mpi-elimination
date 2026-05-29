	.file	"main.cpp"
	.text
	.p2align 4
	.def	_ZL10update_avxR6Matrixii;	.scl	3;	.type	32;	.endef
	.seh_proc	_ZL10update_avxR6Matrixii
_ZL10update_avxR6Matrixii:
.LFB11239:
	pushq	%rbp
	.seh_pushreg	%rbp
	pushq	%rdi
	.seh_pushreg	%rdi
	pushq	%rsi
	.seh_pushreg	%rsi
	pushq	%rbx
	.seh_pushreg	%rbx
	.seh_endprologue
	movslq	4(%rcx), %rax
	movq	%rcx, %r10
	movl	%r8d, %ebx
	movl	%edx, %esi
	movq	8(%r10), %r11
	leal	1(%rdx), %ecx
	movl	(%r10), %r9d
	movq	%rax, %rdx
	movq	%rax, %rdi
	imulq	%rbx, %rdx
	leal	-3(%r9), %ebp
	leaq	(%rsi,%rdx), %r8
	leaq	(%r11,%r8,8), %r8
	vmovsd	(%r8), %xmm3
	vbroadcastsd	%xmm3, %ymm2
	cmpl	%ebp, %ecx
	jge	.L2
	vmovapd	%ymm2, %ymm1
	leaq	1(%rsi), %rdx
	.p2align 6
	.p2align 4
	.p2align 3
.L3:
	movq	%rbx, %r9
	addl	$4, %ecx
	imulq	%rax, %r9
	imulq	%rsi, %rax
	addq	%rdx, %r9
	addq	%rdx, %rax
	addq	$4, %rdx
	vmovupd	(%r11,%rax,8), %ymm0
	vfnmadd213pd	(%r11,%r9,8), %ymm1, %ymm0
	vmovupd	%ymm0, (%r11,%r9,8)
	movl	(%r10), %r9d
	movslq	4(%r10), %rax
	movq	8(%r10), %r11
	leal	-3(%r9), %r8d
	cmpl	%ecx, %r8d
	jg	.L3
	movslq	%eax, %rdi
	imulq	%rdi, %rbx
	leaq	(%rsi,%rbx), %rax
	movq	%rbx, %rdx
	leaq	(%r11,%rax,8), %r8
.L2:
	cmpl	%ecx, %r9d
	jle	.L4
	movl	%r9d, %ebx
	imulq	%rdi, %rsi
	movl	%ecx, %r10d
	subl	%ecx, %ebx
	leal	-1(%rbx), %eax
	cmpl	$1, %eax
	jbe	.L5
	leaq	(%rsi,%r10), %rdi
	leaq	-1(%rdx,%r10), %rax
	leaq	(%r10,%rdx), %rbp
	subq	%rdi, %rax
	salq	$3, %rax
	je	.L5
	vmovupd	(%r11,%rbp,8), %xmm4
	vfnmadd132pd	(%r11,%rdi,8), %xmm4, %xmm2
	movl	%ebx, %eax
	andl	$-2, %eax
	andl	$1, %ebx
	vmovupd	%xmm2, (%r11,%rbp,8)
	je	.L4
	addl	%ecx, %eax
	cltq
	addq	%rax, %rdx
	addq	%rsi, %rax
	vmovsd	(%r11,%rdx,8), %xmm5
	vfnmadd132sd	(%r11,%rax,8), %xmm5, %xmm3
	vmovsd	%xmm3, (%r11,%rdx,8)
.L4:
	movq	$0x000000000, (%r8)
	vzeroupper
	popq	%rbx
	popq	%rsi
	popq	%rdi
	popq	%rbp
	ret
	.p2align 4
	.p2align 3
.L5:
	leaq	(%r10,%rdx), %rax
	addq	%rsi, %r10
	vmovsd	(%r11,%r10,8), %xmm0
	vfnmadd213sd	(%r11,%rax,8), %xmm3, %xmm0
	vmovsd	%xmm0, (%r11,%rax,8)
	leal	1(%rcx), %eax
	cmpl	%eax, %r9d
	jle	.L4
	leaq	(%rdx,%rax), %r10
	addq	%rsi, %rax
	addl	$2, %ecx
	vmovsd	(%r11,%rax,8), %xmm0
	vfnmadd213sd	(%r11,%r10,8), %xmm3, %xmm0
	vmovsd	%xmm0, (%r11,%r10,8)
	cmpl	%ecx, %r9d
	jle	.L4
	addq	%rcx, %rdx
	addq	%rcx, %rsi
	vmovsd	(%r11,%rdx,8), %xmm5
	vfnmadd132sd	(%r11,%rsi,8), %xmm5, %xmm3
	vmovsd	%xmm3, (%r11,%rdx,8)
	jmp	.L4
	.seh_endproc
	.p2align 4
	.def	_ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPdSt6vectorIdSaIdEEEExdSt4lessIvEEvT_T0_SA_T1_T2_.isra.0;	.scl	3;	.type	32;	.endef
	.seh_proc	_ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPdSt6vectorIdSaIdEEEExdSt4lessIvEEvT_T0_SA_T1_T2_.isra.0
_ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPdSt6vectorIdSaIdEEEExdSt4lessIvEEvT_T0_SA_T1_T2_.isra.0:
.LFB12439:
	pushq	%rsi
	.seh_pushreg	%rsi
	pushq	%rbx
	.seh_pushreg	%rbx
	.seh_endprologue
	leaq	-1(%r8), %rbx
	movq	%rdx, %r9
	movq	%r8, %rsi
	shrq	$63, %rbx
	leaq	-1(%rbx,%r8), %rbx
	sarq	%rbx
	cmpq	%rbx, %rdx
	jge	.L15
	movq	%rdx, %r10
	jmp	.L18
	.p2align 4
	.p2align 3
.L27:
	movq	%rdx, %r10
.L18:
	leaq	1(%r10), %rax
	leaq	(%rax,%rax), %rdx
	salq	$4, %rax
	leaq	-8(%rcx,%rdx,8), %r11
	addq	%rcx, %rax
	leaq	-1(%rdx), %r8
	vmovsd	(%rax), %xmm0
	vmovsd	(%r11), %xmm1
	vcomisd	%xmm0, %xmm1
	vmaxsd	%xmm0, %xmm1, %xmm0
	cmova	%r8, %rdx
	cmova	%r11, %rax
	vmovsd	%xmm0, (%rcx,%r10,8)
	cmpq	%rdx, %rbx
	jg	.L27
	testb	$1, %sil
	je	.L19
.L34:
	leaq	-1(%rdx), %r8
	shrq	$63, %r8
	leaq	-1(%rdx,%r8), %r8
	sarq	%r8
.L20:
	cmpq	%r9, %rdx
	jg	.L24
	jmp	.L22
	.p2align 6
	.p2align 4
	.p2align 3
.L36:
	vmovsd	%xmm0, (%rax)
	leaq	-1(%r8), %rax
	movq	%r8, %rdx
	shrq	$63, %rax
	leaq	-1(%rax,%r8), %rax
	cmpq	%r8, %r9
	jge	.L35
	sarq	%rax
	movq	%rax, %r8
.L24:
	leaq	(%rcx,%r8,8), %r10
	leaq	(%rcx,%rdx,8), %rax
	vmovsd	(%r10), %xmm0
	vcomisd	%xmm0, %xmm3
	ja	.L36
.L22:
	vmovsd	%xmm3, (%rax)
	popq	%rbx
	popq	%rsi
	ret
	.p2align 4
	.p2align 3
.L19:
	subq	$2, %rsi
	sarq	%rsi
	cmpq	%rdx, %rsi
	jne	.L34
.L21:
	leaq	1(%rdx,%rdx), %r10
	leaq	(%rcx,%r10,8), %r8
	vmovsd	(%r8), %xmm0
	vmovsd	%xmm0, (%rax)
	movq	%r8, %rax
	movq	%rdx, %r8
	movq	%r10, %rdx
	jmp	.L20
	.p2align 4
	.p2align 3
.L35:
	movq	%r10, %rax
	vmovsd	%xmm3, (%rax)
	popq	%rbx
	popq	%rsi
	ret
	.p2align 4
	.p2align 3
.L15:
	leaq	(%rcx,%rdx,8), %rax
	testb	$1, %r8b
	jne	.L22
	subq	$2, %rsi
	sarq	%rsi
	cmpq	%rsi, %r9
	jne	.L22
	movq	%r9, %rdx
	jmp	.L21
	.seh_endproc
	.p2align 4
	.def	_ZSt16__insertion_sortIN9__gnu_cxx17__normal_iteratorIPdSt6vectorIdSaIdEEEESt4lessIvEEvT_S9_T0_.isra.0;	.scl	3;	.type	32;	.endef
	.seh_proc	_ZSt16__insertion_sortIN9__gnu_cxx17__normal_iteratorIPdSt6vectorIdSaIdEEEESt4lessIvEEvT_S9_T0_.isra.0
_ZSt16__insertion_sortIN9__gnu_cxx17__normal_iteratorIPdSt6vectorIdSaIdEEEESt4lessIvEEvT_S9_T0_.isra.0:
.LFB12440:
	pushq	%r12
	.seh_pushreg	%r12
	pushq	%rbp
	.seh_pushreg	%rbp
	pushq	%rdi
	.seh_pushreg	%rdi
	pushq	%rsi
	.seh_pushreg	%rsi
	pushq	%rbx
	.seh_pushreg	%rbx
	subq	$48, %rsp
	.seh_stackalloc	48
	vmovups	%xmm6, 32(%rsp)
	.seh_savexmm	%xmm6, 32
	.seh_endprologue
	movq	%rcx, %rdi
	movq	%rdx, %r12
	cmpq	%rdx, %rcx
	je	.L56
	leaq	8(%rcx), %rbx
	cmpq	%rbx, %rdx
	je	.L56
	movl	$8, %esi
	movl	$8, %ebp
	jmp	.L47
	.p2align 4
	.p2align 3
.L57:
	movq	%rbp, %rcx
	subq	%rsi, %rcx
	addq	%rbx, %rcx
	cmpq	$8, %rsi
	jle	.L41
	movq	%rsi, %r8
	movq	%rdi, %rdx
	call	memmove
.L42:
	addq	$8, %rbx
	vmovsd	%xmm6, (%rdi)
	addq	$8, %rsi
	cmpq	%rbx, %r12
	je	.L56
.L47:
	vmovsd	(%rbx), %xmm6
	vmovsd	(%rdi), %xmm0
	vcomisd	%xmm6, %xmm0
	ja	.L57
	vmovsd	-8(%rbx), %xmm0
	leaq	-8(%rbx), %rax
	vcomisd	%xmm6, %xmm0
	jbe	.L55
	.p2align 5
	.p2align 4
	.p2align 3
.L46:
	vmovsd	%xmm0, 8(%rax)
	movq	%rax, %rdx
	vmovsd	-8(%rax), %xmm0
	subq	$8, %rax
	vcomisd	%xmm6, %xmm0
	ja	.L46
	vmovsd	%xmm6, (%rdx)
.L58:
	addq	$8, %rbx
	addq	$8, %rsi
	cmpq	%rbx, %r12
	jne	.L47
.L56:
	vmovups	32(%rsp), %xmm6
	addq	$48, %rsp
	popq	%rbx
	popq	%rsi
	popq	%rdi
	popq	%rbp
	popq	%r12
	ret
	.p2align 4
	.p2align 3
.L41:
	jne	.L42
	vmovsd	%xmm0, (%rcx)
	jmp	.L42
	.p2align 4
	.p2align 3
.L55:
	movq	%rbx, %rdx
	vmovsd	%xmm6, (%rdx)
	jmp	.L58
	.seh_endproc
	.p2align 4
	.def	_ZSt16__introsort_loopIN9__gnu_cxx17__normal_iteratorIPdSt6vectorIdSaIdEEEExSt4lessIvEEvT_S9_T0_T1_.isra.0;	.scl	3;	.type	32;	.endef
	.seh_proc	_ZSt16__introsort_loopIN9__gnu_cxx17__normal_iteratorIPdSt6vectorIdSaIdEEEExSt4lessIvEEvT_S9_T0_T1_.isra.0
_ZSt16__introsort_loopIN9__gnu_cxx17__normal_iteratorIPdSt6vectorIdSaIdEEEExSt4lessIvEEvT_S9_T0_T1_.isra.0:
.LFB12442:
	pushq	%rbp
	.seh_pushreg	%rbp
	pushq	%rdi
	.seh_pushreg	%rdi
	pushq	%rsi
	.seh_pushreg	%rsi
	pushq	%rbx
	.seh_pushreg	%rbx
	subq	$56, %rsp
	.seh_stackalloc	56
	.seh_endprologue
	movq	%rdx, %rax
	movq	%rcx, %rbx
	movq	%r8, %rdi
	movq	%rdx, %rsi
	subq	%rcx, %rax
	cmpq	$128, %rax
	jle	.L109
	movq	%rax, %rbp
	sarq	$3, %rbp
	sarq	$4, %rax
	testq	%rdi, %rdi
	je	.L112
.L61:
	vmovupd	(%rbx), %xmm0
	leaq	(%rbx,%rax,8), %rax
	decq	%rdi
	vmovsd	-8(%rsi), %xmm3
	vmovsd	(%rax), %xmm2
	leaq	8(%rbx), %r9
	vunpckhpd	%xmm0, %xmm0, %xmm1
	vpermilpd	$1, %xmm0, %xmm4
	vcomisd	%xmm1, %xmm2
	jbe	.L102
	vcomisd	%xmm2, %xmm3
	ja	.L106
	vcomisd	%xmm1, %xmm3
	ja	.L111
.L110:
	vmovupd	%xmm4, (%rbx)
.L70:
	vcomisd	%xmm0, %xmm1
	movq	%rsi, %rdx
	leaq	8(%r9), %rax
	jbe	.L107
	.p2align 5
	.p2align 4
	.p2align 3
.L80:
	movq	%rax, %rcx
	vmovsd	(%rax), %xmm0
	addq	$8, %rax
	vcomisd	%xmm0, %xmm1
	ja	.L80
.L78:
	vmovsd	-8(%rdx), %xmm2
	leaq	-16(%rdx), %rax
	vcomisd	%xmm1, %xmm2
	jbe	.L108
	.p2align 5
	.p2align 4
	.p2align 3
.L83:
	movq	%rax, %rdx
	vmovsd	(%rax), %xmm2
	subq	$8, %rax
	vcomisd	%xmm1, %xmm2
	ja	.L83
	cmpq	%rdx, %rcx
	jnb	.L113
.L85:
	vmovsd	%xmm2, (%rcx)
	leaq	8(%rcx), %r9
	vmovsd	%xmm0, (%rdx)
	vmovsd	(%rbx), %xmm1
	vmovsd	8(%rcx), %xmm0
	leaq	8(%r9), %rax
	vcomisd	%xmm0, %xmm1
	ja	.L80
.L107:
	movq	%r9, %rcx
	jmp	.L78
.L102:
	vcomisd	%xmm1, %xmm3
	ja	.L110
	vcomisd	%xmm2, %xmm3
	jbe	.L106
.L111:
	vmovsd	%xmm3, (%rbx)
	vmovsd	%xmm0, -8(%rsi)
	vmovsd	8(%rbx), %xmm0
	vmovsd	(%rbx), %xmm1
	jmp	.L70
	.p2align 4
	.p2align 3
.L108:
	subq	$8, %rdx
	cmpq	%rdx, %rcx
	jb	.L85
	.p2align 4
	.p2align 3
.L113:
	movq	%rdi, %r8
	movq	%rsi, %rdx
	movq	%rcx, 40(%rsp)
	call	_ZSt16__introsort_loopIN9__gnu_cxx17__normal_iteratorIPdSt6vectorIdSaIdEEEExSt4lessIvEEvT_S9_T0_T1_.isra.0
	movq	40(%rsp), %rax
	subq	%rbx, %rax
	cmpq	$128, %rax
	jle	.L109
	movq	%rax, %rbp
	movq	40(%rsp), %rsi
	sarq	$3, %rbp
	sarq	$4, %rax
	testq	%rdi, %rdi
	jne	.L61
.L112:
	leaq	-1(%rax), %rdi
	jmp	.L63
.L114:
	decq	%rdi
.L63:
	vmovsd	(%rbx,%rdi,8), %xmm3
	movq	%rbp, %r8
	movq	%rdi, %rdx
	movq	%rbx, %rcx
	call	_ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPdSt6vectorIdSaIdEEEExdSt4lessIvEEvT_T0_SA_T1_T2_.isra.0
	testq	%rdi, %rdi
	jne	.L114
	movq	%rsi, %rax
	subq	%rbx, %rax
	cmpq	$8, %rax
	jle	.L109
	leaq	-8(%rsi), %rdi
	leaq	-8(%rax), %rsi
.L65:
	vmovsd	(%rbx), %xmm0
	vmovsd	(%rdi), %xmm3
	movq	%rsi, %r8
	movq	%rsi, %rbp
	sarq	$3, %r8
	xorl	%edx, %edx
	movq	%rbx, %rcx
	subq	$8, %rdi
	subq	$8, %rsi
	vmovsd	%xmm0, 8(%rdi)
	call	_ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPdSt6vectorIdSaIdEEEExdSt4lessIvEEvT_T0_SA_T1_T2_.isra.0
	cmpq	$8, %rbp
	jg	.L65
.L109:
	addq	$56, %rsp
	popq	%rbx
	popq	%rsi
	popq	%rdi
	popq	%rbp
	ret
.L106:
	vmovsd	%xmm2, (%rbx)
	vmovsd	%xmm0, (%rax)
	vmovsd	8(%rbx), %xmm0
	vmovsd	(%rbx), %xmm1
	jmp	.L70
	.seh_endproc
	.align 2
	.p2align 4
	.def	_ZNSt6vectorIdSaIdEEaSERKS1_.isra.0;	.scl	3;	.type	32;	.endef
	.seh_proc	_ZNSt6vectorIdSaIdEEaSERKS1_.isra.0
_ZNSt6vectorIdSaIdEEaSERKS1_.isra.0:
.LFB12447:
	pushq	%rdi
	.seh_pushreg	%rdi
	pushq	%rsi
	.seh_pushreg	%rsi
	pushq	%rbx
	.seh_pushreg	%rbx
	subq	$64, %rsp
	.seh_stackalloc	64
	.seh_endprologue
	movq	%rcx, %rbx
	movq	%rdx, %r9
	cmpq	%rcx, %rdx
	je	.L129
	movq	8(%rdx), %rax
	movq	(%rcx), %r10
	movq	(%rdx), %rdx
	movq	16(%rcx), %r11
	movq	%rax, %rsi
	subq	%rdx, %rsi
	subq	%r10, %r11
	cmpq	%rsi, %r11
	jb	.L130
	movq	8(%rcx), %rcx
	movq	%rcx, %r8
	subq	%r10, %r8
	cmpq	%rsi, %r8
	jb	.L120
	cmpq	$8, %rsi
	jle	.L121
	movq	%rsi, %r8
	movq	%r10, %rcx
	call	memmove
	movq	(%rbx), %rax
	addq	%rsi, %rax
.L119:
	movq	%rax, 8(%rbx)
.L129:
	addq	$64, %rsp
	popq	%rbx
	popq	%rsi
	popq	%rdi
	ret
	.p2align 4
	.p2align 3
.L130:
	movq	%rsi, %rcx
	movq	%r10, 48(%rsp)
	movq	%r11, 56(%rsp)
	movq	%rdx, 40(%rsp)
	call	_Znwy
	movq	40(%rsp), %rdx
	movq	%rsi, %r8
	movq	%rax, %rcx
	movq	%rax, %rdi
	call	memcpy
	movq	48(%rsp), %r10
	testq	%r10, %r10
	je	.L118
	movq	56(%rsp), %rdx
	movq	%r10, %rcx
	call	_ZdlPvy
.L118:
	leaq	(%rdi,%rsi), %rax
	movq	%rdi, (%rbx)
	movq	%rax, 16(%rbx)
	jmp	.L119
	.p2align 4
	.p2align 3
.L120:
	cmpq	$8, %r8
	jle	.L123
	movq	%r10, %rcx
	movq	%r9, 104(%rsp)
	call	memmove
	movq	104(%rsp), %r9
	movq	8(%rbx), %rcx
	movq	(%rbx), %r10
	movq	8(%r9), %rax
	movq	(%r9), %rdx
	movq	%rcx, %r8
	subq	%r10, %r8
.L124:
	addq	%r8, %rdx
	subq	%rdx, %rax
	movq	%rax, %r8
	leaq	(%r10,%rsi), %rax
	testq	%r8, %r8
	jle	.L119
	call	memcpy
	movq	(%rbx), %rax
	addq	%rsi, %rax
	jmp	.L119
	.p2align 4
	.p2align 3
.L121:
	leaq	(%r10,%rsi), %rax
	jne	.L119
	vmovsd	(%rdx), %xmm0
	vmovsd	%xmm0, (%r10)
	jmp	.L119
	.p2align 4
	.p2align 3
.L123:
	jne	.L124
	vmovsd	(%rdx), %xmm0
	vmovsd	%xmm0, (%r10)
	jmp	.L124
	.seh_endproc
	.p2align 4
	.def	_ZL10write_lineRSt14basic_ofstreamIcSt11char_traitsIcEEiiRKNSt7__cxx1112basic_stringIcS1_SaIcEEEddd;	.scl	3;	.type	32;	.endef
	.seh_proc	_ZL10write_lineRSt14basic_ofstreamIcSt11char_traitsIcEEiiRKNSt7__cxx1112basic_stringIcS1_SaIcEEEddd
_ZL10write_lineRSt14basic_ofstreamIcSt11char_traitsIcEEiiRKNSt7__cxx1112basic_stringIcS1_SaIcEEEddd:
.LFB11262:
	pushq	%rsi
	.seh_pushreg	%rsi
	pushq	%rbx
	.seh_pushreg	%rbx
	subq	$72, %rsp
	.seh_stackalloc	72
	.seh_endprologue
	movl	%r8d, %esi
	movq	%r9, %rbx
	call	_ZNSolsEi
	movb	$44, 63(%rsp)
	movq	%rax, %rcx
	movq	(%rax), %rax
	movq	-24(%rax), %rax
	cmpq	$0, 16(%rcx,%rax)
	je	.L132
	leaq	63(%rsp), %rdx
	movl	$1, %r8d
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_x
	movq	%rax, %rcx
.L133:
	movl	%esi, %edx
	call	_ZNSolsEi
	movb	$44, 63(%rsp)
	movq	%rax, %rsi
	movq	(%rax), %rax
	movq	-24(%rax), %rax
	cmpq	$0, 16(%rsi,%rax)
	je	.L134
	movq	%rsi, %rcx
	leaq	63(%rsp), %rdx
	movl	$1, %r8d
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_x
	movq	%rax, %rsi
.L135:
	movq	(%rbx), %rdx
	movq	8(%rbx), %r8
	movq	%rsi, %rcx
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_x
	movb	$44, 63(%rsp)
	movq	%rax, %rbx
	movq	(%rax), %rax
	movq	-24(%rax), %rax
	cmpq	$0, 16(%rbx,%rax)
	je	.L136
	movq	%rbx, %rcx
	leaq	63(%rsp), %rdx
	movl	$1, %r8d
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_x
	movq	%rax, %rbx
.L137:
	movq	(%rbx), %rax
	vmovsd	128(%rsp), %xmm1
	movq	%rbx, %rcx
	movq	-24(%rax), %rdx
	addq	%rbx, %rdx
	movl	24(%rdx), %eax
	movq	$6, 8(%rdx)
	andl	$-261, %eax
	orl	$4, %eax
	movl	%eax, 24(%rdx)
	call	_ZNSo9_M_insertIdEERSoT_
	movb	$44, 63(%rsp)
	movq	%rax, %rbx
	movq	(%rax), %rax
	movq	-24(%rax), %rax
	cmpq	$0, 16(%rbx,%rax)
	je	.L138
	movq	%rbx, %rcx
	leaq	63(%rsp), %rdx
	movl	$1, %r8d
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_x
	movq	%rax, %rbx
.L139:
	movq	(%rbx), %rax
	vmovsd	136(%rsp), %xmm1
	movq	%rbx, %rcx
	movq	-24(%rax), %rdx
	addq	%rbx, %rdx
	movl	24(%rdx), %eax
	movq	$6, 8(%rdx)
	andl	$-261, %eax
	orl	$4, %eax
	movl	%eax, 24(%rdx)
	call	_ZNSo9_M_insertIdEERSoT_
	movb	$44, 63(%rsp)
	movq	%rax, %rbx
	movq	(%rax), %rax
	movq	-24(%rax), %rax
	cmpq	$0, 16(%rbx,%rax)
	je	.L140
	movq	%rbx, %rcx
	leaq	63(%rsp), %rdx
	movl	$1, %r8d
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_x
	movq	%rax, %rbx
.L141:
	movq	(%rbx), %rax
	vmovsd	144(%rsp), %xmm1
	movq	%rbx, %rcx
	movq	-24(%rax), %rdx
	addq	%rbx, %rdx
	movl	24(%rdx), %eax
	movq	$6, 8(%rdx)
	andl	$-261, %eax
	orb	$1, %ah
	movl	%eax, 24(%rdx)
	call	_ZNSo9_M_insertIdEERSoT_
	movb	$10, 63(%rsp)
	movq	(%rax), %rdx
	movq	-24(%rdx), %rdx
	cmpq	$0, 16(%rax,%rdx)
	je	.L142
	leaq	63(%rsp), %rdx
	movl	$1, %r8d
	movq	%rax, %rcx
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_x
	nop
	addq	$72, %rsp
	popq	%rbx
	popq	%rsi
	ret
	.p2align 4
	.p2align 3
.L132:
	movl	$44, %edx
	movq	%rcx, 40(%rsp)
	call	_ZNSo3putEc
	movq	40(%rsp), %rcx
	jmp	.L133
	.p2align 4
	.p2align 3
.L142:
	movl	$10, %edx
	movq	%rax, %rcx
	call	_ZNSo3putEc
	nop
	addq	$72, %rsp
	popq	%rbx
	popq	%rsi
	ret
	.p2align 4
	.p2align 3
.L140:
	movl	$44, %edx
	movq	%rbx, %rcx
	call	_ZNSo3putEc
	jmp	.L141
	.p2align 4
	.p2align 3
.L138:
	movl	$44, %edx
	movq	%rbx, %rcx
	call	_ZNSo3putEc
	jmp	.L139
	.p2align 4
	.p2align 3
.L136:
	movl	$44, %edx
	movq	%rbx, %rcx
	call	_ZNSo3putEc
	jmp	.L137
	.p2align 4
	.p2align 3
.L134:
	movl	$44, %edx
	movq	%rsi, %rcx
	call	_ZNSo3putEc
	jmp	.L135
	.seh_endproc
	.section	.text$_ZN7OptionsD1Ev,"x"
	.linkonce discard
	.align 2
	.p2align 4
	.globl	_ZN7OptionsD1Ev
	.def	_ZN7OptionsD1Ev;	.scl	2;	.type	32;	.endef
	.seh_proc	_ZN7OptionsD1Ev
_ZN7OptionsD1Ev:
.LFB11255:
	pushq	%rbx
	.seh_pushreg	%rbx
	subq	$32, %rsp
	.seh_stackalloc	32
	.seh_endprologue
	movq	%rcx, %rbx
	movq	32(%rcx), %rcx
	leaq	48(%rbx), %rax
	cmpq	%rax, %rcx
	je	.L146
	movq	48(%rbx), %rax
	leaq	1(%rax), %rdx
	call	_ZdlPvy
.L146:
	movq	(%rbx), %rcx
	testq	%rcx, %rcx
	je	.L148
	movq	16(%rbx), %rdx
	subq	%rcx, %rdx
	addq	$32, %rsp
	popq	%rbx
	jmp	_ZdlPvy
	.p2align 4
	.p2align 3
.L148:
	addq	$32, %rsp
	popq	%rbx
	ret
	.seh_endproc
	.section	.text$_ZZN9__gnu_cxx6__stoaIlicJiEEET0_PFT_PKT1_PPS3_DpT2_EPKcS5_PyS9_EN11_Save_errnoD1Ev,"x"
	.linkonce discard
	.align 2
	.p2align 4
	.globl	_ZZN9__gnu_cxx6__stoaIlicJiEEET0_PFT_PKT1_PPS3_DpT2_EPKcS5_PyS9_EN11_Save_errnoD1Ev
	.def	_ZZN9__gnu_cxx6__stoaIlicJiEEET0_PFT_PKT1_PPS3_DpT2_EPKcS5_PyS9_EN11_Save_errnoD1Ev;	.scl	2;	.type	32;	.endef
	.seh_proc	_ZZN9__gnu_cxx6__stoaIlicJiEEET0_PFT_PKT1_PPS3_DpT2_EPKcS5_PyS9_EN11_Save_errnoD1Ev
_ZZN9__gnu_cxx6__stoaIlicJiEEET0_PFT_PKT1_PPS3_DpT2_EPKcS5_PyS9_EN11_Save_errnoD1Ev:
.LFB11366:
	pushq	%rbx
	.seh_pushreg	%rbx
	subq	$48, %rsp
	.seh_stackalloc	48
	.seh_endprologue
	movq	__imp__errno(%rip), %rbx
	movq	%rcx, 64(%rsp)
	call	*%rbx
	movl	(%rax), %eax
	testl	%eax, %eax
	je	.L152
	addq	$48, %rsp
	popq	%rbx
	ret
	.p2align 4
	.p2align 3
.L152:
	movq	64(%rsp), %rax
	movl	(%rax), %edx
	movl	%edx, 44(%rsp)
	call	*%rbx
	movl	44(%rsp), %edx
	movl	%edx, (%rax)
	addq	$48, %rsp
	popq	%rbx
	ret
	.seh_handler	__gxx_personality_seh0, @unwind, @except
	.seh_handlerdata
.LLSDA11366:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE11366-.LLSDACSB11366
.LLSDACSB11366:
.LLSDACSE11366:
	.section	.text$_ZZN9__gnu_cxx6__stoaIlicJiEEET0_PFT_PKT1_PPS3_DpT2_EPKcS5_PyS9_EN11_Save_errnoD1Ev,"x"
	.linkonce discard
	.seh_endproc
	.section .rdata,"dr"
.LC1:
	.ascii "vector::_M_realloc_append\0"
	.section	.text$_ZNSt6vectorIdSaIdEE17_M_realloc_appendIJdEEEvDpOT_,"x"
	.linkonce discard
	.align 2
	.p2align 4
	.globl	_ZNSt6vectorIdSaIdEE17_M_realloc_appendIJdEEEvDpOT_
	.def	_ZNSt6vectorIdSaIdEE17_M_realloc_appendIJdEEEvDpOT_;	.scl	2;	.type	32;	.endef
	.seh_proc	_ZNSt6vectorIdSaIdEE17_M_realloc_appendIJdEEEvDpOT_
_ZNSt6vectorIdSaIdEE17_M_realloc_appendIJdEEEvDpOT_:
.LFB12183:
	pushq	%r13
	.seh_pushreg	%r13
	pushq	%r12
	.seh_pushreg	%r12
	pushq	%rbp
	.seh_pushreg	%rbp
	pushq	%rdi
	.seh_pushreg	%rdi
	pushq	%rsi
	.seh_pushreg	%rsi
	pushq	%rbx
	.seh_pushreg	%rbx
	subq	$40, %rsp
	.seh_stackalloc	40
	.seh_endprologue
	movq	(%rcx), %r12
	movq	8(%rcx), %rbp
	movq	%rcx, %rsi
	movabsq	$1152921504606846975, %rax
	movq	%rdx, %r13
	subq	%r12, %rbp
	movq	%rbp, %rcx
	sarq	$3, %rcx
	cmpq	%rax, %rcx
	je	.L163
	testq	%rcx, %rcx
	movl	$1, %eax
	movabsq	$1152921504606846975, %rdx
	cmovne	%rcx, %rax
	addq	%rcx, %rax
	cmpq	%rdx, %rax
	cmova	%rdx, %rax
	leaq	0(,%rax,8), %rbx
	movq	%rbx, %rcx
	call	_Znwy
	vmovsd	0(%r13), %xmm0
	movq	%rax, %rdi
	vmovsd	%xmm0, (%rax,%rbp)
	testq	%rbp, %rbp
	je	.L155
	movq	%rbp, %r8
	movq	%r12, %rdx
	movq	%rax, %rcx
	call	memcpy
.L155:
	leaq	8(%rdi,%rbp), %rbp
	testq	%r12, %r12
	je	.L156
	movq	16(%rsi), %rdx
	movq	%r12, %rcx
	subq	%r12, %rdx
	call	_ZdlPvy
.L156:
	movq	%rdi, (%rsi)
	addq	%rbx, %rdi
	movq	%rbp, 8(%rsi)
	movq	%rdi, 16(%rsi)
	addq	$40, %rsp
	popq	%rbx
	popq	%rsi
	popq	%rdi
	popq	%rbp
	popq	%r12
	popq	%r13
	ret
.L163:
	leaq	.LC1(%rip), %rcx
	call	_ZSt20__throw_length_errorPKc
	nop
	.seh_endproc
	.section .rdata,"dr"
	.align 8
.LC2:
	.ascii "basic_string: construction from null is not valid\0"
.LC3:
	.ascii "--sizes\0"
.LC4:
	.ascii "--reps\0"
.LC5:
	.ascii "stoi\0"
.LC6:
	.ascii "--csv\0"
	.align 8
.LC7:
	.ascii "n,procs,version,time_ms,speedup,max_abs_diff\12\0"
.LC8:
	.ascii "\12N = \0"
.LC9:
	.ascii ", MPI processes = \0"
.LC10:
	.ascii "\12\0"
.LC11:
	.ascii "version\0"
.LC12:
	.ascii "time(ms)\0"
.LC13:
	.ascii "speedup\0"
.LC14:
	.ascii "max_abs_diff\0"
	.align 8
.LC15:
	.ascii "cannot create std::vector larger than max_size()\0"
.LC23:
	.ascii "serial\0"
.LC24:
	.ascii "1.0000\0"
.LC25:
	.ascii "0.00e+00\0"
.LC27:
	.ascii "serial_avx\0"
.LC28:
	.ascii "mpi_cyclic\0"
.LC29:
	.ascii "mpi_block\0"
.LC30:
	.ascii "mpi_cyclic_avx\0"
	.section	.text.startup,"x"
	.p2align 4
	.globl	main
	.def	main;	.scl	2;	.type	32;	.endef
	.seh_proc	main
main:
.LFB11263:
	pushq	%r15
	.seh_pushreg	%r15
	pushq	%r14
	.seh_pushreg	%r14
	pushq	%r13
	.seh_pushreg	%r13
	pushq	%r12
	.seh_pushreg	%r12
	pushq	%rbp
	.seh_pushreg	%rbp
	pushq	%rdi
	.seh_pushreg	%rdi
	pushq	%rsi
	.seh_pushreg	%rsi
	pushq	%rbx
	.seh_pushreg	%rbx
	subq	$1816, %rsp
	.seh_stackalloc	1816
	vmovups	%xmm6, 1648(%rsp)
	.seh_savexmm	%xmm6, 1648
	vmovups	%xmm7, 1664(%rsp)
	.seh_savexmm	%xmm7, 1664
	vmovups	%xmm8, 1680(%rsp)
	.seh_savexmm	%xmm8, 1680
	vmovups	%xmm9, 1696(%rsp)
	.seh_savexmm	%xmm9, 1696
	vmovups	%xmm10, 1712(%rsp)
	.seh_savexmm	%xmm10, 1712
	vmovups	%xmm11, 1728(%rsp)
	.seh_savexmm	%xmm11, 1728
	vmovups	%xmm12, 1744(%rsp)
	.seh_savexmm	%xmm12, 1744
	vmovups	%xmm13, 1760(%rsp)
	.seh_savexmm	%xmm13, 1760
	vmovups	%xmm14, 1776(%rsp)
	.seh_savexmm	%xmm14, 1776
	vmovups	%xmm15, 1792(%rsp)
	.seh_savexmm	%xmm15, 1792
	.seh_endprologue
	movl	%ecx, 1888(%rsp)
	movq	%rdx, 1896(%rsp)
	call	__main
	leaq	1896(%rsp), %rdx
	leaq	1888(%rsp), %rcx
	movabsq	$2199023255808, %rdi
.LEHB0:
	call	MPI_Init
	leaq	468(%rsp), %rdx
	movl	$1140850688, %ecx
	call	MPI_Comm_rank
	leaq	472(%rsp), %rdx
	movl	$1140850688, %ecx
	call	MPI_Comm_size
	movl	1888(%rsp), %esi
	movl	$12, %ecx
	vmovq	1896(%rsp), %xmm7
	movl	%esi, 144(%rsp)
	call	_Znwy
.LEHE0:
	movl	$3, 616(%rsp)
	movb	$0, 651(%rsp)
	leaq	12(%rax), %rdx
	movq	%rax, 592(%rsp)
	movq	%rdi, (%rax)
	movl	$1024, 8(%rax)
	leaq	640(%rsp), %rax
	movq	%rdx, 608(%rsp)
	movq	%rdx, 600(%rsp)
	movq	%rax, 624(%rsp)
	movabsq	$3347146957242197362, %rax
	movq	$11, 632(%rsp)
	movb	$0, 656(%rsp)
	movq	%rax, 640(%rsp)
	movl	$1987273518, 647(%rsp)
	cmpl	$1, %esi
	jle	.L165
	movq	.refptr._ZTVSt15basic_streambufIcSt11char_traitsIcEE(%rip), %rax
	movq	.refptr._ZTVNSt7__cxx1118basic_stringstreamIcSt11char_traitsIcESaIcEEE(%rip), %rsi
	movl	$1, %edi
	addq	$16, %rax
	addq	$64, %rsi
	movq	%rax, 224(%rsp)
	vmovq	%rsi, %xmm8
	vpinsrq	$1, %rax, %xmm8, %xmm0
	vmovdqa	%xmm0, %xmm4
	vmovdqu	%ymm4, 192(%rsp)
	vzeroupper
.L244:
	vmovq	%xmm7, %rax
	movslq	%edi, %rbp
	movq	(%rax,%rbp,8), %r12
	leaq	544(%rsp), %rax
	movq	%rax, 528(%rsp)
	testq	%r12, %r12
	je	.L744
	movq	%r12, %rcx
	call	strlen
	movq	%rax, 1152(%rsp)
	movq	%rax, %rbx
	cmpq	$15, %rax
	ja	.L745
	cmpq	$1, %rax
	jne	.L169
.L739:
	incl	%edi
.L243:
	cmpl	%edi, 144(%rsp)
	jg	.L244
.L165:
	leaq	672(%rsp), %rsi
	leaq	888(%rsp), %rcx
	movq	%rsi, 376(%rsp)
	call	_ZNSt8ios_baseC2Ev
	movq	.refptr._ZTVSt9basic_iosIcSt11char_traitsIcEE(%rip), %rax
	movw	$0, 1112(%rsp)
	vpxor	%xmm0, %xmm0, %xmm0
	movq	$0, 1104(%rsp)
	xorl	%edx, %edx
	vmovdqu	%ymm0, 1120(%rsp)
	movq	%rax, 384(%rsp)
	addq	$16, %rax
	movq	%rax, 888(%rsp)
	movq	.refptr._ZTTSt14basic_ofstreamIcSt11char_traitsIcEE(%rip), %rax
	movq	8(%rax), %rbx
	movq	16(%rax), %rax
	addq	-24(%rbx), %rsi
	movq	%rbx, 672(%rsp)
	movq	%rbx, 440(%rsp)
	movq	%rax, 448(%rsp)
	movq	%rax, (%rsi)
	movq	%rsi, %rcx
	vzeroupper
.LEHB1:
	call	_ZNSt9basic_iosIcSt11char_traitsIcEE4initEPSt15basic_streambufIcS1_E
.LEHE1:
	movq	.refptr._ZTVSt14basic_ofstreamIcSt11char_traitsIcEE(%rip), %rax
	leaq	680(%rsp), %rcx
	addq	$24, %rax
	movq	%rax, 672(%rsp)
	movq	.refptr._ZTVSt14basic_ofstreamIcSt11char_traitsIcEE(%rip), %rax
	addq	$64, %rax
	movq	%rax, 888(%rsp)
.LEHB2:
	call	_ZNSt13basic_filebufIcSt11char_traitsIcEEC1Ev
.LEHE2:
	leaq	680(%rsp), %rdx
	leaq	888(%rsp), %rcx
.LEHB3:
	call	_ZNSt9basic_iosIcSt11char_traitsIcEE4initEPSt15basic_streambufIcS1_E
.LEHE3:
	movl	468(%rsp), %eax
	testl	%eax, %eax
	jne	.L251
	cmpb	$0, 656(%rsp)
	jne	.L746
	movl	$1, %ebx
	movl	$16, %r8d
.L252:
	movq	624(%rsp), %rdx
	orl	$16, %r8d
	leaq	680(%rsp), %rcx
.LEHB4:
	call	_ZNSt13basic_filebufIcSt11char_traitsIcEE4openEPKcSt13_Ios_Openmode
	movq	672(%rsp), %rdx
	movq	376(%rsp), %rcx
	addq	-24(%rdx), %rcx
	testq	%rax, %rax
	je	.L747
	xorl	%edx, %edx
	call	_ZNSt9basic_iosIcSt11char_traitsIcEE5clearESt12_Ios_Iostate
.L262:
	testb	%bl, %bl
	jne	.L748
.L263:
	movq	600(%rsp), %rsi
	movq	592(%rsp), %rax
	movq	%rsi, 416(%rsp)
	cmpq	%rsi, %rax
	je	.L264
.L478:
	vmovsd	.LC21(%rip), %xmm8
	movq	%rax, 400(%rsp)
	vxorps	%xmm6, %xmm6, %xmm6
.L454:
	movq	400(%rsp), %rax
	movl	468(%rsp), %ebp
	movl	(%rax), %r15d
	testl	%ebp, %ebp
	jne	.L265
	movq	.refptr._ZSt4cout(%rip), %rcx
	movl	$5, %r8d
	leaq	.LC8(%rip), %rdx
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_x
	movq	.refptr._ZSt4cout(%rip), %rcx
	movl	%r15d, %edx
	call	_ZNSolsEi
	movl	$18, %r8d
	leaq	.LC9(%rip), %rdx
	movq	%rax, %rcx
	movq	%rax, %rbx
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_x
	movl	472(%rsp), %edx
	movq	%rbx, %rcx
	call	_ZNSolsEi
	leaq	.LC10(%rip), %rsi
	movl	$1, %r8d
	movq	%rax, %rcx
	movq	%rsi, %rdx
	vmovq	%rsi, %xmm9
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_x
	movq	.refptr._ZSt4cout(%rip), %rax
	movq	.refptr._ZSt4cout(%rip), %rdx
	movl	$7, %r8d
	movq	.refptr._ZSt4cout(%rip), %rcx
	movq	(%rax), %rax
	addq	-24(%rax), %rdx
	movl	24(%rdx), %eax
	movq	$18, 16(%rdx)
	andb	$79, %al
	orl	$32, %eax
	movl	%eax, 24(%rdx)
	leaq	.LC11(%rip), %rdx
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_x
	movq	.refptr._ZSt4cout(%rip), %rax
	movq	.refptr._ZSt4cout(%rip), %rdx
	movl	$8, %r8d
	movq	.refptr._ZSt4cout(%rip), %rcx
	movq	(%rax), %rax
	addq	-24(%rax), %rdx
	movl	24(%rdx), %eax
	movq	$14, 16(%rdx)
	andb	$79, %al
	orb	$-128, %al
	movl	%eax, 24(%rdx)
	leaq	.LC12(%rip), %rdx
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_x
	movq	.refptr._ZSt4cout(%rip), %rax
	movq	.refptr._ZSt4cout(%rip), %rsi
	movl	$7, %r8d
	leaq	.LC13(%rip), %rdx
	movq	(%rax), %rax
	movq	%rsi, %rcx
	movq	-24(%rax), %rax
	movq	$14, 16(%rsi,%rax)
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_x
	movq	.refptr._ZSt4cout(%rip), %rax
	movq	.refptr._ZSt4cout(%rip), %rsi
	movl	$12, %r8d
	leaq	.LC14(%rip), %rdx
	movq	(%rax), %rax
	movq	%rsi, %rcx
	movq	-24(%rax), %rax
	movq	$18, 16(%rsi,%rax)
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_x
	movq	.refptr._ZSt4cout(%rip), %rcx
	movl	$1, %r8d
	vmovq	%xmm9, %rdx
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_x
.L265:
	movl	%r15d, %edx
	leal	6(%r15), %eax
	movslq	%r15d, %rsi
	addl	$3, %edx
	movq	%rsi, 272(%rsp)
	cmovns	%edx, %eax
	andl	$-4, %eax
	movl	%eax, 288(%rsp)
	cltq
	imulq	%rax, %rsi
	movq	%rax, 152(%rsp)
	testq	%rsi, %rsi
	je	.L486
	movq	%rsi, %rax
	shrq	$60, %rax
	jne	.L749
	leaq	0(,%rsi,8), %rcx
	call	_Znwy
.LEHE4:
	leaq	0(,%rsi,8), %r8
	xorl	%edx, %edx
	leaq	(%rax,%rsi,8), %rsi
	movq	%rax, %rcx
	movq	%rax, %rdi
	movq	%rax, 312(%rsp)
	movq	%rsi, 424(%rsp)
	call	memset
	movq	%rsi, %rax
	subq	%rdi, %rax
	movq	%rax, 296(%rsp)
	sarq	$3, %rax
	movq	%rax, 336(%rsp)
.L266:
	vmovsd	.LC16(%rip), %xmm1
	leal	1234(%r15), %eax
	testl	%r15d, %r15d
	jle	.L268
	movq	152(%rsp), %rsi
	vmovsd	.LC16(%rip), %xmm1
	vmovsd	.LC17(%rip), %xmm2
	xorl	%r8d, %r8d
	vmovsd	.LC18(%rip), %xmm4
	vmovsd	.LC19(%rip), %xmm3
	movq	312(%rsp), %rcx
	movq	272(%rsp), %r11
	leaq	0(,%rsi,8), %r10
	leal	-1(%r15), %esi
.L269:
	movl	%r8d, %edx
	cmpl	%r8d, %esi
	movl	%r8d, %ebp
	movl	%r8d, %edi
	cmovle	%esi, %edx
	movq	%r8, %r9
	cmpl	%r8d, %r15d
	jle	.L273
.L270:
	imull	$-1029531031, %eax, %eax
	subl	$740551042, %eax
	movl	%eax, %ebx
	shrl	$16, %ebx
	andl	$32767, %ebx
	vcvtsi2sdl	%ebx, %xmm6, %xmm0
	vmulsd	%xmm1, %xmm0, %xmm0
	vfmadd132sd	%xmm2, %xmm4, %xmm0
	vmovsd	%xmm0, (%rcx,%r9,8)
	incq	%r9
	cmpl	%r9d, %edx
	jge	.L270
	cmpl	%ebp, %edx
	cmovl	%edi, %edx
	incl	%edx
	cmpl	%edx, %r15d
	jle	.L273
	.p2align 6
	.p2align 4
	.p2align 3
.L272:
	imull	$1103515245, %eax, %eax
	addl	$12345, %eax
	movl	%eax, %r9d
	shrl	$16, %r9d
	andl	$32767, %r9d
	vcvtsi2sdl	%r9d, %xmm6, %xmm0
	vmulsd	%xmm1, %xmm0, %xmm0
	vfmadd132sd	%xmm2, %xmm3, %xmm0
	vmovsd	%xmm0, (%rcx,%rdx,8)
	incq	%rdx
	cmpl	%edx, %r15d
	jg	.L272
.L273:
	incq	%r8
	addq	%r10, %rcx
	cmpq	%r8, %r11
	jne	.L269
.L268:
	leal	0(,%r15,4), %r12d
	movl	$1, %edx
	vmovsd	.LC17(%rip), %xmm10
	vmovsd	.LC19(%rip), %xmm9
	testl	%r12d, %r12d
	vmovsd	.LC20(%rip), %xmm7
	movq	312(%rsp), %rsi
	vcvtsi2sdl	%r15d, %xmm6, %xmm4
	cmovle	%edx, %r12d
	xorl	%ebp, %ebp
	jmp	.L285
.L752:
	jne	.L750
.L277:
	incl	%ebp
	cmpl	%ebp, %r12d
	je	.L751
.L285:
	imull	$1103515245, %eax, %eax
	addl	$12345, %eax
	movl	%eax, %edx
	imull	$1103515245, %eax, %eax
	shrl	$16, %edx
	andl	$32767, %edx
	addl	$12345, %eax
	vcvtsi2sdl	%edx, %xmm6, %xmm0
	movl	%eax, %edx
	shrl	$16, %edx
	vmulsd	%xmm1, %xmm0, %xmm0
	andl	$32767, %edx
	vmulsd	%xmm4, %xmm0, %xmm0
	vcvttsd2sil	%xmm0, %ecx
	vcvtsi2sdl	%edx, %xmm6, %xmm0
	vmulsd	%xmm1, %xmm0, %xmm0
	vmulsd	%xmm4, %xmm0, %xmm0
	vcvttsd2sil	%xmm0, %r8d
	cmpl	%r8d, %ecx
	jge	.L752
.L276:
	imull	$1103515245, %eax, %eax
	addl	$12345, %eax
	cmpl	%ecx, %r15d
	jle	.L277
	movl	%eax, %edx
	movq	152(%rsp), %rdi
	movslq	%r8d, %r8
	shrl	$16, %edx
	andl	$32767, %edx
	vcvtsi2sdl	%edx, %xmm6, %xmm2
	movq	%rdi, %rbx
	imulq	%rdi, %r8
	movslq	%ecx, %rdx
	imulq	%rdx, %rbx
	vmulsd	%xmm1, %xmm2, %xmm2
	leaq	(%rdx,%r8), %rdi
	leaq	(%rdx,%rbx), %r13
	leaq	-1(%rdx,%r8), %rdx
	subq	%r13, %rdx
	vfmadd132sd	%xmm10, %xmm9, %xmm2
	salq	$3, %rdx
	vmulsd	%xmm7, %xmm2, %xmm2
	vbroadcastsd	%xmm2, %zmm5
	cmpq	$48, %rdx
	jbe	.L279
	movl	%r15d, %r10d
	subl	%ecx, %r10d
	leal	-1(%r10), %edx
	cmpl	$6, %edx
	jbe	.L487
	movl	%r10d, %edx
	vmovapd	%zmm5, %zmm3
	leaq	(%rsi,%r13,8), %r11
	leaq	(%rsi,%rdi,8), %r14
	shrl	$3, %edx
	movl	%edx, %r9d
	movl	%edx, 64(%rsp)
	xorl	%edx, %edx
	salq	$6, %r9
	.p2align 5
	.p2align 4
	.p2align 3
.L281:
	vmovupd	(%r11,%rdx), %zmm0
	vfmadd213pd	(%r14,%rdx), %zmm3, %zmm0
	vmovupd	%zmm0, (%r14,%rdx)
	addq	$64, %rdx
	cmpq	%r9, %rdx
	jne	.L281
	movl	64(%rsp), %r11d
	sall	$3, %r11d
	cmpl	%r11d, %r10d
	je	.L277
	addl	%r11d, %ecx
.L280:
	subl	%r11d, %r10d
	leal	-1(%r10), %edx
	movl	%r10d, %r9d
	cmpl	$2, %edx
	jbe	.L488
	movl	%r11d, %edx
	vmovapd	%ymm5, %ymm0
	leaq	(%rdi,%rdx), %r10
	addq	%r13, %rdx
	vmovupd	(%rsi,%r10,8), %ymm3
	vfmadd132pd	(%rsi,%rdx,8), %ymm3, %ymm0
	movl	%r9d, %edx
	andl	$-4, %edx
	addl	%edx, %ecx
	vmovupd	%ymm0, (%rsi,%r10,8)
	testb	$3, %r9b
	je	.L277
.L282:
	subl	%edx, %r9d
	cmpl	$1, %r9d
	je	.L283
	addl	%r11d, %edx
	vmovapd	%xmm5, %xmm0
	movl	%edx, %edx
	addq	%rdx, %rdi
	addq	%rdx, %r13
	movl	%r9d, %edx
	vmovupd	(%rsi,%rdi,8), %xmm5
	vfmadd132pd	(%rsi,%r13,8), %xmm5, %xmm0
	andl	$-2, %edx
	andl	$1, %r9d
	vmovupd	%xmm0, (%rsi,%rdi,8)
	je	.L277
	addl	%edx, %ecx
.L283:
	movslq	%ecx, %rcx
	incl	%ebp
	addq	%rcx, %r8
	addq	%rbx, %rcx
	vmovsd	(%rsi,%r8,8), %xmm5
	vfmadd132sd	(%rsi,%rcx,8), %xmm5, %xmm2
	vmovsd	%xmm2, (%rsi,%r8,8)
	cmpl	%ebp, %r12d
	jne	.L285
.L751:
	cmpq	$0, 336(%rsp)
	je	.L489
	movq	296(%rsp), %rcx
	vzeroupper
.LEHB5:
	call	_Znwy
.LEHE5:
	movq	%rax, 360(%rsp)
.L286:
	movq	360(%rsp), %rcx
	movq	296(%rsp), %rax
	vmovd	%r15d, %xmm4
	vpinsrd	$1, 288(%rsp), %xmm4, %xmm7
	leaq	(%rcx,%rax), %rsi
	movq	%rsi, 408(%rsp)
	testq	%rax, %rax
	je	.L490
	movq	312(%rsp), %rdx
	movq	%rax, %r8
	call	memcpy
	movq	%rsi, 256(%rsp)
.L287:
	movl	468(%rsp), %eax
	movl	288(%rsp), %esi
	movq	$0x000000000, 480(%rsp)
	movl	%r15d, 432(%rsp)
	movl	%eax, 264(%rsp)
	movl	%esi, 436(%rsp)
	testl	%eax, %eax
	je	.L753
.L288:
	movl	$1140850688, 32(%rsp)
	leaq	480(%rsp), %rcx
	xorl	%r9d, %r9d
	movl	$1275070475, %r8d
	movl	$1, %edx
.LEHB6:
	call	MPI_Bcast
	movq	256(%rsp), %rdx
	movq	360(%rsp), %rcx
	xorl	%r9d, %r9d
	movl	$1275070475, %r8d
	movl	$1140850688, 32(%rsp)
	subq	%rcx, %rdx
	sarq	$3, %rdx
	call	MPI_Bcast
.LEHE6:
	movq	152(%rsp), %rsi
	leaq	.LC28(%rip), %rax
	vmovsd	.LC21(%rip), %xmm9
	movq	%rax, 1152(%rsp)
	leaq	.LC29(%rip), %rax
	vmovsd	.LC31(%rip), %xmm10
	movl	$0, 1160(%rsp)
	movq	%rax, 1168(%rsp)
	leaq	.LC30(%rip), %rax
	movb	$0, 1164(%rsp)
	movl	$1, 1176(%rsp)
	movq	%rax, 1184(%rsp)
	movb	$0, 1180(%rsp)
	movl	$0, 1192(%rsp)
	movb	$1, 1196(%rsp)
	leaq	1(%rsi), %rax
	movq	%rax, 280(%rsp)
	salq	$3, %rax
	vmovq	%rax, %xmm15
	leaq	0(,%rsi,8), %rax
	vmovq	%rax, %xmm14
	movslq	432(%rsp), %rax
	salq	$3, %rax
	movq	%rax, 456(%rsp)
	leaq	1152(%rsp), %rax
	movq	%rax, 328(%rsp)
.L450:
	movl	616(%rsp), %r9d
	testl	%r9d, %r9d
	jle	.L754
.L505:
	movq	$0, 368(%rsp)
	movq	$0, 352(%rsp)
	movl	$0, 396(%rsp)
	movq	$0, 320(%rsp)
	movq	$0, 304(%rsp)
	movq	$0, 344(%rsp)
	movl	$0, 292(%rsp)
	.p2align 4
	.p2align 3
.L372:
	vmovq	%xmm7, 560(%rsp)
	cmpq	$0, 336(%rsp)
	je	.L507
	movq	296(%rsp), %rcx
.LEHB7:
	call	_Znwy
.LEHE7:
	movq	%rax, 64(%rsp)
.L375:
	movq	64(%rsp), %rcx
	movq	296(%rsp), %rsi
	leaq	(%rcx,%rsi), %rdi
	movq	%rdi, 264(%rsp)
	testq	%rsi, %rsi
	je	.L508
	movq	312(%rsp), %rdx
	movq	%rsi, %r8
	call	memcpy
	movq	%rdi, %rax
.L378:
	movq	%rax, 576(%rsp)
	movq	328(%rsp), %rax
	leaq	476(%rsp), %rdx
	movl	$1140850688, %ecx
	movzbl	12(%rax), %esi
	movl	8(%rax), %r12d
	movb	%sil, 176(%rsp)
.LEHB8:
	call	MPI_Comm_rank
	leaq	488(%rsp), %rdx
	movl	$1140850688, %ecx
	call	MPI_Comm_size
	movl	$1140850688, %ecx
	call	MPI_Barrier
	call	MPI_Wtime
	vmovapd	%xmm0, %xmm12
	testl	%r15d, %r15d
	jle	.L379
	leal	-1(%r15), %eax
	movl	488(%rsp), %ecx
	movq	$0, 144(%rsp)
	movq	$0, 192(%rsp)
	movl	%eax, 136(%rsp)
	leal	-2(%r15), %eax
	movl	%eax, 168(%rsp)
	movq	64(%rsp), %rax
	movl	$1, %r14d
	movq	%rax, 224(%rsp)
	leaq	8(%rax), %rbp
	leal	-3(%r15), %eax
	movl	%eax, 392(%rsp)
	.p2align 4
	.p2align 3
.L408:
	leal	-1(%r14), %eax
	movl	%r14d, %r8d
	vmovd	%eax, %xmm11
	testl	%r12d, %r12d
	je	.L755
	leal	-1(%r15,%rcx), %eax
	cltd
	idivl	%ecx
	movl	%eax, %r9d
	vmovd	%xmm11, %eax
	cltd
	idivl	%r9d
	leal	-1(%rcx), %edx
	cmpl	%ecx, %eax
	cmovge	%edx, %eax
	movl	%eax, %r9d
.L381:
	movl	136(%rsp), %eax
	leaq	-8(%rbp), %r11
	movq	%r11, %r10
	incl	%eax
	movl	%eax, 160(%rsp)
	cmpl	%r9d, 476(%rsp)
	je	.L756
.L382:
	movl	$1140850688, 32(%rsp)
	movl	160(%rsp), %edx
	movl	$1275070475, %r8d
	movq	%r10, %rcx
	vzeroupper
	call	MPI_Bcast
.LEHE8:
	movl	%r14d, 232(%rsp)
	movl	488(%rsp), %ecx
	cmpl	%r14d, %r15d
	jle	.L393
	movl	136(%rsp), %edx
	movq	152(%rsp), %rax
	movl	168(%rsp), %ebx
	vmovq	%xmm14, %r10
	movq	%r14, 240(%rsp)
	leaq	-8(%r10,%rbp), %rdi
	shrl	$3, %edx
	vmovd	%ebx, %xmm16
	movq	%rax, %rsi
	movl	%edx, %r13d
	movl	%r14d, %ebx
	movl	%edx, 248(%rsp)
	negq	%rsi
	movq	%rax, %r14
	salq	$6, %r13
	jmp	.L407
	.p2align 4
	.p2align 3
.L394:
	leal	-1(%r15,%rcx), %eax
	cltd
	idivl	%ecx
	movl	%eax, %r8d
	movl	%ebx, %eax
	cltd
	idivl	%r8d
	leal	-1(%rcx), %edx
	cmpl	%ecx, %eax
	cmovl	%eax, %edx
	cmpl	%edx, 476(%rsp)
	je	.L757
.L397:
	incl	%ebx
	addq	%r10, %rdi
	subq	%r14, %rsi
	cmpl	%ebx, %r15d
	je	.L758
.L407:
	testl	%r12d, %r12d
	jne	.L394
	movl	%ebx, %eax
	cltd
	idivl	%ecx
	cmpl	%edx, 476(%rsp)
	jne	.L397
.L757:
	cmpb	$0, 176(%rsp)
	je	.L398
	movq	64(%rsp), %rax
	movq	%r10, 184(%rsp)
	leaq	560(%rsp), %rcx
	movl	%ebx, %r8d
	vmovd	%xmm11, %edx
	movq	%rax, 568(%rsp)
	movq	264(%rsp), %rax
	movq	%rax, 584(%rsp)
	vzeroupper
	call	_ZL10update_avxR6Matrixii
	movq	184(%rsp), %r10
	incl	%ebx
	movl	488(%rsp), %ecx
	subq	%r14, %rsi
	addq	%r10, %rdi
	cmpl	%ebx, %r15d
	jne	.L407
	.p2align 4
	.p2align 3
.L758:
	movq	240(%rsp), %r14
.L393:
	movq	152(%rsp), %rsi
	vmovq	%xmm15, %rax
	decl	136(%rsp)
	decl	168(%rsp)
	addq	%rsi, 192(%rsp)
	movq	280(%rsp), %rsi
	addq	%rax, %rbp
	addq	%rsi, 144(%rsp)
	cmpq	%r14, 272(%rsp)
	je	.L759
	incq	%r14
	jmp	.L408
.L169:
	testq	%rax, %rax
	je	.L739
	leaq	544(%rsp), %rcx
	jmp	.L168
	.p2align 4
	.p2align 3
.L745:
	xorl	%r8d, %r8d
	leaq	1152(%rsp), %rdx
	leaq	528(%rsp), %rcx
.LEHB9:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERyy
.LEHE9:
	movq	%rax, 528(%rsp)
	movq	%rax, %rcx
	movq	1152(%rsp), %rax
	movq	%rax, 544(%rsp)
.L168:
	movq	%r12, %rdx
	movq	%rbx, %r8
	call	memcpy
	movq	1152(%rsp), %rax
	movq	528(%rsp), %rdx
	movb	$0, (%rdx,%rax)
	movq	%rax, 536(%rsp)
	movq	528(%rsp), %rcx
	cmpq	$7, %rax
	je	.L760
	cmpq	$6, %rax
	je	.L761
	cmpq	$5, %rax
	je	.L762
	cmpq	$8, %rax
	jne	.L224
	movabsq	$7236833184827125037, %rax
	cmpq	%rax, (%rcx)
	jne	.L187
	movb	$1, 656(%rsp)
.L187:
	leaq	544(%rsp), %rax
	incl	%edi
	cmpq	%rax, %rcx
	je	.L243
.L482:
	movq	544(%rsp), %rax
	leaq	1(%rax), %rdx
	call	_ZdlPvy
	jmp	.L243
.L760:
	cmpl	$1769155885, (%rcx)
	je	.L763
.L172:
	incl	%edi
.L174:
	leaq	544(%rsp), %rax
	cmpq	%rax, %rcx
	jne	.L482
	jmp	.L243
	.p2align 4
	.p2align 3
.L763:
	cmpl	$1936030313, 3(%rcx)
	jne	.L172
	incl	%edi
	cmpl	%edi, 144(%rsp)
	jle	.L174
	vmovq	%xmm7, %rax
	leaq	576(%rsp), %rbx
	movq	8(%rax,%rbp,8), %rbp
	leaq	560(%rsp), %rax
	movq	%rbx, 560(%rsp)
	movq	%rax, 136(%rsp)
	testq	%rbp, %rbp
	je	.L764
	movq	%rbp, %rcx
	call	strlen
	movq	%rax, 1152(%rsp)
	movq	%rax, %r12
	cmpq	$15, %rax
	ja	.L765
	cmpq	$1, %rax
	jne	.L181
	movzbl	0(%rbp), %eax
	leaq	1152(%rsp), %rsi
	movb	%al, 576(%rsp)
	jmp	.L182
.L762:
	cmpl	$1935879469, (%rcx)
	jne	.L187
	cmpb	$118, 4(%rcx)
	jne	.L187
	incl	%edi
	cmpl	%edi, 144(%rsp)
	jg	.L766
	leaq	544(%rsp), %rax
	cmpq	%rax, %rcx
	jne	.L482
	jmp	.L165
	.p2align 4
	.p2align 3
.L761:
	cmpl	$1701981485, (%rcx)
	jne	.L187
	cmpw	$29552, 4(%rcx)
	jne	.L187
	incl	%edi
	cmpl	%edi, 144(%rsp)
	jle	.L174
	vmovq	%xmm7, %rax
	leaq	1152(%rsp), %rsi
	movq	8(%rax,%rbp,8), %rbx
	leaq	1168(%rsp), %rax
	movq	%rax, 160(%rsp)
	movq	%rax, 1152(%rsp)
	testq	%rbx, %rbx
	je	.L767
	movq	%rbx, %rcx
	call	strlen
	movq	%rax, 672(%rsp)
	movq	%rax, %rbp
	cmpq	$15, %rax
	ja	.L768
	cmpq	$1, %rax
	jne	.L234
	movzbl	(%rbx), %eax
	movb	%al, 1168(%rsp)
	jmp	.L235
.L251:
	movq	600(%rsp), %rsi
	movq	592(%rsp), %rax
	movq	%rsi, 416(%rsp)
	cmpq	%rsi, %rax
	jne	.L478
	jmp	.L455
	.p2align 4
	.p2align 3
.L398:
	vmovsd	(%rdi), %xmm3
	movq	%rsi, %rax
	notq	%rax
	salq	$3, %rax
	vbroadcastsd	%xmm3, %zmm2
	cmpq	$48, %rax
	jbe	.L399
	cmpl	$6, 168(%rsp)
	jbe	.L511
	leaq	8(%rdi), %rdx
	vmovapd	%zmm2, %zmm1
	xorl	%eax, %eax
	.p2align 5
	.p2align 4
	.p2align 3
.L401:
	vmovupd	0(%rbp,%rax), %zmm0
	vfnmadd213pd	(%rdx,%rax), %zmm1, %zmm0
	vmovupd	%zmm0, (%rdx,%rax)
	addq	$64, %rax
	cmpq	%rax, %r13
	jne	.L401
	movl	248(%rsp), %eax
	leal	0(,%rax,8), %r9d
	cmpl	136(%rsp), %r9d
	je	.L402
	movl	232(%rsp), %eax
	addl	%r9d, %eax
	movl	%eax, 184(%rsp)
.L400:
	movl	160(%rsp), %r11d
	movq	144(%rsp), %rax
	subl	%r9d, %r11d
	subq	%rsi, %rax
	leal	-2(%r11), %edx
	movq	%rax, 256(%rsp)
	movq	%rax, %r8
	movl	%r11d, %eax
	cmpl	$2, %edx
	jbe	.L512
	movl	%r9d, %r11d
	vmovapd	%ymm2, %ymm0
	leaq	1(%r8,%r11), %rdx
	movq	64(%rsp), %r8
	leaq	(%r8,%rdx,8), %rdx
	movq	144(%rsp), %r8
	vmovupd	(%rdx), %ymm4
	leaq	1(%r8,%r11), %r11
	movq	64(%rsp), %r8
	vfnmadd132pd	(%r8,%r11,8), %ymm4, %ymm0
	leal	-1(%rax), %r11d
	vmovupd	%ymm0, (%rdx)
	movl	%r11d, %edx
	andl	$-4, %edx
	andl	$3, %r11d
	je	.L402
	addl	%edx, 184(%rsp)
.L403:
	subl	%edx, %eax
	cmpl	$2, %eax
	je	.L404
	movq	256(%rsp), %r11
	addl	%r9d, %edx
	movq	144(%rsp), %r8
	decl	%eax
	movl	%edx, %edx
	leaq	1(%rdx,%r11), %r9
	movq	64(%rsp), %r11
	leaq	1(%r8,%rdx), %rdx
	vmovupd	(%r11,%r9,8), %xmm4
	vfnmadd132pd	(%r11,%rdx,8), %xmm4, %xmm2
	movl	%eax, %edx
	andl	$-2, %edx
	vmovupd	%xmm2, (%r11,%r9,8)
	testb	$1, %al
	je	.L402
	addl	%edx, 184(%rsp)
.L404:
	movq	192(%rsp), %rdx
	movslq	184(%rsp), %r8
	movq	64(%rsp), %r11
	movq	%rdx, %rax
	subq	%rsi, %rax
	addq	%r8, %rax
	addq	%rdx, %r8
	vmovsd	(%r11,%rax,8), %xmm5
	vfnmadd132sd	(%r11,%r8,8), %xmm5, %xmm3
	vmovsd	%xmm3, (%r11,%rax,8)
.L402:
	movq	$0x000000000, (%rdi)
	jmp	.L397
	.p2align 4
	.p2align 3
.L756:
	vmovsd	-8(%rbp), %xmm3
	movl	%r14d, %ecx
	vbroadcastsd	%xmm3, %zmm2
	cmpb	$0, 176(%rsp)
	je	.L383
	cmpl	%r14d, 392(%rsp)
	jle	.L384
	movl	136(%rsp), %eax
	vmovapd	%ymm2, %ymm1
	leal	-4(%rax), %ecx
	movq	64(%rsp), %rax
	movl	%ecx, %ebx
	shrl	$2, %ebx
	leal	0(,%rbx,4), %ebx
	addq	144(%rsp), %rbx
	leaq	32(%rax,%rbx,8), %rax
	.p2align 5
	.p2align 4
	.p2align 3
.L385:
	vmovupd	8(%r11), %ymm0
	addq	$32, %r11
	vdivpd	%ymm1, %ymm0, %ymm0
	vmovupd	%ymm0, -24(%r11)
	cmpq	%rax, %r11
	jne	.L385
	andl	$-4, %ecx
	leal	4(%r8,%rcx), %ecx
.L384:
	cmpl	%ecx, %r15d
	jle	.L386
	movl	%r15d, %eax
	subl	%ecx, %eax
	cmpl	$1, %eax
	je	.L387
	movq	64(%rsp), %rsi
	movl	%ecx, %r8d
	addq	192(%rsp), %r8
	vmovupd	(%rsi,%r8,8), %xmm0
	vdivpd	%xmm2, %xmm0, %xmm0
	vmovupd	%xmm0, (%rsi,%r8,8)
	movl	%eax, %r8d
	andl	$-2, %r8d
	testb	$1, %al
	je	.L386
	addl	%r8d, %ecx
.L387:
	movq	64(%rsp), %rsi
	movslq	%ecx, %rax
	addq	192(%rsp), %rax
	vmovsd	(%rsi,%rax,8), %xmm0
	vdivsd	%xmm3, %xmm0, %xmm0
	vmovsd	%xmm0, (%rsi,%rax,8)
.L386:
	movl	136(%rsp), %eax
	vmovsd	%xmm9, -8(%rbp)
	incl	%eax
	movl	%eax, 160(%rsp)
	jmp	.L382
	.p2align 4
	.p2align 3
.L755:
	cltd
	idivl	%ecx
	movl	%edx, %r9d
	jmp	.L381
	.p2align 4
	.p2align 3
.L399:
	vmovq	%xmm16, %rax
	leaq	8(%rdi,%rax,8), %rdx
	movq	%rdi, %rax
	.p2align 5
	.p2align 4
	.p2align 3
.L405:
	vmovsd	8(%rax,%rsi,8), %xmm0
	vfnmadd213sd	8(%rax), %xmm3, %xmm0
	addq	$8, %rax
	vmovsd	%xmm0, (%rax)
	cmpq	%rax, %rdx
	jne	.L405
	jmp	.L402
	.p2align 4
	.p2align 3
.L383:
	cmpl	%r14d, %r15d
	jle	.L388
	cmpl	$6, 168(%rsp)
	jbe	.L509
	movl	136(%rsp), %r8d
	vmovapd	%zmm2, %zmm1
	movq	%rbp, %r11
	shrl	$3, %r8d
	movl	%r8d, %ebx
	salq	$6, %rbx
	addq	%rbp, %rbx
	.p2align 5
	.p2align 4
	.p2align 3
.L390:
	vmovupd	(%r11), %zmm0
	addq	$64, %r11
	vdivpd	%zmm1, %zmm0, %zmm0
	vmovupd	%zmm0, -64(%r11)
	cmpq	%r11, %rbx
	jne	.L390
	movl	136(%rsp), %eax
	sall	$3, %r8d
	addl	%r8d, %ecx
	cmpl	%eax, %r8d
	je	.L769
.L389:
	incl	%eax
	movl	%eax, %r11d
	movl	%eax, 160(%rsp)
	subl	%r8d, %r11d
	leal	-2(%r11), %ebx
	cmpl	$2, %ebx
	jbe	.L510
	movq	144(%rsp), %rdi
	movq	64(%rsp), %rbx
	movl	%r8d, %eax
	leal	-1(%r11), %esi
	leaq	1(%rdi,%rax), %rax
	vmovupd	(%rbx,%rax,8), %ymm0
	vdivpd	%ymm2, %ymm0, %ymm0
	vmovupd	%ymm0, (%rbx,%rax,8)
	movl	%esi, %ebx
	andl	$-4, %ebx
	andl	$3, %esi
	je	.L388
	addl	%ebx, %ecx
.L391:
	subl	%ebx, %r11d
	cmpl	$2, %r11d
	je	.L392
	movq	144(%rsp), %rax
	movq	64(%rsp), %rsi
	addl	%r8d, %ebx
	decl	%r11d
	movl	%ebx, %ebx
	leaq	1(%rax,%rbx), %rax
	vmovupd	(%rsi,%rax,8), %xmm0
	vdivpd	%xmm2, %xmm0, %xmm0
	vmovupd	%xmm0, (%rsi,%rax,8)
	movl	%r11d, %eax
	andl	$-2, %eax
	andl	$1, %r11d
	je	.L388
	addl	%eax, %ecx
.L392:
	movq	64(%rsp), %rsi
	movslq	%ecx, %rax
	addq	192(%rsp), %rax
	vmovsd	(%rsi,%rax,8), %xmm0
	vdivsd	%xmm3, %xmm0, %xmm0
	vmovsd	%xmm0, (%rsi,%rax,8)
.L388:
	vmovsd	%xmm8, -8(%rbp)
	jmp	.L382
	.p2align 4
	.p2align 3
.L759:
	testl	%r12d, %r12d
	je	.L733
	xorl	%ebx, %ebx
	vzeroupper
	movq	224(%rsp), %rdi
	jmp	.L411
	.p2align 4
	.p2align 3
.L770:
	vmovq	%xmm14, %rax
	movl	488(%rsp), %ecx
	addq	%rax, %rdi
	movq	%rdi, 224(%rsp)
.L411:
	leal	-1(%r15,%rcx), %eax
	movl	$1140850688, 32(%rsp)
	leal	-1(%rcx), %r9d
	cltd
	idivl	%ecx
	movl	%eax, %r8d
	movl	%ebx, %eax
	cltd
	idivl	%r8d
	movl	288(%rsp), %edx
	movl	$1275070475, %r8d
	cmpl	%ecx, %eax
	movq	%rdi, %rcx
	cmovl	%eax, %r9d
.LEHB10:
	call	MPI_Bcast
	incl	%ebx
	cmpl	%ebx, %r15d
	jne	.L770
.L379:
	movl	$1140850688, %ecx
	call	MPI_Barrier
	call	MPI_Wtime
.LEHE10:
	vsubsd	%xmm12, %xmm0, %xmm0
	movq	304(%rsp), %rax
	vmulsd	%xmm10, %xmm0, %xmm11
	cmpq	320(%rsp), %rax
	je	.L412
	vmovsd	%xmm11, (%rax)
	addq	$8, %rax
	movq	%rax, 304(%rsp)
.L413:
	movl	292(%rsp), %r8d
	testl	%r8d, %r8d
	je	.L771
	movq	64(%rsp), %rcx
	testq	%rcx, %rcx
	je	.L420
	movq	296(%rsp), %rdx
	call	_ZdlPvy
.L420:
	incl	292(%rsp)
	movl	292(%rsp), %eax
	cmpl	%eax, 616(%rsp)
	jg	.L372
	movq	304(%rsp), %rsi
	cmpq	%rsi, 344(%rsp)
	je	.L772
	movq	344(%rsp), %r14
	movq	%rsi, %rbx
	movq	%rsi, %rdi
	movl	$63, %r8d
	movq	%rdi, %rdx
	subq	%r14, %rbx
	movq	%r14, %rcx
	movq	%rbx, %rsi
	sarq	$3, %rsi
	lzcntq	%rsi, %rax
	subl	%eax, %r8d
	movslq	%r8d, %r8
	addq	%r8, %r8
	call	_ZSt16__introsort_loopIN9__gnu_cxx17__normal_iteratorIPdSt6vectorIdSaIdEEEExSt4lessIvEEvT_S9_T0_T1_.isra.0
	cmpq	$128, %rbx
	jle	.L425
	leaq	128(%r14), %rbx
	movq	%r14, %rcx
	movq	%rbx, %rdx
	call	_ZSt16__insertion_sortIN9__gnu_cxx17__normal_iteratorIPdSt6vectorIdSaIdEEEESt4lessIvEEvT_S9_T0_.isra.0
	cmpq	%rdi, %rbx
	je	.L426
	movq	%rdi, %rcx
.L430:
	vmovsd	(%rbx), %xmm1
	vmovsd	-8(%rbx), %xmm0
	leaq	-8(%rbx), %rax
	vcomisd	%xmm1, %xmm0
	jbe	.L723
	.p2align 5
	.p2align 4
	.p2align 3
.L429:
	vmovsd	%xmm0, 8(%rax)
	movq	%rax, %rdx
	vmovsd	-8(%rax), %xmm0
	subq	$8, %rax
	vcomisd	%xmm1, %xmm0
	ja	.L429
	addq	$8, %rbx
	vmovsd	%xmm1, (%rdx)
	cmpq	%rcx, %rbx
	jne	.L430
.L431:
	movq	%rsi, %rax
	movq	344(%rsp), %rsi
	shrq	%rax
	leaq	(%rsi,%rax,8), %rax
	movq	%rax, 304(%rsp)
.L477:
	movl	468(%rsp), %edx
	testl	%edx, %edx
	je	.L373
.L432:
	movq	352(%rsp), %rcx
	testq	%rcx, %rcx
	je	.L447
	movq	368(%rsp), %rdx
	subq	%rcx, %rdx
	call	_ZdlPvy
.L447:
	cmpq	$0, 344(%rsp)
	jne	.L424
.L374:
	addq	$16, 328(%rsp)
	leaq	1200(%rsp), %rax
	cmpq	%rax, 328(%rsp)
	jne	.L450
.L449:
	movq	360(%rsp), %rcx
	testq	%rcx, %rcx
	je	.L451
	movq	408(%rsp), %rdx
	subq	%rcx, %rdx
	call	_ZdlPvy
.L451:
	movq	312(%rsp), %rax
	testq	%rax, %rax
	je	.L452
	movq	424(%rsp), %rdx
	movq	%rax, %rcx
	subq	%rax, %rdx
	call	_ZdlPvy
	addq	$4, 400(%rsp)
	movq	400(%rsp), %rax
	cmpq	%rax, 416(%rsp)
	jne	.L454
.L264:
	movl	468(%rsp), %eax
	testl	%eax, %eax
	jne	.L455
	movq	376(%rsp), %rcx
.LEHB11:
	call	_ZNSt14basic_ofstreamIcSt11char_traitsIcEE5closeEv
.L455:
	movq	.refptr._ZTVSt14basic_ofstreamIcSt11char_traitsIcEE(%rip), %rsi
	movq	.refptr._ZTVSt13basic_filebufIcSt11char_traitsIcEE(%rip), %rax
	addq	$24, %rsi
	addq	$16, %rax
	vmovq	%rsi, %xmm6
	vpinsrq	$1, %rax, %xmm6, %xmm6
	call	MPI_Finalize
.LEHE11:
	movq	.refptr._ZTVSt14basic_ofstreamIcSt11char_traitsIcEE(%rip), %rax
	leaq	680(%rsp), %rcx
	vmovdqu	%xmm6, 672(%rsp)
	addq	$64, %rax
	movq	%rax, 888(%rsp)
.LEHB12:
	call	_ZNSt13basic_filebufIcSt11char_traitsIcEE5closeEv
.LEHE12:
.L459:
	leaq	752(%rsp), %rcx
	call	_ZNSt12__basic_fileIcED1Ev
	movq	.refptr._ZTVSt15basic_streambufIcSt11char_traitsIcEE(%rip), %rax
	leaq	736(%rsp), %rcx
	addq	$16, %rax
	movq	%rax, 680(%rsp)
	call	_ZNSt6localeD1Ev
	movq	440(%rsp), %rax
	movq	448(%rsp), %rsi
	leaq	888(%rsp), %rcx
	movq	%rax, 672(%rsp)
	movq	-24(%rax), %rax
	movq	%rsi, 672(%rsp,%rax)
	movq	384(%rsp), %rax
	addq	$16, %rax
	movq	%rax, 888(%rsp)
	call	_ZNSt8ios_baseD2Ev
	movq	624(%rsp), %rcx
	leaq	640(%rsp), %rax
	cmpq	%rax, %rcx
	je	.L456
	movq	640(%rsp), %rax
	leaq	1(%rax), %rdx
	call	_ZdlPvy
.L456:
	movq	592(%rsp), %rcx
	testq	%rcx, %rcx
	je	.L594
	movq	608(%rsp), %rdx
	subq	%rcx, %rdx
	call	_ZdlPvy
	nop
.L594:
	vmovups	1648(%rsp), %xmm6
	vmovups	1664(%rsp), %xmm7
	xorl	%eax, %eax
	vmovups	1680(%rsp), %xmm8
	vmovups	1696(%rsp), %xmm9
	vmovups	1712(%rsp), %xmm10
	vmovups	1728(%rsp), %xmm11
	vmovups	1744(%rsp), %xmm12
	vmovups	1760(%rsp), %xmm13
	vmovups	1776(%rsp), %xmm14
	vmovups	1792(%rsp), %xmm15
	addq	$1816, %rsp
	popq	%rbx
	popq	%rsi
	popq	%rdi
	popq	%rbp
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	ret
	.p2align 4
	.p2align 3
.L511:
	movl	232(%rsp), %eax
	xorl	%r9d, %r9d
	movl	%eax, 184(%rsp)
	jmp	.L400
	.p2align 4
	.p2align 3
.L512:
	xorl	%edx, %edx
	jmp	.L403
.L507:
	movq	$0, 64(%rsp)
	jmp	.L375
.L771:
	movq	352(%rsp), %rcx
	testq	%rcx, %rcx
	je	.L418
	movq	368(%rsp), %rdx
	subq	%rcx, %rdx
	call	_ZdlPvy
.L418:
	movl	288(%rsp), %eax
	movl	%eax, 396(%rsp)
	movq	64(%rsp), %rax
	movq	%rax, 352(%rsp)
	movq	264(%rsp), %rax
	movq	%rax, 368(%rsp)
	jmp	.L420
.L733:
	vzeroupper
	movq	224(%rsp), %rsi
	jmp	.L409
	.p2align 4
	.p2align 3
.L773:
	vmovq	%xmm14, %rax
	movl	488(%rsp), %ecx
	addq	%rax, %rsi
	movq	%rsi, 224(%rsp)
.L409:
	movl	%r12d, %eax
	movl	$1140850688, 32(%rsp)
	movl	$1275070475, %r8d
	cltd
	idivl	%ecx
	movq	%rsi, %rcx
	movl	%edx, %r9d
	movl	288(%rsp), %edx
.LEHB13:
	call	MPI_Bcast
	incl	%r12d
	cmpl	%r12d, %r15d
	jne	.L773
	jmp	.L379
.L412:
	movq	320(%rsp), %rsi
	movabsq	$1152921504606846975, %rax
	subq	344(%rsp), %rsi
	movq	%rsi, %rdx
	sarq	$3, %rdx
	cmpq	%rax, %rdx
	je	.L774
	testq	%rdx, %rdx
	movl	$1, %eax
	cmovne	%rdx, %rax
	addq	%rdx, %rax
	movabsq	$1152921504606846975, %rdx
	cmpq	%rdx, %rax
	cmova	%rdx, %rax
	leaq	0(,%rax,8), %rdi
	movq	%rdi, %rcx
	call	_Znwy
.LEHE13:
	movq	%rax, %rbx
	vmovsd	%xmm11, (%rax,%rsi)
	testq	%rsi, %rsi
	je	.L415
	movq	344(%rsp), %rdx
	movq	%rsi, %r8
	movq	%rax, %rcx
	call	memcpy
.L415:
	movq	344(%rsp), %rcx
	leaq	8(%rbx,%rsi), %rax
	movq	%rax, 304(%rsp)
	testq	%rcx, %rcx
	je	.L416
	movq	320(%rsp), %rdx
	subq	%rcx, %rdx
	call	_ZdlPvy
.L416:
	leaq	(%rbx,%rdi), %rax
	movq	%rbx, 344(%rsp)
	movq	%rax, 320(%rsp)
	jmp	.L413
.L769:
	incl	%eax
	movl	%eax, 160(%rsp)
	jmp	.L388
.L509:
	movl	136(%rsp), %eax
	xorl	%r8d, %r8d
	jmp	.L389
.L510:
	xorl	%ebx, %ebx
	jmp	.L391
.L508:
	movq	%rcx, %rax
	jmp	.L378
.L772:
	movl	468(%rsp), %ecx
	testl	%ecx, %ecx
	je	.L373
	movq	352(%rsp), %rcx
	testq	%rcx, %rcx
	je	.L423
	movq	368(%rsp), %rdx
	subq	%rcx, %rdx
	call	_ZdlPvy
.L423:
	movq	304(%rsp), %rax
	movq	%rax, 344(%rsp)
.L424:
	movq	320(%rsp), %rdx
	movq	344(%rsp), %rcx
	subq	%rcx, %rdx
	call	_ZdlPvy
	addq	$16, 328(%rsp)
	leaq	1200(%rsp), %rax
	cmpq	%rax, 328(%rsp)
	je	.L449
	movl	616(%rsp), %r9d
	testl	%r9d, %r9d
	jg	.L505
.L754:
	movl	468(%rsp), %eax
	movl	%eax, 396(%rsp)
	testl	%eax, %eax
	jne	.L374
	movq	$0, 304(%rsp)
	movq	$0, 368(%rsp)
	movq	$0, 352(%rsp)
	movq	$0, 344(%rsp)
	movq	$0, 320(%rsp)
.L373:
	movq	304(%rsp), %rax
	movl	432(%rsp), %esi
	vmovsd	(%rax), %xmm11
	testl	%esi, %esi
	jle	.L516
	movslq	436(%rsp), %rax
	movslq	396(%rsp), %r11
	movq	360(%rsp), %rdx
	xorl	%r8d, %r8d
	movq	352(%rsp), %rdi
	movq	456(%rsp), %rbx
	vxorpd	%xmm13, %xmm13, %xmm13
	xorl	%ecx, %ecx
	leaq	0(,%rax,8), %r9
.L434:
	leaq	(%rdi,%r8,8), %r10
	xorl	%eax, %eax
	.p2align 6
	.p2align 4
	.p2align 3
.L437:
	vmovsd	(%rdx,%rax), %xmm0
	vsubsd	(%r10,%rax), %xmm0, %xmm0
	addq	$8, %rax
	vandpd	.LC26(%rip), %xmm0, %xmm0
	vmaxsd	%xmm13, %xmm0, %xmm1
	vmovapd	%xmm1, %xmm13
	cmpq	%rbx, %rax
	jne	.L437
	incl	%ecx
	addq	%r9, %rdx
	addq	%r11, %r8
	cmpl	%ecx, %esi
	jne	.L434
.L433:
	movq	328(%rsp), %rax
	leaq	576(%rsp), %rbx
	vmovsd	480(%rsp), %xmm12
	movq	%rbx, 560(%rsp)
	movq	(%rax), %rsi
	leaq	560(%rsp), %rax
	movq	%rax, 136(%rsp)
	testq	%rsi, %rsi
	je	.L775
	movq	%rsi, %rcx
	call	strlen
	movq	%rax, 488(%rsp)
	movq	%rax, %rdi
	movq	%rax, %rdx
	cmpq	$15, %rax
	ja	.L776
	cmpq	$1, %rax
	jne	.L441
	movzbl	(%rsi), %eax
	movb	%al, 576(%rsp)
.L442:
	movq	%rbx, %rax
.L443:
	vdivsd	%xmm11, %xmm12, %xmm12
	movb	$0, (%rax,%rdx)
	movq	136(%rsp), %r9
	movq	376(%rsp), %rcx
	movl	472(%rsp), %r8d
	movq	%rdx, 568(%rsp)
	vmovsd	%xmm13, 48(%rsp)
	movl	%r15d, %edx
	vmovsd	%xmm11, 32(%rsp)
	vmovsd	%xmm12, 40(%rsp)
.LEHB14:
	call	_ZL10write_lineRSt14basic_ofstreamIcSt11char_traitsIcEEiiRKNSt7__cxx1112basic_stringIcS1_SaIcEEEddd
.LEHE14:
	movq	560(%rsp), %rcx
	cmpq	%rbx, %rcx
	je	.L444
	movq	576(%rsp), %rax
	leaq	1(%rax), %rdx
	call	_ZdlPvy
.L444:
	movq	.refptr._ZSt4cout(%rip), %rdi
	movq	%rsi, %rcx
	movq	(%rdi), %rax
	movq	-24(%rax), %rdx
	addq	%rdi, %rdx
	movl	24(%rdx), %eax
	movq	$18, 16(%rdx)
	andb	$79, %al
	orl	$32, %eax
	movl	%eax, 24(%rdx)
	call	strlen
	movq	%rsi, %rdx
	movq	%rdi, %rcx
	movq	%rax, %r8
.LEHB15:
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_x
	movq	(%rdi), %rdx
	vmovapd	%xmm11, %xmm1
	movq	-24(%rdx), %rcx
	addq	%rdi, %rcx
	movl	24(%rcx), %eax
	movq	$14, 16(%rcx)
	andb	$79, %al
	orb	$-128, %al
	movl	%eax, 24(%rcx)
	movq	-24(%rdx), %rax
	movq	%rdi, %rcx
	addq	%rdi, %rax
	movq	%rax, %rdx
	movl	24(%rax), %eax
	movq	$4, 8(%rdx)
	andl	$-261, %eax
	orl	$4, %eax
	movl	%eax, 24(%rdx)
	call	_ZNSo9_M_insertIdEERSoT_
	movq	(%rax), %rcx
	vmovsd	480(%rsp), %xmm1
	movq	-24(%rcx), %rdx
	vdivsd	%xmm11, %xmm1, %xmm1
	movq	$14, 16(%rax,%rdx)
	movq	-24(%rcx), %rsi
	movq	%rax, %rcx
	addq	%rax, %rsi
	movl	24(%rsi), %edx
	movq	$4, 8(%rsi)
	andl	$-261, %edx
	orl	$4, %edx
	movl	%edx, 24(%rsi)
	call	_ZNSo9_M_insertIdEERSoT_
	movq	(%rax), %rcx
	vmovapd	%xmm13, %xmm1
	movq	-24(%rcx), %rdx
	movq	$18, 16(%rax,%rdx)
	movq	-24(%rcx), %rsi
	movq	%rax, %rcx
	addq	%rax, %rsi
	movl	24(%rsi), %edx
	movq	$2, 8(%rsi)
	andl	$-261, %edx
	orb	$1, %dh
	movl	%edx, 24(%rsi)
	call	_ZNSo9_M_insertIdEERSoT_
	movl	$1, %r8d
	leaq	.LC10(%rip), %rdx
	movq	%rax, %rcx
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_x
.LEHE15:
	jmp	.L432
.L425:
	movq	304(%rsp), %rdx
	movq	344(%rsp), %rcx
	call	_ZSt16__insertion_sortIN9__gnu_cxx17__normal_iteratorIPdSt6vectorIdSaIdEEEESt4lessIvEEvT_S9_T0_.isra.0
	jmp	.L431
.L750:
	movl	%ecx, %edx
	movl	%r8d, %ecx
	movl	%edx, %r8d
	jmp	.L276
.L279:
	movl	%r15d, %r9d
	leaq	(%rsi,%rdi,8), %rdx
	subq	%r8, %rbx
	subl	%ecx, %r9d
	leaq	(%r9,%rdi), %rcx
	leaq	(%rsi,%rcx,8), %rcx
.L284:
	vmovsd	(%rdx,%rbx,8), %xmm0
	vfmadd213sd	(%rdx), %xmm2, %xmm0
	addq	$8, %rdx
	vmovsd	%xmm0, -8(%rdx)
	cmpq	%rdx, %rcx
	jne	.L284
	jmp	.L277
.L723:
	movq	%rbx, %rdx
	addq	$8, %rbx
	vmovsd	%xmm1, (%rdx)
	cmpq	%rcx, %rbx
	jne	.L430
	jmp	.L431
.L489:
	movq	$0, 360(%rsp)
	vzeroupper
	jmp	.L286
.L753:
	movl	616(%rsp), %edi
	testl	%edi, %edi
	jle	.L492
	movq	152(%rsp), %rax
	vmovsd	.LC21(%rip), %xmm11
	vmovsd	.LC22(%rip), %xmm9
	leal	-1(%r15), %ebp
	movq	$0, 248(%rsp)
	movq	$0, 240(%rsp)
	movl	%ebp, 280(%rsp)
	xorl	%ebx, %ebx
	leaq	1(%rax), %rsi
	salq	$3, %rax
	vmovq	%rsi, %xmm12
	imulq	%rsi, %rbp
	vmovq	%rax, %xmm13
	xorl	%esi, %esi
.L317:
	vmovq	%xmm7, 1152(%rsp)
	cmpq	$0, 336(%rsp)
	je	.L493
	movq	296(%rsp), %rcx
.LEHB16:
	call	_Znwy
.LEHE16:
	movq	%rax, %r14
.L290:
	movq	296(%rsp), %r8
	movq	%r14, 1160(%rsp)
	leaq	(%r14,%r8), %rdi
	movq	%rdi, 1176(%rsp)
	testq	%r8, %r8
	je	.L494
	movq	312(%rsp), %rdx
	movq	%r14, %rcx
	call	memcpy
.L291:
	movq	%rdi, 1168(%rsp)
	call	_ZNSt6chrono3_V212system_clock3nowEv
	movq	%rax, %r13
	testl	%r15d, %r15d
	jle	.L292
	vmovsd	.LC21(%rip), %xmm10
	cmpl	$1, %r15d
	je	.L293
	movq	$1, 168(%rsp)
	movl	%esi, 292(%rsp)
	movq	$0, 224(%rsp)
	vmovq	%rbp, %xmm16
	movl	280(%rsp), %r11d
	movq	%rbx, 304(%rsp)
	movq	168(%rsp), %rsi
	vmovapd	%xmm11, %xmm10
	vmovd	%r15d, %xmm5
	movq	%r14, %r10
	vmovq	%rax, %xmm17
	movl	$1, %ebp
	.p2align 4
	.p2align 3
.L294:
	movl	%r15d, %eax
	movl	$1, %edi
	vmovsd	-8(%r14,%rbp,8), %xmm3
	movl	%esi, 176(%rsp)
	subl	%esi, %eax
	cmpl	%esi, %r15d
	leaq	-1(%rsi), %r13
	cmovg	%eax, %edi
	movl	%r11d, %eax
	subl	%esi, %eax
	movl	%edi, 136(%rsp)
	cmpl	$6, %eax
	setbe	%dl
	cmpl	%esi, %r15d
	setle	%al
	vbroadcastsd	%xmm3, %zmm2
	orb	%al, %dl
	movb	%dl, 184(%rsp)
	jne	.L495
	movl	%edi, %eax
	leaq	0(,%rbp,8), %rdx
	vmovapd	%zmm2, %zmm1
	shrl	$3, %eax
	movl	%eax, %r8d
	leaq	(%r14,%rdx), %rcx
	salq	$6, %r8
	addq	%rcx, %r8
	.p2align 5
	.p2align 4
	.p2align 3
.L296:
	vmovupd	(%rcx), %zmm0
	addq	$64, %rcx
	vdivpd	%zmm1, %zmm0, %zmm0
	vmovupd	%zmm0, -64(%rcx)
	cmpq	%rcx, %r8
	jne	.L296
	sall	$3, %eax
	cmpl	%eax, 136(%rsp)
	je	.L297
	movl	176(%rsp), %esi
	leal	(%rax,%rsi), %r8d
.L295:
	movl	136(%rsp), %ecx
	subl	%eax, %ecx
	leal	-1(%rcx), %r9d
	cmpl	$2, %r9d
	jbe	.L496
	movl	%eax, %r9d
	addq	%rbp, %r9
	vmovupd	(%r14,%r9,8), %ymm0
	vdivpd	%ymm2, %ymm0, %ymm0
	vmovupd	%ymm0, (%r14,%r9,8)
	movl	%ecx, %r9d
	andl	$-4, %r9d
	addl	%r9d, %r8d
	testb	$3, %cl
	je	.L297
.L298:
	subl	%r9d, %ecx
	cmpl	$1, %ecx
	je	.L299
	addl	%r9d, %eax
	movl	%eax, %eax
	addq	%rbp, %rax
	vmovupd	(%r14,%rax,8), %xmm0
	vdivpd	%xmm2, %xmm0, %xmm0
	vmovupd	%xmm0, (%r14,%rax,8)
	movl	%ecx, %eax
	andl	$-2, %eax
	andl	$1, %ecx
	je	.L297
	addl	%eax, %r8d
.L299:
	movslq	%r8d, %rax
	addq	224(%rsp), %rax
	vmovsd	(%r14,%rax,8), %xmm0
	vdivsd	%xmm3, %xmm0, %xmm0
	vmovsd	%xmm0, (%r14,%rax,8)
.L297:
	movq	$-8, %rdi
	vmovq	%xmm13, %rax
	addq	%r14, %rdx
	movl	176(%rsp), %esi
	subq	%r10, %rdi
	leaq	(%rax,%r10), %r9
	movq	152(%rsp), %rax
	movl	%r11d, 192(%rsp)
	movq	%rdi, 160(%rsp)
	movl	136(%rsp), %edi
	movq	%rdx, 64(%rsp)
	vmovsd	%xmm11, -8(%r14,%rbp,8)
	movq	%r9, 232(%rsp)
	movq	%rbp, 144(%rsp)
	leaq	(%rax,%rbp), %rbx
	movq	%r9, %rax
	movq	%r13, %rbp
	shrl	$3, %edi
	movl	%edi, %ecx
	leal	0(,%rdi,8), %r12d
	salq	$6, %rcx
	.p2align 4
	.p2align 3
.L306:
	vmovsd	(%rax,%rbp,8), %xmm3
	movq	160(%rsp), %rdi
	leaq	(%rdi,%rax), %r8
	vbroadcastsd	%xmm3, %zmm2
	cmpq	$48, %r8
	jbe	.L497
	cmpb	$0, 184(%rsp)
	jne	.L498
	movq	64(%rsp), %rdx
	leaq	(%r14,%rbx,8), %r9
	vmovapd	%zmm2, %zmm1
	xorl	%r8d, %r8d
	.p2align 5
	.p2align 4
	.p2align 3
.L302:
	vmovupd	(%rdx,%r8), %zmm0
	vfnmadd213pd	(%r9,%r8), %zmm1, %zmm0
	vmovupd	%zmm0, (%r9,%r8)
	addq	$64, %r8
	cmpq	%r8, %rcx
	jne	.L302
	movq	%rdx, 64(%rsp)
	movl	%r12d, %r8d
	cmpl	136(%rsp), %r12d
	je	.L303
	movl	176(%rsp), %edi
	leal	(%r12,%rdi), %r11d
.L301:
	movl	136(%rsp), %r9d
	subl	%r8d, %r9d
	leal	-1(%r9), %edi
	cmpl	$2, %edi
	jbe	.L499
	movl	%r8d, %edi
	vmovapd	%ymm2, %ymm0
	leaq	(%rdi,%rbx), %r13
	addq	144(%rsp), %rdi
	vmovupd	(%r14,%r13,8), %ymm4
	vfnmadd132pd	(%r14,%rdi,8), %ymm4, %ymm0
	movl	%r9d, %edi
	andl	$-4, %edi
	addl	%edi, %r11d
	vmovupd	%ymm0, (%r14,%r13,8)
	testb	$3, %r9b
	je	.L303
.L304:
	subl	%edi, %r9d
	cmpl	$1, %r9d
	je	.L305
	addl	%edi, %r8d
	movl	%r8d, %r8d
	leaq	(%r8,%rbx), %rdi
	addq	144(%rsp), %r8
	vmovupd	(%r14,%rdi,8), %xmm4
	vfnmadd132pd	(%r14,%r8,8), %xmm4, %xmm2
	movl	%r9d, %r8d
	andl	$-2, %r8d
	andl	$1, %r9d
	vmovupd	%xmm2, (%r14,%rdi,8)
	je	.L303
	addl	%r8d, %r11d
.L305:
	movq	%rbx, %r8
	subq	168(%rsp), %r8
	movslq	%r11d, %r11
	addq	%r11, %r8
	addq	224(%rsp), %r11
	vmovsd	(%r14,%r8,8), %xmm4
	vfnmadd132sd	(%r14,%r11,8), %xmm4, %xmm3
	vmovsd	%xmm3, (%r14,%r8,8)
.L303:
	vmovq	%xmm13, %rdi
	incl	%esi
	movq	$0x000000000, (%rax,%rbp,8)
	addq	152(%rsp), %rbx
	addq	%rdi, %rax
	cmpl	%esi, %r15d
	jg	.L306
	movq	144(%rsp), %rbp
	incq	168(%rsp)
	vmovq	%xmm12, %rsi
	movq	152(%rsp), %rbx
	movq	168(%rsp), %rax
	movl	192(%rsp), %r11d
	movq	232(%rsp), %r9
	addq	%rbx, 224(%rsp)
	addq	%rsi, %rbp
	vmovq	%xmm5, %rsi
	cmpq	%rsi, %rax
	je	.L728
	movq	%r9, %r10
	movq	%rax, %rsi
	jmp	.L294
	.p2align 4
	.p2align 3
.L497:
	movq	168(%rsp), %r8
	movq	64(%rsp), %rdx
	.p2align 5
	.p2align 4
	.p2align 3
.L300:
	vmovsd	(%r10,%r8,8), %xmm0
	vfnmadd213sd	(%rax,%r8,8), %xmm3, %xmm0
	vmovsd	%xmm0, (%rax,%r8,8)
	incq	%r8
	cmpl	%r8d, %r15d
	jg	.L300
	movq	%rdx, 64(%rsp)
	jmp	.L303
	.p2align 4
	.p2align 3
.L498:
	movl	176(%rsp), %r11d
	xorl	%r8d, %r8d
	jmp	.L301
	.p2align 4
	.p2align 3
.L499:
	xorl	%edi, %edi
	jmp	.L304
.L728:
	movl	292(%rsp), %esi
	movq	304(%rsp), %rbx
	vmovq	%xmm16, %rbp
	vmovq	%xmm17, %r13
	vzeroupper
.L293:
	vmovsd	%xmm10, (%r14,%rbp,8)
.L292:
	call	_ZNSt6chrono3_V212system_clock3nowEv
	subq	%r13, %rax
	vcvtsi2sdq	%rax, %xmm6, %xmm0
	vdivsd	%xmm9, %xmm0, %xmm0
	vmovsd	%xmm0, 560(%rsp)
	cmpq	248(%rsp), %rbx
	je	.L308
	vmovsd	%xmm0, (%rbx)
	addq	$8, %rbx
.L309:
	testl	%esi, %esi
	je	.L777
.L310:
	testq	%r14, %r14
	je	.L314
	movq	296(%rsp), %rdx
	movq	%r14, %rcx
	incl	%esi
	call	_ZdlPvy
	cmpl	%esi, 616(%rsp)
	jg	.L317
.L316:
	movq	240(%rsp), %r14
	movq	%r14, %rax
	movq	%r14, %rcx
	cmpq	%r14, %rbx
	je	.L289
	movq	%rbx, %rdi
	movl	$63, %r8d
	movq	%rbx, %rdx
	subq	%r14, %rdi
	movq	%rdi, %rsi
	sarq	$3, %rsi
	lzcntq	%rsi, %rax
	subl	%eax, %r8d
	movslq	%r8d, %r8
	addq	%r8, %r8
	call	_ZSt16__introsort_loopIN9__gnu_cxx17__normal_iteratorIPdSt6vectorIdSaIdEEEExSt4lessIvEEvT_S9_T0_T1_.isra.0
	cmpq	$128, %rdi
	jle	.L318
	leaq	128(%r14), %rdi
	movq	%r14, %rcx
	movq	%rdi, %rdx
	call	_ZSt16__insertion_sortIN9__gnu_cxx17__normal_iteratorIPdSt6vectorIdSaIdEEEESt4lessIvEEvT_S9_T0_.isra.0
	cmpq	%rbx, %rdi
	je	.L319
	movq	%rdi, %rdx
.L323:
	vmovsd	(%rdx), %xmm1
	vmovsd	-8(%rdx), %xmm0
	movq	%rdx, %rcx
	leaq	-8(%rdx), %rax
	vcomisd	%xmm1, %xmm0
	jbe	.L320
.L322:
	vmovsd	%xmm0, 8(%rax)
	movq	%rax, %rcx
	vmovsd	-8(%rax), %xmm0
	subq	$8, %rax
	vcomisd	%xmm1, %xmm0
	ja	.L322
.L320:
	addq	$8, %rdx
	vmovsd	%xmm1, (%rcx)
	cmpq	%rbx, %rdx
	jne	.L323
.L324:
	movq	%rsi, %rax
	movq	240(%rsp), %rsi
	shrq	%rax
	leaq	(%rsi,%rax,8), %rax
.L289:
	vmovsd	(%rax), %xmm0
	vmovsd	.LC21(%rip), %xmm10
	movq	$0x000000000, 48(%rsp)
	leaq	1152(%rsp), %rsi
	movl	472(%rsp), %r8d
	movq	376(%rsp), %rcx
	leaq	1168(%rsp), %rbx
	movq	%rsi, %r9
	movl	%r15d, %edx
	movq	%rbx, 160(%rsp)
	movq	%rbx, 1152(%rsp)
	movl	$1769104755, 1168(%rsp)
	movw	$27745, 1172(%rsp)
	movb	$0, 1174(%rsp)
	movq	$6, 1160(%rsp)
	vmovsd	%xmm10, 40(%rsp)
	vmovsd	%xmm0, 32(%rsp)
	vmovsd	%xmm0, 480(%rsp)
.LEHB17:
	call	_ZL10write_lineRSt14basic_ofstreamIcSt11char_traitsIcEEiiRKNSt7__cxx1112basic_stringIcS1_SaIcEEEddd
.LEHE17:
	movq	1152(%rsp), %rcx
	cmpq	%rbx, %rcx
	je	.L325
	movq	1168(%rsp), %rax
	leaq	1(%rax), %rdx
	call	_ZdlPvy
.L325:
	movq	.refptr._ZSt4cout(%rip), %rcx
	movl	$6, %r8d
	movq	(%rcx), %rax
	movq	%rcx, %rdi
	vmovq	%rcx, %xmm15
	movq	-24(%rax), %rdx
	addq	%rcx, %rdx
	movl	24(%rdx), %eax
	movq	$18, 16(%rdx)
	andb	$79, %al
	orl	$32, %eax
	movl	%eax, 24(%rdx)
	leaq	.LC23(%rip), %rdx
.LEHB18:
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_x
	movq	(%rdi), %rcx
	vmovsd	480(%rsp), %xmm1
	movq	-24(%rcx), %rdx
	addq	%rdi, %rdx
	movl	24(%rdx), %eax
	movq	$14, 16(%rdx)
	andb	$79, %al
	orb	$-128, %al
	movl	%eax, 24(%rdx)
	movq	-24(%rcx), %rdx
	movq	%rdi, %rcx
	addq	%rdi, %rdx
	movl	24(%rdx), %eax
	movq	$4, 8(%rdx)
	andl	$-261, %eax
	orl	$4, %eax
	movl	%eax, 24(%rdx)
	call	_ZNSo9_M_insertIdEERSoT_
	movq	%rax, %rbx
	movq	(%rax), %rax
	movl	$6, %r8d
	leaq	.LC24(%rip), %rdx
	movq	%rbx, %rcx
	movq	-24(%rax), %rax
	movq	$14, 16(%rbx,%rax)
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_x
	movq	(%rbx), %rax
	movl	$8, %r8d
	leaq	.LC25(%rip), %rdx
	movq	%rbx, %rcx
	movq	-24(%rax), %rax
	movq	$18, 16(%rbx,%rax)
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_x
	leaq	.LC10(%rip), %rax
	movl	$1, %r8d
	movq	%rbx, %rcx
	movq	%rax, %rdx
	vmovq	%rax, %xmm9
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_x
.LEHE18:
	movl	616(%rsp), %ebx
	movq	$0, 576(%rsp)
	movl	$0, 176(%rsp)
	testl	%ebx, %ebx
	movq	240(%rsp), %rbx
	jle	.L501
	vmovsd	.LC22(%rip), %xmm12
	movl	$0, 144(%rsp)
	movq	$0, 168(%rsp)
	movq	$0, 136(%rsp)
.L350:
	vmovq	%xmm7, 1152(%rsp)
	cmpq	$0, 336(%rsp)
	je	.L502
	movq	296(%rsp), %rcx
.LEHB19:
	call	_Znwy
.LEHE19:
	movq	%rax, %rdi
.L330:
	movq	296(%rsp), %r8
	movq	%rdi, 1160(%rsp)
	leaq	(%rdi,%r8), %rbp
	movq	%rbp, 1176(%rsp)
	testq	%r8, %r8
	je	.L503
	movq	312(%rsp), %rdx
	movq	%rdi, %rcx
	call	memcpy
.L331:
	movq	%rbp, 1168(%rsp)
	call	_ZNSt6chrono3_V212system_clock3nowEv
	vmovq	%rax, %xmm11
	testl	%r15d, %r15d
	jle	.L332
	leal	-3(%r15), %eax
	movq	%rbx, 184(%rsp)
	movq	%rdi, %rcx
	xorl	%ebp, %ebp
	vmovd	%eax, %xmm13
	leaq	32(%rdi), %rax
	leal	-5(%r15), %ebx
	xorl	%r14d, %r14d
	vmovq	%rax, %xmm16
	xorl	%edi, %edi
	.p2align 4
	.p2align 3
.L340:
	vmovsd	(%rcx,%r14,8), %xmm3
	leal	1(%rbp), %r12d
	vmovd	%xmm13, %eax
	vbroadcastsd	%xmm3, %ymm2
	cmpl	%eax, %r12d
	jge	.L333
	movl	%ebx, %edx
	vmovq	%xmm16, %r10
	vmovapd	%ymm2, %ymm1
	leaq	(%rcx,%r14,8), %rax
	shrl	$2, %edx
	leal	0(,%rdx,4), %edx
	addq	%r14, %rdx
	leaq	(%r10,%rdx,8), %rdx
	.p2align 5
	.p2align 4
	.p2align 3
.L334:
	vmovupd	8(%rax), %ymm0
	addq	$32, %rax
	vdivpd	%ymm1, %ymm0, %ymm0
	vmovupd	%ymm0, -24(%rax)
	cmpq	%rax, %rdx
	jne	.L334
	movl	%ebx, %eax
	andl	$-4, %eax
	leal	4(%r12,%rax), %eax
	cmpl	%eax, %r15d
	jle	.L778
.L335:
	movl	%r15d, %r10d
	subl	%eax, %r10d
	cmpl	$1, %r10d
	je	.L338
	movl	%eax, %edx
	addq	%rdi, %rdx
	vmovupd	(%rcx,%rdx,8), %xmm0
	vdivpd	%xmm2, %xmm0, %xmm0
	vmovupd	%xmm0, (%rcx,%rdx,8)
	movl	%r10d, %edx
	andl	$-2, %edx
	andl	$1, %r10d
	je	.L337
	addl	%edx, %eax
.L338:
	cltq
	addq	%rdi, %rax
	vmovsd	(%rcx,%rax,8), %xmm0
	vdivsd	%xmm3, %xmm0, %xmm0
	vmovsd	%xmm0, (%rcx,%rax,8)
.L337:
	vmovsd	%xmm10, (%rcx,%r14,8)
	cmpl	%r12d, %r15d
	je	.L729
.L481:
	movl	%r12d, 64(%rsp)
	movl	%r12d, %r13d
	movq	%rcx, %r12
	vzeroupper
	.p2align 4
	.p2align 3
.L339:
	movl	%r13d, %r8d
	movl	%ebp, %edx
	movq	%rsi, %rcx
	incl	%r13d
	call	_ZL10update_avxR6Matrixii
	cmpl	%r13d, %r15d
	jne	.L339
	movq	152(%rsp), %rax
	movl	64(%rsp), %ebp
	movq	%r12, %rcx
	decl	%ebx
	addq	%rax, %rdi
	leaq	1(%r14,%rax), %r14
	jmp	.L340
.L778:
	vmovsd	%xmm10, (%rcx,%r14,8)
	jmp	.L481
.L729:
	movq	184(%rsp), %rbx
	movq	%rcx, %rdi
	vzeroupper
.L332:
	call	_ZNSt6chrono3_V212system_clock3nowEv
	vmovq	%xmm11, %rcx
	subq	%rcx, %rax
	vcvtsi2sdq	%rax, %xmm6, %xmm0
	vdivsd	%xmm12, %xmm0, %xmm0
	vmovsd	%xmm0, 488(%rsp)
	cmpq	248(%rsp), %rbx
	je	.L341
	vmovsd	%xmm0, (%rbx)
	addq	$8, %rbx
.L342:
	movl	144(%rsp), %r11d
	testl	%r11d, %r11d
	je	.L779
.L343:
	testq	%rdi, %rdi
	je	.L347
	movq	296(%rsp), %rdx
	movq	%rdi, %rcx
	call	_ZdlPvy
	incl	144(%rsp)
	movl	144(%rsp), %eax
	cmpl	%eax, 616(%rsp)
	jg	.L350
.L349:
	movq	240(%rsp), %r14
	movq	%r14, %rcx
	cmpq	%r14, %rbx
	je	.L329
	movq	%rbx, %rbp
	movl	$63, %r8d
	movq	%rbx, %rdx
	subq	%r14, %rbp
	movq	%rbp, %rdi
	sarq	$3, %rdi
	lzcntq	%rdi, %rax
	subl	%eax, %r8d
	movslq	%r8d, %r8
	addq	%r8, %r8
	call	_ZSt16__introsort_loopIN9__gnu_cxx17__normal_iteratorIPdSt6vectorIdSaIdEEEExSt4lessIvEEvT_S9_T0_T1_.isra.0
	cmpq	$128, %rbp
	jle	.L351
	leaq	128(%r14), %rbp
	movq	%r14, %rcx
	movq	%rbp, %rdx
	call	_ZSt16__insertion_sortIN9__gnu_cxx17__normal_iteratorIPdSt6vectorIdSaIdEEEESt4lessIvEEvT_S9_T0_.isra.0
	cmpq	%rbp, %rbx
	je	.L352
	movq	%rbp, %rdx
.L356:
	vmovsd	(%rdx), %xmm1
	vmovsd	-8(%rdx), %xmm0
	movq	%rdx, %rcx
	leaq	-8(%rdx), %rax
	vcomisd	%xmm1, %xmm0
	jbe	.L353
.L355:
	vmovsd	%xmm0, 8(%rax)
	movq	%rax, %rcx
	vmovsd	-8(%rax), %xmm0
	subq	$8, %rax
	vcomisd	%xmm1, %xmm0
	ja	.L355
.L353:
	addq	$8, %rdx
	vmovsd	%xmm1, (%rcx)
	cmpq	%rbx, %rdx
	jne	.L356
.L357:
	movq	%rdi, %rax
	movq	240(%rsp), %rdi
	shrq	%rax
	leaq	(%rdi,%rax,8), %rbx
.L329:
	movl	432(%rsp), %edi
	vmovsd	(%rbx), %xmm10
	testl	%edi, %edi
	jle	.L504
	movslq	436(%rsp), %rax
	movslq	176(%rsp), %r11
	movq	360(%rsp), %rdx
	movl	%edi, %ecx
	movl	264(%rsp), %ebx
	xorl	%r8d, %r8d
	vxorpd	%xmm11, %xmm11, %xmm11
	salq	$3, %rcx
	leaq	0(,%rax,8), %r9
.L359:
	movq	136(%rsp), %rax
	leaq	(%rax,%r8,8), %r10
	xorl	%eax, %eax
	.p2align 6
	.p2align 4
	.p2align 3
.L362:
	vmovsd	(%rdx,%rax), %xmm0
	vsubsd	(%r10,%rax), %xmm0, %xmm0
	addq	$8, %rax
	vandpd	.LC26(%rip), %xmm0, %xmm0
	vmaxsd	%xmm11, %xmm0, %xmm1
	vmovapd	%xmm1, %xmm11
	cmpq	%rcx, %rax
	jne	.L362
	incl	%ebx
	addq	%r9, %rdx
	addq	%r11, %r8
	cmpl	%ebx, 432(%rsp)
	jne	.L359
.L358:
	vmovsd	480(%rsp), %xmm0
	movq	160(%rsp), %rbx
	movl	472(%rsp), %r8d
	movabsq	$7016445910103254387, %rax
	movq	376(%rsp), %rcx
	vmovsd	%xmm11, 48(%rsp)
	movq	%rsi, %r9
	movl	%r15d, %edx
	vmovsd	%xmm10, 32(%rsp)
	movq	%rax, 1168(%rsp)
	movw	$30838, 1176(%rsp)
	movb	$0, 1178(%rsp)
	movq	$10, 1160(%rsp)
	movq	%rbx, 1152(%rsp)
	vdivsd	%xmm10, %xmm0, %xmm0
	vmovsd	%xmm0, 40(%rsp)
.LEHB20:
	call	_ZL10write_lineRSt14basic_ofstreamIcSt11char_traitsIcEEiiRKNSt7__cxx1112basic_stringIcS1_SaIcEEEddd
.LEHE20:
	movq	1152(%rsp), %rcx
	cmpq	%rbx, %rcx
	je	.L363
	movq	1168(%rsp), %rax
	leaq	1(%rax), %rdx
	call	_ZdlPvy
.L363:
	vmovq	%xmm15, %rsi
	movl	$10, %r8d
	movq	(%rsi), %rax
	movq	%rsi, %rcx
	movq	-24(%rax), %rdx
	addq	%rsi, %rdx
	movl	24(%rdx), %eax
	movq	$18, 16(%rdx)
	andb	$79, %al
	orl	$32, %eax
	movl	%eax, 24(%rdx)
	leaq	.LC27(%rip), %rdx
.LEHB21:
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_x
	movq	(%rsi), %rdx
	vmovapd	%xmm10, %xmm1
	movq	-24(%rdx), %rcx
	addq	%rsi, %rcx
	movl	24(%rcx), %eax
	movq	$14, 16(%rcx)
	andb	$79, %al
	orb	$-128, %al
	movl	%eax, 24(%rcx)
	movq	-24(%rdx), %rax
	movq	%rsi, %rcx
	addq	%rsi, %rax
	movq	%rax, %rdx
	movl	24(%rax), %eax
	movq	$4, 8(%rdx)
	andl	$-261, %eax
	orl	$4, %eax
	movl	%eax, 24(%rdx)
	call	_ZNSo9_M_insertIdEERSoT_
	movq	%rax, %rcx
	movq	(%rax), %rax
	vmovsd	480(%rsp), %xmm1
	movq	-24(%rax), %rdx
	vdivsd	%xmm10, %xmm1, %xmm1
	movq	$14, 16(%rcx,%rdx)
	movq	-24(%rax), %rdx
	addq	%rcx, %rdx
	movl	24(%rdx), %eax
	movq	$4, 8(%rdx)
	andl	$-261, %eax
	orl	$4, %eax
	movl	%eax, 24(%rdx)
	call	_ZNSo9_M_insertIdEERSoT_
	movq	%rax, %rcx
	movq	(%rax), %rax
	vmovapd	%xmm11, %xmm1
	movq	-24(%rax), %rdx
	movq	$18, 16(%rcx,%rdx)
	movq	-24(%rax), %rdx
	addq	%rcx, %rdx
	movl	24(%rdx), %eax
	movq	$2, 8(%rdx)
	andl	$-261, %eax
	orb	$1, %ah
	movl	%eax, 24(%rdx)
	call	_ZNSo9_M_insertIdEERSoT_
	movl	$1, %r8d
	vmovq	%xmm9, %rdx
	movq	%rax, %rcx
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_x
.LEHE21:
	movq	136(%rsp), %rcx
	testq	%rcx, %rcx
	je	.L367
	movq	168(%rsp), %rdx
	subq	%rcx, %rdx
	call	_ZdlPvy
.L367:
	movq	240(%rsp), %rcx
	testq	%rcx, %rcx
	je	.L288
	movq	248(%rsp), %rdx
	subq	%rcx, %rdx
	call	_ZdlPvy
	jmp	.L288
.L333:
	cmpl	%r12d, %r15d
	jle	.L337
	movl	%r12d, %eax
	jmp	.L335
.L495:
	movl	168(%rsp), %r8d
	xorl	%eax, %eax
	leaq	0(,%rbp,8), %rdx
	jmp	.L295
.L496:
	xorl	%r9d, %r9d
	jmp	.L298
.L502:
	xorl	%edi, %edi
	jmp	.L330
.L314:
	incl	%esi
	cmpl	%esi, 616(%rsp)
	jg	.L317
	jmp	.L316
.L347:
	incl	144(%rsp)
	movl	144(%rsp), %eax
	cmpl	%eax, 616(%rsp)
	jg	.L350
	jmp	.L349
.L493:
	xorl	%r14d, %r14d
	jmp	.L290
.L777:
	movq	360(%rsp), %rax
	leaq	1160(%rsp), %rdx
	leaq	536(%rsp), %rcx
	vmovq	%xmm7, 528(%rsp)
	movq	%rax, 536(%rsp)
	movq	256(%rsp), %rax
	movq	%rax, 544(%rsp)
	movq	408(%rsp), %rax
	movq	%rax, 552(%rsp)
.LEHB22:
	call	_ZNSt6vectorIdSaIdEEaSERKS1_.isra.0
.LEHE22:
	movl	528(%rsp), %eax
	movl	%eax, 432(%rsp)
	movl	532(%rsp), %eax
	movl	%eax, 436(%rsp)
	movq	536(%rsp), %rax
	movq	%rax, 360(%rsp)
	movq	544(%rsp), %rax
	movq	%rax, 256(%rsp)
	movq	552(%rsp), %rax
	movq	%rax, 408(%rsp)
	jmp	.L310
.L779:
	movq	136(%rsp), %rax
	leaq	1160(%rsp), %rdx
	leaq	568(%rsp), %rcx
	vmovq	%xmm7, 560(%rsp)
	movq	%rax, 568(%rsp)
	movq	168(%rsp), %rax
	movq	%rax, 584(%rsp)
.LEHB23:
	call	_ZNSt6vectorIdSaIdEEaSERKS1_.isra.0
.LEHE23:
	movl	564(%rsp), %eax
	movl	%eax, 176(%rsp)
	movq	568(%rsp), %rax
	movq	%rax, 136(%rsp)
	movq	584(%rsp), %rax
	movq	%rax, 168(%rsp)
	jmp	.L343
.L341:
	movq	240(%rsp), %rax
	leaq	488(%rsp), %rdx
	leaq	496(%rsp), %rcx
	movq	%rbx, 504(%rsp)
	movq	%rbx, 512(%rsp)
	movq	%rax, 496(%rsp)
.LEHB24:
	call	_ZNSt6vectorIdSaIdEE17_M_realloc_appendIJdEEEvDpOT_
.LEHE24:
	movq	496(%rsp), %rax
	movq	504(%rsp), %rbx
	movq	%rax, 240(%rsp)
	movq	512(%rsp), %rax
	movq	%rax, 248(%rsp)
	jmp	.L342
.L308:
	movq	240(%rsp), %rax
	leaq	560(%rsp), %rdx
	leaq	496(%rsp), %rcx
	movq	%rbx, 504(%rsp)
	movq	%rbx, 512(%rsp)
	movq	%rax, 496(%rsp)
.LEHB25:
	call	_ZNSt6vectorIdSaIdEE17_M_realloc_appendIJdEEEvDpOT_
.LEHE25:
	movq	496(%rsp), %rax
	movq	504(%rsp), %rbx
	movq	%rax, 240(%rsp)
	movq	512(%rsp), %rax
	movq	%rax, 248(%rsp)
	jmp	.L309
.L452:
	addq	$4, 400(%rsp)
	movq	400(%rsp), %rax
	cmpq	%rax, 416(%rsp)
	jne	.L454
	jmp	.L264
.L486:
	movq	$0, 336(%rsp)
	movq	$0, 296(%rsp)
	movq	$0, 424(%rsp)
	movq	$0, 312(%rsp)
	jmp	.L266
.L441:
	testq	%rax, %rax
	je	.L442
	movq	%rbx, %rcx
	jmp	.L440
	.p2align 4
	.p2align 3
.L776:
	movq	136(%rsp), %rcx
	leaq	488(%rsp), %rdx
	xorl	%r8d, %r8d
.LEHB26:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERyy
.LEHE26:
	movq	%rax, 560(%rsp)
	movq	%rax, %rcx
	movq	488(%rsp), %rax
	movq	%rax, 576(%rsp)
.L440:
	movq	%rsi, %rdx
	movq	%rdi, %r8
	call	memcpy
	movq	488(%rsp), %rdx
	movq	560(%rsp), %rax
	jmp	.L443
.L488:
	xorl	%edx, %edx
	jmp	.L282
.L503:
	movq	%rdi, %rbp
	jmp	.L331
.L494:
	movq	%r14, %rdi
	jmp	.L291
.L487:
	xorl	%r11d, %r11d
	jmp	.L280
.L426:
	movq	344(%rsp), %rax
	shrq	%rsi
	leaq	(%rax,%rsi,8), %rax
	movq	%rax, 304(%rsp)
	jmp	.L477
.L516:
	vxorpd	%xmm13, %xmm13, %xmm13
	jmp	.L433
.L490:
	movq	%rcx, 256(%rsp)
	jmp	.L287
.L351:
	movq	240(%rsp), %rcx
	movq	%rbx, %rdx
	call	_ZSt16__insertion_sortIN9__gnu_cxx17__normal_iteratorIPdSt6vectorIdSaIdEEEESt4lessIvEEvT_S9_T0_.isra.0
	jmp	.L357
.L318:
	movq	240(%rsp), %rcx
	movq	%rbx, %rdx
	call	_ZSt16__insertion_sortIN9__gnu_cxx17__normal_iteratorIPdSt6vectorIdSaIdEEEESt4lessIvEEvT_S9_T0_.isra.0
	jmp	.L324
.L766:
	vmovq	%xmm7, %rax
	movq	8(%rax,%rbp,8), %r9
	movq	%r9, %rcx
	movq	%r9, 64(%rsp)
	call	strlen
	movq	64(%rsp), %r9
	movq	632(%rsp), %r8
	leaq	624(%rsp), %rcx
	movq	%rax, 32(%rsp)
	xorl	%edx, %edx
.LEHB27:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEyyPKcy
.LEHE27:
.L738:
	movq	528(%rsp), %rcx
.L224:
	leaq	544(%rsp), %rax
	incl	%edi
	cmpq	%rax, %rcx
	jne	.L482
	jmp	.L243
.L234:
	testq	%rax, %rax
	jne	.L780
.L235:
	movq	672(%rsp), %rax
	movq	1152(%rsp), %rdx
	movq	__imp__errno(%rip), %r15
	movb	$0, (%rdx,%rax)
	movq	%rax, 1160(%rsp)
	movq	1152(%rsp), %rbp
.LEHB28:
	call	*%r15
	movl	(%rax), %ebx
	movl	%ebx, 560(%rsp)
	call	*%r15
.LEHE28:
	movl	$0, (%rax)
	movl	$10, %r8d
	leaq	672(%rsp), %rdx
	movq	%rbp, %rcx
	call	strtol
	movl	%eax, %r12d
	cmpq	672(%rsp), %rbp
	je	.L781
.LEHB29:
	call	*%r15
.LEHE29:
	cmpl	$34, (%rax)
	je	.L782
	call	*%r15
	movl	(%rax), %eax
	testl	%eax, %eax
	je	.L783
.L238:
	movq	1152(%rsp), %rcx
	movl	%r12d, 616(%rsp)
	cmpq	160(%rsp), %rcx
	je	.L738
	movq	1168(%rsp), %rax
	leaq	1(%rax), %rdx
	call	_ZdlPvy
	jmp	.L738
.L768:
	leaq	672(%rsp), %rdx
	xorl	%r8d, %r8d
	movq	%rsi, %rcx
.LEHB30:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERyy
.LEHE30:
	movq	%rax, 1152(%rsp)
	movq	%rax, %rcx
	movq	672(%rsp), %rax
	movq	%rax, 1168(%rsp)
.L233:
	movq	%rbp, %r8
	movq	%rbx, %rdx
	call	memcpy
	jmp	.L235
.L783:
	call	*%r15
	movl	%ebx, (%rax)
	jmp	.L238
.L504:
	vxorpd	%xmm11, %xmm11, %xmm11
	jmp	.L358
.L501:
	xorl	%r10d, %r10d
	movq	%r10, 168(%rsp)
	movq	%r10, 136(%rsp)
	jmp	.L329
.L492:
	xorl	%esi, %esi
	xorl	%eax, %eax
	movq	%rsi, 248(%rsp)
	movq	%rsi, 240(%rsp)
	jmp	.L289
.L181:
	leaq	1152(%rsp), %rsi
	testq	%rax, %rax
	jne	.L784
.L182:
	vmovdqu	192(%rsp), %ymm4
	movq	1152(%rsp), %rax
	movq	560(%rsp), %rdx
	leaq	1280(%rsp), %rcx
	movb	$0, (%rdx,%rax)
	movq	%rax, 568(%rsp)
	vmovdqu64	%zmm4, 64(%rsp)
	vzeroupper
	call	_ZNSt8ios_baseC2Ev
	movq	.refptr._ZTTNSt7__cxx1118basic_stringstreamIcSt11char_traitsIcESaIcEEE(%rip), %rbp
	movq	.refptr._ZTVSt9basic_iosIcSt11char_traitsIcEE(%rip), %rax
	movw	$0, 1504(%rsp)
	vpxor	%xmm0, %xmm0, %xmm0
	movq	$0, 1496(%rsp)
	xorl	%edx, %edx
	vmovdqu	%ymm0, 1512(%rsp)
	movq	16(%rbp), %r12
	movq	%rax, 384(%rsp)
	addq	$16, %rax
	movq	24(%rbp), %rcx
	movq	%rax, 1280(%rsp)
	movq	-24(%r12), %rax
	movq	%r12, 1152(%rsp)
	movq	%rcx, 152(%rsp)
	movq	%rcx, 1152(%rsp,%rax)
	movq	$0, 1160(%rsp)
	movq	-24(%r12), %rcx
	addq	%rsi, %rcx
	vzeroupper
.LEHB31:
	call	_ZNSt9basic_iosIcSt11char_traitsIcEE4initEPSt15basic_streambufIcS1_E
.LEHE31:
	movq	32(%rbp), %r13
	xorl	%edx, %edx
	movq	-24(%r13), %rax
	movq	%r13, 1168(%rsp)
	leaq	1168(%rsp,%rax), %rcx
	movq	40(%rbp), %rax
	movq	%rax, (%rcx)
	movq	%rax, 160(%rsp)
.LEHB32:
	call	_ZNSt9basic_iosIcSt11char_traitsIcEE4initEPSt15basic_streambufIcS1_E
.LEHE32:
	movq	8(%rbp), %rax
	movq	48(%rbp), %rcx
	vmovdqu64	64(%rsp), %zmm6
	movq	%rax, 168(%rsp)
	movq	-24(%rax), %rax
	movq	%rcx, 176(%rsp)
	movq	%rcx, 1152(%rsp,%rax)
	movq	.refptr._ZTVNSt7__cxx1118basic_stringstreamIcSt11char_traitsIcESaIcEEE(%rip), %rax
	leaq	1232(%rsp), %rcx
	vmovdqu64	%zmm6, 1168(%rsp)
	addq	$24, %rax
	movq	%rax, 1152(%rsp)
	movq	.refptr._ZTVNSt7__cxx1118basic_stringstreamIcSt11char_traitsIcESaIcEEE(%rip), %rax
	addq	$104, %rax
	movq	%rax, 1280(%rsp)
	vzeroupper
	call	_ZNSt6localeC1Ev
	movq	.refptr._ZTVNSt7__cxx1115basic_stringbufIcSt11char_traitsIcESaIcEEE(%rip), %rbp
	movq	560(%rsp), %r15
	movl	$0, 1240(%rsp)
	movq	568(%rsp), %r14
	leaq	16(%rbp), %rax
	movq	%rax, 1176(%rsp)
	leaq	1264(%rsp), %rax
	movq	%rax, 1248(%rsp)
	testq	%r15, %r15
	jne	.L190
	testq	%r14, %r14
	jne	.L785
.L190:
	movq	%r14, 672(%rsp)
	cmpq	$15, %r14
	ja	.L786
	cmpq	$1, %r14
	jne	.L195
	movzbl	(%r15), %eax
	movb	%al, 1264(%rsp)
.L196:
	movq	672(%rsp), %rax
	movq	1248(%rsp), %rdx
	xorl	%r9d, %r9d
	xorl	%r8d, %r8d
	leaq	1176(%rsp), %rcx
	movb	$0, (%rdx,%rax)
	movq	%rax, 1256(%rsp)
	movl	$24, 1240(%rsp)
	movq	1248(%rsp), %rdx
.LEHB33:
	call	_ZNSt7__cxx1115basic_stringbufIcSt11char_traitsIcESaIcEE7_M_syncEPcyy
.LEHE33:
	leaq	1176(%rsp), %rdx
	leaq	1280(%rsp), %rcx
.LEHB34:
	call	_ZNSt9basic_iosIcSt11char_traitsIcEE4initEPSt15basic_streambufIcS1_E
.LEHE34:
	leaq	688(%rsp), %rax
	movb	$0, 688(%rsp)
	movq	$0, 680(%rsp)
	xorl	%r14d, %r14d
	movq	%rax, 672(%rsp)
	vmovq	%rax, %xmm9
	leaq	672(%rsp), %rax
	movq	$0, 64(%rsp)
	movq	%rax, 376(%rsp)
	xorl	%ebp, %ebp
	jmp	.L205
.L217:
	cmpq	$0, 680(%rsp)
	jne	.L787
.L205:
	movq	376(%rsp), %rdx
	movl	$44, %r8d
	movq	%rsi, %rcx
.LEHB35:
	call	_ZSt7getlineIcSt11char_traitsIcESaIcEERSt13basic_istreamIT_T0_ES7_RNSt7__cxx1112basic_stringIS4_S5_T1_EES4_
	movq	(%rax), %rdx
	movq	-24(%rdx), %rdx
	testb	$5, 32(%rax,%rdx)
	je	.L217
	movq	672(%rsp), %rcx
	vmovq	%xmm9, %rax
	cmpq	%rax, %rcx
	je	.L218
	movq	688(%rsp), %rax
	leaq	1(%rax), %rdx
	call	_ZdlPvy
.L218:
	movq	.refptr._ZTVNSt7__cxx1118basic_stringstreamIcSt11char_traitsIcESaIcEEE(%rip), %rax
	movq	1248(%rsp), %rcx
	vmovq	%xmm8, 1168(%rsp)
	addq	$24, %rax
	movq	%rax, 1152(%rsp)
	movq	.refptr._ZTVNSt7__cxx1118basic_stringstreamIcSt11char_traitsIcESaIcEEE(%rip), %rax
	addq	$104, %rax
	movq	%rax, 1280(%rsp)
	leaq	1264(%rsp), %rax
	cmpq	%rax, %rcx
	je	.L219
	movq	1264(%rsp), %rax
	leaq	1(%rax), %rdx
	call	_ZdlPvy
.L219:
	movq	224(%rsp), %rax
	leaq	1232(%rsp), %rcx
	movq	%rax, 1176(%rsp)
	call	_ZNSt6localeD1Ev
	movq	168(%rsp), %rax
	movq	176(%rsp), %rsi
	leaq	1280(%rsp), %rcx
	movq	-24(%rax), %rax
	movq	%rsi, 1152(%rsp,%rax)
	movq	-24(%r13), %rax
	movq	160(%rsp), %rsi
	movq	%r13, 1168(%rsp)
	movq	%rsi, 1168(%rsp,%rax)
	movq	-24(%r12), %rax
	movq	152(%rsp), %rsi
	movq	%r12, 1152(%rsp)
	movq	%rsi, 1152(%rsp,%rax)
	movq	384(%rsp), %rax
	movq	$0, 1160(%rsp)
	addq	$16, %rax
	movq	%rax, 1280(%rsp)
	call	_ZNSt8ios_baseD2Ev
	movq	592(%rsp), %rcx
	movq	64(%rsp), %rax
	movq	608(%rsp), %rdx
	movq	%rbp, 592(%rsp)
	movq	%r14, 600(%rsp)
	movq	%rax, 608(%rsp)
	testq	%rcx, %rcx
	je	.L221
	subq	%rcx, %rdx
	call	_ZdlPvy
.L221:
	movq	560(%rsp), %rcx
	cmpq	%rbx, %rcx
	je	.L738
	movq	576(%rsp), %rax
	leaq	1(%rax), %rdx
	call	_ZdlPvy
	jmp	.L738
.L787:
	movq	__imp__errno(%rip), %r15
	vmovq	672(%rsp), %xmm12
	call	*%r15
	vmovd	(%rax), %xmm11
	vmovd	%xmm11, 488(%rsp)
	call	*%r15
.LEHE35:
	movl	$0, (%rax)
	leaq	496(%rsp), %rdx
	movl	$10, %r8d
	vmovq	%xmm12, %rcx
	call	strtol
	vmovd	%eax, %xmm10
	vmovq	%xmm12, %rax
	cmpq	496(%rsp), %rax
	je	.L788
.LEHB36:
	call	*%r15
.LEHE36:
	cmpl	$34, (%rax)
	je	.L789
	call	*%r15
	movl	(%rax), %eax
	testl	%eax, %eax
	je	.L790
.L208:
	cmpq	64(%rsp), %r14
	je	.L791
	vmovd	%xmm10, (%r14)
	addq	$4, %r14
	jmp	.L205
.L791:
	movq	64(%rsp), %r14
	movabsq	$2305843009213693951, %rax
	subq	%rbp, %r14
	movq	%r14, %rdx
	sarq	$2, %rdx
	cmpq	%rax, %rdx
	je	.L792
	testq	%rdx, %rdx
	movl	$1, %eax
	cmovne	%rdx, %rax
	addq	%rdx, %rax
	movabsq	$2305843009213693951, %rdx
	cmpq	%rdx, %rax
	cmova	%rdx, %rax
	salq	$2, %rax
	movq	%rax, %rcx
	movq	%rax, 184(%rsp)
.LEHB37:
	call	_Znwy
.LEHE37:
	movq	%rax, %r15
	vmovd	%xmm10, (%rax,%r14)
	testq	%r14, %r14
	jne	.L793
.L215:
	leaq	4(%r15,%r14), %r14
	testq	%rbp, %rbp
	je	.L216
	movq	64(%rsp), %rdx
	movq	%rbp, %rcx
	subq	%rbp, %rdx
	call	_ZdlPvy
.L216:
	movq	184(%rsp), %rax
	movq	%r15, %rbp
	addq	%r15, %rax
	movq	%rax, 64(%rsp)
	jmp	.L205
.L790:
	call	*%r15
	vmovd	%xmm11, (%rax)
	jmp	.L208
.L195:
	testq	%r14, %r14
	je	.L196
	leaq	1264(%rsp), %rcx
	jmp	.L194
.L765:
	movq	136(%rsp), %rcx
	leaq	1152(%rsp), %rsi
	xorl	%r8d, %r8d
	movq	%rsi, %rdx
.LEHB38:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERyy
.LEHE38:
	movq	%rax, 560(%rsp)
	movq	%rax, %rcx
	movq	1152(%rsp), %rax
	movq	%rax, 576(%rsp)
.L180:
	movq	%r12, %r8
	movq	%rbp, %rdx
	call	memcpy
	jmp	.L182
.L786:
	leaq	1248(%rsp), %rcx
	xorl	%r8d, %r8d
	leaq	672(%rsp), %rdx
.LEHB39:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERyy
.LEHE39:
	movq	%rax, 1248(%rsp)
	movq	%rax, %rcx
	movq	672(%rsp), %rax
	movq	%rax, 1264(%rsp)
.L194:
	movq	%r14, %r8
	movq	%r15, %rdx
	call	memcpy
	jmp	.L196
.L746:
	leaq	1376(%rsp), %rcx
	xorl	%r14d, %r14d
	xorl	%r15d, %r15d
	leaq	1152(%rsp), %rsi
	call	_ZNSt8ios_baseC2Ev
	movq	384(%rsp), %rax
	movw	$0, 1600(%rsp)
	vpxor	%xmm0, %xmm0, %xmm0
	vmovdqu	%ymm0, 1608(%rsp)
	movq	%r14, 1592(%rsp)
	xorl	%edx, %edx
	addq	$16, %rax
	movq	%rax, 1376(%rsp)
	movq	.refptr._ZTTSt14basic_ifstreamIcSt11char_traitsIcEE(%rip), %rax
	movq	8(%rax), %rbx
	movq	16(%rax), %rbp
	movq	-24(%rbx), %rax
	movq	%rbx, 1152(%rsp)
	movq	%rbp, 1152(%rsp,%rax)
	movq	%r15, 1160(%rsp)
	movq	-24(%rbx), %rcx
	addq	%rsi, %rcx
	vzeroupper
.LEHB40:
	call	_ZNSt9basic_iosIcSt11char_traitsIcEE4initEPSt15basic_streambufIcS1_E
.LEHE40:
	movq	.refptr._ZTVSt14basic_ifstreamIcSt11char_traitsIcEE(%rip), %rdi
	leaq	1168(%rsp), %r14
	movq	%r14, %rcx
	movq	%r14, 160(%rsp)
	leaq	24(%rdi), %rax
	movq	%rax, 1152(%rsp)
	leaq	64(%rdi), %rax
	movq	%rax, 1376(%rsp)
.LEHB41:
	call	_ZNSt13basic_filebufIcSt11char_traitsIcEEC1Ev
.LEHE41:
	movq	%r14, %rdx
	leaq	1376(%rsp), %rcx
.LEHB42:
	call	_ZNSt9basic_iosIcSt11char_traitsIcEE4initEPSt15basic_streambufIcS1_E
	movq	624(%rsp), %rdx
	movl	$8, %r8d
	movq	%r14, %rcx
	call	_ZNSt13basic_filebufIcSt11char_traitsIcEE4openEPKcSt13_Ios_Openmode
	movq	1152(%rsp), %rdx
	addq	-24(%rdx), %rsi
	movq	%rsi, %rcx
	testq	%rax, %rax
	je	.L794
	xorl	%edx, %edx
	call	_ZNSt9basic_iosIcSt11char_traitsIcEE5clearESt12_Ios_Iostate
.LEHE42:
.L254:
	leaq	24(%rdi), %rax
	movq	160(%rsp), %rcx
	addq	$64, %rdi
	movl	1408(%rsp), %esi
	movq	%rax, 1152(%rsp)
	movq	.refptr._ZTVSt13basic_filebufIcSt11char_traitsIcEE(%rip), %rax
	movq	%rdi, 1376(%rsp)
	addq	$16, %rax
	movq	%rax, 1168(%rsp)
.LEHB43:
	call	_ZNSt13basic_filebufIcSt11char_traitsIcEE5closeEv
.LEHE43:
.L255:
	leaq	1240(%rsp), %rcx
	xorl	%r12d, %r12d
	call	_ZNSt12__basic_fileIcED1Ev
	movq	.refptr._ZTVSt15basic_streambufIcSt11char_traitsIcEE(%rip), %rax
	leaq	1224(%rsp), %rcx
	addq	$16, %rax
	movq	%rax, 1168(%rsp)
	call	_ZNSt6localeD1Ev
	movq	-24(%rbx), %rax
	movq	%rbx, 1152(%rsp)
	leaq	1376(%rsp), %rcx
	movq	%rbp, 1152(%rsp,%rax)
	movq	384(%rsp), %rax
	movq	%r12, 1160(%rsp)
	addq	$16, %rax
	movq	%rax, 1376(%rsp)
	call	_ZNSt8ios_baseD2Ev
	testl	%esi, %esi
	setne	%bl
	cmpb	$1, 656(%rsp)
	sbbl	%r8d, %r8d
	andl	$15, %r8d
	incl	%r8d
	jmp	.L252
.L793:
	movq	%r14, %r8
	movq	%rbp, %rdx
	movq	%rax, %rcx
	call	memcpy
	jmp	.L215
.L319:
	movq	240(%rsp), %rax
	shrq	%rsi
	leaq	(%rax,%rsi,8), %rax
	jmp	.L289
.L352:
	movq	240(%rsp), %rax
	shrq	%rdi
	leaq	(%rax,%rdi,8), %rbx
	jmp	.L329
.L748:
	movq	376(%rsp), %rcx
	leaq	.LC7(%rip), %rdx
.LEHB44:
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
	jmp	.L263
.L747:
	movl	32(%rcx), %edx
	orl	$4, %edx
	call	_ZNSt9basic_iosIcSt11char_traitsIcEE5clearESt12_Ios_Iostate
.LEHE44:
	jmp	.L262
.L794:
	movl	32(%rsi), %edx
	orl	$4, %edx
.LEHB45:
	call	_ZNSt9basic_iosIcSt11char_traitsIcEE5clearESt12_Ios_Iostate
.LEHE45:
	jmp	.L254
.L780:
	movq	160(%rsp), %rcx
	jmp	.L233
.L784:
	movq	%rbx, %rcx
	jmp	.L180
.L518:
	movq	%rax, %rbx
	vzeroupper
.L259:
	movq	376(%rsp), %rcx
	call	_ZNSt14basic_ofstreamIcSt11char_traitsIcEED1Ev
.L250:
	leaq	592(%rsp), %rcx
	call	_ZN7OptionsD1Ev
	movq	%rbx, %rcx
.LEHB46:
	call	_Unwind_Resume
.LEHE46:
.L522:
	movq	%rsi, %rcx
	movq	%rax, %rbx
	vzeroupper
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
.L328:
	cmpq	$0, 240(%rsp)
	je	.L371
	movq	248(%rsp), %rdx
	movq	240(%rsp), %rcx
	subq	%rcx, %rdx
	call	_ZdlPvy
	jmp	.L371
.L764:
	leaq	.LC2(%rip), %rcx
.LEHB47:
	call	_ZSt19__throw_logic_errorPKc
.LEHE47:
.L553:
	movq	%rax, %rbx
	vzeroupper
.L371:
	cmpq	$0, 360(%rsp)
	je	.L475
	movq	408(%rsp), %rdx
	movq	360(%rsp), %rcx
	subq	%rcx, %rdx
	call	_ZdlPvy
.L475:
	cmpq	$0, 312(%rsp)
	je	.L259
	movq	424(%rsp), %rdx
	movq	312(%rsp), %rcx
	subq	%rcx, %rdx
	call	_ZdlPvy
	jmp	.L259
.L538:
	movq	%rax, %rbx
	vzeroupper
.L737:
	movq	.refptr._ZTVSt15basic_streambufIcSt11char_traitsIcEE(%rip), %rax
	leaq	1232(%rsp), %rcx
	addq	$16, %rax
	movq	%rax, 1176(%rsp)
	call	_ZNSt6localeD1Ev
	movq	168(%rsp), %rax
	movq	176(%rsp), %rsi
	movq	-24(%rax), %rax
	movq	%rsi, 1152(%rsp,%rax)
	movq	-24(%r13), %rax
	movq	160(%rsp), %rsi
	movq	%r13, 1168(%rsp)
	movq	%rsi, 1168(%rsp,%rax)
	movq	-24(%r12), %rax
	movq	152(%rsp), %rsi
	movq	%r12, 1152(%rsp)
	movq	%rsi, 1152(%rsp,%rax)
	xorl	%eax, %eax
	movq	%rax, 1160(%rsp)
.L192:
	movq	384(%rsp), %rax
	leaq	1280(%rsp), %rcx
	addq	$16, %rax
	movq	%rax, 1280(%rsp)
	call	_ZNSt8ios_baseD2Ev
.L203:
	movq	136(%rsp), %rcx
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
.L222:
	leaq	528(%rsp), %rcx
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	jmp	.L250
.L549:
.L740:
	movq	%rax, %rbx
	vzeroupper
.L366:
	cmpq	$0, 136(%rsp)
	je	.L328
	movq	168(%rsp), %rdx
	movq	136(%rsp), %rcx
	subq	%rcx, %rdx
	call	_ZdlPvy
	jmp	.L328
.L536:
	addq	$16, %rbp
	leaq	1248(%rsp), %rcx
	movq	%rax, %rbx
	movq	%rbp, 1176(%rsp)
	vzeroupper
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	jmp	.L737
.L534:
	movq	%rax, %rbx
	vzeroupper
.L212:
	movq	376(%rsp), %rcx
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	movq	%rsi, %rcx
	call	_ZNSt7__cxx1118basic_stringstreamIcSt11char_traitsIcESaIcEED1Ev
	testq	%rbp, %rbp
	je	.L203
	movq	64(%rsp), %rdx
	movq	%rbp, %rcx
	subq	%rbp, %rdx
	call	_ZdlPvy
	jmp	.L203
.L788:
	leaq	.LC5(%rip), %rcx
.LEHB48:
	call	_ZSt24__throw_invalid_argumentPKc
.L540:
	leaq	488(%rsp), %rcx
	movq	%rax, %rbx
	vzeroupper
	call	_ZZN9__gnu_cxx6__stoaIlicJiEEET0_PFT_PKT1_PPS3_DpT2_EPKcS5_PyS9_EN11_Save_errnoD1Ev
	jmp	.L212
.L789:
	leaq	.LC5(%rip), %rcx
	call	_ZSt20__throw_out_of_rangePKc
.LEHE48:
.L792:
	leaq	.LC1(%rip), %rcx
.LEHB49:
	call	_ZSt20__throw_length_errorPKc
.LEHE49:
.L523:
	movq	%rax, %rbx
	movq	568(%rsp), %rax
	movq	%rax, 136(%rsp)
	movq	584(%rsp), %rax
	movq	%rax, 168(%rsp)
.L346:
	testq	%rdi, %rdi
	je	.L735
	movq	296(%rsp), %rdx
	movq	%rdi, %rcx
	vzeroupper
	call	_ZdlPvy
	jmp	.L366
.L520:
	movq	%rax, %rbx
	movq	536(%rsp), %rax
	movq	%rax, 360(%rsp)
	movq	552(%rsp), %rax
	movq	%rax, 408(%rsp)
.L313:
	testq	%r14, %r14
	je	.L734
	movq	296(%rsp), %rdx
	movq	%r14, %rcx
	vzeroupper
	call	_ZdlPvy
	jmp	.L328
.L735:
	vzeroupper
	jmp	.L366
.L521:
.L741:
	movq	%rax, %rbx
	vzeroupper
	jmp	.L328
.L552:
.L742:
	movq	%rax, %rbx
	vzeroupper
.L377:
	cmpq	$0, 352(%rsp)
	je	.L472
	movq	368(%rsp), %rdx
	movq	352(%rsp), %rcx
	subq	%rcx, %rdx
	call	_ZdlPvy
.L472:
	cmpq	$0, 344(%rsp)
	je	.L371
	movq	320(%rsp), %rdx
	movq	344(%rsp), %rcx
	subq	%rcx, %rdx
	call	_ZdlPvy
	jmp	.L371
.L734:
	vzeroupper
	jmp	.L328
.L544:
	movq	160(%rsp), %rcx
	movq	%rax, %rsi
	vzeroupper
	call	_ZNSt13basic_filebufIcSt11char_traitsIcEED1Ev
	movq	%rsi, %rax
.L257:
	movq	-24(%rbx), %rdx
	xorl	%r13d, %r13d
	movq	%rbx, 1152(%rsp)
	movq	%rax, %rbx
	movq	%rbp, 1152(%rsp,%rdx)
	movq	%r13, 1160(%rsp)
.L258:
	movq	384(%rsp), %rax
	leaq	1376(%rsp), %rcx
	addq	$16, %rax
	movq	%rax, 1376(%rsp)
	call	_ZNSt8ios_baseD2Ev
	jmp	.L259
.L545:
	movq	%rax, %rcx
	vzeroupper
	call	__cxa_begin_catch
	call	__cxa_end_catch
	jmp	.L255
.L541:
	leaq	560(%rsp), %rcx
	movq	%rax, %rbx
	vzeroupper
	call	_ZZN9__gnu_cxx6__stoaIlicJiEEET0_PFT_PKT1_PPS3_DpT2_EPKcS5_PyS9_EN11_Save_errnoD1Ev
.L242:
	movq	%rsi, %rcx
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	jmp	.L222
.L782:
	leaq	.LC5(%rip), %rcx
.LEHB50:
	call	_ZSt20__throw_out_of_rangePKc
.LEHE50:
.L543:
	vzeroupper
	jmp	.L257
.L542:
	movq	%rax, %rbx
	vzeroupper
	jmp	.L258
.L519:
	movq	%rax, %rbx
	vzeroupper
	jmp	.L475
.L749:
	leaq	.LC15(%rip), %rcx
.LEHB51:
	call	_ZSt20__throw_length_errorPKc
.LEHE51:
.L785:
	leaq	.LC2(%rip), %rcx
.LEHB52:
	call	_ZSt19__throw_logic_errorPKc
.LEHE52:
.L539:
	leaq	1248(%rsp), %rcx
	movq	%rax, %rbx
	vzeroupper
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	jmp	.L737
.L529:
	movq	%rax, %rbx
	vzeroupper
.L248:
	movq	440(%rsp), %rax
	movq	448(%rsp), %rsi
	movq	%rax, 672(%rsp)
	movq	-24(%rax), %rax
	movq	%rsi, 672(%rsp,%rax)
.L249:
	movq	384(%rsp), %rax
	leaq	888(%rsp), %rcx
	addq	$16, %rax
	movq	%rax, 888(%rsp)
	call	_ZNSt8ios_baseD2Ev
	jmp	.L250
.L767:
	leaq	.LC2(%rip), %rcx
.LEHB53:
	call	_ZSt19__throw_logic_errorPKc
.LEHE53:
.L546:
	movq	%rax, %rcx
	vzeroupper
	call	__cxa_begin_catch
	call	__cxa_end_catch
	jmp	.L459
.L548:
	movq	%rax, %rbx
	movq	496(%rsp), %rax
	movq	%rax, 240(%rsp)
	movq	512(%rsp), %rax
	movq	%rax, 248(%rsp)
	jmp	.L346
.L533:
	movq	%rax, %rbx
	vzeroupper
	jmp	.L242
.L781:
	leaq	.LC5(%rip), %rcx
.LEHB54:
	call	_ZSt24__throw_invalid_argumentPKc
.LEHE54:
.L527:
	movq	136(%rsp), %rcx
	movq	%rax, %rbx
	vzeroupper
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	jmp	.L377
.L775:
	leaq	.LC2(%rip), %rcx
.LEHB55:
	call	_ZSt19__throw_logic_errorPKc
.LEHE55:
.L774:
	leaq	.LC1(%rip), %rcx
.LEHB56:
	call	_ZSt20__throw_length_errorPKc
.LEHE56:
.L526:
	movq	%rax, %rbx
	cmpq	$0, 64(%rsp)
	je	.L736
	movq	296(%rsp), %rdx
	movq	64(%rsp), %rcx
	vzeroupper
	call	_ZdlPvy
	jmp	.L377
.L551:
	jmp	.L742
.L547:
	movq	%rax, %rbx
	movq	496(%rsp), %rax
	movq	%rax, 240(%rsp)
	movq	512(%rsp), %rax
	movq	%rax, 248(%rsp)
	jmp	.L313
.L525:
	movq	%rsi, %rcx
	movq	%rax, %rbx
	vzeroupper
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv
	jmp	.L366
.L524:
	jmp	.L740
.L736:
	vzeroupper
	jmp	.L377
.L550:
	jmp	.L741
.L531:
	movq	%rax, %rbx
	vzeroupper
	jmp	.L250
.L528:
	movq	%rax, %rbx
	vzeroupper
	jmp	.L249
.L744:
	leaq	.LC2(%rip), %rcx
.LEHB57:
	call	_ZSt19__throw_logic_errorPKc
.LEHE57:
.L532:
	movq	%rax, %rbx
	vzeroupper
	jmp	.L222
.L530:
	leaq	680(%rsp), %rcx
	movq	%rax, %rbx
	vzeroupper
	call	_ZNSt13basic_filebufIcSt11char_traitsIcEED1Ev
	jmp	.L248
.L535:
	movq	%rax, %rbx
	vzeroupper
	jmp	.L192
.L537:
	movq	-24(%r12), %rdx
	movq	152(%rsp), %rsi
	movq	%r12, 1152(%rsp)
	movq	%rax, %rbx
	movq	%rsi, 1152(%rsp,%rdx)
	xorl	%edx, %edx
	movq	%rdx, 1160(%rsp)
	vzeroupper
	jmp	.L192
	.seh_handler	__gxx_personality_seh0, @unwind, @except
	.seh_handlerdata
	.align 4
.LLSDA11263:
	.byte	0xff
	.byte	0x9b
	.uleb128 .LLSDATT11263-.LLSDATTD11263
.LLSDATTD11263:
	.byte	0x1
	.uleb128 .LLSDACSE11263-.LLSDACSB11263
.LLSDACSB11263:
	.uleb128 .LEHB0-.LFB11263
	.uleb128 .LEHE0-.LEHB0
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB1-.LFB11263
	.uleb128 .LEHE1-.LEHB1
	.uleb128 .L528-.LFB11263
	.uleb128 0
	.uleb128 .LEHB2-.LFB11263
	.uleb128 .LEHE2-.LEHB2
	.uleb128 .L529-.LFB11263
	.uleb128 0
	.uleb128 .LEHB3-.LFB11263
	.uleb128 .LEHE3-.LEHB3
	.uleb128 .L530-.LFB11263
	.uleb128 0
	.uleb128 .LEHB4-.LFB11263
	.uleb128 .LEHE4-.LEHB4
	.uleb128 .L518-.LFB11263
	.uleb128 0
	.uleb128 .LEHB5-.LFB11263
	.uleb128 .LEHE5-.LEHB5
	.uleb128 .L519-.LFB11263
	.uleb128 0
	.uleb128 .LEHB6-.LFB11263
	.uleb128 .LEHE6-.LEHB6
	.uleb128 .L553-.LFB11263
	.uleb128 0
	.uleb128 .LEHB7-.LFB11263
	.uleb128 .LEHE7-.LEHB7
	.uleb128 .L551-.LFB11263
	.uleb128 0
	.uleb128 .LEHB8-.LFB11263
	.uleb128 .LEHE8-.LEHB8
	.uleb128 .L526-.LFB11263
	.uleb128 0
	.uleb128 .LEHB9-.LFB11263
	.uleb128 .LEHE9-.LEHB9
	.uleb128 .L531-.LFB11263
	.uleb128 0
	.uleb128 .LEHB10-.LFB11263
	.uleb128 .LEHE10-.LEHB10
	.uleb128 .L526-.LFB11263
	.uleb128 0
	.uleb128 .LEHB11-.LFB11263
	.uleb128 .LEHE11-.LEHB11
	.uleb128 .L518-.LFB11263
	.uleb128 0
	.uleb128 .LEHB12-.LFB11263
	.uleb128 .LEHE12-.LEHB12
	.uleb128 .L546-.LFB11263
	.uleb128 0x1
	.uleb128 .LEHB13-.LFB11263
	.uleb128 .LEHE13-.LEHB13
	.uleb128 .L526-.LFB11263
	.uleb128 0
	.uleb128 .LEHB14-.LFB11263
	.uleb128 .LEHE14-.LEHB14
	.uleb128 .L527-.LFB11263
	.uleb128 0
	.uleb128 .LEHB15-.LFB11263
	.uleb128 .LEHE15-.LEHB15
	.uleb128 .L552-.LFB11263
	.uleb128 0
	.uleb128 .LEHB16-.LFB11263
	.uleb128 .LEHE16-.LEHB16
	.uleb128 .L521-.LFB11263
	.uleb128 0
	.uleb128 .LEHB17-.LFB11263
	.uleb128 .LEHE17-.LEHB17
	.uleb128 .L522-.LFB11263
	.uleb128 0
	.uleb128 .LEHB18-.LFB11263
	.uleb128 .LEHE18-.LEHB18
	.uleb128 .L550-.LFB11263
	.uleb128 0
	.uleb128 .LEHB19-.LFB11263
	.uleb128 .LEHE19-.LEHB19
	.uleb128 .L524-.LFB11263
	.uleb128 0
	.uleb128 .LEHB20-.LFB11263
	.uleb128 .LEHE20-.LEHB20
	.uleb128 .L525-.LFB11263
	.uleb128 0
	.uleb128 .LEHB21-.LFB11263
	.uleb128 .LEHE21-.LEHB21
	.uleb128 .L549-.LFB11263
	.uleb128 0
	.uleb128 .LEHB22-.LFB11263
	.uleb128 .LEHE22-.LEHB22
	.uleb128 .L520-.LFB11263
	.uleb128 0
	.uleb128 .LEHB23-.LFB11263
	.uleb128 .LEHE23-.LEHB23
	.uleb128 .L523-.LFB11263
	.uleb128 0
	.uleb128 .LEHB24-.LFB11263
	.uleb128 .LEHE24-.LEHB24
	.uleb128 .L548-.LFB11263
	.uleb128 0
	.uleb128 .LEHB25-.LFB11263
	.uleb128 .LEHE25-.LEHB25
	.uleb128 .L547-.LFB11263
	.uleb128 0
	.uleb128 .LEHB26-.LFB11263
	.uleb128 .LEHE26-.LEHB26
	.uleb128 .L552-.LFB11263
	.uleb128 0
	.uleb128 .LEHB27-.LFB11263
	.uleb128 .LEHE27-.LEHB27
	.uleb128 .L532-.LFB11263
	.uleb128 0
	.uleb128 .LEHB28-.LFB11263
	.uleb128 .LEHE28-.LEHB28
	.uleb128 .L533-.LFB11263
	.uleb128 0
	.uleb128 .LEHB29-.LFB11263
	.uleb128 .LEHE29-.LEHB29
	.uleb128 .L541-.LFB11263
	.uleb128 0
	.uleb128 .LEHB30-.LFB11263
	.uleb128 .LEHE30-.LEHB30
	.uleb128 .L532-.LFB11263
	.uleb128 0
	.uleb128 .LEHB31-.LFB11263
	.uleb128 .LEHE31-.LEHB31
	.uleb128 .L535-.LFB11263
	.uleb128 0
	.uleb128 .LEHB32-.LFB11263
	.uleb128 .LEHE32-.LEHB32
	.uleb128 .L537-.LFB11263
	.uleb128 0
	.uleb128 .LEHB33-.LFB11263
	.uleb128 .LEHE33-.LEHB33
	.uleb128 .L539-.LFB11263
	.uleb128 0
	.uleb128 .LEHB34-.LFB11263
	.uleb128 .LEHE34-.LEHB34
	.uleb128 .L536-.LFB11263
	.uleb128 0
	.uleb128 .LEHB35-.LFB11263
	.uleb128 .LEHE35-.LEHB35
	.uleb128 .L534-.LFB11263
	.uleb128 0
	.uleb128 .LEHB36-.LFB11263
	.uleb128 .LEHE36-.LEHB36
	.uleb128 .L540-.LFB11263
	.uleb128 0
	.uleb128 .LEHB37-.LFB11263
	.uleb128 .LEHE37-.LEHB37
	.uleb128 .L534-.LFB11263
	.uleb128 0
	.uleb128 .LEHB38-.LFB11263
	.uleb128 .LEHE38-.LEHB38
	.uleb128 .L532-.LFB11263
	.uleb128 0
	.uleb128 .LEHB39-.LFB11263
	.uleb128 .LEHE39-.LEHB39
	.uleb128 .L538-.LFB11263
	.uleb128 0
	.uleb128 .LEHB40-.LFB11263
	.uleb128 .LEHE40-.LEHB40
	.uleb128 .L542-.LFB11263
	.uleb128 0
	.uleb128 .LEHB41-.LFB11263
	.uleb128 .LEHE41-.LEHB41
	.uleb128 .L543-.LFB11263
	.uleb128 0
	.uleb128 .LEHB42-.LFB11263
	.uleb128 .LEHE42-.LEHB42
	.uleb128 .L544-.LFB11263
	.uleb128 0
	.uleb128 .LEHB43-.LFB11263
	.uleb128 .LEHE43-.LEHB43
	.uleb128 .L545-.LFB11263
	.uleb128 0x1
	.uleb128 .LEHB44-.LFB11263
	.uleb128 .LEHE44-.LEHB44
	.uleb128 .L518-.LFB11263
	.uleb128 0
	.uleb128 .LEHB45-.LFB11263
	.uleb128 .LEHE45-.LEHB45
	.uleb128 .L544-.LFB11263
	.uleb128 0
	.uleb128 .LEHB46-.LFB11263
	.uleb128 .LEHE46-.LEHB46
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB47-.LFB11263
	.uleb128 .LEHE47-.LEHB47
	.uleb128 .L532-.LFB11263
	.uleb128 0
	.uleb128 .LEHB48-.LFB11263
	.uleb128 .LEHE48-.LEHB48
	.uleb128 .L540-.LFB11263
	.uleb128 0
	.uleb128 .LEHB49-.LFB11263
	.uleb128 .LEHE49-.LEHB49
	.uleb128 .L534-.LFB11263
	.uleb128 0
	.uleb128 .LEHB50-.LFB11263
	.uleb128 .LEHE50-.LEHB50
	.uleb128 .L541-.LFB11263
	.uleb128 0
	.uleb128 .LEHB51-.LFB11263
	.uleb128 .LEHE51-.LEHB51
	.uleb128 .L518-.LFB11263
	.uleb128 0
	.uleb128 .LEHB52-.LFB11263
	.uleb128 .LEHE52-.LEHB52
	.uleb128 .L538-.LFB11263
	.uleb128 0
	.uleb128 .LEHB53-.LFB11263
	.uleb128 .LEHE53-.LEHB53
	.uleb128 .L532-.LFB11263
	.uleb128 0
	.uleb128 .LEHB54-.LFB11263
	.uleb128 .LEHE54-.LEHB54
	.uleb128 .L541-.LFB11263
	.uleb128 0
	.uleb128 .LEHB55-.LFB11263
	.uleb128 .LEHE55-.LEHB55
	.uleb128 .L552-.LFB11263
	.uleb128 0
	.uleb128 .LEHB56-.LFB11263
	.uleb128 .LEHE56-.LEHB56
	.uleb128 .L526-.LFB11263
	.uleb128 0
	.uleb128 .LEHB57-.LFB11263
	.uleb128 .LEHE57-.LEHB57
	.uleb128 .L531-.LFB11263
	.uleb128 0
.LLSDACSE11263:
	.byte	0x1
	.byte	0
	.align 4
	.long	0

.LLSDATT11263:
	.section	.text.startup,"x"
	.seh_endproc
	.section .rdata,"dr"
	.align 8
.LC16:
	.long	0
	.long	1056964608
	.align 8
.LC17:
	.long	0
	.long	1073741824
	.align 8
.LC18:
	.long	0
	.long	1075838976
	.align 8
.LC19:
	.long	0
	.long	-1074790400
	.align 8
.LC20:
	.long	0
	.long	1070596096
	.align 8
.LC21:
	.long	0
	.long	1072693248
	.align 8
.LC22:
	.long	0
	.long	1093567616
	.align 16
.LC26:
	.long	-1
	.long	2147483647
	.long	0
	.long	0
	.align 8
.LC31:
	.long	0
	.long	1083129856
	.def	__main;	.scl	2;	.type	32;	.endef
	.def	__gxx_personality_seh0;	.scl	2;	.type	32;	.endef
	.ident	"GCC: (Rev5, Built by MSYS2 project) 16.1.0"
	.def	memmove;	.scl	2;	.type	32;	.endef
	.def	_Znwy;	.scl	2;	.type	32;	.endef
	.def	memcpy;	.scl	2;	.type	32;	.endef
	.def	_ZdlPvy;	.scl	2;	.type	32;	.endef
	.def	_ZNSolsEi;	.scl	2;	.type	32;	.endef
	.def	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_x;	.scl	2;	.type	32;	.endef
	.def	_ZNSo9_M_insertIdEERSoT_;	.scl	2;	.type	32;	.endef
	.def	_ZNSo3putEc;	.scl	2;	.type	32;	.endef
	.def	_ZSt20__throw_length_errorPKc;	.scl	2;	.type	32;	.endef
	.def	MPI_Init;	.scl	2;	.type	32;	.endef
	.def	MPI_Comm_rank;	.scl	2;	.type	32;	.endef
	.def	MPI_Comm_size;	.scl	2;	.type	32;	.endef
	.def	strlen;	.scl	2;	.type	32;	.endef
	.def	_ZNSt8ios_baseC2Ev;	.scl	2;	.type	32;	.endef
	.def	_ZNSt9basic_iosIcSt11char_traitsIcEE4initEPSt15basic_streambufIcS1_E;	.scl	2;	.type	32;	.endef
	.def	_ZNSt13basic_filebufIcSt11char_traitsIcEEC1Ev;	.scl	2;	.type	32;	.endef
	.def	_ZNSt13basic_filebufIcSt11char_traitsIcEE4openEPKcSt13_Ios_Openmode;	.scl	2;	.type	32;	.endef
	.def	_ZNSt9basic_iosIcSt11char_traitsIcEE5clearESt12_Ios_Iostate;	.scl	2;	.type	32;	.endef
	.def	memset;	.scl	2;	.type	32;	.endef
	.def	MPI_Bcast;	.scl	2;	.type	32;	.endef
	.def	MPI_Barrier;	.scl	2;	.type	32;	.endef
	.def	MPI_Wtime;	.scl	2;	.type	32;	.endef
	.def	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERyy;	.scl	2;	.type	32;	.endef
	.def	_ZNSt14basic_ofstreamIcSt11char_traitsIcEE5closeEv;	.scl	2;	.type	32;	.endef
	.def	MPI_Finalize;	.scl	2;	.type	32;	.endef
	.def	_ZNSt13basic_filebufIcSt11char_traitsIcEE5closeEv;	.scl	2;	.type	32;	.endef
	.def	_ZNSt12__basic_fileIcED1Ev;	.scl	2;	.type	32;	.endef
	.def	_ZNSt6localeD1Ev;	.scl	2;	.type	32;	.endef
	.def	_ZNSt8ios_baseD2Ev;	.scl	2;	.type	32;	.endef
	.def	_ZNSt6chrono3_V212system_clock3nowEv;	.scl	2;	.type	32;	.endef
	.def	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEyyPKcy;	.scl	2;	.type	32;	.endef
	.def	strtol;	.scl	2;	.type	32;	.endef
	.def	_ZNSt6localeC1Ev;	.scl	2;	.type	32;	.endef
	.def	_ZNSt7__cxx1115basic_stringbufIcSt11char_traitsIcESaIcEE7_M_syncEPcyy;	.scl	2;	.type	32;	.endef
	.def	_ZSt7getlineIcSt11char_traitsIcESaIcEERSt13basic_istreamIT_T0_ES7_RNSt7__cxx1112basic_stringIS4_S5_T1_EES4_;	.scl	2;	.type	32;	.endef
	.def	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc;	.scl	2;	.type	32;	.endef
	.def	_ZNSt14basic_ofstreamIcSt11char_traitsIcEED1Ev;	.scl	2;	.type	32;	.endef
	.def	_Unwind_Resume;	.scl	2;	.type	32;	.endef
	.def	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv;	.scl	2;	.type	32;	.endef
	.def	_ZSt19__throw_logic_errorPKc;	.scl	2;	.type	32;	.endef
	.def	_ZNSt7__cxx1118basic_stringstreamIcSt11char_traitsIcESaIcEED1Ev;	.scl	2;	.type	32;	.endef
	.def	_ZSt24__throw_invalid_argumentPKc;	.scl	2;	.type	32;	.endef
	.def	_ZSt20__throw_out_of_rangePKc;	.scl	2;	.type	32;	.endef
	.def	_ZNSt13basic_filebufIcSt11char_traitsIcEED1Ev;	.scl	2;	.type	32;	.endef
	.def	__cxa_begin_catch;	.scl	2;	.type	32;	.endef
	.def	__cxa_end_catch;	.scl	2;	.type	32;	.endef
	.section	.rdata$.refptr._ZSt4cout, "dr"
	.p2align	3, 0
	.globl	.refptr._ZSt4cout
	.linkonce	discard
.refptr._ZSt4cout:
	.quad	_ZSt4cout
	.section	.rdata$.refptr._ZTVSt13basic_filebufIcSt11char_traitsIcEE, "dr"
	.p2align	3, 0
	.globl	.refptr._ZTVSt13basic_filebufIcSt11char_traitsIcEE
	.linkonce	discard
.refptr._ZTVSt13basic_filebufIcSt11char_traitsIcEE:
	.quad	_ZTVSt13basic_filebufIcSt11char_traitsIcEE
	.section	.rdata$.refptr._ZTVSt14basic_ifstreamIcSt11char_traitsIcEE, "dr"
	.p2align	3, 0
	.globl	.refptr._ZTVSt14basic_ifstreamIcSt11char_traitsIcEE
	.linkonce	discard
.refptr._ZTVSt14basic_ifstreamIcSt11char_traitsIcEE:
	.quad	_ZTVSt14basic_ifstreamIcSt11char_traitsIcEE
	.section	.rdata$.refptr._ZTTSt14basic_ifstreamIcSt11char_traitsIcEE, "dr"
	.p2align	3, 0
	.globl	.refptr._ZTTSt14basic_ifstreamIcSt11char_traitsIcEE
	.linkonce	discard
.refptr._ZTTSt14basic_ifstreamIcSt11char_traitsIcEE:
	.quad	_ZTTSt14basic_ifstreamIcSt11char_traitsIcEE
	.section	.rdata$.refptr._ZTVSt14basic_ofstreamIcSt11char_traitsIcEE, "dr"
	.p2align	3, 0
	.globl	.refptr._ZTVSt14basic_ofstreamIcSt11char_traitsIcEE
	.linkonce	discard
.refptr._ZTVSt14basic_ofstreamIcSt11char_traitsIcEE:
	.quad	_ZTVSt14basic_ofstreamIcSt11char_traitsIcEE
	.section	.rdata$.refptr._ZTTSt14basic_ofstreamIcSt11char_traitsIcEE, "dr"
	.p2align	3, 0
	.globl	.refptr._ZTTSt14basic_ofstreamIcSt11char_traitsIcEE
	.linkonce	discard
.refptr._ZTTSt14basic_ofstreamIcSt11char_traitsIcEE:
	.quad	_ZTTSt14basic_ofstreamIcSt11char_traitsIcEE
	.section	.rdata$.refptr._ZTVNSt7__cxx1115basic_stringbufIcSt11char_traitsIcESaIcEEE, "dr"
	.p2align	3, 0
	.globl	.refptr._ZTVNSt7__cxx1115basic_stringbufIcSt11char_traitsIcESaIcEEE
	.linkonce	discard
.refptr._ZTVNSt7__cxx1115basic_stringbufIcSt11char_traitsIcESaIcEEE:
	.quad	_ZTVNSt7__cxx1115basic_stringbufIcSt11char_traitsIcESaIcEEE
	.section	.rdata$.refptr._ZTTNSt7__cxx1118basic_stringstreamIcSt11char_traitsIcESaIcEEE, "dr"
	.p2align	3, 0
	.globl	.refptr._ZTTNSt7__cxx1118basic_stringstreamIcSt11char_traitsIcESaIcEEE
	.linkonce	discard
.refptr._ZTTNSt7__cxx1118basic_stringstreamIcSt11char_traitsIcESaIcEEE:
	.quad	_ZTTNSt7__cxx1118basic_stringstreamIcSt11char_traitsIcESaIcEEE
	.section	.rdata$.refptr._ZTVSt9basic_iosIcSt11char_traitsIcEE, "dr"
	.p2align	3, 0
	.globl	.refptr._ZTVSt9basic_iosIcSt11char_traitsIcEE
	.linkonce	discard
.refptr._ZTVSt9basic_iosIcSt11char_traitsIcEE:
	.quad	_ZTVSt9basic_iosIcSt11char_traitsIcEE
	.section	.rdata$.refptr._ZTVNSt7__cxx1118basic_stringstreamIcSt11char_traitsIcESaIcEEE, "dr"
	.p2align	3, 0
	.globl	.refptr._ZTVNSt7__cxx1118basic_stringstreamIcSt11char_traitsIcESaIcEEE
	.linkonce	discard
.refptr._ZTVNSt7__cxx1118basic_stringstreamIcSt11char_traitsIcESaIcEEE:
	.quad	_ZTVNSt7__cxx1118basic_stringstreamIcSt11char_traitsIcESaIcEEE
	.section	.rdata$.refptr._ZTVSt15basic_streambufIcSt11char_traitsIcEE, "dr"
	.p2align	3, 0
	.globl	.refptr._ZTVSt15basic_streambufIcSt11char_traitsIcEE
	.linkonce	discard
.refptr._ZTVSt15basic_streambufIcSt11char_traitsIcEE:
	.quad	_ZTVSt15basic_streambufIcSt11char_traitsIcEE
