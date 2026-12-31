	.section	.rodata.cst4,"aM",@progbits,4
	.p2align	2, 0x0                          # -- Begin function t_send
.LCPI0_0:
	.long	0x40400000                      # float 3
	.section	.rodata.cst8,"aM",@progbits,8
	.p2align	3, 0x0
.LCPI0_1:
	.quad	0x4000000000000000              # double 2
	.text
	.globl	t_send
	.p2align	4
	.type	t_send,@function
t_send:                                 # @t_send
	.cfi_startproc
# %bb.0:
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset %rbp, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register %rbp
	subq	$144, %rsp
	movq	%rdi, -8(%rbp)
	movq	-8(%rbp), %rdi
	leaq	".objc_selector_v_v160:8"(%rip), %rsi
	callq	objc_msgSend@PLT
	movq	-8(%rbp), %rdi
	leaq	".objc_selector_i_i160:8"(%rip), %rsi
	callq	objc_msgSend@PLT
	movslq	%eax, %rdi
	callq	t_use_int@PLT
	movq	-8(%rbp), %rdi
	leaq	".objc_selector_ll_q160:8"(%rip), %rsi
	callq	objc_msgSend@PLT
	movq	%rax, %rdi
	callq	t_use_int@PLT
	movq	-8(%rbp), %rax
	movq	%rax, -72(%rbp)                 # 8-byte Spill
	xorps	%xmm0, %xmm0
	cmpq	$0, %rax
	movss	%xmm0, -60(%rbp)                # 4-byte Spill
	je	.LBB0_2
# %bb.1:
	movq	-72(%rbp), %rdi                 # 8-byte Reload
	leaq	".objc_selector_f_f160:8"(%rip), %rsi
	callq	objc_msgSend@PLT
	movss	%xmm0, -60(%rbp)                # 4-byte Spill
.LBB0_2:
	movss	-60(%rbp), %xmm0                # 4-byte Reload
                                        # xmm0 = mem[0],zero,zero,zero
	cvttss2si	%xmm0, %rdi
	callq	t_use_int@PLT
	movq	-8(%rbp), %rax
	movq	%rax, -88(%rbp)                 # 8-byte Spill
	xorps	%xmm0, %xmm0
	cmpq	$0, %rax
	movsd	%xmm0, -80(%rbp)                # 8-byte Spill
	je	.LBB0_4
# %bb.3:
	movq	-88(%rbp), %rdi                 # 8-byte Reload
	leaq	".objc_selector_d_d160:8"(%rip), %rsi
	callq	objc_msgSend@PLT
	movsd	%xmm0, -80(%rbp)                # 8-byte Spill
.LBB0_4:
	movsd	-80(%rbp), %xmm0                # 8-byte Reload
                                        # xmm0 = mem[0],zero
	cvttsd2si	%xmm0, %rdi
	callq	t_use_int@PLT
	movq	-8(%rbp), %rax
	movq	%rax, -112(%rbp)                # 8-byte Spill
	fldz
	testq	%rax, %rax
	fstpt	-100(%rbp)                      # 10-byte Folded Spill
	je	.LBB0_6
	jmp	.LBB0_5
.LBB0_5:
	movq	-112(%rbp), %rdi                # 8-byte Reload
	leaq	".objc_selector_ld_D160:8"(%rip), %rsi
	callq	objc_msgSend_fpret@PLT
	fstpt	-100(%rbp)                      # 10-byte Folded Spill
.LBB0_6:
	fldt	-100(%rbp)                      # 10-byte Folded Reload
	fstpt	t_ld(%rip)
	movq	-8(%rbp), %rdi
	leaq	".objc_selector_o_160:8"(%rip), %rsi
	callq	objc_msgSend@PLT
	movq	%rax, %rdi
	callq	t_use@PLT
	movq	-8(%rbp), %rax
	movq	%rax, -120(%rbp)                # 8-byte Spill
	cmpq	$0, %rax
	je	.LBB0_8
# %bb.7:
	movq	-120(%rbp), %rdi                # 8-byte Reload
	leaq	".objc_selector_small_{?=ii}160:8"(%rip), %rsi
	callq	objc_msgSend@PLT
	movq	%rax, -16(%rbp)
	jmp	.LBB0_9
.LBB0_8:
	leaq	-16(%rbp), %rdi
	xorl	%esi, %esi
	movl	$8, %edx
	callq	memset@PLT
.LBB0_9:
	movslq	-16(%rbp), %rdi
	callq	t_use_int@PLT
	movq	-8(%rbp), %rax
	movq	%rax, -128(%rbp)                # 8-byte Spill
	cmpq	$0, %rax
	je	.LBB0_11
