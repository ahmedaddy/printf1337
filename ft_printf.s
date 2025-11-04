	.text
	.file	"ft_printf.c"
	.globl	ft_printf                       # -- Begin function ft_printf
	.p2align	4, 0x90
	.type	ft_printf,@function
ft_printf:                              # @ft_printf
	.cfi_startproc
# %bb.0:
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset %rbp, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register %rbp
	subq	$400, %rsp                      # imm = 0x190
	movaps	%xmm7, -400(%rbp)               # 16-byte Spill
	movaps	%xmm6, -384(%rbp)               # 16-byte Spill
	movaps	%xmm5, -368(%rbp)               # 16-byte Spill
	movaps	%xmm4, -352(%rbp)               # 16-byte Spill
	movaps	%xmm3, -336(%rbp)               # 16-byte Spill
	movaps	%xmm2, -320(%rbp)               # 16-byte Spill
	movaps	%xmm1, -304(%rbp)               # 16-byte Spill
	movaps	%xmm0, -288(%rbp)               # 16-byte Spill
	movq	%r9, -272(%rbp)                 # 8-byte Spill
	movq	%r8, -264(%rbp)                 # 8-byte Spill
	movq	%rcx, -256(%rbp)                # 8-byte Spill
	movq	%rdx, -248(%rbp)                # 8-byte Spill
	movq	%rsi, -240(%rbp)                # 8-byte Spill
	movq	%rdi, -232(%rbp)                # 8-byte Spill
	testb	%al, %al
	je	.LBB0_8
# %bb.7:
	movaps	-400(%rbp), %xmm0               # 16-byte Reload
	movaps	-384(%rbp), %xmm1               # 16-byte Reload
	movaps	-368(%rbp), %xmm2               # 16-byte Reload
	movaps	-352(%rbp), %xmm3               # 16-byte Reload
	movaps	-336(%rbp), %xmm4               # 16-byte Reload
	movaps	-320(%rbp), %xmm5               # 16-byte Reload
	movaps	-304(%rbp), %xmm6               # 16-byte Reload
	movaps	-288(%rbp), %xmm7               # 16-byte Reload
	movaps	%xmm7, -176(%rbp)
	movaps	%xmm6, -160(%rbp)
	movaps	%xmm5, -144(%rbp)
	movaps	%xmm4, -128(%rbp)
	movaps	%xmm3, -112(%rbp)
	movaps	%xmm2, -96(%rbp)
	movaps	%xmm1, -80(%rbp)
	movaps	%xmm0, -64(%rbp)
.LBB0_8:
	movq	-232(%rbp), %rax                # 8-byte Reload
	movq	-240(%rbp), %rcx                # 8-byte Reload
	movq	-248(%rbp), %rdx                # 8-byte Reload
	movq	-256(%rbp), %rsi                # 8-byte Reload
	movq	-264(%rbp), %rdi                # 8-byte Reload
	movq	-272(%rbp), %r8                 # 8-byte Reload
	movq	%r8, -184(%rbp)
	movq	%rdi, -192(%rbp)
	movq	%rsi, -200(%rbp)
	movq	%rdx, -208(%rbp)
	movq	%rcx, -216(%rbp)
	movq	%rax, -8(%rbp)
	movl	$0, -36(%rbp)
	leaq	-32(%rbp), %rax
	leaq	-224(%rbp), %rcx
	movq	%rcx, 16(%rax)
	leaq	16(%rbp), %rcx
	movq	%rcx, 8(%rax)
	movl	$48, 4(%rax)
	movl	$8, (%rax)
.LBB0_1:                                # =>This Inner Loop Header: Depth=1
	movq	-8(%rbp), %rax
	cmpb	$0, (%rax)
	je	.LBB0_6
# %bb.2:                                #   in Loop: Header=BB0_1 Depth=1
	movq	-8(%rbp), %rax
	movsbl	(%rax), %eax
	cmpl	$37, %eax
	jne	.LBB0_4
# %bb.3:                                #   in Loop: Header=BB0_1 Depth=1
	movq	-8(%rbp), %rax
	addq	$1, %rax
	movq	%rax, -8(%rbp)
	movq	-8(%rbp), %rax
	movb	(%rax), %al
	leaq	-32(%rbp), %rsi
	movl	-36(%rbp), %edx
	movsbl	%al, %edi
	callq	ft_check
	movl	%eax, -36(%rbp)
	jmp	.LBB0_5
