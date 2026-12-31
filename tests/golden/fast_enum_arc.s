	.text
	.globl	t_each                          // -- Begin function t_each
	.p2align	2
	.type	t_each,@function
t_each:                                 // @t_each
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #304
	.cfi_def_cfa_offset 304
	stp	x29, x30, [sp, #272]            // 16-byte Folded Spill
	str	x28, [sp, #288]                 // 8-byte Folded Spill
	add	x29, sp, #272
	.cfi_def_cfa w29, 32
	.cfi_offset w28, -16
	.cfi_offset w30, -24
	.cfi_offset w29, -32
	mov	x1, x0
	sub	x0, x29, #8
                                        // kill: def $x8 killed $xzr
	stur	xzr, [x29, #-8]
	bl	objc_storeStrong
	sub	x0, x29, #80
	str	x0, [sp, #40]                   // 8-byte Folded Spill
	mov	x2, #64                         // =0x40
	mov	w1, wzr
	bl	memset
	ldur	x0, [x29, #-8]
	adrp	x8, :got:objc_retain
	ldr	x8, [x8, :got_lo12:objc_retain]
	blr	x8
	ldr	x2, [sp, #40]                   // 8-byte Folded Reload
	str	x0, [sp, #48]                   // 8-byte Folded Spill
	adrp	x1, ".objc_selector_countByEnumeratingWithState:objects:count:_"
	add	x1, x1, :lo12:".objc_selector_countByEnumeratingWithState:objects:count:_"
	add	x3, sp, #64
	mov	x4, #16                         // =0x10
	bl	objc_msgSend
	str	x0, [sp, #56]                   // 8-byte Folded Spill
	cbz	x0, .LBB0_7
	b	.LBB0_1
.LBB0_1:
	ldr	x0, [sp, #56]                   // 8-byte Folded Reload
	ldur	x8, [x29, #-64]
	ldr	x8, [x8]
	str	x8, [sp, #16]                   // 8-byte Folded Spill
	mov	x8, xzr
	str	x8, [sp, #24]                   // 8-byte Folded Spill
	str	x0, [sp, #32]                   // 8-byte Folded Spill
	b	.LBB0_2
.LBB0_2:                                // =>This Inner Loop Header: Depth=1
	ldr	x9, [sp, #16]                   // 8-byte Folded Reload
	ldr	x8, [sp, #24]                   // 8-byte Folded Reload
	ldr	x10, [sp, #32]                  // 8-byte Folded Reload
	str	x10, [sp]                       // 8-byte Folded Spill
	str	x8, [sp, #8]                    // 8-byte Folded Spill
	ldur	x8, [x29, #-64]
	ldr	x8, [x8]
	subs	x8, x8, x9
	b.eq	.LBB0_4
	b	.LBB0_3
.LBB0_3:                                //   in Loop: Header=BB0_2 Depth=1
	ldr	x0, [sp, #48]                   // 8-byte Folded Reload
	bl	objc_enumerationMutation
	b	.LBB0_4
.LBB0_4:                                //   in Loop: Header=BB0_2 Depth=1
	ldr	x9, [sp, #8]                    // 8-byte Folded Reload
	ldur	x8, [x29, #-72]
	ldr	x8, [x8, x9, lsl #3]
	stur	x8, [x29, #-16]
	ldur	x0, [x29, #-16]
	bl	t_use
	b	.LBB0_5
.LBB0_5:                                //   in Loop: Header=BB0_2 Depth=1
	ldr	x0, [sp]                        // 8-byte Folded Reload
	ldr	x8, [sp, #8]                    // 8-byte Folded Reload
	add	x8, x8, #1
	subs	x9, x8, x0
	str	x8, [sp, #24]                   // 8-byte Folded Spill
	str	x0, [sp, #32]                   // 8-byte Folded Spill
	b.lo	.LBB0_2
	b	.LBB0_6
.LBB0_6:                                //   in Loop: Header=BB0_2 Depth=1
	ldr	x0, [sp, #48]                   // 8-byte Folded Reload
	adrp	x1, ".objc_selector_countByEnumeratingWithState:objects:count:_"
	add	x1, x1, :lo12:".objc_selector_countByEnumeratingWithState:objects:count:_"
	sub	x2, x29, #80
	add	x3, sp, #64
	mov	x4, #16                         // =0x10
	bl	objc_msgSend
	mov	x8, xzr
	str	x8, [sp, #24]                   // 8-byte Folded Spill
	mov	x8, x0
	str	x8, [sp, #32]                   // 8-byte Folded Spill
	cbnz	x0, .LBB0_2
	b	.LBB0_7
.LBB0_7:
	ldr	x0, [sp, #48]                   // 8-byte Folded Reload
	adrp	x8, :got:objc_release
	ldr	x8, [x8, :got_lo12:objc_release]
	blr	x8
	b	.LBB0_8
.LBB0_8:
	sub	x0, x29, #8
	mov	x1, xzr
	bl	objc_storeStrong
	.cfi_def_cfa wsp, 304
	ldr	x28, [sp, #288]                 // 8-byte Folded Reload
	ldp	x29, x30, [sp, #272]            // 16-byte Folded Reload
	add	sp, sp, #304
	.cfi_def_cfa_offset 0
	.cfi_restore w28
	.cfi_restore w30
	.cfi_restore w29
	ret
.Lfunc_end0:
	.size	t_each, .Lfunc_end0-t_each
	.cfi_endproc
                                        // -- End function
	.globl	t_each_existing                 // -- Begin function t_each_existing
	.p2align	2
	.type	t_each_existing,@function
t_each_existing:                        // @t_each_existing
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #336
	.cfi_def_cfa_offset 336
	stp	x29, x30, [sp, #304]            // 16-byte Folded Spill
	str	x28, [sp, #320]                 // 8-byte Folded Spill
	add	x29, sp, #304
	.cfi_def_cfa w29, 32
	.cfi_offset w28, -16
	.cfi_offset w30, -24
	.cfi_offset w29, -32
	sub	x8, x29, #80
	str	x8, [sp, #56]                   // 8-byte Folded Spill
	mov	x1, x0
	sub	x0, x29, #8
                                        // kill: def $x9 killed $xzr
	str	xzr, [x8, #72]
	bl	objc_storeStrong
	ldr	x8, [sp, #56]                   // 8-byte Folded Reload
	str	xzr, [x8, #64]
	sub	x0, x29, #80
	str	x0, [sp, #64]                   // 8-byte Folded Spill
	mov	x2, #64                         // =0x40
	mov	w1, wzr
	bl	memset
	ldr	x8, [sp, #56]                   // 8-byte Folded Reload
	ldr	x0, [x8, #72]
	adrp	x8, :got:objc_retain
	ldr	x8, [x8, :got_lo12:objc_retain]
	blr	x8
	ldr	x2, [sp, #64]                   // 8-byte Folded Reload
	str	x0, [sp, #72]                   // 8-byte Folded Spill
	adrp	x1, ".objc_selector_countByEnumeratingWithState:objects:count:_"
	add	x1, x1, :lo12:".objc_selector_countByEnumeratingWithState:objects:count:_"
	add	x3, sp, #96
	mov	x4, #16                         // =0x10
	bl	objc_msgSend
	str	x0, [sp, #80]                   // 8-byte Folded Spill
	cbz	x0, .LBB1_9
	b	.LBB1_1
.LBB1_1:
	ldr	x0, [sp, #80]                   // 8-byte Folded Reload
	ldr	x8, [sp, #56]                   // 8-byte Folded Reload
	ldr	x8, [x8, #16]
	ldr	x8, [x8]
	str	x8, [sp, #32]                   // 8-byte Folded Spill
	mov	x8, xzr
	str	x8, [sp, #40]                   // 8-byte Folded Spill
	str	x0, [sp, #48]                   // 8-byte Folded Spill
	b	.LBB1_2
.LBB1_2:                                // =>This Inner Loop Header: Depth=1
	ldr	x9, [sp, #32]                   // 8-byte Folded Reload
	ldr	x8, [sp, #56]                   // 8-byte Folded Reload
	ldr	x10, [sp, #40]                  // 8-byte Folded Reload
	ldr	x11, [sp, #48]                  // 8-byte Folded Reload
	str	x11, [sp, #16]                  // 8-byte Folded Spill
	str	x10, [sp, #24]                  // 8-byte Folded Spill
	ldr	x8, [x8, #16]
	ldr	x8, [x8]
	subs	x8, x8, x9
	b.eq	.LBB1_4
	b	.LBB1_3
.LBB1_3:                                //   in Loop: Header=BB1_2 Depth=1
	ldr	x0, [sp, #72]                   // 8-byte Folded Reload
	bl	objc_enumerationMutation
	b	.LBB1_4
.LBB1_4:                                //   in Loop: Header=BB1_2 Depth=1
	ldr	x8, [sp, #56]                   // 8-byte Folded Reload
	ldr	x9, [sp, #24]                   // 8-byte Folded Reload
	ldr	x8, [x8, #8]
	ldr	x1, [x8, x9, lsl #3]
	sub	x0, x29, #16
	bl	objc_storeStrong
	ldr	x8, [sp, #56]                   // 8-byte Folded Reload
	ldr	x8, [x8, #64]
	cbnz	x8, .LBB1_6
	b	.LBB1_5
.LBB1_5:
	mov	w8, #2                          // =0x2
	str	w8, [sp, #92]
	b	.LBB1_10
.LBB1_6:                                //   in Loop: Header=BB1_2 Depth=1
	b	.LBB1_7
.LBB1_7:                                //   in Loop: Header=BB1_2 Depth=1
	ldr	x0, [sp, #16]                   // 8-byte Folded Reload
	ldr	x8, [sp, #24]                   // 8-byte Folded Reload
	add	x8, x8, #1
	subs	x9, x8, x0
	str	x8, [sp, #40]                   // 8-byte Folded Spill
	str	x0, [sp, #48]                   // 8-byte Folded Spill
	b.lo	.LBB1_2
	b	.LBB1_8
.LBB1_8:                                //   in Loop: Header=BB1_2 Depth=1
	ldr	x0, [sp, #72]                   // 8-byte Folded Reload
	adrp	x1, ".objc_selector_countByEnumeratingWithState:objects:count:_"
	add	x1, x1, :lo12:".objc_selector_countByEnumeratingWithState:objects:count:_"
	sub	x2, x29, #80
	add	x3, sp, #96
	mov	x4, #16                         // =0x10
	bl	objc_msgSend
	mov	x8, xzr
	str	x8, [sp, #40]                   // 8-byte Folded Spill
	mov	x8, x0
	str	x8, [sp, #48]                   // 8-byte Folded Spill
	cbnz	x0, .LBB1_2
	b	.LBB1_9
.LBB1_9:
	sub	x0, x29, #16
	mov	x1, xzr
	bl	objc_storeStrong
	str	wzr, [sp, #92]
	b	.LBB1_10
.LBB1_10:
	ldr	x0, [sp, #72]                   // 8-byte Folded Reload
	adrp	x8, :got:objc_release
	ldr	x8, [x8, :got_lo12:objc_release]
	blr	x8
	ldr	w8, [sp, #92]
	cbz	w8, .LBB1_12
	b	.LBB1_11
.LBB1_11:
	b	.LBB1_13
.LBB1_12:
	b	.LBB1_13
.LBB1_13:
	ldr	x8, [sp, #56]                   // 8-byte Folded Reload
	sub	x9, x29, #16
	str	x9, [sp]                        // 8-byte Folded Spill
	ldr	x0, [x8, #64]
	bl	t_use
	ldr	x0, [sp]                        // 8-byte Folded Reload
	mov	x1, xzr
	str	x1, [sp, #8]                    // 8-byte Folded Spill
	bl	objc_storeStrong
	ldr	x1, [sp, #8]                    // 8-byte Folded Reload
	sub	x0, x29, #8
	bl	objc_storeStrong
	.cfi_def_cfa wsp, 336
	ldr	x28, [sp, #320]                 // 8-byte Folded Reload
	ldp	x29, x30, [sp, #304]            // 16-byte Folded Reload
	add	sp, sp, #336
	.cfi_def_cfa_offset 0
	.cfi_restore w28
	.cfi_restore w30
	.cfi_restore w29
	ret
// %bb.14:
.Lfunc_end1:
	.size	t_each_existing, .Lfunc_end1-t_each_existing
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
	.hidden	".objc_sel_name_countByEnumeratingWithState:objects:count:" // @".objc_sel_name_countByEnumeratingWithState:objects:count:"
	.type	".objc_sel_name_countByEnumeratingWithState:objects:count:",@object
	.section	".rodata..objc_sel_name_countByEnumeratingWithState:objects:count:","aG",@progbits,".objc_sel_name_countByEnumeratingWithState:objects:count:",comdat
	.weak	".objc_sel_name_countByEnumeratingWithState:objects:count:"
	.p2align	4, 0x0
".objc_sel_name_countByEnumeratingWithState:objects:count:":
	.asciz	"countByEnumeratingWithState:objects:count:"
	.size	".objc_sel_name_countByEnumeratingWithState:objects:count:", 43

	.hidden	".objc_selector_countByEnumeratingWithState:objects:count:_" // @".objc_selector_countByEnumeratingWithState:objects:count:_"
	.type	".objc_selector_countByEnumeratingWithState:objects:count:_",@object
	.section	__objc_selectors,"awG",@progbits,".objc_selector_countByEnumeratingWithState:objects:count:_",comdat
	.weak	".objc_selector_countByEnumeratingWithState:objects:count:_"
	.p2align	3, 0x0
".objc_selector_countByEnumeratingWithState:objects:count:_":
	.xword	".objc_sel_name_countByEnumeratingWithState:objects:count:"
	.xword	0
	.size	".objc_selector_countByEnumeratingWithState:objects:count:_", 16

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
	.addrsig_sym objc_enumerationMutation
	.addrsig_sym objc_msgSend
	.addrsig_sym t_use
	.addrsig_sym .objcv2_load_function
	.addrsig_sym __objc_load
	.addrsig_sym objc_storeStrong
	.addrsig_sym objc_retain
	.addrsig_sym objc_release
	.addrsig_sym ".objc_sel_name_countByEnumeratingWithState:objects:count:"
	.addrsig_sym ".objc_selector_countByEnumeratingWithState:objects:count:_"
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
