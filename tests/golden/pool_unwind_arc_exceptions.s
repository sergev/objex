	.text
	.globl	t_pool_unwind                   // -- Begin function t_pool_unwind
	.p2align	2
	.type	t_pool_unwind,@function
t_pool_unwind:                          // @t_pool_unwind
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #32
	.cfi_def_cfa_offset 32
	stp	x29, x30, [sp, #16]             // 16-byte Folded Spill
	add	x29, sp, #16
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	bl	objc_autoreleasePoolPush
	str	x0, [sp, #8]                    // 8-byte Folded Spill
	bl	t_may_throw
	ldr	x0, [sp, #8]                    // 8-byte Folded Reload
	bl	objc_autoreleasePoolPop
	.cfi_def_cfa wsp, 32
	ldp	x29, x30, [sp, #16]             // 16-byte Folded Reload
	add	sp, sp, #32
	.cfi_def_cfa_offset 0
	.cfi_restore w30
	.cfi_restore w29
	ret
.Lfunc_end0:
	.size	t_pool_unwind, .Lfunc_end0-t_pool_unwind
	.cfi_endproc
                                        // -- End function
	.globl	t_sync_unwind                   // -- Begin function t_sync_unwind
	.p2align	2
	.type	t_sync_unwind,@function
t_sync_unwind:                          // @t_sync_unwind
.Lfunc_begin0:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gnustep_objc_personality_v0
	.cfi_lsda 28, .Lexception0
// %bb.0:
	sub	sp, sp, #48
	.cfi_def_cfa_offset 48
	stp	x29, x30, [sp, #32]             // 16-byte Folded Spill
	add	x29, sp, #32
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
	str	x0, [sp]                        // 8-byte Folded Spill
	bl	objc_sync_enter
.Ltmp0:
	bl	t_may_throw
.Ltmp1:
	b	.LBB1_1
.LBB1_1:
	ldr	x0, [sp]                        // 8-byte Folded Reload
	bl	objc_sync_exit
	ldr	x0, [sp]                        // 8-byte Folded Reload
	adrp	x8, :got:objc_release
	ldr	x8, [x8, :got_lo12:objc_release]
	blr	x8
	sub	x0, x29, #8
	mov	x1, xzr
	bl	objc_storeStrong
	.cfi_def_cfa wsp, 48
	ldp	x29, x30, [sp, #32]             // 16-byte Folded Reload
	add	sp, sp, #48
	.cfi_def_cfa_offset 0
	.cfi_restore w30
	.cfi_restore w29
	ret
.LBB1_2:
	.cfi_restore_state
.Ltmp2:
	mov	x8, x0
	ldr	x0, [sp]                        // 8-byte Folded Reload
	str	x8, [sp, #16]
	mov	w8, w1
	str	w8, [sp, #12]
	bl	objc_sync_exit
	ldr	x0, [sp]                        // 8-byte Folded Reload
	adrp	x8, :got:objc_release
	ldr	x8, [x8, :got_lo12:objc_release]
	blr	x8
	sub	x0, x29, #8
	mov	x1, xzr
	bl	objc_storeStrong
	b	.LBB1_3
.LBB1_3:
	ldr	x0, [sp, #16]
	bl	_Unwind_Resume
.Lfunc_end1:
	.size	t_sync_unwind, .Lfunc_end1-t_sync_unwind
	.cfi_endproc
	.section	.gcc_except_table,"a",@progbits
	.p2align	2, 0x0
GCC_except_table1:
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
	.uleb128 .Lfunc_end1-.Ltmp1             //   Call between .Ltmp1 and .Lfunc_end1
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
.Lcst_end0:
	.p2align	2, 0x0
                                        // -- End function
	.text
	.globl	t_pool_caught                   // -- Begin function t_pool_caught
	.p2align	2
	.type	t_pool_caught,@function
t_pool_caught:                          // @t_pool_caught
.Lfunc_begin1:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gnustep_objc_personality_v0
	.cfi_lsda 28, .Lexception1
// %bb.0:
	sub	sp, sp, #48
	.cfi_def_cfa_offset 48
	stp	x29, x30, [sp, #32]             // 16-byte Folded Spill
	add	x29, sp, #32
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_remember_state
	bl	objc_autoreleasePoolPush
	str	x0, [sp]                        // 8-byte Folded Spill
.Ltmp3:
	bl	t_may_throw
.Ltmp4:
	b	.LBB2_1
.LBB2_1:
.Ltmp5:
	ldr	x0, [sp]                        // 8-byte Folded Reload
	bl	objc_autoreleasePoolPop
.Ltmp6:
	b	.LBB2_2
.LBB2_2:
	b	.LBB2_3
.LBB2_3:
	.cfi_def_cfa wsp, 48
	ldp	x29, x30, [sp, #32]             // 16-byte Folded Reload
	add	sp, sp, #48
	.cfi_def_cfa_offset 0
	.cfi_restore w30
	.cfi_restore w29
	ret
.LBB2_4:
	.cfi_restore_state
.Ltmp7:
	stur	x0, [x29, #-8]
	mov	w8, w1
	stur	w8, [x29, #-12]
	b	.LBB2_5
.LBB2_5:
	ldur	w8, [x29, #-12]
	subs	w8, w8, #1
	b.ne	.LBB2_9
	b	.LBB2_6
.LBB2_6:
	ldur	x0, [x29, #-8]
	bl	objc_begin_catch
	adrp	x8, :got:objc_retain
	ldr	x8, [x8, :got_lo12:objc_retain]
	blr	x8
	str	x0, [sp, #8]
	ldr	x0, [sp, #8]
.Ltmp8:
	bl	t_use
.Ltmp9:
	b	.LBB2_7
.LBB2_7:
	add	x0, sp, #8
	mov	x1, xzr
	bl	objc_storeStrong
	bl	objc_end_catch
	b	.LBB2_3
.LBB2_8:
.Ltmp10:
	stur	x0, [x29, #-8]
	mov	w8, w1
	stur	w8, [x29, #-12]
	add	x0, sp, #8
	mov	x1, xzr
	bl	objc_storeStrong
	bl	objc_end_catch
	b	.LBB2_9
.LBB2_9:
	ldur	x0, [x29, #-8]
	bl	_Unwind_Resume
.Lfunc_end2:
	.size	t_pool_caught, .Lfunc_end2-t_pool_caught
	.cfi_endproc
	.section	.gcc_except_table,"a",@progbits
	.p2align	2, 0x0
GCC_except_table2:
.Lexception1:
	.byte	255                             // @LPStart Encoding = omit
	.byte	156                             // @TType Encoding = indirect pcrel sdata8
	.uleb128 .Lttbase0-.Lttbaseref0
.Lttbaseref0:
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end1-.Lcst_begin1
.Lcst_begin1:
	.uleb128 .Lfunc_begin1-.Lfunc_begin1    // >> Call Site 1 <<
	.uleb128 .Ltmp3-.Lfunc_begin1           //   Call between .Lfunc_begin1 and .Ltmp3
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp3-.Lfunc_begin1           // >> Call Site 2 <<
	.uleb128 .Ltmp6-.Ltmp3                  //   Call between .Ltmp3 and .Ltmp6
	.uleb128 .Ltmp7-.Lfunc_begin1           //     jumps to .Ltmp7
	.byte	1                               //   On action: 1
	.uleb128 .Ltmp6-.Lfunc_begin1           // >> Call Site 3 <<
	.uleb128 .Ltmp8-.Ltmp6                  //   Call between .Ltmp6 and .Ltmp8
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp8-.Lfunc_begin1           // >> Call Site 4 <<
	.uleb128 .Ltmp9-.Ltmp8                  //   Call between .Ltmp8 and .Ltmp9
	.uleb128 .Ltmp10-.Lfunc_begin1          //     jumps to .Ltmp10
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp9-.Lfunc_begin1           // >> Call Site 5 <<
	.uleb128 .Lfunc_end2-.Ltmp9             //   Call between .Ltmp9 and .Lfunc_end2
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
.Lcst_end1:
	.byte	1                               // >> Action Record 1 <<
                                        //   Catch TypeInfo 1
	.byte	0                               //   No further actions
	.p2align	2, 0x0
                                        // >> Catch TypeInfos <<
.Ltmp11:                                // TypeInfo 1
	.xword	.L.L__unnamed_1.DW.stub-.Ltmp11
.Lttbase0:
	.p2align	2, 0x0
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
.Lfunc_end3:
	.size	.objcv2_load_function, .Lfunc_end3-.objcv2_load_function
	.cfi_endproc
                                        // -- End function
	.type	.L__unnamed_1,@object           // @0
	.section	.rodata.str1.1,"aMS",@progbits,1
.L__unnamed_1:
	.asciz	"@id"
	.size	.L__unnamed_1, 4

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

	.data
	.p2align	3, 0x0
.L.L__unnamed_1.DW.stub:
	.xword	.L__unnamed_1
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
	.addrsig_sym t_may_throw
	.addrsig_sym objc_sync_enter
	.addrsig_sym objc_sync_exit
	.addrsig_sym __gnustep_objc_personality_v0
	.addrsig_sym objc_begin_catch
	.addrsig_sym objc_end_catch
	.addrsig_sym objc_autoreleasePoolPop
	.addrsig_sym t_use
	.addrsig_sym .objcv2_load_function
	.addrsig_sym __objc_load
	.addrsig_sym objc_autoreleasePoolPush
	.addrsig_sym objc_storeStrong
	.addrsig_sym objc_retain
	.addrsig_sym objc_release
	.addrsig_sym _Unwind_Resume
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