.LBB0_4:                                #   in Loop: Header=BB0_1 Depth=1
	movq	-8(%rbp), %rax
	movsbl	(%rax), %edi
	callq	ft_putchar
	addl	-36(%rbp), %eax
	movl	%eax, -36(%rbp)
.LBB0_5:                                #   in Loop: Header=BB0_1 Depth=1
	movq	-8(%rbp), %rax
	addq	$1, %rax
	movq	%rax, -8(%rbp)
	jmp	.LBB0_1
.LBB0_6:
	movl	-36(%rbp), %eax
	addq	$400, %rsp                      # imm = 0x190
	popq	%rbp
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end0:
	.size	ft_printf, .Lfunc_end0-ft_printf
	.cfi_endproc
                                        # -- End function
	.p2align	4, 0x90                         # -- Begin function ft_check
	.type	ft_check,@function
ft_check:                               # @ft_check
	.cfi_startproc
# %bb.0:
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset %rbp, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register %rbp
	subq	$192, %rsp
	movb	%dil, %al
	movb	%al, -1(%rbp)
	movq	%rsi, -16(%rbp)
	movl	%edx, -20(%rbp)
	movsbl	-1(%rbp), %eax
	cmpl	$100, %eax
	je	.LBB1_2
# %bb.1:
	movsbl	-1(%rbp), %eax
	cmpl	$105, %eax
	jne	.LBB1_6
.LBB1_2:
	movq	-16(%rbp), %rax
	movq	%rax, -32(%rbp)                 # 8-byte Spill
	movl	(%rax), %eax
	movl	%eax, -24(%rbp)                 # 4-byte Spill
	cmpl	$40, %eax
	ja	.LBB1_4
# %bb.3:
	movq	-32(%rbp), %rcx                 # 8-byte Reload
	movl	-24(%rbp), %edx                 # 4-byte Reload
	movslq	%edx, %rax
	addq	16(%rcx), %rax
	addl	$8, %edx
	movl	%edx, (%rcx)
	movq	%rax, -40(%rbp)                 # 8-byte Spill
	jmp	.LBB1_5
.LBB1_4:
	movq	-32(%rbp), %rcx                 # 8-byte Reload
	movq	8(%rcx), %rdx
	movq	%rdx, %rax
	addq	$8, %rdx
	movq	%rdx, 8(%rcx)
	movq	%rax, -40(%rbp)                 # 8-byte Spill
.LBB1_5:
	movq	-40(%rbp), %rax                 # 8-byte Reload
	movl	(%rax), %edi
	callq	ft_putnbr
	addl	-20(%rbp), %eax
	movl	%eax, -20(%rbp)
.LBB1_6:
	movsbl	-1(%rbp), %eax
	cmpl	$117, %eax
	jne	.LBB1_11
# %bb.7:
	movq	-16(%rbp), %rax
	movq	%rax, -56(%rbp)                 # 8-byte Spill
	movl	(%rax), %eax
	movl	%eax, -44(%rbp)                 # 4-byte Spill
	cmpl	$40, %eax
	ja	.LBB1_9
# %bb.8:
	movq	-56(%rbp), %rcx                 # 8-byte Reload
	movl	-44(%rbp), %edx                 # 4-byte Reload
	movslq	%edx, %rax
	addq	16(%rcx), %rax
	addl	$8, %edx
	movl	%edx, (%rcx)
	movq	%rax, -64(%rbp)                 # 8-byte Spill
	jmp	.LBB1_10
.LBB1_9:
	movq	-56(%rbp), %rcx                 # 8-byte Reload
	movq	8(%rcx), %rdx
	movq	%rdx, %rax
	addq	$8, %rdx
	movq	%rdx, 8(%rcx)
	movq	%rax, -64(%rbp)                 # 8-byte Spill
.LBB1_10:
	movq	-64(%rbp), %rax                 # 8-byte Reload
	movl	(%rax), %edi
	callq	ft_putnbr_unsigned
	addl	-20(%rbp), %eax
	movl	%eax, -20(%rbp)
.LBB1_11:
	movsbl	-1(%rbp), %eax
	cmpl	$115, %eax
	jne	.LBB1_16
# %bb.12:
	movq	-16(%rbp), %rax
	movq	%rax, -80(%rbp)                 # 8-byte Spill
	movl	(%rax), %eax
	movl	%eax, -68(%rbp)                 # 4-byte Spill
	cmpl	$40, %eax
	ja	.LBB1_14