# %bb.10:
	movq	-128(%rbp), %rsi                # 8-byte Reload
	leaq	-56(%rbp), %rdi
	leaq	".objc_selector_big_{?=qqqqq}160:8"(%rip), %rdx
	callq	objc_msgSend_stret@PLT
	jmp	.LBB0_12
.LBB0_11:
	leaq	-56(%rbp), %rdi
	xorl	%esi, %esi
	movl	$40, %edx
	callq	memset@PLT
.LBB0_12:
	movq	-24(%rbp), %rdi
	callq	t_use_int@PLT
	movq	-8(%rbp), %rdi
	leaq	".objc_selector_add:to:_i240:8i16i20"(%rip), %rsi
	movl	$1, %edx
	movl	$2, %ecx
	callq	objc_msgSend@PLT
	movslq	%eax, %rdi
	callq	t_use_int@PLT
	movq	-8(%rbp), %rax
	movq	%rax, -144(%rbp)                # 8-byte Spill
	xorps	%xmm0, %xmm0
	cmpq	$0, %rax
	movsd	%xmm0, -136(%rbp)               # 8-byte Spill
	je	.LBB0_14
# %bb.13:
	movq	-144(%rbp), %rdi                # 8-byte Reload
	leaq	".objc_selector_mix:short:float:ptr:_d360:8c16s20f24^v28"(%rip), %rsi
	movl	$99, %edx
	movl	$2, %ecx
	movss	.LCPI0_0(%rip), %xmm0           # xmm0 = [3.0E+0,0.0E+0,0.0E+0,0.0E+0]
	xorl	%eax, %eax
	movl	%eax, %r8d
	callq	objc_msgSend@PLT
	movsd	%xmm0, -136(%rbp)               # 8-byte Spill
.LBB0_14:
	movsd	-136(%rbp), %xmm0               # 8-byte Reload
                                        # xmm0 = mem[0],zero
	cvttsd2si	%xmm0, %rdi
	callq	t_use_int@PLT
	movq	-8(%rbp), %rdi
	movq	-8(%rbp), %rdx
	movq	-8(%rbp), %r8
	leaq	".objc_selector_log:_v240:816"(%rip), %rsi
	movl	$1, %ecx
	movsd	.LCPI0_1(%rip), %xmm0           # xmm0 = [2.0E+0,0.0E+0]
	movb	$1, %al
	callq	objc_msgSend@PLT
	movq	._OBJC_REF_CLASS_Foo@GOTPCREL(%rip), %rax
	movq	(%rax), %rdi
	leaq	".objc_selector_make_160:8"(%rip), %rsi
	callq	objc_msgSend@PLT
	movq	%rax, %rdi
	callq	t_use@PLT
	xorl	%eax, %eax
	movl	%eax, %edi
	leaq	".objc_selector_o_160:8"(%rip), %rsi
	callq	objc_msgSend@PLT
	movq	%rax, %rdi
	callq	t_use@PLT
	addq	$144, %rsp
	popq	%rbp
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end0:
	.size	t_send, .Lfunc_end0-t_send
	.cfi_endproc
                                        # -- End function
	.globl	t_send_id                       # -- Begin function t_send_id
	.p2align	4
	.type	t_send_id,@function
t_send_id:                              # @t_send_id
	.cfi_startproc
# %bb.0:
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset %rbp, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register %rbp
	subq	$16, %rsp
	movq	%rdi, -8(%rbp)
	movq	-8(%rbp), %rdi
	leaq	".objc_selector_o_160:8"(%rip), %rsi
	callq	objc_msgSend@PLT
	movq	%rax, %rdi
	callq	t_use@PLT
	addq	$16, %rsp
	popq	%rbp
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end1:
	.size	t_send_id, .Lfunc_end1-t_send_id
	.cfi_endproc
                                        # -- End function
	.section	.text..objcv2_load_function,"axG",@progbits,.objcv2_load_function,comdat
	.hidden	.objcv2_load_function           # -- Begin function .objcv2_load_function
	.weak	.objcv2_load_function
	.p2align	4
	.type	.objcv2_load_function,@function
.objcv2_load_function:                  # @.objcv2_load_function
	.cfi_startproc
# %bb.0:
	pushq	%rax
	.cfi_def_cfa_offset 16
	leaq	.objc_init(%rip), %rdi
	callq	__objc_load@PLT
	popq	%rax
	.cfi_def_cfa_offset 8
	retq
.Lfunc_end2:
	.size	.objcv2_load_function, .Lfunc_end2-.objcv2_load_function
	.cfi_endproc
                                        # -- End function
	.hidden	.objc_sel_name_v                # @.objc_sel_name_v
	.type	.objc_sel_name_v,@object
	.section	.rodata..objc_sel_name_v,"aG",@progbits,.objc_sel_name_v,comdat
	.weak	.objc_sel_name_v
