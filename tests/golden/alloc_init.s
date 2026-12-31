	.text
	.globl	t_alloc_init                    // -- Begin function t_alloc_init
	.p2align	2
	.type	t_alloc_init,@function
t_alloc_init:                           // @t_alloc_init
	.cfi_startproc
// %bb.0:
	stp	x29, x30, [sp, #-16]!           // 16-byte Folded Spill
	.cfi_def_cfa_offset 16
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	adrp	x8, :got:._OBJC_REF_CLASS_Thing
	ldr	x8, [x8, :got_lo12:._OBJC_REF_CLASS_Thing]
	ldr	x0, [x8]
	adrp	x1, ".objc_selector_alloc_160:8"
	add	x1, x1, :lo12:".objc_selector_alloc_160:8"
	bl	objc_msgSend
	adrp	x1, ".objc_selector_init_160:8"
	add	x1, x1, :lo12:".objc_selector_init_160:8"
	bl	objc_msgSend
	.cfi_def_cfa wsp, 16
	ldp	x29, x30, [sp], #16             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w30
	.cfi_restore w29
	b	objc_autoreleaseReturnValue
.Lfunc_end0:
	.size	t_alloc_init, .Lfunc_end0-t_alloc_init
	.cfi_endproc
                                        // -- End function
	.globl	t_new                           // -- Begin function t_new
	.p2align	2
	.type	t_new,@function
t_new:                                  // @t_new
	.cfi_startproc
// %bb.0:
	stp	x29, x30, [sp, #-16]!           // 16-byte Folded Spill
	.cfi_def_cfa_offset 16
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	adrp	x8, :got:._OBJC_REF_CLASS_Thing
	ldr	x8, [x8, :got_lo12:._OBJC_REF_CLASS_Thing]
	ldr	x0, [x8]
	adrp	x1, ".objc_selector_new_160:8"
	add	x1, x1, :lo12:".objc_selector_new_160:8"
	bl	objc_msgSend
	.cfi_def_cfa wsp, 16
	ldp	x29, x30, [sp], #16             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w30
	.cfi_restore w29
	b	objc_autoreleaseReturnValue
.Lfunc_end1:
	.size	t_new, .Lfunc_end1-t_new
	.cfi_endproc
                                        // -- End function
	.globl	t_copy                          // -- Begin function t_copy
	.p2align	2
	.type	t_copy,@function
t_copy:                                 // @t_copy
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #48
	.cfi_def_cfa_offset 48
	stp	x29, x30, [sp, #32]             // 16-byte Folded Spill
	add	x29, sp, #32
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	mov	x1, x0
	sub	x0, x29, #8
	str	x0, [sp, #8]                    // 8-byte Folded Spill
	mov	x8, xzr
	str	x8, [sp]                        // 8-byte Folded Spill
	stur	xzr, [x29, #-8]
	bl	objc_storeStrong
	ldur	x0, [x29, #-8]
	adrp	x1, ".objc_selector_copy_160:8"
	add	x1, x1, :lo12:".objc_selector_copy_160:8"
	bl	objc_msgSend
	ldr	x1, [sp]                        // 8-byte Folded Reload
	mov	x2, x0
	ldr	x0, [sp, #8]                    // 8-byte Folded Reload
	str	x2, [sp, #16]                   // 8-byte Folded Spill
	bl	objc_storeStrong
	ldr	x0, [sp, #16]                   // 8-byte Folded Reload
	.cfi_def_cfa wsp, 48
	ldp	x29, x30, [sp, #32]             // 16-byte Folded Reload
	add	sp, sp, #48
	.cfi_def_cfa_offset 0
	.cfi_restore w30
	.cfi_restore w29
	b	objc_autoreleaseReturnValue
.Lfunc_end2:
	.size	t_copy, .Lfunc_end2-t_copy
	.cfi_endproc
                                        // -- End function
	.globl	t_mutable                       // -- Begin function t_mutable
	.p2align	2
	.type	t_mutable,@function
t_mutable:                              // @t_mutable
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #48
	.cfi_def_cfa_offset 48
	stp	x29, x30, [sp, #32]             // 16-byte Folded Spill
	add	x29, sp, #32
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	mov	x1, x0
	sub	x0, x29, #8
	str	x0, [sp, #8]                    // 8-byte Folded Spill
	mov	x8, xzr
	str	x8, [sp]                        // 8-byte Folded Spill
	stur	xzr, [x29, #-8]
	bl	objc_storeStrong
	ldur	x0, [x29, #-8]
	adrp	x1, ".objc_selector_mutableCopy_160:8"
	add	x1, x1, :lo12:".objc_selector_mutableCopy_160:8"
	bl	objc_msgSend
	ldr	x1, [sp]                        // 8-byte Folded Reload
	mov	x2, x0
	ldr	x0, [sp, #8]                    // 8-byte Folded Reload
	str	x2, [sp, #16]                   // 8-byte Folded Spill
	bl	objc_storeStrong
	ldr	x0, [sp, #16]                   // 8-byte Folded Reload
	.cfi_def_cfa wsp, 48
	ldp	x29, x30, [sp, #32]             // 16-byte Folded Reload
	add	sp, sp, #48
	.cfi_def_cfa_offset 0
	.cfi_restore w30
	.cfi_restore w29
	b	objc_autoreleaseReturnValue
.Lfunc_end3:
	.size	t_mutable, .Lfunc_end3-t_mutable
	.cfi_endproc
                                        // -- End function
	.globl	t_init_value                    // -- Begin function t_init_value
	.p2align	2
	.type	t_init_value,@function
t_init_value:                           // @t_init_value
	.cfi_startproc
// %bb.0:
	stp	x29, x30, [sp, #-16]!           // 16-byte Folded Spill
	.cfi_def_cfa_offset 16
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	adrp	x8, :got:._OBJC_REF_CLASS_Thing
	ldr	x8, [x8, :got_lo12:._OBJC_REF_CLASS_Thing]
	ldr	x0, [x8]
	adrp	x1, ".objc_selector_alloc_160:8"
	add	x1, x1, :lo12:".objc_selector_alloc_160:8"
	bl	objc_msgSend
	adrp	x1, ".objc_selector_initWithValue:_200:8i16"
	add	x1, x1, :lo12:".objc_selector_initWithValue:_200:8i16"
	mov	w2, #1                          // =0x1
	bl	objc_msgSend
	.cfi_def_cfa wsp, 16
	ldp	x29, x30, [sp], #16             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w30
	.cfi_restore w29
	b	objc_autoreleaseReturnValue
.Lfunc_end4:
	.size	t_init_value, .Lfunc_end4-t_init_value
	.cfi_endproc
                                        // -- End function
	.globl	t_make                          // -- Begin function t_make
	.p2align	2
	.type	t_make,@function
t_make:                                 // @t_make
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #48
	.cfi_def_cfa_offset 48
	stp	x29, x30, [sp, #32]             // 16-byte Folded Spill
	add	x29, sp, #32
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	mov	x1, x0
	sub	x0, x29, #8
	str	x0, [sp, #8]                    // 8-byte Folded Spill
	mov	x8, xzr
	str	x8, [sp]                        // 8-byte Folded Spill
	stur	xzr, [x29, #-8]
	bl	objc_storeStrong
	ldur	x0, [x29, #-8]
	adrp	x1, ".objc_selector_make_160:8"
	add	x1, x1, :lo12:".objc_selector_make_160:8"
	bl	objc_msgSend
	ldr	x1, [sp]                        // 8-byte Folded Reload
	mov	x2, x0
	ldr	x0, [sp, #8]                    // 8-byte Folded Reload
	str	x2, [sp, #16]                   // 8-byte Folded Spill
	bl	objc_storeStrong
	ldr	x0, [sp, #16]                   // 8-byte Folded Reload
	.cfi_def_cfa wsp, 48
	ldp	x29, x30, [sp, #32]             // 16-byte Folded Reload
	add	sp, sp, #48
	.cfi_def_cfa_offset 0
	.cfi_restore w30
	.cfi_restore w29
	b	objc_autoreleaseReturnValue
.Lfunc_end5:
	.size	t_make, .Lfunc_end5-t_make
	.cfi_endproc
                                        // -- End function
	.globl	t_peek                          // -- Begin function t_peek
	.p2align	2
	.type	t_peek,@function
t_peek:                                 // @t_peek
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #48
	.cfi_def_cfa_offset 48
	stp	x29, x30, [sp, #32]             // 16-byte Folded Spill
	add	x29, sp, #32
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	mov	x1, x0
	sub	x0, x29, #8
	str	x0, [sp, #8]                    // 8-byte Folded Spill
	mov	x8, xzr
	str	x8, [sp]                        // 8-byte Folded Spill
	stur	xzr, [x29, #-8]
	bl	objc_storeStrong
	ldur	x0, [x29, #-8]
	adrp	x1, ".objc_selector_peek_160:8"
	add	x1, x1, :lo12:".objc_selector_peek_160:8"
	bl	objc_msgSend
	//APP
	mov	x29, x29	// marker for objc_retainAutoreleaseReturnValue
	//NO_APP
	bl	objc_retainAutoreleasedReturnValue
	ldr	x1, [sp]                        // 8-byte Folded Reload
	mov	x2, x0
	ldr	x0, [sp, #8]                    // 8-byte Folded Reload
	str	x2, [sp, #16]                   // 8-byte Folded Spill
	bl	objc_storeStrong
	ldr	x0, [sp, #16]                   // 8-byte Folded Reload
	.cfi_def_cfa wsp, 48
	ldp	x29, x30, [sp, #32]             // 16-byte Folded Reload
	add	sp, sp, #48
	.cfi_def_cfa_offset 0
	.cfi_restore w30
	.cfi_restore w29
	b	objc_autoreleaseReturnValue
.Lfunc_end6:
	.size	t_peek, .Lfunc_end6-t_peek
	.cfi_endproc
                                        // -- End function
	.globl	t_take                          // -- Begin function t_take
	.p2align	2
	.type	t_take,@function
t_take:                                 // @t_take
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #80
	.cfi_def_cfa_offset 80
	stp	x29, x30, [sp, #64]             // 16-byte Folded Spill
	add	x29, sp, #64
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	str	x0, [sp, #16]                   // 8-byte Folded Spill
	mov	x0, x1
	ldr	x1, [sp, #16]                   // 8-byte Folded Reload
	str	x0, [sp, #24]                   // 8-byte Folded Spill
	sub	x0, x29, #8
                                        // kill: def $x8 killed $xzr
	stur	xzr, [x29, #-8]
	bl	objc_storeStrong
	ldr	x1, [sp, #24]                   // 8-byte Folded Reload
	sub	x0, x29, #16
	stur	xzr, [x29, #-16]
	bl	objc_storeStrong
	ldur	x8, [x29, #-8]
	str	x8, [sp, #32]                   // 8-byte Folded Spill
	ldur	x0, [x29, #-16]
	adrp	x8, :got:objc_retain
	ldr	x8, [x8, :got_lo12:objc_retain]
	blr	x8
	ldr	x8, [sp, #32]                   // 8-byte Folded Reload
	stur	x0, [x29, #-24]                 // 8-byte Folded Spill
	cbz	x8, .LBB7_2
	b	.LBB7_1
.LBB7_1:
	ldur	x2, [x29, #-24]                 // 8-byte Folded Reload
	ldr	x0, [sp, #32]                   // 8-byte Folded Reload
	adrp	x1, ".objc_selector_take:_v240:816"
	add	x1, x1, :lo12:".objc_selector_take:_v240:816"
	bl	objc_msgSend
	b	.LBB7_3
.LBB7_2:
	ldur	x0, [x29, #-24]                 // 8-byte Folded Reload
	adrp	x8, :got:objc_release
	ldr	x8, [x8, :got_lo12:objc_release]
	blr	x8
	b	.LBB7_3
.LBB7_3:
	sub	x0, x29, #16
	mov	x1, xzr
	str	x1, [sp, #8]                    // 8-byte Folded Spill
	bl	objc_storeStrong
	ldr	x1, [sp, #8]                    // 8-byte Folded Reload
	sub	x0, x29, #8
	bl	objc_storeStrong
	.cfi_def_cfa wsp, 80
	ldp	x29, x30, [sp, #64]             // 16-byte Folded Reload
	add	sp, sp, #80
	.cfi_def_cfa_offset 0
	.cfi_restore w30
	.cfi_restore w29
	ret
.Lfunc_end7:
	.size	t_take, .Lfunc_end7-t_take
	.cfi_endproc
                                        // -- End function
	.globl	t_eat                           // -- Begin function t_eat
	.p2align	2
	.type	t_eat,@function
t_eat:                                  // @t_eat
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #48
	.cfi_def_cfa_offset 48
	stp	x29, x30, [sp, #32]             // 16-byte Folded Spill
	add	x29, sp, #32
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	mov	x1, x0
	sub	x0, x29, #8
	str	x0, [sp, #8]                    // 8-byte Folded Spill
	mov	x8, xzr
	str	x8, [sp, #16]                   // 8-byte Folded Spill
	stur	xzr, [x29, #-8]
	bl	objc_storeStrong
	ldur	x0, [x29, #-8]
	adrp	x8, :got:objc_retain
	ldr	x8, [x8, :got_lo12:objc_retain]
	blr	x8
	adrp	x1, ".objc_selector_eat_v160:8"
	add	x1, x1, :lo12:".objc_selector_eat_v160:8"
	bl	objc_msgSend
	ldr	x0, [sp, #8]                    // 8-byte Folded Reload
	ldr	x1, [sp, #16]                   // 8-byte Folded Reload
	bl	objc_storeStrong
	.cfi_def_cfa wsp, 48
	ldp	x29, x30, [sp, #32]             // 16-byte Folded Reload
	add	sp, sp, #48
	.cfi_def_cfa_offset 0
	.cfi_restore w30
	.cfi_restore w29
	ret
.Lfunc_end8:
	.size	t_eat, .Lfunc_end8-t_eat
	.cfi_endproc
                                        // -- End function
	.globl	t_alloc_like                    // -- Begin function t_alloc_like
	.p2align	2
	.type	t_alloc_like,@function
t_alloc_like:                           // @t_alloc_like
	.cfi_startproc
// %bb.0:
	stp	x29, x30, [sp, #-16]!           // 16-byte Folded Spill
	.cfi_def_cfa_offset 16
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	adrp	x8, :got:._OBJC_REF_CLASS_Thing
	ldr	x8, [x8, :got_lo12:._OBJC_REF_CLASS_Thing]
	ldr	x0, [x8]
	adrp	x1, ".objc_selector_allocLike_160:8"
	add	x1, x1, :lo12:".objc_selector_allocLike_160:8"
	bl	objc_msgSend
	.cfi_def_cfa wsp, 16
	ldp	x29, x30, [sp], #16             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w30
	.cfi_restore w29
	b	objc_autoreleaseReturnValue
.Lfunc_end9:
	.size	t_alloc_like, .Lfunc_end9-t_alloc_like
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _i_Thing__initWithValue_
	.type	_i_Thing__initWithValue_,@function
_i_Thing__initWithValue_:               // @_i_Thing__initWithValue_
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #96
	.cfi_def_cfa_offset 96
	stp	x29, x30, [sp, #80]             // 16-byte Folded Spill
	add	x29, sp, #80
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	sub	x8, x29, #8
	str	x8, [sp, #24]                   // 8-byte Folded Spill
	stur	x0, [x29, #-8]
	stur	x1, [x29, #-16]
	stur	w2, [x29, #-20]
	ldur	x9, [x29, #-8]
	str	x9, [sp, #8]                    // 8-byte Folded Spill
	mov	x8, xzr
	str	x8, [sp, #16]                   // 8-byte Folded Spill
	stur	xzr, [x29, #-8]
	adrp	x8, :got:._OBJC_REF_CLASS_Object
	ldr	x8, [x8, :got_lo12:._OBJC_REF_CLASS_Object]
	ldr	x8, [x8]
	add	x0, sp, #40
	str	x9, [sp, #40]
	str	x8, [sp, #48]
	adrp	x1, .objc_selector_init_
	add	x1, x1, :lo12:.objc_selector_init_
	str	x1, [sp]                        // 8-byte Folded Spill
	bl	objc_msg_lookup_super
	ldr	x1, [sp]                        // 8-byte Folded Reload
	mov	x8, x0
	ldr	x0, [sp, #8]                    // 8-byte Folded Reload
	blr	x8
	mov	x1, x0
	ldr	x0, [sp, #24]                   // 8-byte Folded Reload
	mov	x8, x1
	stur	x8, [x29, #-8]
	bl	objc_storeStrong
	ldur	x0, [x29, #-8]
	adrp	x8, :got:objc_retain
	ldr	x8, [x8, :got_lo12:objc_retain]
	blr	x8
	ldr	x1, [sp, #16]                   // 8-byte Folded Reload
	mov	x2, x0
	ldr	x0, [sp, #24]                   // 8-byte Folded Reload
	str	x2, [sp, #32]                   // 8-byte Folded Spill
	bl	objc_storeStrong
	ldr	x0, [sp, #32]                   // 8-byte Folded Reload
	.cfi_def_cfa wsp, 96
	ldp	x29, x30, [sp, #80]             // 16-byte Folded Reload
	add	sp, sp, #96
	.cfi_def_cfa_offset 0
	.cfi_restore w30
	.cfi_restore w29
	ret
.Lfunc_end10:
	.size	_i_Thing__initWithValue_, .Lfunc_end10-_i_Thing__initWithValue_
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
.Lfunc_end11:
	.size	.objcv2_load_function, .Lfunc_end11-.objcv2_load_function
	.cfi_endproc
                                        // -- End function
	.type	._OBJC_REF_CLASS_Thing,@object  // @._OBJC_REF_CLASS_Thing
	.section	__objc_class_refs,"aw",@progbits
	.globl	._OBJC_REF_CLASS_Thing
	.p2align	3, 0x0
._OBJC_REF_CLASS_Thing:
	.xword	._OBJC_CLASS_Thing
	.size	._OBJC_REF_CLASS_Thing, 8

	.hidden	.objc_sel_name_alloc            // @.objc_sel_name_alloc
	.type	.objc_sel_name_alloc,@object
	.section	.rodata..objc_sel_name_alloc,"aG",@progbits,.objc_sel_name_alloc,comdat
	.weak	.objc_sel_name_alloc
	.p2align	2, 0x0
.objc_sel_name_alloc:
	.asciz	"alloc"
	.size	.objc_sel_name_alloc, 6

	.hidden	".objc_sel_types_160:8"         // @".objc_sel_types_\0116\010:8"
	.type	".objc_sel_types_160:8",@object
	.section	".rodata..objc_sel_types_160:8","aG",@progbits,".objc_sel_types_160:8",comdat
	.weak	".objc_sel_types_160:8"
	.p2align	2, 0x0
".objc_sel_types_160:8":
	.asciz	"@16@0:8"
	.size	".objc_sel_types_160:8", 8

	.hidden	".objc_selector_alloc_160:8"    // @".objc_selector_alloc_\0116\010:8"
	.type	".objc_selector_alloc_160:8",@object
	.section	__objc_selectors,"awG",@progbits,".objc_selector_alloc_160:8",comdat
	.weak	".objc_selector_alloc_160:8"
	.p2align	3, 0x0
".objc_selector_alloc_160:8":
	.xword	.objc_sel_name_alloc
	.xword	".objc_sel_types_160:8"
	.size	".objc_selector_alloc_160:8", 16

	.hidden	.objc_sel_name_init             // @.objc_sel_name_init
	.type	.objc_sel_name_init,@object
	.section	.rodata..objc_sel_name_init,"aG",@progbits,.objc_sel_name_init,comdat
	.weak	.objc_sel_name_init
	.p2align	2, 0x0
.objc_sel_name_init:
	.asciz	"init"
	.size	.objc_sel_name_init, 5

	.hidden	".objc_selector_init_160:8"     // @".objc_selector_init_\0116\010:8"
	.type	".objc_selector_init_160:8",@object
	.section	__objc_selectors,"awG",@progbits,".objc_selector_init_160:8",comdat
	.weak	".objc_selector_init_160:8"
	.p2align	3, 0x0
".objc_selector_init_160:8":
	.xword	.objc_sel_name_init
	.xword	".objc_sel_types_160:8"
	.size	".objc_selector_init_160:8", 16

	.hidden	.objc_sel_name_new              // @.objc_sel_name_new
	.type	.objc_sel_name_new,@object
	.section	.rodata..objc_sel_name_new,"aG",@progbits,.objc_sel_name_new,comdat
	.weak	.objc_sel_name_new
	.p2align	2, 0x0
.objc_sel_name_new:
	.asciz	"new"
	.size	.objc_sel_name_new, 4

	.hidden	".objc_selector_new_160:8"      // @".objc_selector_new_\0116\010:8"
	.type	".objc_selector_new_160:8",@object
	.section	__objc_selectors,"awG",@progbits,".objc_selector_new_160:8",comdat
	.weak	".objc_selector_new_160:8"
	.p2align	3, 0x0
".objc_selector_new_160:8":
	.xword	.objc_sel_name_new
	.xword	".objc_sel_types_160:8"
	.size	".objc_selector_new_160:8", 16

	.hidden	.objc_sel_name_copy             // @.objc_sel_name_copy
	.type	.objc_sel_name_copy,@object
	.section	.rodata..objc_sel_name_copy,"aG",@progbits,.objc_sel_name_copy,comdat
	.weak	.objc_sel_name_copy
	.p2align	2, 0x0
.objc_sel_name_copy:
	.asciz	"copy"
	.size	.objc_sel_name_copy, 5

	.hidden	".objc_selector_copy_160:8"     // @".objc_selector_copy_\0116\010:8"
	.type	".objc_selector_copy_160:8",@object
	.section	__objc_selectors,"awG",@progbits,".objc_selector_copy_160:8",comdat
	.weak	".objc_selector_copy_160:8"
	.p2align	3, 0x0
".objc_selector_copy_160:8":
	.xword	.objc_sel_name_copy
	.xword	".objc_sel_types_160:8"
	.size	".objc_selector_copy_160:8", 16

	.hidden	.objc_sel_name_mutableCopy      // @.objc_sel_name_mutableCopy
	.type	.objc_sel_name_mutableCopy,@object
	.section	.rodata..objc_sel_name_mutableCopy,"aG",@progbits,.objc_sel_name_mutableCopy,comdat
	.weak	.objc_sel_name_mutableCopy
	.p2align	2, 0x0
.objc_sel_name_mutableCopy:
	.asciz	"mutableCopy"
	.size	.objc_sel_name_mutableCopy, 12

	.hidden	".objc_selector_mutableCopy_160:8" // @".objc_selector_mutableCopy_\0116\010:8"
	.type	".objc_selector_mutableCopy_160:8",@object
	.section	__objc_selectors,"awG",@progbits,".objc_selector_mutableCopy_160:8",comdat
	.weak	".objc_selector_mutableCopy_160:8"
	.p2align	3, 0x0
".objc_selector_mutableCopy_160:8":
	.xword	.objc_sel_name_mutableCopy
	.xword	".objc_sel_types_160:8"
	.size	".objc_selector_mutableCopy_160:8", 16

	.hidden	".objc_sel_name_initWithValue:" // @".objc_sel_name_initWithValue:"
	.type	".objc_sel_name_initWithValue:",@object
	.section	".rodata..objc_sel_name_initWithValue:","aG",@progbits,".objc_sel_name_initWithValue:",comdat
	.weak	".objc_sel_name_initWithValue:"
	.p2align	2, 0x0
".objc_sel_name_initWithValue:":
	.asciz	"initWithValue:"
	.size	".objc_sel_name_initWithValue:", 15

	.hidden	".objc_sel_types_200:8i16"      // @".objc_sel_types_\0120\010:8i16"
	.type	".objc_sel_types_200:8i16",@object
	.section	".rodata..objc_sel_types_200:8i16","aG",@progbits,".objc_sel_types_200:8i16",comdat
	.weak	".objc_sel_types_200:8i16"
	.p2align	2, 0x0
".objc_sel_types_200:8i16":
	.asciz	"@20@0:8i16"
	.size	".objc_sel_types_200:8i16", 11

	.hidden	".objc_selector_initWithValue:_200:8i16" // @".objc_selector_initWithValue:_\0120\010:8i16"
	.type	".objc_selector_initWithValue:_200:8i16",@object
	.section	__objc_selectors,"awG",@progbits,".objc_selector_initWithValue:_200:8i16",comdat
	.weak	".objc_selector_initWithValue:_200:8i16"
	.p2align	3, 0x0
".objc_selector_initWithValue:_200:8i16":
	.xword	".objc_sel_name_initWithValue:"
	.xword	".objc_sel_types_200:8i16"
	.size	".objc_selector_initWithValue:_200:8i16", 16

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

	.hidden	.objc_sel_name_peek             // @.objc_sel_name_peek
	.type	.objc_sel_name_peek,@object
	.section	.rodata..objc_sel_name_peek,"aG",@progbits,.objc_sel_name_peek,comdat
	.weak	.objc_sel_name_peek
	.p2align	2, 0x0
.objc_sel_name_peek:
	.asciz	"peek"
	.size	.objc_sel_name_peek, 5

	.hidden	".objc_selector_peek_160:8"     // @".objc_selector_peek_\0116\010:8"
	.type	".objc_selector_peek_160:8",@object
	.section	__objc_selectors,"awG",@progbits,".objc_selector_peek_160:8",comdat
	.weak	".objc_selector_peek_160:8"
	.p2align	3, 0x0
".objc_selector_peek_160:8":
	.xword	.objc_sel_name_peek
	.xword	".objc_sel_types_160:8"
	.size	".objc_selector_peek_160:8", 16

	.hidden	".objc_sel_name_take:"          // @".objc_sel_name_take:"
	.type	".objc_sel_name_take:",@object
	.section	".rodata..objc_sel_name_take:","aG",@progbits,".objc_sel_name_take:",comdat
	.weak	".objc_sel_name_take:"
	.p2align	2, 0x0
".objc_sel_name_take:":
	.asciz	"take:"
	.size	".objc_sel_name_take:", 6

	.hidden	".objc_sel_types_v240:816"      // @".objc_sel_types_v24\010:8\0116"
	.type	".objc_sel_types_v240:816",@object
	.section	".rodata..objc_sel_types_v240:816","aG",@progbits,".objc_sel_types_v240:816",comdat
	.weak	".objc_sel_types_v240:816"
	.p2align	2, 0x0
".objc_sel_types_v240:816":
	.asciz	"v24@0:8@16"
	.size	".objc_sel_types_v240:816", 11

	.hidden	".objc_selector_take:_v240:816" // @".objc_selector_take:_v24\010:8\0116"
	.type	".objc_selector_take:_v240:816",@object
	.section	__objc_selectors,"awG",@progbits,".objc_selector_take:_v240:816",comdat
	.weak	".objc_selector_take:_v240:816"
	.p2align	3, 0x0
".objc_selector_take:_v240:816":
	.xword	".objc_sel_name_take:"
	.xword	".objc_sel_types_v240:816"
	.size	".objc_selector_take:_v240:816", 16

	.hidden	.objc_sel_name_eat              // @.objc_sel_name_eat
	.type	.objc_sel_name_eat,@object
	.section	.rodata..objc_sel_name_eat,"aG",@progbits,.objc_sel_name_eat,comdat
	.weak	.objc_sel_name_eat
	.p2align	2, 0x0
.objc_sel_name_eat:
	.asciz	"eat"
	.size	.objc_sel_name_eat, 4

	.hidden	".objc_sel_types_v160:8"        // @".objc_sel_types_v16\010:8"
	.type	".objc_sel_types_v160:8",@object
	.section	".rodata..objc_sel_types_v160:8","aG",@progbits,".objc_sel_types_v160:8",comdat
	.weak	".objc_sel_types_v160:8"
	.p2align	2, 0x0
".objc_sel_types_v160:8":
	.asciz	"v16@0:8"
	.size	".objc_sel_types_v160:8", 8

	.hidden	".objc_selector_eat_v160:8"     // @".objc_selector_eat_v16\010:8"
	.type	".objc_selector_eat_v160:8",@object
	.section	__objc_selectors,"awG",@progbits,".objc_selector_eat_v160:8",comdat
	.weak	".objc_selector_eat_v160:8"
	.p2align	3, 0x0
".objc_selector_eat_v160:8":
	.xword	.objc_sel_name_eat
	.xword	".objc_sel_types_v160:8"
	.size	".objc_selector_eat_v160:8", 16

	.hidden	.objc_sel_name_allocLike        // @.objc_sel_name_allocLike
	.type	.objc_sel_name_allocLike,@object
	.section	.rodata..objc_sel_name_allocLike,"aG",@progbits,.objc_sel_name_allocLike,comdat
	.weak	.objc_sel_name_allocLike
	.p2align	2, 0x0
.objc_sel_name_allocLike:
	.asciz	"allocLike"
	.size	.objc_sel_name_allocLike, 10

	.hidden	".objc_selector_allocLike_160:8" // @".objc_selector_allocLike_\0116\010:8"
	.type	".objc_selector_allocLike_160:8",@object
	.section	__objc_selectors,"awG",@progbits,".objc_selector_allocLike_160:8",comdat
	.weak	".objc_selector_allocLike_160:8"
	.p2align	3, 0x0
".objc_selector_allocLike_160:8":
	.xword	.objc_sel_name_allocLike
	.xword	".objc_sel_types_160:8"
	.size	".objc_selector_allocLike_160:8", 16

	.hidden	.objc_selector_init_            // @.objc_selector_init_
	.type	.objc_selector_init_,@object
	.section	__objc_selectors,"awG",@progbits,.objc_selector_init_,comdat
	.weak	.objc_selector_init_
	.p2align	3, 0x0
.objc_selector_init_:
	.xword	.objc_sel_name_init
	.xword	0
	.size	.objc_selector_init_, 16

	.type	.L__unnamed_1,@object           // @0
	.section	.rodata.str1.1,"aMS",@progbits,1
.L__unnamed_1:
	.asciz	"Thing"
	.size	.L__unnamed_1, 6

	.type	._OBJC_METACLASS_Thing,@object  // @._OBJC_METACLASS_Thing
	.data
	.p2align	3, 0x0
._OBJC_METACLASS_Thing:
	.xword	0
	.xword	0
	.xword	.L__unnamed_1
	.xword	0                               // 0x0
	.xword	1                               // 0x1
	.xword	0                               // 0x0
	.xword	0
	.xword	0
	.xword	0
	.xword	0
	.xword	0
	.xword	0
	.xword	0
	.xword	0
	.xword	0
	.xword	0                               // 0x0
	.xword	0
	.size	._OBJC_METACLASS_Thing, 136

	.type	.L__unnamed_2,@object           // @1
	.section	.rodata.str1.1,"aMS",@progbits,1
.L__unnamed_2:
	.asciz	"@20@0:8i16"
	.size	.L__unnamed_2, 11

	.type	.objc_method_list,@object       // @.objc_method_list
	.data
	.p2align	3, 0x0
.objc_method_list:
	.xword	0
	.word	1                               // 0x1
	.zero	4
	.xword	24                              // 0x18
	.xword	_i_Thing__initWithValue_
	.xword	".objc_selector_initWithValue:_200:8i16"
	.xword	.L__unnamed_2
	.size	.objc_method_list, 48

	.type	._OBJC_CLASS_Thing,@object      // @._OBJC_CLASS_Thing
	.globl	._OBJC_CLASS_Thing
	.p2align	3, 0x0
._OBJC_CLASS_Thing:
	.xword	._OBJC_METACLASS_Thing
	.xword	._OBJC_CLASS_Object
	.xword	.L__unnamed_1
	.xword	0                               // 0x0
	.xword	0                               // 0x0
	.xword	0                               // 0x0
	.xword	0
	.xword	.objc_method_list
	.xword	0
	.xword	0
	.xword	0
	.xword	0
	.xword	0
	.xword	0
	.xword	0
	.xword	0                               // 0x0
	.xword	0
	.size	._OBJC_CLASS_Thing, 136

	.type	._OBJC_INIT_CLASS_Thing,@object // @._OBJC_INIT_CLASS_Thing
	.section	__objc_classes,"awR",@progbits,unique,1
	.globl	._OBJC_INIT_CLASS_Thing
	.p2align	3, 0x0
._OBJC_INIT_CLASS_Thing:
	.xword	._OBJC_CLASS_Thing
	.size	._OBJC_INIT_CLASS_Thing, 8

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
	.section	.init_array,"awGR",@init_array,.objc_ctor,comdat,unique,2
	.weak	.objc_ctor
	.p2align	3, 0x0
.objc_ctor:
	.xword	.objcv2_load_function
	.size	.objc_ctor, 8

	.hidden	.objc_null_selector             // @.objc_null_selector
	.type	.objc_null_selector,@object
	.section	__objc_selectors,"awGR",@progbits,.objc_null_selector,comdat,unique,3
	.weak	.objc_null_selector
	.p2align	3, 0x0
.objc_null_selector:
	.zero	16
	.size	.objc_null_selector, 16

	.hidden	.objc_null_category             // @.objc_null_category
	.type	.objc_null_category,@object
	.section	__objc_cats,"awGR",@progbits,.objc_null_category,comdat,unique,4
	.weak	.objc_null_category
	.p2align	3, 0x0
.objc_null_category:
	.zero	56
	.size	.objc_null_category, 56

	.hidden	.objc_null_protocol             // @.objc_null_protocol
	.type	.objc_null_protocol,@object
	.section	__objc_protocols,"awGR",@progbits,.objc_null_protocol,comdat,unique,5
	.weak	.objc_null_protocol
	.p2align	3, 0x0
.objc_null_protocol:
	.zero	88
	.size	.objc_null_protocol, 88

	.hidden	.objc_null_protocol_ref         // @.objc_null_protocol_ref
	.type	.objc_null_protocol_ref,@object
	.section	__objc_protocol_refs,"awGR",@progbits,.objc_null_protocol_ref,comdat,unique,6
	.weak	.objc_null_protocol_ref
	.p2align	3, 0x0
.objc_null_protocol_ref:
	.zero	8
	.size	.objc_null_protocol_ref, 8

	.hidden	.objc_null_class_alias          // @.objc_null_class_alias
	.type	.objc_null_class_alias,@object
	.section	__objc_class_aliases,"awGR",@progbits,.objc_null_class_alias,comdat,unique,7
	.weak	.objc_null_class_alias
	.p2align	3, 0x0
.objc_null_class_alias:
	.zero	16
	.size	.objc_null_class_alias, 16

	.hidden	.objc_null_constant_string      // @.objc_null_constant_string
	.type	.objc_null_constant_string,@object
	.section	__objc_constant_string,"awGR",@progbits,.objc_null_constant_string,comdat,unique,8
	.weak	.objc_null_constant_string
	.p2align	3, 0x0
.objc_null_constant_string:
	.zero	32
	.size	.objc_null_constant_string, 32

	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym objc_msgSend
	.addrsig_sym _i_Thing__initWithValue_
	.addrsig_sym objc_msg_lookup_super
	.addrsig_sym .objcv2_load_function
	.addrsig_sym __objc_load
	.addrsig_sym objc_autoreleaseReturnValue
	.addrsig_sym objc_storeStrong
	.addrsig_sym objc_retainAutoreleasedReturnValue
	.addrsig_sym objc_retain
	.addrsig_sym objc_release
	.addrsig_sym ._OBJC_REF_CLASS_Thing
	.addrsig_sym .objc_sel_name_alloc
	.addrsig_sym ".objc_sel_types_160:8"
	.addrsig_sym ".objc_selector_alloc_160:8"
	.addrsig_sym .objc_sel_name_init
	.addrsig_sym ".objc_selector_init_160:8"
	.addrsig_sym .objc_sel_name_new
	.addrsig_sym ".objc_selector_new_160:8"
	.addrsig_sym .objc_sel_name_copy
	.addrsig_sym ".objc_selector_copy_160:8"
	.addrsig_sym .objc_sel_name_mutableCopy
	.addrsig_sym ".objc_selector_mutableCopy_160:8"
	.addrsig_sym ".objc_sel_name_initWithValue:"
	.addrsig_sym ".objc_sel_types_200:8i16"
	.addrsig_sym ".objc_selector_initWithValue:_200:8i16"
	.addrsig_sym .objc_sel_name_make
	.addrsig_sym ".objc_selector_make_160:8"
	.addrsig_sym .objc_sel_name_peek
	.addrsig_sym ".objc_selector_peek_160:8"
	.addrsig_sym ".objc_sel_name_take:"
	.addrsig_sym ".objc_sel_types_v240:816"
	.addrsig_sym ".objc_selector_take:_v240:816"
	.addrsig_sym .objc_sel_name_eat
	.addrsig_sym ".objc_sel_types_v160:8"
	.addrsig_sym ".objc_selector_eat_v160:8"
	.addrsig_sym .objc_sel_name_allocLike
	.addrsig_sym ".objc_selector_allocLike_160:8"
	.addrsig_sym .objc_selector_init_
	.addrsig_sym ._OBJC_REF_CLASS_Object
	.addrsig_sym ._OBJC_METACLASS_Thing
	.addrsig_sym ._OBJC_CLASS_Object
	.addrsig_sym .objc_method_list
	.addrsig_sym ._OBJC_CLASS_Thing
	.addrsig_sym ._OBJC_INIT_CLASS_Thing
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
	.addrsig_sym .objc_null_protocol
	.addrsig_sym .objc_null_protocol_ref
	.addrsig_sym .objc_null_class_alias
	.addrsig_sym .objc_null_constant_string