# %bb.13:
	movq	-80(%rbp), %rcx                 # 8-byte Reload
	movl	-68(%rbp), %edx                 # 4-byte Reload
	movslq	%edx, %rax
	addq	16(%rcx), %rax
	addl	$8, %edx
	movl	%edx, (%rcx)
	movq	%rax, -88(%rbp)                 # 8-byte Spill
	jmp	.LBB1_15
.LBB1_14:
	movq	-80(%rbp), %rcx                 # 8-byte Reload
	movq	8(%rcx), %rdx
	movq	%rdx, %rax
	addq	$8, %rdx
	movq	%rdx, 8(%rcx)
	movq	%rax, -88(%rbp)                 # 8-byte Spill
.LBB1_15:
	movq	-88(%rbp), %rax                 # 8-byte Reload
	movq	(%rax), %rdi
	callq	ft_putstr
	addl	-20(%rbp), %eax
	movl	%eax, -20(%rbp)
.LBB1_16:
	movsbl	-1(%rbp), %eax
	cmpl	$120, %eax
	jne	.LBB1_21
# %bb.17:
	movq	-16(%rbp), %rax
	movq	%rax, -104(%rbp)                # 8-byte Spill
	movl	(%rax), %eax
	movl	%eax, -92(%rbp)                 # 4-byte Spill
	cmpl	$40, %eax
	ja	.LBB1_19
# %bb.18:
	movq	-104(%rbp), %rcx                # 8-byte Reload
	movl	-92(%rbp), %edx                 # 4-byte Reload
	movslq	%edx, %rax
	addq	16(%rcx), %rax
	addl	$8, %edx
	movl	%edx, (%rcx)
	movq	%rax, -112(%rbp)                # 8-byte Spill
	jmp	.LBB1_20
.LBB1_19:
	movq	-104(%rbp), %rcx                # 8-byte Reload
	movq	8(%rcx), %rdx
	movq	%rdx, %rax
	addq	$8, %rdx
	movq	%rdx, 8(%rcx)
	movq	%rax, -112(%rbp)                # 8-byte Spill
.LBB1_20:
	movq	-112(%rbp), %rax                # 8-byte Reload
	movl	(%rax), %edi
	movabsq	$.L.str.2, %rsi
	callq	ft_hexadecimal
	addl	-20(%rbp), %eax
	movl	%eax, -20(%rbp)
.LBB1_21:
	movsbl	-1(%rbp), %eax
	cmpl	$88, %eax
	jne	.LBB1_26
# %bb.22:
	movq	-16(%rbp), %rax
	movq	%rax, -128(%rbp)                # 8-byte Spill
	movl	(%rax), %eax
	movl	%eax, -116(%rbp)                # 4-byte Spill
	cmpl	$40, %eax
	ja	.LBB1_24
# %bb.23:
	movq	-128(%rbp), %rcx                # 8-byte Reload
	movl	-116(%rbp), %edx                # 4-byte Reload
	movslq	%edx, %rax
	addq	16(%rcx), %rax
	addl	$8, %edx
	movl	%edx, (%rcx)
	movq	%rax, -136(%rbp)                # 8-byte Spill
	jmp	.LBB1_25
.LBB1_24:
	movq	-128(%rbp), %rcx                # 8-byte Reload
	movq	8(%rcx), %rdx
	movq	%rdx, %rax
	addq	$8, %rdx
	movq	%rdx, 8(%rcx)
	movq	%rax, -136(%rbp)                # 8-byte Spill
.LBB1_25:
	movq	-136(%rbp), %rax                # 8-byte Reload
	movl	(%rax), %edi
	movabsq	$.L.str.3, %rsi
	callq	ft_hexadecimal
	addl	-20(%rbp), %eax
	movl	%eax, -20(%rbp)
.LBB1_26:
	movsbl	-1(%rbp), %eax
	cmpl	$99, %eax
	jne	.LBB1_31
# %bb.27:
	movq	-16(%rbp), %rax
	movq	%rax, -152(%rbp)                # 8-byte Spill
	movl	(%rax), %eax
	movl	%eax, -140(%rbp)                # 4-byte Spill
	cmpl	$40, %eax
	ja	.LBB1_29
# %bb.28:
	movq	-152(%rbp), %rcx                # 8-byte Reload
	movl	-140(%rbp), %edx                # 4-byte Reload
	movslq	%edx, %rax
	addq	16(%rcx), %rax
	addl	$8, %edx
	movl	%edx, (%rcx)
	movq	%rax, -160(%rbp)                # 8-byte Spill
	jmp	.LBB1_30