.objc_sel_name_v:
	.asciz	"v"
	.size	.objc_sel_name_v, 2

	.hidden	".objc_sel_types_v160:8"        # @".objc_sel_types_v16\010:8"
	.type	".objc_sel_types_v160:8",@object
	.section	".rodata..objc_sel_types_v160:8","aG",@progbits,".objc_sel_types_v160:8",comdat
	.weak	".objc_sel_types_v160:8"
".objc_sel_types_v160:8":
	.asciz	"v16@0:8"
	.size	".objc_sel_types_v160:8", 8

	.hidden	".objc_selector_v_v160:8"       # @".objc_selector_v_v16\010:8"
	.type	".objc_selector_v_v160:8",@object
	.section	__objc_selectors,"awG",@progbits,".objc_selector_v_v160:8",comdat
	.weak	".objc_selector_v_v160:8"
	.p2align	3, 0x0
".objc_selector_v_v160:8":
	.quad	.objc_sel_name_v
	.quad	".objc_sel_types_v160:8"
	.size	".objc_selector_v_v160:8", 16

	.hidden	.objc_sel_name_i                # @.objc_sel_name_i
	.type	.objc_sel_name_i,@object
	.section	.rodata..objc_sel_name_i,"aG",@progbits,.objc_sel_name_i,comdat
	.weak	.objc_sel_name_i
.objc_sel_name_i:
	.asciz	"i"
	.size	.objc_sel_name_i, 2

	.hidden	".objc_sel_types_i160:8"        # @".objc_sel_types_i16\010:8"
	.type	".objc_sel_types_i160:8",@object
	.section	".rodata..objc_sel_types_i160:8","aG",@progbits,".objc_sel_types_i160:8",comdat
	.weak	".objc_sel_types_i160:8"
".objc_sel_types_i160:8":
	.asciz	"i16@0:8"
	.size	".objc_sel_types_i160:8", 8

	.hidden	".objc_selector_i_i160:8"       # @".objc_selector_i_i16\010:8"
	.type	".objc_selector_i_i160:8",@object
	.section	__objc_selectors,"awG",@progbits,".objc_selector_i_i160:8",comdat
	.weak	".objc_selector_i_i160:8"
	.p2align	3, 0x0
".objc_selector_i_i160:8":
	.quad	.objc_sel_name_i
	.quad	".objc_sel_types_i160:8"
	.size	".objc_selector_i_i160:8", 16

	.hidden	.objc_sel_name_ll               # @.objc_sel_name_ll
	.type	.objc_sel_name_ll,@object
	.section	.rodata..objc_sel_name_ll,"aG",@progbits,.objc_sel_name_ll,comdat
	.weak	.objc_sel_name_ll
.objc_sel_name_ll:
	.asciz	"ll"
	.size	.objc_sel_name_ll, 3

	.hidden	".objc_sel_types_q160:8"        # @".objc_sel_types_q16\010:8"
	.type	".objc_sel_types_q160:8",@object
	.section	".rodata..objc_sel_types_q160:8","aG",@progbits,".objc_sel_types_q160:8",comdat
	.weak	".objc_sel_types_q160:8"
".objc_sel_types_q160:8":
	.asciz	"q16@0:8"
	.size	".objc_sel_types_q160:8", 8

	.hidden	".objc_selector_ll_q160:8"      # @".objc_selector_ll_q16\010:8"
	.type	".objc_selector_ll_q160:8",@object
	.section	__objc_selectors,"awG",@progbits,".objc_selector_ll_q160:8",comdat
	.weak	".objc_selector_ll_q160:8"
	.p2align	3, 0x0
".objc_selector_ll_q160:8":
	.quad	.objc_sel_name_ll
	.quad	".objc_sel_types_q160:8"
	.size	".objc_selector_ll_q160:8", 16

	.hidden	.objc_sel_name_f                # @.objc_sel_name_f
	.type	.objc_sel_name_f,@object
	.section	.rodata..objc_sel_name_f,"aG",@progbits,.objc_sel_name_f,comdat
	.weak	.objc_sel_name_f
.objc_sel_name_f:
	.asciz	"f"
	.size	.objc_sel_name_f, 2

	.hidden	".objc_sel_types_f160:8"        # @".objc_sel_types_f16\010:8"
	.type	".objc_sel_types_f160:8",@object
	.section	".rodata..objc_sel_types_f160:8","aG",@progbits,".objc_sel_types_f160:8",comdat
	.weak	".objc_sel_types_f160:8"
