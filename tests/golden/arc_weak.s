	.text
	.globl	t_load_weak                     // -- Begin function t_load_weak
	.p2align	2
	.type	t_load_weak,@function
t_load_weak:                            // @t_load_weak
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
	ldur	x1, [x29, #-8]
	sub	x0, x29, #16
	bl	objc_initWeak
.Ltmp0:
	bl	t_get
	str	x0, [sp, #24]                   // 8-byte Folded Spill
.Ltmp1:
	b	.LBB0_1
.LBB0_1:
	ldr	x0, [sp, #24]                   // 8-byte Folded Reload
	//APP
	mov	x29, x29	// marker for objc_retainAutoreleaseReturnValue
	//NO_APP
	bl	objc_retainAutoreleasedReturnValue
	mov	x1, x0
	str	x1, [sp]                        // 8-byte Folded Spill
	sub	x0, x29, #16
	str	x0, [sp, #8]                    // 8-byte Folded Spill
	bl	objc_storeWeak
	ldr	x0, [sp]                        // 8-byte Folded Reload
	adrp	x8, :got:objc_release
	ldr	x8, [x8, :got_lo12:objc_release]
	blr	x8
	ldr	x0, [sp, #8]                    // 8-byte Folded Reload
	bl	objc_loadWeakRetained
	mov	x1, x0
	ldr	x0, [sp, #8]                    // 8-byte Folded Reload
	str	x1, [sp, #16]                   // 8-byte Folded Spill
	bl	objc_destroyWeak
	sub	x0, x29, #8
	mov	x1, xzr
	bl	objc_storeStrong
	ldr	x0, [sp, #16]                   // 8-byte Folded Reload
	.cfi_def_cfa wsp, 80
	ldp	x29, x30, [sp, #64]             // 16-byte Folded Reload
	add	sp, sp, #80
	.cfi_def_cfa_offset 0
	.cfi_restore w30
	.cfi_restore w29
	b	objc_autoreleaseReturnValue
.LBB0_2:
	.cfi_restore_state
.Ltmp2:
	stur	x0, [x29, #-24]
	mov	w8, w1
	stur	w8, [x29, #-28]
	sub	x0, x29, #16
	bl	objc_destroyWeak
	b	.LBB0_3
.LBB0_3:
	ldur	x0, [x29, #-24]
	bl	_Unwind_Resume
.Lfunc_end0:
	.size	t_load_weak, .Lfunc_end0-t_load_weak
	.cfi_endproc
	.section	.gcc_except_table,"a",@progbits
	.p2align	2, 0x0
GCC_except_table0:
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
	.uleb128 .Lfunc_end0-.Ltmp1             //   Call between .Ltmp1 and .Lfunc_end0
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
.Lcst_end0:
	.p2align	2, 0x0
                                        // -- End function
	.text
	.globl	t_copy_weak                     // -- Begin function t_copy_weak
	.p2align	2
	.type	t_copy_weak,@function
t_copy_weak:                            // @t_copy_weak
.Lfunc_begin1:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gnustep_objc_personality_v0
	.cfi_lsda 28, .Lexception1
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
	ldur	x1, [x29, #-8]
	sub	x0, x29, #16
	str	x0, [sp]                        // 8-byte Folded Spill
	bl	objc_initWeak
	ldr	x1, [sp]                        // 8-byte Folded Reload
	sub	x0, x29, #24
	str	x0, [sp, #8]                    // 8-byte Folded Spill
	bl	objc_copyWeak
	ldr	x0, [sp, #8]                    // 8-byte Folded Reload
	bl	objc_loadWeakRetained
	str	x0, [sp, #16]                   // 8-byte Folded Spill
.Ltmp3:
	bl	t_use
.Ltmp4:
	b	.LBB1_1
.LBB1_1:
	ldr	x0, [sp, #16]                   // 8-byte Folded Reload
	adrp	x8, :got:objc_release
	ldr	x8, [x8, :got_lo12:objc_release]
	blr	x8
	sub	x0, x29, #24
	bl	objc_destroyWeak
	sub	x0, x29, #16
	bl	objc_destroyWeak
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
.LBB1_2:
	.cfi_restore_state
.Ltmp5:
	str	x0, [sp, #32]
	mov	w8, w1
	str	w8, [sp, #28]
	sub	x0, x29, #24
	bl	objc_destroyWeak
	sub	x0, x29, #16
	bl	objc_destroyWeak
	b	.LBB1_3
.LBB1_3:
	ldr	x0, [sp, #32]
	bl	_Unwind_Resume
.Lfunc_end1:
	.size	t_copy_weak, .Lfunc_end1-t_copy_weak
	.cfi_endproc
	.section	.gcc_except_table,"a",@progbits
	.p2align	2, 0x0
GCC_except_table1:
.Lexception1:
	.byte	255                             // @LPStart Encoding = omit
	.byte	255                             // @TType Encoding = omit
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end1-.Lcst_begin1
.Lcst_begin1:
	.uleb128 .Lfunc_begin1-.Lfunc_begin1    // >> Call Site 1 <<
	.uleb128 .Ltmp3-.Lfunc_begin1           //   Call between .Lfunc_begin1 and .Ltmp3
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp3-.Lfunc_begin1           // >> Call Site 2 <<
	.uleb128 .Ltmp4-.Ltmp3                  //   Call between .Ltmp3 and .Ltmp4
	.uleb128 .Ltmp5-.Lfunc_begin1           //     jumps to .Ltmp5
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp4-.Lfunc_begin1           // >> Call Site 3 <<
	.uleb128 .Lfunc_end1-.Ltmp4             //   Call between .Ltmp4 and .Lfunc_end1
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
.Lcst_end1:
	.p2align	2, 0x0
                                        // -- End function
	.text
	.globl	t_struct                        // -- Begin function t_struct
	.p2align	2
	.type	t_struct,@function
t_struct:                               // @t_struct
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
	add	x0, sp, #16
	str	x0, [sp, #8]                    // 8-byte Folded Spill
	mov	x8, xzr
	str	x8, [sp]                        // 8-byte Folded Spill
	str	xzr, [sp, #16]
	bl	objc_storeStrong
	ldr	x1, [sp, #16]
	ldur	x0, [x29, #-8]
	bl	objc_storeWeak
	ldr	x1, [sp]                        // 8-byte Folded Reload
	ldr	x0, [sp, #8]                    // 8-byte Folded Reload
	bl	objc_storeStrong
	.cfi_def_cfa wsp, 48
	ldp	x29, x30, [sp, #32]             // 16-byte Folded Reload
	add	sp, sp, #48
	.cfi_def_cfa_offset 0
	.cfi_restore w30
	.cfi_restore w29
	ret
.Lfunc_end2:
	.size	t_struct, .Lfunc_end2-t_struct
	.cfi_endproc
                                        // -- End function
	.globl	t_use_weak                      // -- Begin function t_use_weak
	.p2align	2
	.type	t_use_weak,@function
t_use_weak:                             // @t_use_weak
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
	bl	objc_loadWeakRetained
	str	x0, [sp]                        // 8-byte Folded Spill
	bl	t_use
	ldr	x0, [sp]                        // 8-byte Folded Reload
	adrp	x8, :got:objc_release
	ldr	x8, [x8, :got_lo12:objc_release]
	blr	x8
	.cfi_def_cfa wsp, 32
	ldp	x29, x30, [sp, #16]             // 16-byte Folded Reload
	add	sp, sp, #32
	.cfi_def_cfa_offset 0
	.cfi_restore w30
	.cfi_restore w29
	ret
.Lfunc_end3:
	.size	t_use_weak, .Lfunc_end3-t_use_weak
	.cfi_endproc
                                        // -- End function
	.globl	t_block                         // -- Begin function t_block
	.p2align	2
	.type	t_block,@function
t_block:                                // @t_block
.Lfunc_begin2:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gnustep_objc_personality_v0
	.cfi_lsda 28, .Lexception2
// %bb.0:
	sub	sp, sp, #128
	.cfi_def_cfa_offset 128
	stp	x29, x30, [sp, #112]            // 16-byte Folded Spill
	add	x29, sp, #112
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_remember_state
	mov	x1, x0
	sub	x0, x29, #8
                                        // kill: def $x8 killed $xzr
	stur	xzr, [x29, #-8]
	bl	objc_storeStrong
	ldur	x1, [x29, #-8]
	sub	x0, x29, #16
	str	x0, [sp, #16]                   // 8-byte Folded Spill
	bl	objc_initWeak
	ldr	x1, [sp, #16]                   // 8-byte Folded Reload
	add	x8, sp, #48
	str	x8, [sp, #24]                   // 8-byte Folded Spill
	adrp	x9, :got:_NSConcreteStackBlock
	ldr	x9, [x9, :got_lo12:_NSConcreteStackBlock]
	str	x9, [sp, #48]
	mov	w9, #-1040187392                // =0xc2000000
	str	w9, [sp, #56]
	str	wzr, [sp, #60]
	adrp	x9, __t_block_block_invoke
	add	x9, x9, :lo12:__t_block_block_invoke
	str	x9, [sp, #64]
	adrp	x9, "__block_descriptor_40_e8_32w_e5_v8?0l"
	add	x9, x9, :lo12:"__block_descriptor_40_e8_32w_e5_v8?0l"
	str	x9, [sp, #72]
	add	x0, x8, #32
	bl	objc_copyWeak
	ldr	x0, [sp, #24]                   // 8-byte Folded Reload
	bl	objc_retainBlock
	stur	x0, [x29, #-24]
	ldur	x0, [x29, #-24]
	ldr	x8, [x0, #16]
.Ltmp6:
	blr	x8
.Ltmp7:
	b	.LBB4_1
.LBB4_1:
	sub	x0, x29, #24
	mov	x1, xzr
	str	x1, [sp, #8]                    // 8-byte Folded Spill
	bl	objc_storeStrong
	add	x8, sp, #48
	add	x0, x8, #32
	bl	objc_destroyWeak
	sub	x0, x29, #16
	bl	objc_destroyWeak
	ldr	x1, [sp, #8]                    // 8-byte Folded Reload
	sub	x0, x29, #8
	bl	objc_storeStrong
	.cfi_def_cfa wsp, 128
	ldp	x29, x30, [sp, #112]            // 16-byte Folded Reload
	add	sp, sp, #128
	.cfi_def_cfa_offset 0
	.cfi_restore w30
	.cfi_restore w29
	ret
.LBB4_2:
	.cfi_restore_state
.Ltmp8:
	str	x0, [sp, #40]
	mov	w8, w1
	str	w8, [sp, #36]
	add	x8, sp, #48
	add	x0, x8, #32
	bl	objc_destroyWeak
	sub	x0, x29, #16
	bl	objc_destroyWeak
	b	.LBB4_3
.LBB4_3:
	ldr	x0, [sp, #40]
	bl	_Unwind_Resume
.Lfunc_end4:
	.size	t_block, .Lfunc_end4-t_block
	.cfi_endproc
	.section	.gcc_except_table,"a",@progbits
	.p2align	2, 0x0
GCC_except_table4:
.Lexception2:
	.byte	255                             // @LPStart Encoding = omit
	.byte	255                             // @TType Encoding = omit
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end2-.Lcst_begin2
.Lcst_begin2:
	.uleb128 .Lfunc_begin2-.Lfunc_begin2    // >> Call Site 1 <<
	.uleb128 .Ltmp6-.Lfunc_begin2           //   Call between .Lfunc_begin2 and .Ltmp6
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp6-.Lfunc_begin2           // >> Call Site 2 <<
	.uleb128 .Ltmp7-.Ltmp6                  //   Call between .Ltmp6 and .Ltmp7
	.uleb128 .Ltmp8-.Lfunc_begin2           //     jumps to .Ltmp8
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp7-.Lfunc_begin2           // >> Call Site 3 <<
	.uleb128 .Lfunc_end4-.Ltmp7             //   Call between .Ltmp7 and .Lfunc_end4
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
.Lcst_end2:
	.p2align	2, 0x0
                                        // -- End function
	.text
	.p2align	2                               // -- Begin function __t_block_block_invoke
	.type	__t_block_block_invoke,@function
__t_block_block_invoke:                 // @__t_block_block_invoke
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
	str	x0, [sp, #16]
	add	x0, x0, #32
	bl	objc_loadWeakRetained
	str	x0, [sp, #8]                    // 8-byte Folded Spill
	bl	t_use
	ldr	x0, [sp, #8]                    // 8-byte Folded Reload
	adrp	x8, :got:objc_release
	ldr	x8, [x8, :got_lo12:objc_release]
	blr	x8
	.cfi_def_cfa wsp, 48
	ldp	x29, x30, [sp, #32]             // 16-byte Folded Reload
	add	sp, sp, #48
	.cfi_def_cfa_offset 0
	.cfi_restore w30
	.cfi_restore w29
	ret
.Lfunc_end5:
	.size	__t_block_block_invoke, .Lfunc_end5-__t_block_block_invoke
	.cfi_endproc
                                        // -- End function
	.section	.text.__copy_helper_block_e8_32w,"axG",@progbits,__copy_helper_block_e8_32w,comdat
	.hidden	__copy_helper_block_e8_32w      // -- Begin function __copy_helper_block_e8_32w
	.weak	__copy_helper_block_e8_32w
	.p2align	2
	.type	__copy_helper_block_e8_32w,@function
__copy_helper_block_e8_32w:             // @__copy_helper_block_e8_32w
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
	ldr	x8, [sp]
	ldr	x9, [sp, #8]
	add	x0, x9, #32
	add	x1, x8, #32
	bl	objc_copyWeak
	.cfi_def_cfa wsp, 32
	ldp	x29, x30, [sp, #16]             // 16-byte Folded Reload
	add	sp, sp, #32
	.cfi_def_cfa_offset 0
	.cfi_restore w30
	.cfi_restore w29
	ret
.Lfunc_end6:
	.size	__copy_helper_block_e8_32w, .Lfunc_end6-__copy_helper_block_e8_32w
	.cfi_endproc
                                        // -- End function
	.section	.text.__destroy_helper_block_e8_32w,"axG",@progbits,__destroy_helper_block_e8_32w,comdat
	.hidden	__destroy_helper_block_e8_32w   // -- Begin function __destroy_helper_block_e8_32w
	.weak	__destroy_helper_block_e8_32w
	.p2align	2
	.type	__destroy_helper_block_e8_32w,@function
__destroy_helper_block_e8_32w:          // @__destroy_helper_block_e8_32w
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
	bl	objc_destroyWeak
	.cfi_def_cfa wsp, 32
	ldp	x29, x30, [sp, #16]             // 16-byte Folded Reload
	add	sp, sp, #32
	.cfi_def_cfa_offset 0
	.cfi_restore w30
	.cfi_restore w29
	ret
.Lfunc_end7:
	.size	__destroy_helper_block_e8_32w, .Lfunc_end7-__destroy_helper_block_e8_32w
	.cfi_endproc
                                        // -- End function
	.text
	.globl	t_block_byref                   // -- Begin function t_block_byref
	.p2align	2
	.type	t_block_byref,@function
t_block_byref:                          // @t_block_byref
.Lfunc_begin3:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gnustep_objc_personality_v0
	.cfi_lsda 28, .Lexception3
// %bb.0:
	sub	sp, sp, #176
	.cfi_def_cfa_offset 176
	stp	x29, x30, [sp, #160]            // 16-byte Folded Spill
	add	x29, sp, #160
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_remember_state
	mov	x1, x0
	sub	x0, x29, #8
                                        // kill: def $x8 killed $xzr
	stur	xzr, [x29, #-8]
	bl	objc_storeStrong
	sub	x8, x29, #56
	str	x8, [sp, #32]                   // 8-byte Folded Spill
	stur	xzr, [x29, #-56]
	mov	x9, x8
	stur	x9, [x29, #-48]
	mov	w9, #1107296256                 // =0x42000000
	stur	w9, [x29, #-40]
	mov	w9, #48                         // =0x30
	stur	w9, [x29, #-36]
	adrp	x9, __Block_byref_object_copy_
	add	x9, x9, :lo12:__Block_byref_object_copy_
	stur	x9, [x29, #-32]
	adrp	x9, __Block_byref_object_dispose_
	add	x9, x9, :lo12:__Block_byref_object_dispose_
	stur	x9, [x29, #-24]
	ldur	x1, [x29, #-8]
	add	x0, x8, #40
	bl	objc_initWeak
	ldr	x8, [sp, #32]                   // 8-byte Folded Reload
	add	x0, sp, #56
	adrp	x9, :got:_NSConcreteStackBlock
	ldr	x9, [x9, :got_lo12:_NSConcreteStackBlock]
	str	x9, [sp, #56]
	mov	w9, #-1040187392                // =0xc2000000
	str	w9, [sp, #64]
	str	wzr, [sp, #68]
	adrp	x9, __t_block_byref_block_invoke
	add	x9, x9, :lo12:__t_block_byref_block_invoke
	str	x9, [sp, #72]
	adrp	x9, "__block_descriptor_40_e8_32r_e5_v8?0l"
	add	x9, x9, :lo12:"__block_descriptor_40_e8_32r_e5_v8?0l"
	str	x9, [sp, #80]
	str	x8, [sp, #88]
	bl	objc_retainBlock
	stur	x0, [x29, #-64]
	ldur	x0, [x29, #-64]
	ldr	x8, [x0, #16]
.Ltmp9:
	blr	x8
.Ltmp10:
	b	.LBB8_1
.LBB8_1:
	sub	x0, x29, #64
	mov	x1, xzr
	str	x1, [sp, #24]                   // 8-byte Folded Spill
	bl	objc_storeStrong
	sub	x0, x29, #56
	str	x0, [sp, #16]                   // 8-byte Folded Spill
	mov	w1, #8                          // =0x8
	bl	_Block_object_dispose
	ldr	x8, [sp, #16]                   // 8-byte Folded Reload
	add	x0, x8, #40
	bl	objc_destroyWeak
	ldr	x1, [sp, #24]                   // 8-byte Folded Reload
	sub	x0, x29, #8
	bl	objc_storeStrong
	.cfi_def_cfa wsp, 176
	ldp	x29, x30, [sp, #160]            // 16-byte Folded Reload
	add	sp, sp, #176
	.cfi_def_cfa_offset 0
	.cfi_restore w30
	.cfi_restore w29
	ret
.LBB8_2:
	.cfi_restore_state
.Ltmp11:
	str	x0, [sp, #48]
	mov	w8, w1
	str	w8, [sp, #44]
	sub	x0, x29, #56
	str	x0, [sp, #8]                    // 8-byte Folded Spill
	mov	w1, #8                          // =0x8
	bl	_Block_object_dispose
	ldr	x8, [sp, #8]                    // 8-byte Folded Reload
	add	x0, x8, #40
	bl	objc_destroyWeak
	b	.LBB8_3
.LBB8_3:
	ldr	x0, [sp, #48]
	bl	_Unwind_Resume
.Lfunc_end8:
	.size	t_block_byref, .Lfunc_end8-t_block_byref
	.cfi_endproc
	.section	.gcc_except_table,"a",@progbits
	.p2align	2, 0x0
GCC_except_table8:
.Lexception3:
	.byte	255                             // @LPStart Encoding = omit
	.byte	255                             // @TType Encoding = omit
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end3-.Lcst_begin3
.Lcst_begin3:
	.uleb128 .Lfunc_begin3-.Lfunc_begin3    // >> Call Site 1 <<
	.uleb128 .Ltmp9-.Lfunc_begin3           //   Call between .Lfunc_begin3 and .Ltmp9
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp9-.Lfunc_begin3           // >> Call Site 2 <<
	.uleb128 .Ltmp10-.Ltmp9                 //   Call between .Ltmp9 and .Ltmp10
	.uleb128 .Ltmp11-.Lfunc_begin3          //     jumps to .Ltmp11
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp10-.Lfunc_begin3          // >> Call Site 3 <<
	.uleb128 .Lfunc_end8-.Ltmp10            //   Call between .Ltmp10 and .Lfunc_end8
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
.Lcst_end3:
	.p2align	2, 0x0
                                        // -- End function
	.text
	.p2align	2                               // -- Begin function __Block_byref_object_copy_
	.type	__Block_byref_object_copy_,@function
__Block_byref_object_copy_:             // @__Block_byref_object_copy_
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
	ldr	x9, [sp, #8]
	ldr	x8, [sp]
	add	x0, x9, #40
	add	x1, x8, #40
	bl	objc_moveWeak
	.cfi_def_cfa wsp, 32
	ldp	x29, x30, [sp, #16]             // 16-byte Folded Reload
	add	sp, sp, #32
	.cfi_def_cfa_offset 0
	.cfi_restore w30
	.cfi_restore w29
	ret
.Lfunc_end9:
	.size	__Block_byref_object_copy_, .Lfunc_end9-__Block_byref_object_copy_
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function __Block_byref_object_dispose_
	.type	__Block_byref_object_dispose_,@function
__Block_byref_object_dispose_:          // @__Block_byref_object_dispose_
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
	add	x0, x8, #40
	bl	objc_destroyWeak
	.cfi_def_cfa wsp, 32
	ldp	x29, x30, [sp, #16]             // 16-byte Folded Reload
	add	sp, sp, #32
	.cfi_def_cfa_offset 0
	.cfi_restore w30
	.cfi_restore w29
	ret
.Lfunc_end10:
	.size	__Block_byref_object_dispose_, .Lfunc_end10-__Block_byref_object_dispose_
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function __t_block_byref_block_invoke
	.type	__t_block_byref_block_invoke,@function
__t_block_byref_block_invoke:           // @__t_block_byref_block_invoke
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #32
	.cfi_def_cfa_offset 32
	stp	x29, x30, [sp, #16]             // 16-byte Folded Spill
	add	x29, sp, #16
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	mov	x8, x0
	str	x8, [sp, #8]
	mov	x8, x0
	str	x8, [sp]
	ldr	x8, [x0, #32]
	ldr	x8, [x8, #8]
	add	x0, x8, #40
	mov	x1, xzr
	bl	objc_storeWeak
	.cfi_def_cfa wsp, 32
	ldp	x29, x30, [sp, #16]             // 16-byte Folded Reload
	add	sp, sp, #32
	.cfi_def_cfa_offset 0
	.cfi_restore w30
	.cfi_restore w29
	ret
.Lfunc_end11:
	.size	__t_block_byref_block_invoke, .Lfunc_end11-__t_block_byref_block_invoke
	.cfi_endproc
                                        // -- End function
	.section	.text.__copy_helper_block_e8_32r,"axG",@progbits,__copy_helper_block_e8_32r,comdat
	.hidden	__copy_helper_block_e8_32r      // -- Begin function __copy_helper_block_e8_32r
	.weak	__copy_helper_block_e8_32r
	.p2align	2
	.type	__copy_helper_block_e8_32r,@function
__copy_helper_block_e8_32r:             // @__copy_helper_block_e8_32r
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
	mov	w2, #8                          // =0x8
	bl	_Block_object_assign
	.cfi_def_cfa wsp, 32
	ldp	x29, x30, [sp, #16]             // 16-byte Folded Reload
	add	sp, sp, #32
	.cfi_def_cfa_offset 0
	.cfi_restore w30
	.cfi_restore w29
	ret
.Lfunc_end12:
	.size	__copy_helper_block_e8_32r, .Lfunc_end12-__copy_helper_block_e8_32r
	.cfi_endproc
                                        // -- End function
	.section	.text.__destroy_helper_block_e8_32r,"axG",@progbits,__destroy_helper_block_e8_32r,comdat
	.hidden	__destroy_helper_block_e8_32r   // -- Begin function __destroy_helper_block_e8_32r
	.weak	__destroy_helper_block_e8_32r
	.p2align	2
	.type	__destroy_helper_block_e8_32r,@function
__destroy_helper_block_e8_32r:          // @__destroy_helper_block_e8_32r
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
	ldr	x0, [x8, #32]
	mov	w1, #8                          // =0x8
	bl	_Block_object_dispose
	.cfi_def_cfa wsp, 32
	ldp	x29, x30, [sp, #16]             // 16-byte Folded Reload
	add	sp, sp, #32
	.cfi_def_cfa_offset 0
	.cfi_restore w30
	.cfi_restore w29
	ret
.Lfunc_end13:
	.size	__destroy_helper_block_e8_32r, .Lfunc_end13-__destroy_helper_block_e8_32r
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
.Lfunc_end14:
	.size	.objcv2_load_function, .Lfunc_end14-.objcv2_load_function
	.cfi_endproc
                                        // -- End function
	.type	.L.str,@object                  // @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"v8@?0"
	.size	.L.str, 6

	.hidden	"__block_descriptor_40_e8_32w_e5_v8?0l" // @"__block_descriptor_40_e8_32w_e5_v8\01?0l"
	.type	"__block_descriptor_40_e8_32w_e5_v8?0l",@object
	.section	".data.rel.ro.__block_descriptor_40_e8_32w_e5_v8?0l","awG",@progbits,"__block_descriptor_40_e8_32w_e5_v8?0l",comdat
	.weak	"__block_descriptor_40_e8_32w_e5_v8?0l"
	.p2align	3, 0x0
"__block_descriptor_40_e8_32w_e5_v8?0l":
	.xword	0                               // 0x0
	.xword	40                              // 0x28
	.xword	__copy_helper_block_e8_32w
	.xword	__destroy_helper_block_e8_32w
	.xword	.L.str
	.xword	0
	.size	"__block_descriptor_40_e8_32w_e5_v8?0l", 48

	.hidden	"__block_descriptor_40_e8_32r_e5_v8?0l" // @"__block_descriptor_40_e8_32r_e5_v8\01?0l"
	.type	"__block_descriptor_40_e8_32r_e5_v8?0l",@object
	.section	".data.rel.ro.__block_descriptor_40_e8_32r_e5_v8?0l","awG",@progbits,"__block_descriptor_40_e8_32r_e5_v8?0l",comdat
	.weak	"__block_descriptor_40_e8_32r_e5_v8?0l"
	.p2align	3, 0x0
"__block_descriptor_40_e8_32r_e5_v8?0l":
	.xword	0                               // 0x0
	.xword	40                              // 0x28
	.xword	__copy_helper_block_e8_32r
	.xword	__destroy_helper_block_e8_32r
	.xword	.L.str
	.xword	0
	.size	"__block_descriptor_40_e8_32r_e5_v8?0l", 48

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
	.addrsig_sym t_get
	.addrsig_sym __gnustep_objc_personality_v0
	.addrsig_sym t_use
	.addrsig_sym __t_block_block_invoke
	.addrsig_sym __Block_byref_object_copy_
	.addrsig_sym __Block_byref_object_dispose_
	.addrsig_sym __t_block_byref_block_invoke
	.addrsig_sym _Block_object_assign
	.addrsig_sym _Block_object_dispose
	.addrsig_sym .objcv2_load_function
	.addrsig_sym __objc_load
	.addrsig_sym objc_storeStrong
	.addrsig_sym objc_initWeak
	.addrsig_sym objc_retainAutoreleasedReturnValue
	.addrsig_sym objc_storeWeak
	.addrsig_sym objc_release
	.addrsig_sym objc_loadWeakRetained
	.addrsig_sym objc_destroyWeak
	.addrsig_sym objc_autoreleaseReturnValue
	.addrsig_sym objc_copyWeak
	.addrsig_sym objc_retainBlock
	.addrsig_sym objc_moveWeak
	.addrsig_sym _Unwind_Resume
	.addrsig_sym _NSConcreteStackBlock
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