.LBB1_29:
	movq	-152(%rbp), %rcx                # 8-byte Reload
	movq	8(%rcx), %rdx
	movq	%rdx, %rax
	addq	$8, %rdx
	movq	%rdx, 8(%rcx)
	movq	%rax, -160(%rbp)                # 8-byte Spill
.LBB1_30:
	movq	-160(%rbp), %rax                # 8-byte Reload
	movl	(%rax), %eax
                                        # kill: def $al killed $al killed $eax
	movsbl	%al, %edi
	callq	ft_putchar
	addl	-20(%rbp), %eax
	movl	%eax, -20(%rbp)
.LBB1_31:
	movsbl	-1(%rbp), %eax
	cmpl	$112, %eax
	jne	.LBB1_36
# %bb.32:
	movq	-16(%rbp), %rax
	movq	%rax, -176(%rbp)                # 8-byte Spill
	movl	(%rax), %eax
	movl	%eax, -164(%rbp)                # 4-byte Spill
	cmpl	$40, %eax
	ja	.LBB1_34
# %bb.33:
	movq	-176(%rbp), %rcx                # 8-byte Reload
	movl	-164(%rbp), %edx                # 4-byte Reload
	movslq	%edx, %rax
	addq	16(%rcx), %rax
	addl	$8, %edx
	movl	%edx, (%rcx)
	movq	%rax, -184(%rbp)                # 8-byte Spill
	jmp	.LBB1_35
.LBB1_34:
	movq	-176(%rbp), %rcx                # 8-byte Reload
	movq	8(%rcx), %rdx
	movq	%rdx, %rax
	addq	$8, %rdx
	movq	%rdx, 8(%rcx)
	movq	%rax, -184(%rbp)                # 8-byte Spill
.LBB1_35:
	movq	-184(%rbp), %rax                # 8-byte Reload
	movq	(%rax), %rdi
	movabsq	$.L.str.2, %rsi
	callq	ft_ptr
	addl	-20(%rbp), %eax
	movl	%eax, -20(%rbp)
.LBB1_36:
	movsbl	-1(%rbp), %eax
	cmpl	$37, %eax
	jne	.LBB1_38
# %bb.37:
	movl	$37, %edi
	callq	ft_putchar
	addl	-20(%rbp), %eax
	movl	%eax, -20(%rbp)
.LBB1_38:
	movl	-20(%rbp), %eax
	addq	$192, %rsp
	popq	%rbp
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end1:
	.size	ft_check, .Lfunc_end1-ft_check
	.cfi_endproc
                                        # -- End function
	.globl	main                            # -- Begin function main
	.p2align	4, 0x90
	.type	main,@function
main:                                   # @main
	.cfi_startproc
# %bb.0:
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset %rbp, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register %rbp
	subq	$32, %rsp
	movabsq	$.L.str, %rdi
	movl	$1, %esi
	movl	$2, %edx
	movabsq	$.L.str.1, %rcx
	movl	$97, %r8d
	movl	$5, %r9d
	movl	$6, (%rsp)
	movl	$7, 8(%rsp)
	movl	$8, 16(%rsp)
	movb	$0, %al
	callq	ft_printf
	xorl	%eax, %eax
	addq	$32, %rsp
	popq	%rbp
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end2:
	.size	main, .Lfunc_end2-main
	.cfi_endproc
                                        # -- End function
	.type	.L.str,@object                  # @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"ahmed %d, %d, %s, %c, %d, %d, %d, %d, %d\n"
	.size	.L.str, 42

	.type	.L.str.1,@object                # @.str.1
.L.str.1:
	.asciz	"a"
	.size	.L.str.1, 2

	.type	.L.str.2,@object                # @.str.2
.L.str.2:
	.asciz	"0123456789abcdef"
	.size	.L.str.2, 17

	.type	.L.str.3,@object                # @.str.3
.L.str.3:
	.asciz	"0123456789ABCDEF"
	.size	.L.str.3, 17

	.ident	"Ubuntu clang version 12.0.1-19ubuntu3"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym ft_printf
	.addrsig_sym ft_check
	.addrsig_sym ft_putchar
	.addrsig_sym ft_putnbr
	.addrsig_sym ft_putnbr_unsigned
	.addrsig_sym ft_putstr
	.addrsig_sym ft_hexadecimal
	.addrsig_sym ft_ptr