".objc_sel_types_f160:8":
	.asciz	"f16@0:8"
	.size	".objc_sel_types_f160:8", 8

	.hidden	".objc_selector_f_f160:8"       # @".objc_selector_f_f16\010:8"
	.type	".objc_selector_f_f160:8",@object
	.section	__objc_selectors,"awG",@progbits,".objc_selector_f_f160:8",comdat
	.weak	".objc_selector_f_f160:8"
	.p2align	3, 0x0
".objc_selector_f_f160:8":
	.quad	.objc_sel_name_f
	.quad	".objc_sel_types_f160:8"
	.size	".objc_selector_f_f160:8", 16

	.hidden	.objc_sel_name_d                # @.objc_sel_name_d
	.type	.objc_sel_name_d,@object
	.section	.rodata..objc_sel_name_d,"aG",@progbits,.objc_sel_name_d,comdat
	.weak	.objc_sel_name_d
.objc_sel_name_d:
	.asciz	"d"
	.size	.objc_sel_name_d, 2

	.hidden	".objc_sel_types_d160:8"        # @".objc_sel_types_d16\010:8"
	.type	".objc_sel_types_d160:8",@object
	.section	".rodata..objc_sel_types_d160:8","aG",@progbits,".objc_sel_types_d160:8",comdat
	.weak	".objc_sel_types_d160:8"
".objc_sel_types_d160:8":
	.asciz	"d16@0:8"
	.size	".objc_sel_types_d160:8", 8

	.hidden	".objc_selector_d_d160:8"       # @".objc_selector_d_d16\010:8"
	.type	".objc_selector_d_d160:8",@object
	.section	__objc_selectors,"awG",@progbits,".objc_selector_d_d160:8",comdat
	.weak	".objc_selector_d_d160:8"
	.p2align	3, 0x0
".objc_selector_d_d160:8":
	.quad	.objc_sel_name_d
	.quad	".objc_sel_types_d160:8"
	.size	".objc_selector_d_d160:8", 16

	.hidden	.objc_sel_name_ld               # @.objc_sel_name_ld
	.type	.objc_sel_name_ld,@object
	.section	.rodata..objc_sel_name_ld,"aG",@progbits,.objc_sel_name_ld,comdat
	.weak	.objc_sel_name_ld
.objc_sel_name_ld:
	.asciz	"ld"
	.size	.objc_sel_name_ld, 3

	.hidden	".objc_sel_types_D160:8"        # @".objc_sel_types_D16\010:8"
	.type	".objc_sel_types_D160:8",@object
	.section	".rodata..objc_sel_types_D160:8","aG",@progbits,".objc_sel_types_D160:8",comdat
	.weak	".objc_sel_types_D160:8"
".objc_sel_types_D160:8":
	.asciz	"D16@0:8"
	.size	".objc_sel_types_D160:8", 8

	.hidden	".objc_selector_ld_D160:8"      # @".objc_selector_ld_D16\010:8"
	.type	".objc_selector_ld_D160:8",@object
	.section	__objc_selectors,"awG",@progbits,".objc_selector_ld_D160:8",comdat
	.weak	".objc_selector_ld_D160:8"
	.p2align	3, 0x0
".objc_selector_ld_D160:8":
	.quad	.objc_sel_name_ld
	.quad	".objc_sel_types_D160:8"
	.size	".objc_selector_ld_D160:8", 16

	.type	t_ld,@object                    # @t_ld
	.bss
	.globl	t_ld
	.p2align	4, 0x0
t_ld:
	.quad	0x0000000000000000              # x86_fp80 0
	.short	0x0000
	.zero	6
	.size	t_ld, 16

	.hidden	.objc_sel_name_o                # @.objc_sel_name_o
	.type	.objc_sel_name_o,@object
	.section	.rodata..objc_sel_name_o,"aG",@progbits,.objc_sel_name_o,comdat
	.weak	.objc_sel_name_o
.objc_sel_name_o:
	.asciz	"o"
	.size	.objc_sel_name_o, 2

	.hidden	".objc_sel_types_160:8"         # @".objc_sel_types_\0116\010:8"
	.type	".objc_sel_types_160:8",@object
	.section	".rodata..objc_sel_types_160:8","aG",@progbits,".objc_sel_types_160:8",comdat
	.weak	".objc_sel_types_160:8"
".objc_sel_types_160:8":
	.asciz	"@16@0:8"
	.size	".objc_sel_types_160:8", 8

	.hidden	".objc_selector_o_160:8"        # @".objc_selector_o_\0116\010:8"
	.type	".objc_selector_o_160:8",@object
	.section	__objc_selectors,"awG",@progbits,".objc_selector_o_160:8",comdat
	.weak	".objc_selector_o_160:8"
	.p2align	3, 0x0
