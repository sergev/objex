	.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0                          // -- Begin function t_send
.LCPI0_0:
	.xword	0x0000000000000000              // fp128 0
	.xword	0x0000000000000000
	.text
	.globl	t_send
	.p2align	2
	.type	t_send,@function
t_send:                                 // @t_send
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #160
	.cfi_def_cfa_offset 160
	stp	x29, x30, [sp, #144]            // 16-byte Folded Spill
	add	x29, sp, #144
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	stur	x0, [x29, #-8]
	ldur	x0, [x29, #-8]
	adrp	x1, ".objc_selector_v_v160:8"
	add	x1, x1, :lo12:".objc_selector_v_v160:8"
	bl	objc_msgSend
	ldur	x0, [x29, #-8]
	adrp	x1, ".objc_selector_i_i160:8"
	add	x1, x1, :lo12:".objc_selector_i_i160:8"
	bl	objc_msgSend
                                        // implicit-def: $x8
	mov	w8, w0
	sxtw	x0, w8
	bl	t_use_int
	ldur	x0, [x29, #-8]
	adrp	x1, ".objc_selector_ll_q160:8"
	add	x1, x1, :lo12:".objc_selector_ll_q160:8"
	bl	objc_msgSend
	bl	t_use_int
	ldur	x8, [x29, #-8]
	str	x8, [sp, #72]                   // 8-byte Folded Spill
	movi	d0, #0000000000000000
	stur	s0, [x29, #-60]                 // 4-byte Folded Spill
	cbz	x8, .LBB0_2
	b	.LBB0_1
.LBB0_1:
	ldr	x0, [sp, #72]                   // 8-byte Folded Reload
	adrp	x1, ".objc_selector_f_f160:8"
	add	x1, x1, :lo12:".objc_selector_f_f160:8"
	bl	objc_msgSend
	stur	s0, [x29, #-60]                 // 4-byte Folded Spill
	b	.LBB0_2
.LBB0_2:
	ldur	s0, [x29, #-60]                 // 4-byte Folded Reload
	fcvtzs	x0, s0
	bl	t_use_int
	ldur	x8, [x29, #-8]
	str	x8, [sp, #56]                   // 8-byte Folded Spill
	movi	d0, #0000000000000000
	str	d0, [sp, #64]                   // 8-byte Folded Spill
	cbz	x8, .LBB0_4
	b	.LBB0_3
.LBB0_3:
	ldr	x0, [sp, #56]                   // 8-byte Folded Reload
	adrp	x1, ".objc_selector_d_d160:8"
	add	x1, x1, :lo12:".objc_selector_d_d160:8"
	bl	objc_msgSend
	str	d0, [sp, #64]                   // 8-byte Folded Spill
	b	.LBB0_4
.LBB0_4:
	ldr	d0, [sp, #64]                   // 8-byte Folded Reload
	fcvtzs	x0, d0
	bl	t_use_int
	ldur	x8, [x29, #-8]
	str	x8, [sp, #32]                   // 8-byte Folded Spill
	adrp	x9, .LCPI0_0
	ldr	q0, [x9, :lo12:.LCPI0_0]
	fmov	d1, d0
	mov	d0, v0.d[1]
	str	d1, [sp, #40]                   // 8-byte Folded Spill
	str	d0, [sp, #48]                   // 8-byte Folded Spill
	cbz	x8, .LBB0_6
	b	.LBB0_5
.LBB0_5:
	ldr	x0, [sp, #32]                   // 8-byte Folded Reload
	adrp	x1, ".objc_selector_ld_D160:8"
	add	x1, x1, :lo12:".objc_selector_ld_D160:8"
	bl	objc_msgSend
	fmov	d1, d0
	mov	d0, v0.d[1]
	str	d1, [sp, #40]                   // 8-byte Folded Spill
	str	d0, [sp, #48]                   // 8-byte Folded Spill
	b	.LBB0_6
.LBB0_6:
	ldr	d1, [sp, #40]                   // 8-byte Folded Reload
	ldr	d0, [sp, #48]                   // 8-byte Folded Reload
	fmov	x9, d1
	fmov	x8, d0
                                        // implicit-def: $q0
	mov	v0.d[0], x9
	mov	v0.d[1], x8
	adrp	x8, t_ld
	str	q0, [x8, :lo12:t_ld]
	ldur	x0, [x29, #-8]
	adrp	x1, ".objc_selector_o_160:8"
	add	x1, x1, :lo12:".objc_selector_o_160:8"
	bl	objc_msgSend
	bl	t_use
	ldur	x8, [x29, #-8]
	str	x8, [sp, #24]                   // 8-byte Folded Spill
	cbz	x8, .LBB0_8
	b	.LBB0_7
.LBB0_7:
	ldr	x0, [sp, #24]                   // 8-byte Folded Reload
	adrp	x1, ".objc_selector_small_{?=ii}160:8"
	add	x1, x1, :lo12:".objc_selector_small_{?=ii}160:8"
	bl	objc_msgSend
	stur	x0, [x29, #-16]
	b	.LBB0_9
.LBB0_8:
	stur	xzr, [x29, #-16]
	b	.LBB0_9
.LBB0_9:
	ldursw	x0, [x29, #-16]
	bl	t_use_int
	ldur	x8, [x29, #-8]
	str	x8, [sp, #16]                   // 8-byte Folded Spill
	cbz	x8, .LBB0_11
	b	.LBB0_10
.LBB0_10:
	ldr	x0, [sp, #16]                   // 8-byte Folded Reload
	sub	x8, x29, #56
	adrp	x1, ".objc_selector_big_{?=qqqqq}160:8"
	add	x1, x1, :lo12:".objc_selector_big_{?=qqqqq}160:8"
	bl	objc_msgSend_stret
	b	.LBB0_12
.LBB0_11:
	sub	x0, x29, #56
	mov	x2, #40                         // =0x28
	mov	w1, wzr
	bl	memset
	b	.LBB0_12
.LBB0_12:
	ldur	x0, [x29, #-24]
	bl	t_use_int
	ldur	x0, [x29, #-8]
	adrp	x1, ".objc_selector_add:to:_i240:8i16i20"
	add	x1, x1, :lo12:".objc_selector_add:to:_i240:8i16i20"
	mov	w2, #1                          // =0x1
	mov	w3, #2                          // =0x2
	bl	objc_msgSend
                                        // implicit-def: $x8
	mov	w8, w0
	sxtw	x0, w8
	bl	t_use_int
	ldur	x8, [x29, #-8]
	str	x8, [sp]                        // 8-byte Folded Spill
	movi	d0, #0000000000000000
	str	d0, [sp, #8]                    // 8-byte Folded Spill
	cbz	x8, .LBB0_14
	b	.LBB0_13
.LBB0_13:
	ldr	x0, [sp]                        // 8-byte Folded Reload
	adrp	x1, ".objc_selector_mix:short:float:ptr:_d360:8C16s20f24^v28"
	add	x1, x1, :lo12:".objc_selector_mix:short:float:ptr:_d360:8C16s20f24^v28"
	mov	w2, #99                         // =0x63
	mov	w3, #2                          // =0x2
	fmov	s0, #3.00000000
	mov	x4, xzr
	bl	objc_msgSend
	str	d0, [sp, #8]                    // 8-byte Folded Spill
	b	.LBB0_14
.LBB0_14:
	ldr	d0, [sp, #8]                    // 8-byte Folded Reload
	fcvtzs	x0, d0
	bl	t_use_int
	ldur	x0, [x29, #-8]
	ldur	x2, [x29, #-8]
	ldur	x4, [x29, #-8]
	adrp	x1, ".objc_selector_log:_v240:816"
	add	x1, x1, :lo12:".objc_selector_log:_v240:816"
	mov	w3, #1                          // =0x1
	fmov	d0, #2.00000000
	bl	objc_msgSend
	adrp	x8, :got:._OBJC_REF_CLASS_Foo
	ldr	x8, [x8, :got_lo12:._OBJC_REF_CLASS_Foo]
	ldr	x0, [x8]
	adrp	x1, ".objc_selector_make_160:8"
	add	x1, x1, :lo12:".objc_selector_make_160:8"
	bl	objc_msgSend
	bl	t_use
	mov	x0, xzr
	adrp	x1, ".objc_selector_o_160:8"
	add	x1, x1, :lo12:".objc_selector_o_160:8"
	bl	objc_msgSend
	bl	t_use
	.cfi_def_cfa wsp, 160
	ldp	x29, x30, [sp, #144]            // 16-byte Folded Reload
	add	sp, sp, #160
	.cfi_def_cfa_offset 0
	.cfi_restore w30
	.cfi_restore w29
	ret
.Lfunc_end0:
	.size	t_send, .Lfunc_end0-t_send
	.cfi_endproc
                                        // -- End function
	.globl	t_send_id                       // -- Begin function t_send_id
	.p2align	2
	.type	t_send_id,@function
t_send_id:                              // @t_send_id
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #32
	.cfi_def_cfa_offset 32
	stp	x29, x30, [sp, #16]             // 16-byte Folded Spill
	add	x29, sp, #16
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	str	x0, [sp, #8]
	ldr	x0, [sp, #8]
	adrp	x1, ".objc_selector_o_160:8"
	add	x1, x1, :lo12:".objc_selector_o_160:8"
	bl	objc_msgSend
	bl	t_use
	.cfi_def_cfa wsp, 32
	ldp	x29, x30, [sp, #16]             // 16-byte Folded Reload
	add	sp, sp, #32
	.cfi_def_cfa_offset 0
	.cfi_restore w30
	.cfi_restore w29
	ret
.Lfunc_end1:
	.size	t_send_id, .Lfunc_end1-t_send_id
	.cfi_endproc
                                        // -- End function
	.section	.text..objcv2_load_function,"axG",@progbits,.objcv2_load_function,comdat
	.hidden	.objcv2_load_function           // -- Begin function .objcv2_load_function
	.weak	.objcv2_load_function
	.p2align	2
	.type	.objcv2_load_function,@function
.objcv2_load_function:                  // @.objcv2_load_function
	.cfi_startproc
// %bb.0:
	str	x30, [sp, #-16]!                // 8-byte Folded Spill
	.cfi_def_cfa_offset 16
	.cfi_offset w30, -16
	adrp	x0, .objc_init
	add	x0, x0, :lo12:.objc_init
	bl	__objc_load
	ldr	x30, [sp], #16                  // 8-byte Folded Reload
	ret
.Lfunc_end2:
	.size	.objcv2_load_function, .Lfunc_end2-.objcv2_load_function
	.cfi_endproc
                                        // -- End function
	.hidden	.objc_sel_name_v                // @.objc_sel_name_v
	.type	.objc_sel_name_v,@object
	.section	.rodata..objc_sel_name_v,"aG",@progbits,.objc_sel_name_v,comdat
	.weak	.objc_sel_name_v
	.p2align	2, 0x0
.objc_sel_name_v:
	.asciz	"v"
	.size	.objc_sel_name_v, 2

	.hidden	".objc_sel_types_v160:8"        // @".objc_sel_types_v16\010:8"
	.type	".objc_sel_types_v160:8",@object
	.section	".rodata..objc_sel_types_v160:8","aG",@progbits,".objc_sel_types_v160:8",comdat
	.weak	".objc_sel_types_v160:8"
	.p2align	2, 0x0
".objc_sel_types_v160:8":
	.asciz	"v16@0:8"
	.size	".objc_sel_types_v160:8", 8

	.hidden	".objc_selector_v_v160:8"       // @".objc_selector_v_v16\010:8"
	.type	".objc_selector_v_v160:8",@object
	.section	__objc_selectors,"awG",@progbits,".objc_selector_v_v160:8",comdat
	.weak	".objc_selector_v_v160:8"
	.p2align	3, 0x0
".objc_selector_v_v160:8":
	.xword	.objc_sel_name_v
	.xword	".objc_sel_types_v160:8"
	.size	".objc_selector_v_v160:8", 16

	.hidden	.objc_sel_name_i                // @.objc_sel_name_i
	.type	.objc_sel_name_i,@object
	.section	.rodata..objc_sel_name_i,"aG",@progbits,.objc_sel_name_i,comdat
	.weak	.objc_sel_name_i
	.p2align	2, 0x0
.objc_sel_name_i:
	.asciz	"i"
	.size	.objc_sel_name_i, 2

	.hidden	".objc_sel_types_i160:8"        // @".objc_sel_types_i16\010:8"
	.type	".objc_sel_types_i160:8",@object
	.section	".rodata..objc_sel_types_i160:8","aG",@progbits,".objc_sel_types_i160:8",comdat
	.weak	".objc_sel_types_i160:8"
	.p2align	2, 0x0
".objc_sel_types_i160:8":
	.asciz	"i16@0:8"
	.size	".objc_sel_types_i160:8", 8

	.hidden	".objc_selector_i_i160:8"       // @".objc_selector_i_i16\010:8"
	.type	".objc_selector_i_i160:8",@object
	.section	__objc_selectors,"awG",@progbits,".objc_selector_i_i160:8",comdat
	.weak	".objc_selector_i_i160:8"
	.p2align	3, 0x0
".objc_selector_i_i160:8":
	.xword	.objc_sel_name_i
	.xword	".objc_sel_types_i160:8"
	.size	".objc_selector_i_i160:8", 16

	.hidden	.objc_sel_name_ll               // @.objc_sel_name_ll
	.type	.objc_sel_name_ll,@object
	.section	.rodata..objc_sel_name_ll,"aG",@progbits,.objc_sel_name_ll,comdat
	.weak	.objc_sel_name_ll
	.p2align	2, 0x0
.objc_sel_name_ll:
	.asciz	"ll"
	.size	.objc_sel_name_ll, 3

	.hidden	".objc_sel_types_q160:8"        // @".objc_sel_types_q16\010:8"
	.type	".objc_sel_types_q160:8",@object
	.section	".rodata..objc_sel_types_q160:8","aG",@progbits,".objc_sel_types_q160:8",comdat
	.weak	".objc_sel_types_q160:8"
	.p2align	2, 0x0
".objc_sel_types_q160:8":
	.asciz	"q16@0:8"
	.size	".objc_sel_types_q160:8", 8

	.hidden	".objc_selector_ll_q160:8"      // @".objc_selector_ll_q16\010:8"
	.type	".objc_selector_ll_q160:8",@object
	.section	__objc_selectors,"awG",@progbits,".objc_selector_ll_q160:8",comdat
	.weak	".objc_selector_ll_q160:8"
	.p2align	3, 0x0
".objc_selector_ll_q160:8":
	.xword	.objc_sel_name_ll
	.xword	".objc_sel_types_q160:8"
	.size	".objc_selector_ll_q160:8", 16

	.hidden	.objc_sel_name_f                // @.objc_sel_name_f
	.type	.objc_sel_name_f,@object
	.section	.rodata..objc_sel_name_f,"aG",@progbits,.objc_sel_name_f,comdat
	.weak	.objc_sel_name_f
	.p2align	2, 0x0
.objc_sel_name_f:
	.asciz	"f"
	.size	.objc_sel_name_f, 2

	.hidden	".objc_sel_types_f160:8"        // @".objc_sel_types_f16\010:8"
	.type	".objc_sel_types_f160:8",@object
	.section	".rodata..objc_sel_types_f160:8","aG",@progbits,".objc_sel_types_f160:8",comdat
	.weak	".objc_sel_types_f160:8"
	.p2align	2, 0x0
".objc_sel_types_f160:8":
	.asciz	"f16@0:8"
	.size	".objc_sel_types_f160:8", 8

	.hidden	".objc_selector_f_f160:8"       // @".objc_selector_f_f16\010:8"
	.type	".objc_selector_f_f160:8",@object
	.section	__objc_selectors,"awG",@progbits,".objc_selector_f_f160:8",comdat
	.weak	".objc_selector_f_f160:8"
	.p2align	3, 0x0
".objc_selector_f_f160:8":
	.xword	.objc_sel_name_f
	.xword	".objc_sel_types_f160:8"
	.size	".objc_selector_f_f160:8", 16

	.hidden	.objc_sel_name_d                // @.objc_sel_name_d
	.type	.objc_sel_name_d,@object
	.section	.rodata..objc_sel_name_d,"aG",@progbits,.objc_sel_name_d,comdat
	.weak	.objc_sel_name_d
	.p2align	2, 0x0
.objc_sel_name_d:
	.asciz	"d"
	.size	.objc_sel_name_d, 2

	.hidden	".objc_sel_types_d160:8"        // @".objc_sel_types_d16\010:8"
	.type	".objc_sel_types_d160:8",@object
	.section	".rodata..objc_sel_types_d160:8","aG",@progbits,".objc_sel_types_d160:8",comdat
	.weak	".objc_sel_types_d160:8"
	.p2align	2, 0x0
".objc_sel_types_d160:8":
	.asciz	"d16@0:8"
	.size	".objc_sel_types_d160:8", 8

	.hidden	".objc_selector_d_d160:8"       // @".objc_selector_d_d16\010:8"
	.type	".objc_selector_d_d160:8",@object
	.section	__objc_selectors,"awG",@progbits,".objc_selector_d_d160:8",comdat
	.weak	".objc_selector_d_d160:8"
	.p2align	3, 0x0
".objc_selector_d_d160:8":
	.xword	.objc_sel_name_d
	.xword	".objc_sel_types_d160:8"
	.size	".objc_selector_d_d160:8", 16

	.hidden	.objc_sel_name_ld               // @.objc_sel_name_ld
	.type	.objc_sel_name_ld,@object
	.section	.rodata..objc_sel_name_ld,"aG",@progbits,.objc_sel_name_ld,comdat
	.weak	.objc_sel_name_ld
	.p2align	2, 0x0
.objc_sel_name_ld:
	.asciz	"ld"
	.size	.objc_sel_name_ld, 3

	.hidden	".objc_sel_types_D160:8"        // @".objc_sel_types_D16\010:8"
	.type	".objc_sel_types_D160:8",@object
	.section	".rodata..objc_sel_types_D160:8","aG",@progbits,".objc_sel_types_D160:8",comdat
	.weak	".objc_sel_types_D160:8"
	.p2align	2, 0x0
".objc_sel_types_D160:8":
	.asciz	"D16@0:8"
	.size	".objc_sel_types_D160:8", 8

	.hidden	".objc_selector_ld_D160:8"      // @".objc_selector_ld_D16\010:8"
	.type	".objc_selector_ld_D160:8",@object
	.section	__objc_selectors,"awG",@progbits,".objc_selector_ld_D160:8",comdat
	.weak	".objc_selector_ld_D160:8"
	.p2align	3, 0x0
".objc_selector_ld_D160:8":
	.xword	.objc_sel_name_ld
	.xword	".objc_sel_types_D160:8"
	.size	".objc_selector_ld_D160:8", 16

	.type	t_ld,@object                    // @t_ld
	.bss
	.globl	t_ld
	.p2align	4, 0x0
t_ld:
	.xword	0x0000000000000000              // fp128 0
	.xword	0x0000000000000000
	.size	t_ld, 16

	.hidden	.objc_sel_name_o                // @.objc_sel_name_o
	.type	.objc_sel_name_o,@object
	.section	.rodata..objc_sel_name_o,"aG",@progbits,.objc_sel_name_o,comdat
	.weak	.objc_sel_name_o
	.p2align	2, 0x0
.objc_sel_name_o:
	.asciz	"o"
	.size	.objc_sel_name_o, 2

	.hidden	".objc_sel_types_160:8"         // @".objc_sel_types_\0116\010:8"
	.type	".objc_sel_types_160:8",@object
	.section	".rodata..objc_sel_types_160:8","aG",@progbits,".objc_sel_types_160:8",comdat
	.weak	".objc_sel_types_160:8"
	.p2align	2, 0x0
".objc_sel_types_160:8":
	.asciz	"@16@0:8"
	.size	".objc_sel_types_160:8", 8

	.hidden	".objc_selector_o_160:8"        // @".objc_selector_o_\0116\010:8"
	.type	".objc_selector_o_160:8",@object
	.section	__objc_selectors,"awG",@progbits,".objc_selector_o_160:8",comdat
	.weak	".objc_selector_o_160:8"
	.p2align	3, 0x0
".objc_selector_o_160:8":
	.xword	.objc_sel_name_o
	.xword	".objc_sel_types_160:8"
	.size	".objc_selector_o_160:8", 16

	.hidden	.objc_sel_name_small            // @.objc_sel_name_small
	.type	.objc_sel_name_small,@object
	.section	.rodata..objc_sel_name_small,"aG",@progbits,.objc_sel_name_small,comdat
	.weak	.objc_sel_name_small
	.p2align	2, 0x0
.objc_sel_name_small:
	.asciz	"small"
	.size	.objc_sel_name_small, 6

	.hidden	".objc_sel_types_{?=ii}160:8"   // @".objc_sel_types_{?=ii}16\010:8"
	.type	".objc_sel_types_{?=ii}160:8",@object
	.section	".rodata..objc_sel_types_{?=ii}160:8","aG",@progbits,".objc_sel_types_{?=ii}160:8",comdat
	.weak	".objc_sel_types_{?=ii}160:8"
	.p2align	2, 0x0
".objc_sel_types_{?=ii}160:8":
	.asciz	"{?=ii}16@0:8"
	.size	".objc_sel_types_{?=ii}160:8", 13

	.hidden	".objc_selector_small_{?=ii}160:8" // @".objc_selector_small_{?=ii}16\010:8"
	.type	".objc_selector_small_{?=ii}160:8",@object
	.section	__objc_selectors,"awG",@progbits,".objc_selector_small_{?=ii}160:8",comdat
	.weak	".objc_selector_small_{?=ii}160:8"
	.p2align	3, 0x0
".objc_selector_small_{?=ii}160:8":
	.xword	.objc_sel_name_small
	.xword	".objc_sel_types_{?=ii}160:8"
	.size	".objc_selector_small_{?=ii}160:8", 16

	.hidden	.objc_sel_name_big              // @.objc_sel_name_big
	.type	.objc_sel_name_big,@object
	.section	.rodata..objc_sel_name_big,"aG",@progbits,.objc_sel_name_big,comdat
	.weak	.objc_sel_name_big
	.p2align	2, 0x0
.objc_sel_name_big:
	.asciz	"big"
	.size	.objc_sel_name_big, 4

	.hidden	".objc_sel_types_{?=qqqqq}160:8" // @".objc_sel_types_{?=qqqqq}16\010:8"
	.type	".objc_sel_types_{?=qqqqq}160:8",@object
	.section	".rodata..objc_sel_types_{?=qqqqq}160:8","aG",@progbits,".objc_sel_types_{?=qqqqq}160:8",comdat
	.weak	".objc_sel_types_{?=qqqqq}160:8"
	.p2align	2, 0x0
".objc_sel_types_{?=qqqqq}160:8":
	.asciz	"{?=qqqqq}16@0:8"
	.size	".objc_sel_types_{?=qqqqq}160:8", 16

	.hidden	".objc_selector_big_{?=qqqqq}160:8" // @".objc_selector_big_{?=qqqqq}16\010:8"
	.type	".objc_selector_big_{?=qqqqq}160:8",@object
	.section	__objc_selectors,"awG",@progbits,".objc_selector_big_{?=qqqqq}160:8",comdat
	.weak	".objc_selector_big_{?=qqqqq}160:8"
	.p2align	3, 0x0
".objc_selector_big_{?=qqqqq}160:8":
	.xword	.objc_sel_name_big
	.xword	".objc_sel_types_{?=qqqqq}160:8"
	.size	".objc_selector_big_{?=qqqqq}160:8", 16

	.hidden	".objc_sel_name_add:to:"        // @".objc_sel_name_add:to:"
	.type	".objc_sel_name_add:to:",@object
	.section	".rodata..objc_sel_name_add:to:","aG",@progbits,".objc_sel_name_add:to:",comdat
	.weak	".objc_sel_name_add:to:"
	.p2align	2, 0x0
".objc_sel_name_add:to:":
	.asciz	"add:to:"
	.size	".objc_sel_name_add:to:", 8

	.hidden	".objc_sel_types_i240:8i16i20"  // @".objc_sel_types_i24\010:8i16i20"
	.type	".objc_sel_types_i240:8i16i20",@object
	.section	".rodata..objc_sel_types_i240:8i16i20","aG",@progbits,".objc_sel_types_i240:8i16i20",comdat
	.weak	".objc_sel_types_i240:8i16i20"
	.p2align	2, 0x0
".objc_sel_types_i240:8i16i20":
	.asciz	"i24@0:8i16i20"
	.size	".objc_sel_types_i240:8i16i20", 14

	.hidden	".objc_selector_add:to:_i240:8i16i20" // @".objc_selector_add:to:_i24\010:8i16i20"
	.type	".objc_selector_add:to:_i240:8i16i20",@object
	.section	__objc_selectors,"awG",@progbits,".objc_selector_add:to:_i240:8i16i20",comdat
	.weak	".objc_selector_add:to:_i240:8i16i20"
	.p2align	3, 0x0
".objc_selector_add:to:_i240:8i16i20":
	.xword	".objc_sel_name_add:to:"
	.xword	".objc_sel_types_i240:8i16i20"
	.size	".objc_selector_add:to:_i240:8i16i20", 16

	.hidden	".objc_sel_name_mix:short:float:ptr:" // @".objc_sel_name_mix:short:float:ptr:"
	.type	".objc_sel_name_mix:short:float:ptr:",@object
	.section	".rodata..objc_sel_name_mix:short:float:ptr:","aG",@progbits,".objc_sel_name_mix:short:float:ptr:",comdat
	.weak	".objc_sel_name_mix:short:float:ptr:"
	.p2align	4, 0x0
".objc_sel_name_mix:short:float:ptr:":
	.asciz	"mix:short:float:ptr:"
	.size	".objc_sel_name_mix:short:float:ptr:", 21

	.hidden	".objc_sel_types_d360:8C16s20f24^v28" // @".objc_sel_types_d36\010:8C16s20f24^v28"
	.type	".objc_sel_types_d360:8C16s20f24^v28",@object
	.section	".rodata..objc_sel_types_d360:8C16s20f24^v28","aG",@progbits,".objc_sel_types_d360:8C16s20f24^v28",comdat
	.weak	".objc_sel_types_d360:8C16s20f24^v28"
	.p2align	4, 0x0
".objc_sel_types_d360:8C16s20f24^v28":
	.asciz	"d36@0:8C16s20f24^v28"
	.size	".objc_sel_types_d360:8C16s20f24^v28", 21

	.hidden	".objc_selector_mix:short:float:ptr:_d360:8C16s20f24^v28" // @".objc_selector_mix:short:float:ptr:_d36\010:8C16s20f24^v28"
	.type	".objc_selector_mix:short:float:ptr:_d360:8C16s20f24^v28",@object
	.section	__objc_selectors,"awG",@progbits,".objc_selector_mix:short:float:ptr:_d360:8C16s20f24^v28",comdat
	.weak	".objc_selector_mix:short:float:ptr:_d360:8C16s20f24^v28"
	.p2align	3, 0x0
".objc_selector_mix:short:float:ptr:_d360:8C16s20f24^v28":
	.xword	".objc_sel_name_mix:short:float:ptr:"
	.xword	".objc_sel_types_d360:8C16s20f24^v28"
	.size	".objc_selector_mix:short:float:ptr:_d360:8C16s20f24^v28", 16

	.hidden	".objc_sel_name_log:"           // @".objc_sel_name_log:"
	.type	".objc_sel_name_log:",@object
	.section	".rodata..objc_sel_name_log:","aG",@progbits,".objc_sel_name_log:",comdat
	.weak	".objc_sel_name_log:"
	.p2align	2, 0x0
".objc_sel_name_log:":
	.asciz	"log:"
	.size	".objc_sel_name_log:", 5

	.hidden	".objc_sel_types_v240:816"      // @".objc_sel_types_v24\010:8\0116"
	.type	".objc_sel_types_v240:816",@object
	.section	".rodata..objc_sel_types_v240:816","aG",@progbits,".objc_sel_types_v240:816",comdat
	.weak	".objc_sel_types_v240:816"
	.p2align	2, 0x0
".objc_sel_types_v240:816":
	.asciz	"v24@0:8@16"
	.size	".objc_sel_types_v240:816", 11

	.hidden	".objc_selector_log:_v240:816"  // @".objc_selector_log:_v24\010:8\0116"
	.type	".objc_selector_log:_v240:816",@object
	.section	__objc_selectors,"awG",@progbits,".objc_selector_log:_v240:816",comdat
	.weak	".objc_selector_log:_v240:816"
	.p2align	3, 0x0
".objc_selector_log:_v240:816":
	.xword	".objc_sel_name_log:"
	.xword	".objc_sel_types_v240:816"
	.size	".objc_selector_log:_v240:816", 16

	.hidden	.objc_sel_name_make             // @.objc_sel_name_make
	.type	.objc_sel_name_make,@object
	.section	.rodata..objc_sel_name_make,"aG",@progbits,.objc_sel_name_make,comdat
	.weak	.objc_sel_name_make
	.p2align	2, 0x0
.objc_sel_name_make:
	.asciz	"make"
	.size	.objc_sel_name_make, 5

	.hidden	".objc_selector_make_160:8"     // @".objc_selector_make_\0116\010:8"
	.type	".objc_selector_make_160:8",@object
	.section	__objc_selectors,"awG",@progbits,".objc_selector_make_160:8",comdat
	.weak	".objc_selector_make_160:8"
	.p2align	3, 0x0
".objc_selector_make_160:8":
	.xword	.objc_sel_name_make
	.xword	".objc_sel_types_160:8"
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
	.hidden	.objc_init                      // @.objc_init
	.type	.objc_init,@object
	.section	.data..objc_init,"awG",@progbits,.objc_init,comdat
	.weak	.objc_init
	.p2align	3, 0x0
.objc_init:
	.xword	0                               // 0x0
	.xword	__start___objc_selectors
	.xword	__stop___objc_selectors
	.xword	__start___objc_classes
	.xword	__stop___objc_classes
	.xword	__start___objc_class_refs
	.xword	__stop___objc_class_refs
	.xword	__start___objc_cats
	.xword	__stop___objc_cats
	.xword	__start___objc_protocols
	.xword	__stop___objc_protocols
	.xword	__start___objc_protocol_refs
	.xword	__stop___objc_protocol_refs
	.xword	__start___objc_class_aliases
	.xword	__stop___objc_class_aliases
	.xword	__start___objc_constant_string
	.xword	__stop___objc_constant_string
	.size	.objc_init, 136

	.hidden	.objc_ctor                      // @.objc_ctor
	.type	.objc_ctor,@object
	.section	.init_array,"awGR",@init_array,.objc_ctor,comdat,unique,1
	.weak	.objc_ctor
	.p2align	3, 0x0
.objc_ctor:
	.xword	.objcv2_load_function
	.size	.objc_ctor, 8

	.hidden	.objc_null_selector             // @.objc_null_selector
	.type	.objc_null_selector,@object
	.section	__objc_selectors,"awGR",@progbits,.objc_null_selector,comdat,unique,2
	.weak	.objc_null_selector
	.p2align	3, 0x0
.objc_null_selector:
	.zero	16
	.size	.objc_null_selector, 16

	.hidden	.objc_null_category             // @.objc_null_category
	.type	.objc_null_category,@object
	.section	__objc_cats,"awGR",@progbits,.objc_null_category,comdat,unique,3
	.weak	.objc_null_category
	.p2align	3, 0x0
.objc_null_category:
	.zero	56
	.size	.objc_null_category, 56

	.hidden	.objc_null_cls_init_ref         // @.objc_null_cls_init_ref
	.type	.objc_null_cls_init_ref,@object
	.section	__objc_classes,"awGR",@progbits,.objc_null_cls_init_ref,comdat,unique,4
	.weak	.objc_null_cls_init_ref
	.p2align	3, 0x0
.objc_null_cls_init_ref:
	.zero	8
	.size	.objc_null_cls_init_ref, 8

	.hidden	.objc_null_class_ref            // @.objc_null_class_ref
	.type	.objc_null_class_ref,@object
	.section	__objc_class_refs,"awGR",@progbits,.objc_null_class_ref,comdat,unique,5
	.weak	.objc_null_class_ref
	.p2align	3, 0x0
.objc_null_class_ref:
	.zero	16
	.size	.objc_null_class_ref, 16

	.hidden	.objc_null_protocol             // @.objc_null_protocol
	.type	.objc_null_protocol,@object
	.section	__objc_protocols,"awGR",@progbits,.objc_null_protocol,comdat,unique,6
	.weak	.objc_null_protocol
	.p2align	3, 0x0
.objc_null_protocol:
	.zero	88
	.size	.objc_null_protocol, 88

	.hidden	.objc_null_protocol_ref         // @.objc_null_protocol_ref
	.type	.objc_null_protocol_ref,@object
	.section	__objc_protocol_refs,"awGR",@progbits,.objc_null_protocol_ref,comdat,unique,7
	.weak	.objc_null_protocol_ref
	.p2align	3, 0x0
.objc_null_protocol_ref:
	.zero	8
	.size	.objc_null_protocol_ref, 8

	.hidden	.objc_null_class_alias          // @.objc_null_class_alias
	.type	.objc_null_class_alias,@object
	.section	__objc_class_aliases,"awGR",@progbits,.objc_null_class_alias,comdat,unique,8
	.weak	.objc_null_class_alias
	.p2align	3, 0x0
.objc_null_class_alias:
	.zero	16
	.size	.objc_null_class_alias, 16

	.hidden	.objc_null_constant_string      // @.objc_null_constant_string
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
	.addrsig_sym ".objc_sel_types_d360:8C16s20f24^v28"
	.addrsig_sym ".objc_selector_mix:short:float:ptr:_d360:8C16s20f24^v28"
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
