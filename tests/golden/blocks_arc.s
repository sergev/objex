	.text
	.globl	t_make                          // -- Begin function t_make
	.p2align	2
	.type	t_make,@function
t_make:                                 // @t_make
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #64
	.cfi_def_cfa_offset 64
	stp	x29, x30, [sp, #48]             // 16-byte Folded Spill
	add	x29, sp, #48
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	stur	w0, [x29, #-4]
	add	x0, sp, #8
	adrp	x8, :got:_NSConcreteStackBlock
	ldr	x8, [x8, :got_lo12:_NSConcreteStackBlock]
	str	x8, [sp, #8]
	mov	w8, #-1073741824                // =0xc0000000
	str	w8, [sp, #16]
	str	wzr, [sp, #20]
	adrp	x8, __t_make_block_invoke
	add	x8, x8, :lo12:__t_make_block_invoke
	str	x8, [sp, #24]
	adrp	x8, "__block_descriptor_36_e8_i12?0i8l"
	add	x8, x8, :lo12:"__block_descriptor_36_e8_i12?0i8l"
	str	x8, [sp, #32]
	ldur	w8, [x29, #-4]
	str	w8, [sp, #40]
	bl	objc_retainBlock
	.cfi_def_cfa wsp, 64
	ldp	x29, x30, [sp, #48]             // 16-byte Folded Reload
	add	sp, sp, #64
	.cfi_def_cfa_offset 0
	.cfi_restore w30
	.cfi_restore w29
	b	objc_autoreleaseReturnValue
.Lfunc_end0:
	.size	t_make, .Lfunc_end0-t_make
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function __t_make_block_invoke
	.type	__t_make_block_invoke,@function
__t_make_block_invoke:                  // @__t_make_block_invoke
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #32
	.cfi_def_cfa_offset 32
	mov	x8, x0
	str	x8, [sp, #24]
	str	w1, [sp, #20]
	mov	x8, x0
	str	x8, [sp, #8]
	ldr	w8, [sp, #20]
	ldr	w9, [x0, #32]
	add	w0, w8, w9
	add	sp, sp, #32
	.cfi_def_cfa_offset 0
	ret
.Lfunc_end1:
	.size	__t_make_block_invoke, .Lfunc_end1-__t_make_block_invoke
	.cfi_endproc
                                        // -- End function
	.globl	t_store                         // -- Begin function t_store
	.p2align	2
	.type	t_store,@function
t_store:                                // @t_store
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #64
	.cfi_def_cfa_offset 64
	stp	x29, x30, [sp, #48]             // 16-byte Folded Spill
	add	x29, sp, #48
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	stur	w0, [x29, #-4]
	add	x0, sp, #8
	adrp	x8, :got:_NSConcreteStackBlock
	ldr	x8, [x8, :got_lo12:_NSConcreteStackBlock]
	str	x8, [sp, #8]
	mov	w8, #-1073741824                // =0xc0000000
	str	w8, [sp, #16]
	str	wzr, [sp, #20]
	adrp	x8, __t_store_block_invoke
	add	x8, x8, :lo12:__t_store_block_invoke
	str	x8, [sp, #24]
	adrp	x8, "__block_descriptor_36_e8_i12?0i8l"
	add	x8, x8, :lo12:"__block_descriptor_36_e8_i12?0i8l"
	str	x8, [sp, #32]
	ldur	w8, [x29, #-4]
	str	w8, [sp, #40]
	bl	objc_retainBlock
	mov	x8, x0
	adrp	x9, t_global_fn
	ldr	x0, [x9, :lo12:t_global_fn]
	str	x8, [x9, :lo12:t_global_fn]
	adrp	x8, :got:objc_release
	ldr	x8, [x8, :got_lo12:objc_release]
	blr	x8
	.cfi_def_cfa wsp, 64
	ldp	x29, x30, [sp, #48]             // 16-byte Folded Reload
	add	sp, sp, #64
	.cfi_def_cfa_offset 0
	.cfi_restore w30
	.cfi_restore w29
	ret
.Lfunc_end2:
	.size	t_store, .Lfunc_end2-t_store
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function __t_store_block_invoke
	.type	__t_store_block_invoke,@function
__t_store_block_invoke:                 // @__t_store_block_invoke
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #32
	.cfi_def_cfa_offset 32
	mov	x8, x0
	str	x8, [sp, #24]
	str	w1, [sp, #20]
	mov	x8, x0
	str	x8, [sp, #8]
	ldr	w8, [sp, #20]
	ldr	w9, [x0, #32]
	mul	w0, w8, w9
	add	sp, sp, #32
	.cfi_def_cfa_offset 0
	ret
.Lfunc_end3:
	.size	__t_store_block_invoke, .Lfunc_end3-__t_store_block_invoke
	.cfi_endproc
                                        // -- End function
	.globl	t_pass                          // -- Begin function t_pass
	.p2align	2
	.type	t_pass,@function
t_pass:                                 // @t_pass
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #96
	.cfi_def_cfa_offset 96
	stp	x29, x30, [sp, #80]             // 16-byte Folded Spill
	add	x29, sp, #80
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	stur	w0, [x29, #-4]
	sub	x0, x29, #16
	str	x0, [sp, #8]                    // 8-byte Folded Spill
	mov	x8, xzr
	str	x8, [sp, #16]                   // 8-byte Folded Spill
	stur	xzr, [x29, #-16]
	bl	objc_storeStrong
	ldur	x0, [x29, #-16]
	add	x1, sp, #24
	adrp	x8, :got:_NSConcreteStackBlock
	ldr	x8, [x8, :got_lo12:_NSConcreteStackBlock]
	str	x8, [sp, #24]
	mov	w8, #-1073741824                // =0xc0000000
	str	w8, [sp, #32]
	str	wzr, [sp, #36]
	adrp	x8, __t_pass_block_invoke
	add	x8, x8, :lo12:__t_pass_block_invoke
	str	x8, [sp, #40]
	adrp	x8, "__block_descriptor_36_e8_i12?0i8l"
	add	x8, x8, :lo12:"__block_descriptor_36_e8_i12?0i8l"
	str	x8, [sp, #48]
	ldur	w8, [x29, #-4]
	str	w8, [sp, #56]
	ldr	x8, [x0, #16]
	blr	x8
	ldr	x0, [sp, #8]                    // 8-byte Folded Reload
	ldr	x1, [sp, #16]                   // 8-byte Folded Reload
	bl	objc_storeStrong
	.cfi_def_cfa wsp, 96
	ldp	x29, x30, [sp, #80]             // 16-byte Folded Reload
	add	sp, sp, #96
	.cfi_def_cfa_offset 0
	.cfi_restore w30
	.cfi_restore w29
	ret
.Lfunc_end4:
	.size	t_pass, .Lfunc_end4-t_pass
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function __t_pass_block_invoke
	.type	__t_pass_block_invoke,@function
__t_pass_block_invoke:                  // @__t_pass_block_invoke
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #32
	.cfi_def_cfa_offset 32
	mov	x8, x0
	str	x8, [sp, #24]
	str	w1, [sp, #20]
	mov	x8, x0
	str	x8, [sp, #8]
	ldr	w8, [sp, #20]
	ldr	w9, [x0, #32]
	subs	w0, w8, w9
	add	sp, sp, #32
	.cfi_def_cfa_offset 0
	ret
.Lfunc_end5:
	.size	__t_pass_block_invoke, .Lfunc_end5-__t_pass_block_invoke
	.cfi_endproc
                                        // -- End function
	.globl	t_nest                          // -- Begin function t_nest
	.p2align	2
	.type	t_nest,@function
t_nest:                                 // @t_nest
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #112
	.cfi_def_cfa_offset 112
	stp	x29, x30, [sp, #96]             // 16-byte Folded Spill
	add	x29, sp, #96
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	mov	x1, x0
	sub	x0, x29, #8
	str	x0, [sp, #24]                   // 8-byte Folded Spill
	mov	x8, xzr
	str	x8, [sp, #32]                   // 8-byte Folded Spill
	stur	xzr, [x29, #-8]
	bl	objc_storeStrong
	add	x8, sp, #48
	str	x8, [sp, #8]                    // 8-byte Folded Spill
	adrp	x8, :got:_NSConcreteStackBlock
	ldr	x8, [x8, :got_lo12:_NSConcreteStackBlock]
	str	x8, [sp, #48]
	mov	w8, #-1040187392                // =0xc2000000
	str	w8, [sp, #56]
	str	wzr, [sp, #60]
	adrp	x8, __t_nest_block_invoke
	add	x8, x8, :lo12:__t_nest_block_invoke
	str	x8, [sp, #64]
	adrp	x8, "__block_descriptor_40_e8_32bs_e8_i12?0i8l"
	add	x8, x8, :lo12:"__block_descriptor_40_e8_32bs_e8_i12?0i8l"
	str	x8, [sp, #72]
	ldur	x0, [x29, #-8]
	adrp	x8, :got:objc_retain
	ldr	x8, [x8, :got_lo12:objc_retain]
	blr	x8
	mov	x8, x0
	ldr	x0, [sp, #8]                    // 8-byte Folded Reload
	add	x9, x0, #32
	str	x9, [sp, #16]                   // 8-byte Folded Spill
	str	x8, [sp, #80]
	bl	objc_retainBlock
	ldr	x1, [sp, #32]                   // 8-byte Folded Reload
	mov	x2, x0
	ldr	x0, [sp, #16]                   // 8-byte Folded Reload
	str	x2, [sp, #40]                   // 8-byte Folded Spill
	bl	objc_storeStrong
	ldr	x0, [sp, #24]                   // 8-byte Folded Reload
	ldr	x1, [sp, #32]                   // 8-byte Folded Reload
	bl	objc_storeStrong
	ldr	x0, [sp, #40]                   // 8-byte Folded Reload
	.cfi_def_cfa wsp, 112
	ldp	x29, x30, [sp, #96]             // 16-byte Folded Reload
	add	sp, sp, #112
	.cfi_def_cfa_offset 0
	.cfi_restore w30
	.cfi_restore w29
	b	objc_autoreleaseReturnValue
.Lfunc_end6:
	.size	t_nest, .Lfunc_end6-t_nest
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function __t_nest_block_invoke
	.type	__t_nest_block_invoke,@function
__t_nest_block_invoke:                  // @__t_nest_block_invoke
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #48
	.cfi_def_cfa_offset 48
	stp	x29, x30, [sp, #32]             // 16-byte Folded Spill
	add	x29, sp, #32
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	mov	x8, x0
	stur	x8, [x29, #-8]
	stur	w1, [x29, #-12]
	mov	x8, x0
	str	x8, [sp, #8]
	ldr	x8, [x0, #32]
	str	x8, [sp]                        // 8-byte Folded Spill
	ldr	x0, [x0, #32]
	ldur	w1, [x29, #-12]
	ldr	x8, [x0, #16]
	blr	x8
	mov	w1, w0
	ldr	x0, [sp]                        // 8-byte Folded Reload
	ldr	x8, [x0, #16]
	blr	x8
	.cfi_def_cfa wsp, 48
	ldp	x29, x30, [sp, #32]             // 16-byte Folded Reload
	add	sp, sp, #48
	.cfi_def_cfa_offset 0
	.cfi_restore w30
	.cfi_restore w29
	ret
.Lfunc_end7:
	.size	__t_nest_block_invoke, .Lfunc_end7-__t_nest_block_invoke
	.cfi_endproc
                                        // -- End function
	.section	.text.__copy_helper_block_e8_32b,"axG",@progbits,__copy_helper_block_e8_32b,comdat
	.hidden	__copy_helper_block_e8_32b      // -- Begin function __copy_helper_block_e8_32b
	.weak	__copy_helper_block_e8_32b
	.p2align	2
	.type	__copy_helper_block_e8_32b,@function
__copy_helper_block_e8_32b:             // @__copy_helper_block_e8_32b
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
	str	x1, [sp]
	ldr	x9, [sp]
	ldr	x8, [sp, #8]
	ldr	x1, [x9, #32]
	add	x0, x8, #32
	mov	w2, #7                          // =0x7
	bl	_Block_object_assign
	.cfi_def_cfa wsp, 32
	ldp	x29, x30, [sp, #16]             // 16-byte Folded Reload
	add	sp, sp, #32
	.cfi_def_cfa_offset 0
	.cfi_restore w30
	.cfi_restore w29
	ret
.Lfunc_end8:
	.size	__copy_helper_block_e8_32b, .Lfunc_end8-__copy_helper_block_e8_32b
	.cfi_endproc
                                        // -- End function
	.section	.text.__destroy_helper_block_e8_32s,"axG",@progbits,__destroy_helper_block_e8_32s,comdat
	.hidden	__destroy_helper_block_e8_32s   // -- Begin function __destroy_helper_block_e8_32s
	.weak	__destroy_helper_block_e8_32s
	.p2align	2
	.type	__destroy_helper_block_e8_32s,@function
__destroy_helper_block_e8_32s:          // @__destroy_helper_block_e8_32s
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
	ldr	x8, [sp, #8]
	add	x0, x8, #32
	mov	x1, xzr
	bl	objc_storeStrong
	.cfi_def_cfa wsp, 32
	ldp	x29, x30, [sp, #16]             // 16-byte Folded Reload
	add	sp, sp, #32
	.cfi_def_cfa_offset 0
	.cfi_restore w30
	.cfi_restore w29
	ret
.Lfunc_end9:
	.size	__destroy_helper_block_e8_32s, .Lfunc_end9-__destroy_helper_block_e8_32s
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
.Lfunc_end10:
	.size	.objcv2_load_function, .Lfunc_end10-.objcv2_load_function
	.cfi_endproc
                                        // -- End function
	.type	.L.str,@object                  // @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"i12@?0i8"
	.size	.L.str, 9

	.hidden	"__block_descriptor_36_e8_i12?0i8l" // @"__block_descriptor_36_e8_i12\01?0i8l"
	.type	"__block_descriptor_36_e8_i12?0i8l",@object
	.section	".data.rel.ro.__block_descriptor_36_e8_i12?0i8l","awG",@progbits,"__block_descriptor_36_e8_i12?0i8l",comdat
	.weak	"__block_descriptor_36_e8_i12?0i8l"
	.p2align	3, 0x0
"__block_descriptor_36_e8_i12?0i8l":
	.xword	0                               // 0x0
	.xword	36                              // 0x24
	.xword	.L.str
	.xword	0
	.size	"__block_descriptor_36_e8_i12?0i8l", 32

	.type	t_global_fn,@object             // @t_global_fn
	.bss
	.globl	t_global_fn
	.p2align	3, 0x0
t_global_fn:
	.xword	0
	.size	t_global_fn, 8

	.hidden	"__block_descriptor_40_e8_32bs_e8_i12?0i8l" // @"__block_descriptor_40_e8_32bs_e8_i12\01?0i8l"
	.type	"__block_descriptor_40_e8_32bs_e8_i12?0i8l",@object
	.section	".data.rel.ro.__block_descriptor_40_e8_32bs_e8_i12?0i8l","awG",@progbits,"__block_descriptor_40_e8_32bs_e8_i12?0i8l",comdat
	.weak	"__block_descriptor_40_e8_32bs_e8_i12?0i8l"
	.p2align	3, 0x0
"__block_descriptor_40_e8_32bs_e8_i12?0i8l":
	.xword	0                               // 0x0
	.xword	40                              // 0x28
	.xword	__copy_helper_block_e8_32b
	.xword	__destroy_helper_block_e8_32s
	.xword	.L.str
	.xword	0
	.size	"__block_descriptor_40_e8_32bs_e8_i12?0i8l", 48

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
	.addrsig_sym __t_make_block_invoke
	.addrsig_sym __t_store_block_invoke
	.addrsig_sym __t_pass_block_invoke
	.addrsig_sym __t_nest_block_invoke
	.addrsig_sym _Block_object_assign
	.addrsig_sym .objcv2_load_function
	.addrsig_sym __objc_load
	.addrsig_sym objc_retainBlock
	.addrsig_sym objc_autoreleaseReturnValue
	.addrsig_sym objc_release
	.addrsig_sym objc_storeStrong
	.addrsig_sym objc_retain
	.addrsig_sym _NSConcreteStackBlock
	.addrsig_sym t_global_fn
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