".objc_selector_o_160:8":
	.quad	.objc_sel_name_o
	.quad	".objc_sel_types_160:8"
	.size	".objc_selector_o_160:8", 16

	.hidden	.objc_sel_name_small            # @.objc_sel_name_small
	.type	.objc_sel_name_small,@object
	.section	.rodata..objc_sel_name_small,"aG",@progbits,.objc_sel_name_small,comdat
	.weak	.objc_sel_name_small
.objc_sel_name_small:
	.asciz	"small"
	.size	.objc_sel_name_small, 6

	.hidden	".objc_sel_types_{?=ii}160:8"   # @".objc_sel_types_{?=ii}16\010:8"
	.type	".objc_sel_types_{?=ii}160:8",@object
	.section	".rodata..objc_sel_types_{?=ii}160:8","aG",@progbits,".objc_sel_types_{?=ii}160:8",comdat
	.weak	".objc_sel_types_{?=ii}160:8"
".objc_sel_types_{?=ii}160:8":
	.asciz	"{?=ii}16@0:8"
	.size	".objc_sel_types_{?=ii}160:8", 13

	.hidden	".objc_selector_small_{?=ii}160:8" # @".objc_selector_small_{?=ii}16\010:8"
	.type	".objc_selector_small_{?=ii}160:8",@object
	.section	__objc_selectors,"awG",@progbits,".objc_selector_small_{?=ii}160:8",comdat
	.weak	".objc_selector_small_{?=ii}160:8"
	.p2align	3, 0x0
".objc_selector_small_{?=ii}160:8":
	.quad	.objc_sel_name_small
	.quad	".objc_sel_types_{?=ii}160:8"
	.size	".objc_selector_small_{?=ii}160:8", 16

	.hidden	.objc_sel_name_big              # @.objc_sel_name_big
	.type	.objc_sel_name_big,@object
	.section	.rodata..objc_sel_name_big,"aG",@progbits,.objc_sel_name_big,comdat
	.weak	.objc_sel_name_big
.objc_sel_name_big:
	.asciz	"big"
	.size	.objc_sel_name_big, 4

	.hidden	".objc_sel_types_{?=qqqqq}160:8" # @".objc_sel_types_{?=qqqqq}16\010:8"
	.type	".objc_sel_types_{?=qqqqq}160:8",@object
	.section	".rodata..objc_sel_types_{?=qqqqq}160:8","aG",@progbits,".objc_sel_types_{?=qqqqq}160:8",comdat
	.weak	".objc_sel_types_{?=qqqqq}160:8"
".objc_sel_types_{?=qqqqq}160:8":
	.asciz	"{?=qqqqq}16@0:8"
	.size	".objc_sel_types_{?=qqqqq}160:8", 16

	.hidden	".objc_selector_big_{?=qqqqq}160:8" # @".objc_selector_big_{?=qqqqq}16\010:8"
	.type	".objc_selector_big_{?=qqqqq}160:8",@object
	.section	__objc_selectors,"awG",@progbits,".objc_selector_big_{?=qqqqq}160:8",comdat
	.weak	".objc_selector_big_{?=qqqqq}160:8"
	.p2align	3, 0x0
".objc_selector_big_{?=qqqqq}160:8":
	.quad	.objc_sel_name_big
	.quad	".objc_sel_types_{?=qqqqq}160:8"
	.size	".objc_selector_big_{?=qqqqq}160:8", 16

	.hidden	".objc_sel_name_add:to:"        # @".objc_sel_name_add:to:"
	.type	".objc_sel_name_add:to:",@object
	.section	".rodata..objc_sel_name_add:to:","aG",@progbits,".objc_sel_name_add:to:",comdat
	.weak	".objc_sel_name_add:to:"
".objc_sel_name_add:to:":
	.asciz	"add:to:"
	.size	".objc_sel_name_add:to:", 8

	.hidden	".objc_sel_types_i240:8i16i20"  # @".objc_sel_types_i24\010:8i16i20"
	.type	".objc_sel_types_i240:8i16i20",@object
	.section	".rodata..objc_sel_types_i240:8i16i20","aG",@progbits,".objc_sel_types_i240:8i16i20",comdat
	.weak	".objc_sel_types_i240:8i16i20"
".objc_sel_types_i240:8i16i20":
	.asciz	"i24@0:8i16i20"
	.size	".objc_sel_types_i240:8i16i20", 14

	.hidden	".objc_selector_add:to:_i240:8i16i20" # @".objc_selector_add:to:_i24\010:8i16i20"
	.type	".objc_selector_add:to:_i240:8i16i20",@object
	.section	__objc_selectors,"awG",@progbits,".objc_selector_add:to:_i240:8i16i20",comdat
	.weak	".objc_selector_add:to:_i240:8i16i20"
	.p2align	3, 0x0
