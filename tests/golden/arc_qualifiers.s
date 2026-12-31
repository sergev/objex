	.text
	.globl	t_unsafe                        // -- Begin function t_unsafe
	.p2align	2
	.type	t_unsafe,@function
t_unsafe:                               // @t_unsafe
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
	str	x0, [sp]                        // 8-byte Folded Spill
	mov	x8, xzr
	str	x8, [sp, #8]                    // 8-byte Folded Spill
	stur	xzr, [x29, #-8]
	bl	objc_storeStrong
	ldur	x8, [x29, #-8]
	str	x8, [sp, #16]
	ldr	x0, [sp, #16]
	bl	t_use
	ldr	x0, [sp]                        // 8-byte Folded Reload
	ldr	x1, [sp, #8]                    // 8-byte Folded Reload
	bl	objc_storeStrong
	.cfi_def_cfa wsp, 48
	ldp	x29, x30, [sp, #32]             // 16-byte Folded Reload
	add	sp, sp, #48
	.cfi_def_cfa_offset 0
	.cfi_restore w30
	.cfi_restore w29
	ret
.Lfunc_end0:
	.size	t_unsafe, .Lfunc_end0-t_unsafe
	.cfi_endproc
                                        // -- End function
	.globl	t_autoreleasing                 // -- Begin function t_autoreleasing
	.p2align	2
	.type	t_autoreleasing,@function
t_autoreleasing:                        // @t_autoreleasing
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
	bl	t_get
	//APP
	mov	x29, x29	// marker for objc_retainAutoreleaseReturnValue
	//NO_APP
	bl	objc_retainAutoreleasedReturnValue
	str	x0, [sp]                        // 8-byte Folded Spill
	bl	objc_autorelease
	ldr	x0, [sp]                        // 8-byte Folded Reload
	ldr	x8, [sp, #8]
	str	x0, [x8]
	.cfi_def_cfa wsp, 32
	ldp	x29, x30, [sp, #16]             // 16-byte Folded Reload
	add	sp, sp, #32
	.cfi_def_cfa_offset 0
	.cfi_restore w30
	.cfi_restore w29
	ret
.Lfunc_end1:
	.size	t_autoreleasing, .Lfunc_end1-t_autoreleasing
	.cfi_endproc
                                        // -- End function
	.globl	t_out_param                     // -- Begin function t_out_param
	.p2align	2
	.type	t_out_param,@function
t_out_param:                            // @t_out_param
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #96
	.cfi_def_cfa_offset 96
	stp	x29, x30, [sp, #80]             // 16-byte Folded Spill
	add	x29, sp, #80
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
	sub	x8, x29, #16
	str	x8, [sp, #16]                   // 8-byte Folded Spill
	stur	xzr, [x29, #-16]
	ldur	x0, [x29, #-8]
	ldur	x8, [x29, #-16]
	sub	x2, x29, #32
	stur	x8, [x29, #-32]
	adrp	x1, ".objc_selector_tryWith:_i240:8^16"
	add	x1, x1, :lo12:".objc_selector_tryWith:_i240:8^16"
	bl	objc_msgSend
	mov	w8, w0
	ldr	x0, [sp, #16]                   // 8-byte Folded Reload
	str	w8, [sp, #12]                   // 4-byte Folded Spill
	ldur	x1, [x29, #-32]
	bl	objc_storeStrong
	ldr	w0, [sp, #12]                   // 4-byte Folded Reload
	stur	w0, [x29, #-20]
	ldur	x0, [x29, #-16]
	bl	t_use
	ldr	x0, [sp, #16]                   // 8-byte Folded Reload
	ldr	x1, [sp, #32]                   // 8-byte Folded Reload
	ldur	w8, [x29, #-20]
	stur	w8, [x29, #-36]                 // 4-byte Folded Spill
	bl	objc_storeStrong
	ldr	x0, [sp, #24]                   // 8-byte Folded Reload
	ldr	x1, [sp, #32]                   // 8-byte Folded Reload
	bl	objc_storeStrong
	ldur	w0, [x29, #-36]                 // 4-byte Folded Reload
	.cfi_def_cfa wsp, 96
	ldp	x29, x30, [sp, #80]             // 16-byte Folded Reload
	add	sp, sp, #96
	.cfi_def_cfa_offset 0
	.cfi_restore w30
	.cfi_restore w29
	ret
.Lfunc_end2:
	.size	t_out_param, .Lfunc_end2-t_out_param
	.cfi_endproc
                                        // -- End function
	.globl	t_pair                          // -- Begin function t_pair
	.p2align	2
	.type	t_pair,@function
t_pair:                                 // @t_pair
.Lfunc_begin0:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gnustep_objc_personality_v0
	.cfi_lsda 28, .Lexception0
// %bb.0:
	sub	sp, sp, #80
	.cfi_def_cfa_offset 80
	stp	x29, x30, [sp, #64]             // 16-byte Folded Spill
	add	x29, sp, #64
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_remember_state
	mov	x1, x0
	sub	x0, x29, #8
                                        // kill: def $x8 killed $xzr
	stur	xzr, [x29, #-8]
	bl	objc_storeStrong
	ldur	x0, [x29, #-8]
	adrp	x8, :got:objc_retain
	ldr	x8, [x8, :got_lo12:objc_retain]
	blr	x8
	sub	x8, x29, #24
	str	x8, [sp]                        // 8-byte Folded Spill
	stur	x0, [x29, #-24]
	ldur	x0, [x29, #-8]
	adrp	x8, :got:objc_retain
	ldr	x8, [x8, :got_lo12:objc_retain]
	blr	x8
	ldr	x1, [sp]                        // 8-byte Folded Reload
	stur	x0, [x29, #-16]
	add	x0, sp, #24
	bl	__copy_constructor_8_8_s0_s8
	ldr	x0, [sp, #24]
.Ltmp0:
	bl	t_use
.Ltmp1:
	b	.LBB3_1
.LBB3_1:
	add	x0, sp, #24
	bl	__destructor_8_s0_s8
	sub	x0, x29, #24
	bl	__destructor_8_s0_s8
	sub	x0, x29, #8
	mov	x1, xzr
	bl	objc_storeStrong
	.cfi_def_cfa wsp, 80
	ldp	x29, x30, [sp, #64]             // 16-byte Folded Reload
	add	sp, sp, #80
	.cfi_def_cfa_offset 0
	.cfi_restore w30
	.cfi_restore w29
	ret
.LBB3_2:
	.cfi_restore_state
.Ltmp2:
	str	x0, [sp, #16]
	mov	w8, w1
	str	w8, [sp, #12]
	add	x0, sp, #24
	bl	__destructor_8_s0_s8
	sub	x0, x29, #24
	bl	__destructor_8_s0_s8
	b	.LBB3_3
.LBB3_3:
	ldr	x0, [sp, #16]
	bl	_Unwind_Resume
.Lfunc_end3:
	.size	t_pair, .Lfunc_end3-t_pair
	.cfi_endproc
	.section	.gcc_except_table,"a",@progbits
	.p2align	2, 0x0
GCC_except_table3:
.Lexception0:
	.byte	255                             // @LPStart Encoding = omit
	.byte	255                             // @TType Encoding = omit
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end0-.Lcst_begin0
.Lcst_begin0:
	.uleb128 .Lfunc_begin0-.Lfunc_begin0    // >> Call Site 1 <<
	.uleb128 .Ltmp0-.Lfunc_begin0           //   Call between .Lfunc_begin0 and .Ltmp0
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp0-.Lfunc_begin0           // >> Call Site 2 <<
	.uleb128 .Ltmp1-.Ltmp0                  //   Call between .Ltmp0 and .Ltmp1
	.uleb128 .Ltmp2-.Lfunc_begin0           //     jumps to .Ltmp2
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp1-.Lfunc_begin0           // >> Call Site 3 <<
	.uleb128 .Lfunc_end3-.Ltmp1             //   Call between .Ltmp1 and .Lfunc_end3
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
.Lcst_end0:
	.p2align	2, 0x0
                                        // -- End function
	.text
	.hidden	__copy_constructor_8_8_s0_s8    // -- Begin function __copy_constructor_8_8_s0_s8
	.weak	__copy_constructor_8_8_s0_s8
	.p2align	2
	.type	__copy_constructor_8_8_s0_s8,@function
__copy_constructor_8_8_s0_s8:           // @__copy_constructor_8_8_s0_s8
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #48
	.cfi_def_cfa_offset 48
	stp	x29, x30, [sp, #32]             // 16-byte Folded Spill
	add	x29, sp, #32
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	stur	x0, [x29, #-8]
	str	x1, [sp, #16]
	ldur	x8, [x29, #-8]
	str	x8, [sp, #8]                    // 8-byte Folded Spill
	ldr	x8, [sp, #16]
	str	x8, [sp]                        // 8-byte Folded Spill
	ldr	x0, [x8]
	adrp	x8, :got:objc_retain
	ldr	x8, [x8, :got_lo12:objc_retain]
	blr	x8
	ldr	x8, [sp]                        // 8-byte Folded Reload
	ldr	x9, [sp, #8]                    // 8-byte Folded Reload
	str	x0, [x9]
	ldr	x0, [x8, #8]
	adrp	x8, :got:objc_retain
	ldr	x8, [x8, :got_lo12:objc_retain]
	blr	x8
	ldr	x8, [sp, #8]                    // 8-byte Folded Reload
	str	x0, [x8, #8]
	.cfi_def_cfa wsp, 48
	ldp	x29, x30, [sp, #32]             // 16-byte Folded Reload
	add	sp, sp, #48
	.cfi_def_cfa_offset 0
	.cfi_restore w30
	.cfi_restore w29
	ret
.Lfunc_end4:
	.size	__copy_constructor_8_8_s0_s8, .Lfunc_end4-__copy_constructor_8_8_s0_s8
	.cfi_endproc
                                        // -- End function
	.hidden	__destructor_8_s0_s8            // -- Begin function __destructor_8_s0_s8
	.weak	__destructor_8_s0_s8
	.p2align	2
	.type	__destructor_8_s0_s8,@function
__destructor_8_s0_s8:                   // @__destructor_8_s0_s8
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #48
	.cfi_def_cfa_offset 48
	stp	x29, x30, [sp, #32]             // 16-byte Folded Spill
	add	x29, sp, #32
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	stur	x0, [x29, #-8]
	ldur	x0, [x29, #-8]
	str	x0, [sp, #8]                    // 8-byte Folded Spill
	mov	x1, xzr
	str	x1, [sp, #16]                   // 8-byte Folded Spill
	bl	objc_storeStrong
	ldr	x8, [sp, #8]                    // 8-byte Folded Reload
	ldr	x1, [sp, #16]                   // 8-byte Folded Reload
	add	x0, x8, #8
	bl	objc_storeStrong
	.cfi_def_cfa wsp, 48
	ldp	x29, x30, [sp, #32]             // 16-byte Folded Reload
	add	sp, sp, #48
	.cfi_def_cfa_offset 0
	.cfi_restore w30
	.cfi_restore w29
	ret
.Lfunc_end5:
	.size	__destructor_8_s0_s8, .Lfunc_end5-__destructor_8_s0_s8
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
.Lfunc_end6:
	.size	.objcv2_load_function, .Lfunc_end6-.objcv2_load_function
	.cfi_endproc
                                        // -- End function
	.hidden	".objc_sel_name_tryWith:"       // @".objc_sel_name_tryWith:"
	.type	".objc_sel_name_tryWith:",@object
	.section	".rodata..objc_sel_name_tryWith:","aG",@progbits,".objc_sel_name_tryWith:",comdat
	.weak	".objc_sel_name_tryWith:"
	.p2align	2, 0x0
".objc_sel_name_tryWith:":
	.asciz	"tryWith:"
	.size	".objc_sel_name_tryWith:", 9

	.hidden	".objc_sel_types_i240:8^16"     // @".objc_sel_types_i24\010:8^\0116"
	.type	".objc_sel_types_i240:8^16",@object
	.section	".rodata..objc_sel_types_i240:8^16","aG",@progbits,".objc_sel_types_i240:8^16",comdat
	.weak	".objc_sel_types_i240:8^16"
	.p2align	2, 0x0
".objc_sel_types_i240:8^16":
	.asciz	"i24@0:8^@16"
	.size	".objc_sel_types_i240:8^16", 12

	.hidden	".objc_selector_tryWith:_i240:8^16" // @".objc_selector_tryWith:_i24\010:8^\0116"
	.type	".objc_selector_tryWith:_i240:8^16",@object
	.section	__objc_selectors,"awG",@progbits,".objc_selector_tryWith:_i240:8^16",comdat
	.weak	".objc_selector_tryWith:_i240:8^16"
	.p2align	3, 0x0
".objc_selector_tryWith:_i240:8^16":
	.xword	".objc_sel_name_tryWith:"
	.xword	".objc_sel_types_i240:8^16"
	.size	".objc_selector_tryWith:_i240:8^16", 16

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

	.hidden	DW.ref.__gnustep_objc_personality_v0
	.weak	DW.ref.__gnustep_objc_personality_v0
	.section	.data.DW.ref.__gnustep_objc_personality_v0,"awG",@progbits,DW.ref.__gnustep_objc_personality_v0,comdat
	.p2align	3, 0x0
	.type	DW.ref.__gnustep_objc_personality_v0,@object
	.size	DW.ref.__gnustep_objc_personality_v0, 8
DW.ref.__gnustep_objc_personality_v0:
	.xword	__gnustep_objc_personality_v0
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym t_use
	.addrsig_sym t_get
	.addrsig_sym objc_msgSend
	.addrsig_sym __copy_constructor_8_8_s0_s8
	.addrsig_sym __gnustep_objc_personality_v0
	.addrsig_sym __destructor_8_s0_s8
	.addrsig_sym .objcv2_load_function
	.addrsig_sym __objc_load
	.addrsig_sym objc_storeStrong
	.addrsig_sym objc_retainAutoreleasedReturnValue
	.addrsig_sym objc_autorelease
	.addrsig_sym objc_retain
	.addrsig_sym _Unwind_Resume
	.addrsig_sym ".objc_sel_name_tryWith:"
	.addrsig_sym ".objc_sel_types_i240:8^16"
	.addrsig_sym ".objc_selector_tryWith:_i240:8^16"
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