".objc_selector_add:to:_i240:8i16i20":
	.quad	".objc_sel_name_add:to:"
	.quad	".objc_sel_types_i240:8i16i20"
	.size	".objc_selector_add:to:_i240:8i16i20", 16

	.hidden	".objc_sel_name_mix:short:float:ptr:" # @".objc_sel_name_mix:short:float:ptr:"
	.type	".objc_sel_name_mix:short:float:ptr:",@object
	.section	".rodata..objc_sel_name_mix:short:float:ptr:","aG",@progbits,".objc_sel_name_mix:short:float:ptr:",comdat
	.weak	".objc_sel_name_mix:short:float:ptr:"
	.p2align	4, 0x0
".objc_sel_name_mix:short:float:ptr:":
	.asciz	"mix:short:float:ptr:"
	.size	".objc_sel_name_mix:short:float:ptr:", 21

	.hidden	".objc_sel_types_d360:8c16s20f24^v28" # @".objc_sel_types_d36\010:8c16s20f24^v28"
	.type	".objc_sel_types_d360:8c16s20f24^v28",@object
	.section	".rodata..objc_sel_types_d360:8c16s20f24^v28","aG",@progbits,".objc_sel_types_d360:8c16s20f24^v28",comdat
	.weak	".objc_sel_types_d360:8c16s20f24^v28"
	.p2align	4, 0x0
".objc_sel_types_d360:8c16s20f24^v28":
	.asciz	"d36@0:8c16s20f24^v28"
	.size	".objc_sel_types_d360:8c16s20f24^v28", 21

	.hidden	".objc_selector_mix:short:float:ptr:_d360:8c16s20f24^v28" # @".objc_selector_mix:short:float:ptr:_d36\010:8c16s20f24^v28"
	.type	".objc_selector_mix:short:float:ptr:_d360:8c16s20f24^v28",@object
	.section	__objc_selectors,"awG",@progbits,".objc_selector_mix:short:float:ptr:_d360:8c16s20f24^v28",comdat
	.weak	".objc_selector_mix:short:float:ptr:_d360:8c16s20f24^v28"
	.p2align	3, 0x0
".objc_selector_mix:short:float:ptr:_d360:8c16s20f24^v28":
	.quad	".objc_sel_name_mix:short:float:ptr:"
	.quad	".objc_sel_types_d360:8c16s20f24^v28"
	.size	".objc_selector_mix:short:float:ptr:_d360:8c16s20f24^v28", 16

	.hidden	".objc_sel_name_log:"           # @".objc_sel_name_log:"
	.type	".objc_sel_name_log:",@object
	.section	".rodata..objc_sel_name_log:","aG",@progbits,".objc_sel_name_log:",comdat
	.weak	".objc_sel_name_log:"
".objc_sel_name_log:":
	.asciz	"log:"
	.size	".objc_sel_name_log:", 5

	.hidden	".objc_sel_types_v240:816"      # @".objc_sel_types_v24\010:8\0116"
	.type	".objc_sel_types_v240:816",@object
	.section	".rodata..objc_sel_types_v240:816","aG",@progbits,".objc_sel_types_v240:816",comdat
	.weak	".objc_sel_types_v240:816"
".objc_sel_types_v240:816":
	.asciz	"v24@0:8@16"
	.size	".objc_sel_types_v240:816", 11

	.hidden	".objc_selector_log:_v240:816"  # @".objc_selector_log:_v24\010:8\0116"
	.type	".objc_selector_log:_v240:816",@object
	.section	__objc_selectors,"awG",@progbits,".objc_selector_log:_v240:816",comdat
	.weak	".objc_selector_log:_v240:816"
	.p2align	3, 0x0
".objc_selector_log:_v240:816":
	.quad	".objc_sel_name_log:"
	.quad	".objc_sel_types_v240:816"
	.size	".objc_selector_log:_v240:816", 16

	.hidden	.objc_sel_name_make             # @.objc_sel_name_make
	.type	.objc_sel_name_make,@object
	.section	.rodata..objc_sel_name_make,"aG",@progbits,.objc_sel_name_make,comdat
	.weak	.objc_sel_name_make
.objc_sel_name_make:
	.asciz	"make"
	.size	.objc_sel_name_make, 5

	.hidden	".objc_selector_make_160:8"     # @".objc_selector_make_\0116\010:8"
	.type	".objc_selector_make_160:8",@object
	.section	__objc_selectors,"awG",@progbits,".objc_selector_make_160:8",comdat
	.weak	".objc_selector_make_160:8"
	.p2align	3, 0x0
".objc_selector_make_160:8":
	.quad	.objc_sel_name_make
	.quad	".objc_sel_types_160:8"
	.size	".objc_selector_make_160:8", 16

	.hidden	__start___objc_selectors
	.hidden	__stop___objc_selectors
	.hidden	__start___objc_classes
	.hidden	__stop___objc_classes
	.hidden	__start___objc_class_refs
	.hidden	__stop___objc_class_refs
	.hidden	__start___objc_cats
	.hidden	__stop___objc_cats
	.hidden	__start___objc_protocols
	.hidden	__stop___objc_protocols
	.hidden	__start___objc_protocol_refs
	.hidden	__stop___objc_protocol_refs
	.hidden	__start___objc_class_aliases
	.hidden	__stop___objc_class_aliases
	.hidden	__start___objc_constant_string
	.hidden	__stop___objc_constant_string
	.hidden	.objc_init                      # @.objc_init
	.type	.objc_init,@object
	.section	.data..objc_init,"awG",@progbits,.objc_init,comdat
	.weak	.objc_init
	.p2align	3, 0x0
.objc_init:
	.quad	0                               # 0x0
	.quad	__start___objc_selectors
	.quad	__stop___objc_selectors
	.quad	__start___objc_classes
	.quad	__stop___objc_classes
	.quad	__start___objc_class_refs
	.quad	__stop___objc_class_refs
	.quad	__start___objc_cats
	.quad	__stop___objc_cats
	.quad	__start___objc_protocols
	.quad	__stop___objc_protocols
	.quad	__start___objc_protocol_refs
	.quad	__stop___objc_protocol_refs
	.quad	__start___objc_class_aliases
	.quad	__stop___objc_class_aliases
	.quad	__start___objc_constant_string
	.quad	__stop___objc_constant_string
	.size	.objc_init, 136

	.hidden	.objc_ctor                      # @.objc_ctor
	.type	.objc_ctor,@object
	.section	.init_array,"awGR",@init_array,.objc_ctor,comdat,unique,1
	.weak	.objc_ctor
	.p2align	3, 0x0
.objc_ctor:
	.quad	.objcv2_load_function
	.size	.objc_ctor, 8

	.hidden	.objc_null_selector             # @.objc_null_selector
	.type	.objc_null_selector,@object
	.section	__objc_selectors,"awGR",@progbits,.objc_null_selector,comdat,unique,2
	.weak	.objc_null_selector
	.p2align	3, 0x0
.objc_null_selector:
	.zero	16
	.size	.objc_null_selector, 16

	.hidden	.objc_null_category             # @.objc_null_category
	.type	.objc_null_category,@object
	.section	__objc_cats,"awGR",@progbits,.objc_null_category,comdat,unique,3
	.weak	.objc_null_category
	.p2align	3, 0x0
.objc_null_category:
	.zero	56
	.size	.objc_null_category, 56

	.hidden	.objc_null_cls_init_ref         # @.objc_null_cls_init_ref
	.type	.objc_null_cls_init_ref,@object
	.section	__objc_classes,"awGR",@progbits,.objc_null_cls_init_ref,comdat,unique,4
	.weak	.objc_null_cls_init_ref
	.p2align	3, 0x0
.objc_null_cls_init_ref:
	.zero	8
	.size	.objc_null_cls_init_ref, 8

	.hidden	.objc_null_class_ref            # @.objc_null_class_ref
	.type	.objc_null_class_ref,@object
	.section	__objc_class_refs,"awGR",@progbits,.objc_null_class_ref,comdat,unique,5
	.weak	.objc_null_class_ref
	.p2align	3, 0x0
.objc_null_class_ref:
	.zero	16
	.size	.objc_null_class_ref, 16

	.hidden	.objc_null_protocol             # @.objc_null_protocol
	.type	.objc_null_protocol,@object
	.section	__objc_protocols,"awGR",@progbits,.objc_null_protocol,comdat,unique,6
	.weak	.objc_null_protocol
	.p2align	3, 0x0
.objc_null_protocol:
	.zero	88
	.size	.objc_null_protocol, 88

	.hidden	.objc_null_protocol_ref         # @.objc_null_protocol_ref
	.type	.objc_null_protocol_ref,@object
	.section	__objc_protocol_refs,"awGR",@progbits,.objc_null_protocol_ref,comdat,unique,7
	.weak	.objc_null_protocol_ref
	.p2align	3, 0x0
.objc_null_protocol_ref:
	.zero	8
	.size	.objc_null_protocol_ref, 8

	.hidden	.objc_null_class_alias          # @.objc_null_class_alias
	.type	.objc_null_class_alias,@object
	.section	__objc_class_aliases,"awGR",@progbits,.objc_null_class_alias,comdat,unique,8
	.weak	.objc_null_class_alias
	.p2align	3, 0x0
.objc_null_class_alias:
	.zero	16
	.size	.objc_null_class_alias, 16

	.hidden	.objc_null_constant_string      # @.objc_null_constant_string
	.type	.objc_null_constant_string,@object
	.section	__objc_constant_string,"awGR",@progbits,.objc_null_constant_string,comdat,unique,9
	.weak	.objc_null_constant_string
	.p2align	3, 0x0
.objc_null_constant_string:
	.zero	32
	.size	.objc_null_constant_string, 32

	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym objc_msgSend
	.addrsig_sym t_use_int
	.addrsig_sym objc_msgSend_fpret
	.addrsig_sym t_use
	.addrsig_sym objc_msgSend_stret
	.addrsig_sym .objcv2_load_function
	.addrsig_sym __objc_load
	.addrsig_sym .objc_sel_name_v
	.addrsig_sym ".objc_sel_types_v160:8"
	.addrsig_sym ".objc_selector_v_v160:8"
	.addrsig_sym .objc_sel_name_i
	.addrsig_sym ".objc_sel_types_i160:8"
	.addrsig_sym ".objc_selector_i_i160:8"
	.addrsig_sym .objc_sel_name_ll
	.addrsig_sym ".objc_sel_types_q160:8"
	.addrsig_sym ".objc_selector_ll_q160:8"
	.addrsig_sym .objc_sel_name_f
	.addrsig_sym ".objc_sel_types_f160:8"
	.addrsig_sym ".objc_selector_f_f160:8"
	.addrsig_sym .objc_sel_name_d
	.addrsig_sym ".objc_sel_types_d160:8"
	.addrsig_sym ".objc_selector_d_d160:8"
	.addrsig_sym .objc_sel_name_ld
	.addrsig_sym ".objc_sel_types_D160:8"
	.addrsig_sym ".objc_selector_ld_D160:8"
	.addrsig_sym t_ld
	.addrsig_sym .objc_sel_name_o
	.addrsig_sym ".objc_sel_types_160:8"
	.addrsig_sym ".objc_selector_o_160:8"
	.addrsig_sym .objc_sel_name_small
	.addrsig_sym ".objc_sel_types_{?=ii}160:8"
	.addrsig_sym ".objc_selector_small_{?=ii}160:8"
	.addrsig_sym .objc_sel_name_big
	.addrsig_sym ".objc_sel_types_{?=qqqqq}160:8"
	.addrsig_sym ".objc_selector_big_{?=qqqqq}160:8"
	.addrsig_sym ".objc_sel_name_add:to:"
	.addrsig_sym ".objc_sel_types_i240:8i16i20"
	.addrsig_sym ".objc_selector_add:to:_i240:8i16i20"
	.addrsig_sym ".objc_sel_name_mix:short:float:ptr:"
	.addrsig_sym ".objc_sel_types_d360:8c16s20f24^v28"
	.addrsig_sym ".objc_selector_mix:short:float:ptr:_d360:8c16s20f24^v28"
	.addrsig_sym ".objc_sel_name_log:"
	.addrsig_sym ".objc_sel_types_v240:816"
	.addrsig_sym ".objc_selector_log:_v240:816"
	.addrsig_sym ._OBJC_REF_CLASS_Foo
	.addrsig_sym .objc_sel_name_make
	.addrsig_sym ".objc_selector_make_160:8"
	.addrsig_sym __start___objc_selectors
	.addrsig_sym __stop___objc_selectors
	.addrsig_sym __start___objc_classes
	.addrsig_sym __stop___objc_classes
	.addrsig_sym __start___objc_class_refs
	.addrsig_sym __stop___objc_class_refs
	.addrsig_sym __start___objc_cats
	.addrsig_sym __stop___objc_cats
	.addrsig_sym __start___objc_protocols
	.addrsig_sym __stop___objc_protocols
	.addrsig_sym __start___objc_protocol_refs
	.addrsig_sym __stop___objc_protocol_refs
	.addrsig_sym __start___objc_class_aliases
	.addrsig_sym __stop___objc_class_aliases
	.addrsig_sym __start___objc_constant_string
	.addrsig_sym __stop___objc_constant_string
	.addrsig_sym .objc_init
	.addrsig_sym .objc_ctor
	.addrsig_sym .objc_null_selector
	.addrsig_sym .objc_null_category
	.addrsig_sym .objc_null_cls_init_ref
	.addrsig_sym .objc_null_class_ref
	.addrsig_sym .objc_null_protocol
	.addrsig_sym .objc_null_protocol_ref
	.addrsig_sym .objc_null_class_alias
	.addrsig_sym .objc_null_constant_string
