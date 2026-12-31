	.text
	.globl	t_throw                         // -- Begin function t_throw
	.p2align	2
	.type	t_throw,@function
t_throw:                                // @t_throw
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
	bl	objc_exception_throw
.Lfunc_end0:
	.size	t_throw, .Lfunc_end0-t_throw
	.cfi_endproc
                                        // -- End function
	.globl	t_try                           // -- Begin function t_try
	.p2align	2
	.type	t_try,@function
t_try:                                  // @t_try
.Lfunc_begin0:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gnustep_objc_personality_v0
	.cfi_lsda 28, .Lexception0
// %bb.0:
	sub	sp, sp, #112
	.cfi_def_cfa_offset 112
	stp	x29, x30, [sp, #96]             // 16-byte Folded Spill
	add	x29, sp, #96
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_remember_state
	mov	w8, wzr
	and	w8, w8, #0x1
	and	w8, w8, #0x1
	sturb	w8, [x29, #-9]
.Ltmp0:
	bl	t_get
	str	x0, [sp, #24]                   // 8-byte Folded Spill
.Ltmp1:
	b	.LBB1_1
.LBB1_1:
.Ltmp2:
	ldr	x0, [sp, #24]                   // 8-byte Folded Reload
	bl	t_use
.Ltmp3:
	b	.LBB1_2
.LBB1_2:
	stur	wzr, [x29, #-44]
	b	.LBB1_3
.LBB1_3:
	ldur	w8, [x29, #-44]
	str	w8, [sp, #20]                   // 4-byte Folded Spill
.Ltmp14:
	mov	x0, xzr
	bl	t_use
.Ltmp15:
	b	.LBB1_4
.LBB1_4:
	ldurb	w8, [x29, #-9]
	tbz	w8, #0, .LBB1_7
	b	.LBB1_5
.LBB1_5:
	ldur	x0, [x29, #-8]
.Ltmp16:
	bl	objc_exception_rethrow
.Ltmp17:
	b	.LBB1_6
.LBB1_6:
.LBB1_7:
	ldr	w8, [sp, #20]                   // 4-byte Folded Reload
	stur	w8, [x29, #-44]
	ldur	w8, [x29, #-44]
	str	w8, [sp, #16]                   // 4-byte Folded Spill
	cbz	w8, .LBB1_10
	b	.LBB1_8
.LBB1_8:
	ldr	w8, [sp, #16]                   // 4-byte Folded Reload
	subs	w8, w8, #2
	b.eq	.LBB1_11
	b	.LBB1_9
.LBB1_9:
	b	.LBB1_32
.LBB1_10:
	b	.LBB1_11
.LBB1_11:
	.cfi_def_cfa wsp, 112
	ldp	x29, x30, [sp, #96]             // 16-byte Folded Reload
	add	sp, sp, #112
	.cfi_def_cfa_offset 0
	.cfi_restore w30
	.cfi_restore w29
	ret
.LBB1_12:
	.cfi_restore_state
.Ltmp4:
	stur	x0, [x29, #-24]
	mov	w8, w1
	stur	w8, [x29, #-28]
	b	.LBB1_13
.LBB1_13:
	ldur	w8, [x29, #-28]
	str	w8, [sp, #12]                   // 4-byte Folded Spill
	subs	w8, w8, #4
	b.eq	.LBB1_16
	b	.LBB1_14
.LBB1_14:
	ldr	w8, [sp, #12]                   // 4-byte Folded Reload
	subs	w8, w8, #3
	b.eq	.LBB1_19
	b	.LBB1_15
.LBB1_15:
	ldr	w8, [sp, #12]                   // 4-byte Folded Reload
	subs	w8, w8, #2
	b.eq	.LBB1_22
	b	.LBB1_25
.LBB1_16:
	ldur	x0, [x29, #-24]
	bl	objc_begin_catch
	stur	x0, [x29, #-40]
	ldur	x0, [x29, #-40]
.Ltmp11:
	bl	t_use
.Ltmp12:
	b	.LBB1_17
.LBB1_17:
	bl	objc_end_catch
	mov	w8, #2                          // =0x2
	stur	w8, [x29, #-44]
	b	.LBB1_3
.LBB1_18:
.Ltmp13:
	stur	x0, [x29, #-24]
	mov	w8, w1
	stur	w8, [x29, #-28]
	bl	objc_end_catch
	b	.LBB1_25
.LBB1_19:
	ldur	x0, [x29, #-24]
	bl	objc_begin_catch
	str	x0, [sp, #40]
	ldr	x0, [sp, #40]
.Ltmp8:
	bl	t_use
.Ltmp9:
	b	.LBB1_20
.LBB1_20:
	bl	objc_end_catch
	mov	w8, #2                          // =0x2
	stur	w8, [x29, #-44]
	b	.LBB1_3
.LBB1_21:
.Ltmp10:
	stur	x0, [x29, #-24]
	mov	w8, w1
	stur	w8, [x29, #-28]
	bl	objc_end_catch
	b	.LBB1_25
.LBB1_22:
	ldur	x0, [x29, #-24]
	bl	objc_begin_catch
	str	x0, [sp, #32]
	ldr	x0, [sp, #32]
.Ltmp5:
	bl	t_use
.Ltmp6:
	b	.LBB1_23
.LBB1_23:
	bl	objc_end_catch
	mov	w8, #2                          // =0x2
	stur	w8, [x29, #-44]
	b	.LBB1_3
.LBB1_24:
.Ltmp7:
	stur	x0, [x29, #-24]
	mov	w8, w1
	stur	w8, [x29, #-28]
	bl	objc_end_catch
	b	.LBB1_25
.LBB1_25:
	ldur	x0, [x29, #-24]
	str	x0, [sp]                        // 8-byte Folded Spill
	bl	objc_begin_catch
	ldr	x8, [sp]                        // 8-byte Folded Reload
	stur	x8, [x29, #-8]
	mov	w8, #1                          // =0x1
	and	w8, w8, #0x1
	and	w8, w8, #0x1
	sturb	w8, [x29, #-9]
	mov	w8, #3                          // =0x3
	stur	w8, [x29, #-44]
	b	.LBB1_3
.LBB1_26:
.Ltmp18:
	stur	x0, [x29, #-24]
	mov	w8, w1
	stur	w8, [x29, #-28]
	ldurb	w8, [x29, #-9]
	tbz	w8, #0, .LBB1_29
	b	.LBB1_27
.LBB1_27:
.Ltmp19:
	bl	objc_end_catch
.Ltmp20:
	b	.LBB1_28
.LBB1_28:
	b	.LBB1_29
.LBB1_29:
	b	.LBB1_30
.LBB1_30:
	ldur	x0, [x29, #-24]
	bl	_Unwind_Resume
.LBB1_31:
.Ltmp21:
	bl	abort
.LBB1_32:
.Lfunc_end1:
	.size	t_try, .Lfunc_end1-t_try
	.cfi_endproc
	.section	.gcc_except_table,"a",@progbits
	.p2align	2, 0x0
GCC_except_table1:
.Lexception0:
	.byte	255                             // @LPStart Encoding = omit
	.byte	156                             // @TType Encoding = indirect pcrel sdata8
	.uleb128 .Lttbase0-.Lttbaseref0
.Lttbaseref0:
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end0-.Lcst_begin0
.Lcst_begin0:
	.uleb128 .Ltmp0-.Lfunc_begin0           // >> Call Site 1 <<
	.uleb128 .Ltmp3-.Ltmp0                  //   Call between .Ltmp0 and .Ltmp3
	.uleb128 .Ltmp4-.Lfunc_begin0           //     jumps to .Ltmp4
	.byte	7                               //   On action: 4
	.uleb128 .Ltmp14-.Lfunc_begin0          // >> Call Site 2 <<
	.uleb128 .Ltmp17-.Ltmp14                //   Call between .Ltmp14 and .Ltmp17
	.uleb128 .Ltmp18-.Lfunc_begin0          //     jumps to .Ltmp18
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp17-.Lfunc_begin0          // >> Call Site 3 <<
	.uleb128 .Ltmp11-.Ltmp17                //   Call between .Ltmp17 and .Ltmp11
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp11-.Lfunc_begin0          // >> Call Site 4 <<
	.uleb128 .Ltmp12-.Ltmp11                //   Call between .Ltmp11 and .Ltmp12
	.uleb128 .Ltmp13-.Lfunc_begin0          //     jumps to .Ltmp13
	.byte	1                               //   On action: 1
	.uleb128 .Ltmp12-.Lfunc_begin0          // >> Call Site 5 <<
	.uleb128 .Ltmp8-.Ltmp12                 //   Call between .Ltmp12 and .Ltmp8
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp8-.Lfunc_begin0           // >> Call Site 6 <<
	.uleb128 .Ltmp9-.Ltmp8                  //   Call between .Ltmp8 and .Ltmp9
	.uleb128 .Ltmp10-.Lfunc_begin0          //     jumps to .Ltmp10
	.byte	1                               //   On action: 1
	.uleb128 .Ltmp9-.Lfunc_begin0           // >> Call Site 7 <<
	.uleb128 .Ltmp5-.Ltmp9                  //   Call between .Ltmp9 and .Ltmp5
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp5-.Lfunc_begin0           // >> Call Site 8 <<
	.uleb128 .Ltmp6-.Ltmp5                  //   Call between .Ltmp5 and .Ltmp6
	.uleb128 .Ltmp7-.Lfunc_begin0           //     jumps to .Ltmp7
	.byte	1                               //   On action: 1
	.uleb128 .Ltmp6-.Lfunc_begin0           // >> Call Site 9 <<
	.uleb128 .Ltmp19-.Ltmp6                 //   Call between .Ltmp6 and .Ltmp19
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp19-.Lfunc_begin0          // >> Call Site 10 <<
	.uleb128 .Ltmp20-.Ltmp19                //   Call between .Ltmp19 and .Ltmp20
	.uleb128 .Ltmp21-.Lfunc_begin0          //     jumps to .Ltmp21
	.byte	1                               //   On action: 1
	.uleb128 .Ltmp20-.Lfunc_begin0          // >> Call Site 11 <<
	.uleb128 .Lfunc_end1-.Ltmp20            //   Call between .Ltmp20 and .Lfunc_end1
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
.Lcst_end0:
	.byte	1                               // >> Action Record 1 <<
                                        //   Catch TypeInfo 1
	.byte	0                               //   No further actions
	.byte	2                               // >> Action Record 2 <<
                                        //   Catch TypeInfo 2
	.byte	125                             //   Continue to action 1
	.byte	3                               // >> Action Record 3 <<
                                        //   Catch TypeInfo 3
	.byte	125                             //   Continue to action 2
	.byte	4                               // >> Action Record 4 <<
                                        //   Catch TypeInfo 4
	.byte	125                             //   Continue to action 3
	.p2align	2, 0x0
                                        // >> Catch TypeInfos <<
.Ltmp22:                                // TypeInfo 4
	.xword	.L.L__unnamed_1.DW.stub-.Ltmp22
.Ltmp23:                                // TypeInfo 3
	.xword	.L.L__unnamed_2.DW.stub-.Ltmp23
.Ltmp24:                                // TypeInfo 2
	.xword	.L.L__unnamed_3.DW.stub-.Ltmp24
	.xword	0                               // TypeInfo 1
.Lttbase0:
	.p2align	2, 0x0
                                        // -- End function
	.text
	.globl	t_rethrow                       // -- Begin function t_rethrow
	.p2align	2
	.type	t_rethrow,@function
t_rethrow:                              // @t_rethrow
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
.Ltmp25:
	bl	t_get
	str	x0, [sp]                        // 8-byte Folded Spill
.Ltmp26:
	b	.LBB2_1
.LBB2_1:
.Ltmp27:
	ldr	x0, [sp]                        // 8-byte Folded Reload
	bl	t_use
.Ltmp28:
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
.Ltmp29:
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
	mov	x8, x0
	str	x8, [sp, #8]
.Ltmp30:
	bl	objc_exception_throw
.Ltmp31:
	b	.LBB2_7
.LBB2_7:
.LBB2_8:
.Ltmp32:
	stur	x0, [x29, #-8]
	mov	w8, w1
	stur	w8, [x29, #-12]
	bl	objc_end_catch
	b	.LBB2_9
.LBB2_9:
	ldur	x0, [x29, #-8]
	bl	_Unwind_Resume
.Lfunc_end2:
	.size	t_rethrow, .Lfunc_end2-t_rethrow
	.cfi_endproc
	.section	.gcc_except_table,"a",@progbits
	.p2align	2, 0x0
GCC_except_table2:
.Lexception1:
	.byte	255                             // @LPStart Encoding = omit
	.byte	156                             // @TType Encoding = indirect pcrel sdata8
	.uleb128 .Lttbase1-.Lttbaseref1
.Lttbaseref1:
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end1-.Lcst_begin1
.Lcst_begin1:
	.uleb128 .Ltmp25-.Lfunc_begin1          // >> Call Site 1 <<
	.uleb128 .Ltmp28-.Ltmp25                //   Call between .Ltmp25 and .Ltmp28
	.uleb128 .Ltmp29-.Lfunc_begin1          //     jumps to .Ltmp29
	.byte	1                               //   On action: 1
	.uleb128 .Ltmp28-.Lfunc_begin1          // >> Call Site 2 <<
	.uleb128 .Ltmp30-.Ltmp28                //   Call between .Ltmp28 and .Ltmp30
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp30-.Lfunc_begin1          // >> Call Site 3 <<
	.uleb128 .Ltmp31-.Ltmp30                //   Call between .Ltmp30 and .Ltmp31
	.uleb128 .Ltmp32-.Lfunc_begin1          //     jumps to .Ltmp32
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp31-.Lfunc_begin1          // >> Call Site 4 <<
	.uleb128 .Lfunc_end2-.Ltmp31            //   Call between .Ltmp31 and .Lfunc_end2
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
.Lcst_end1:
	.byte	1                               // >> Action Record 1 <<
                                        //   Catch TypeInfo 1
	.byte	0                               //   No further actions
	.p2align	2, 0x0
                                        // >> Catch TypeInfos <<
.Ltmp33:                                // TypeInfo 1
	.xword	.L.L__unnamed_2.DW.stub-.Ltmp33
.Lttbase1:
	.p2align	2, 0x0
                                        // -- End function
	.text
	.globl	t_catch_all                     // -- Begin function t_catch_all
	.p2align	2
	.type	t_catch_all,@function
t_catch_all:                            // @t_catch_all
.Lfunc_begin2:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gnustep_objc_personality_v0
	.cfi_lsda 28, .Lexception2
// %bb.0:
	sub	sp, sp, #48
	.cfi_def_cfa_offset 48
	stp	x29, x30, [sp, #32]             // 16-byte Folded Spill
	add	x29, sp, #32
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_remember_state
.Ltmp34:
	bl	t_get
	str	x0, [sp, #8]                    // 8-byte Folded Spill
.Ltmp35:
	b	.LBB3_1
.LBB3_1:
.Ltmp36:
	ldr	x0, [sp, #8]                    // 8-byte Folded Reload
	bl	t_use
.Ltmp37:
	b	.LBB3_2
.LBB3_2:
	b	.LBB3_3
.LBB3_3:
	.cfi_def_cfa wsp, 48
	ldp	x29, x30, [sp, #32]             // 16-byte Folded Reload
	add	sp, sp, #48
	.cfi_def_cfa_offset 0
	.cfi_restore w30
	.cfi_restore w29
	ret
.LBB3_4:
	.cfi_restore_state
.Ltmp38:
	stur	x0, [x29, #-8]
	mov	w8, w1
	stur	w8, [x29, #-12]
	b	.LBB3_5
.LBB3_5:
	ldur	x0, [x29, #-8]
	bl	objc_begin_catch
.Ltmp39:
	mov	x0, xzr
	bl	t_use
.Ltmp40:
	b	.LBB3_6
.LBB3_6:
	bl	objc_end_catch
	b	.LBB3_3
.LBB3_7:
.Ltmp41:
	stur	x0, [x29, #-8]
	mov	w8, w1
	stur	w8, [x29, #-12]
.Ltmp42:
	bl	objc_end_catch
.Ltmp43:
	b	.LBB3_8
.LBB3_8:
	b	.LBB3_9
.LBB3_9:
	ldur	x0, [x29, #-8]
	bl	_Unwind_Resume
.LBB3_10:
.Ltmp44:
	bl	abort
.Lfunc_end3:
	.size	t_catch_all, .Lfunc_end3-t_catch_all
	.cfi_endproc
	.section	.gcc_except_table,"a",@progbits
	.p2align	2, 0x0
GCC_except_table3:
.Lexception2:
	.byte	255                             // @LPStart Encoding = omit
	.byte	156                             // @TType Encoding = indirect pcrel sdata8
	.uleb128 .Lttbase2-.Lttbaseref2
.Lttbaseref2:
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end2-.Lcst_begin2
.Lcst_begin2:
	.uleb128 .Ltmp34-.Lfunc_begin2          // >> Call Site 1 <<
	.uleb128 .Ltmp37-.Ltmp34                //   Call between .Ltmp34 and .Ltmp37
	.uleb128 .Ltmp38-.Lfunc_begin2          //     jumps to .Ltmp38
	.byte	1                               //   On action: 1
	.uleb128 .Ltmp37-.Lfunc_begin2          // >> Call Site 2 <<
	.uleb128 .Ltmp39-.Ltmp37                //   Call between .Ltmp37 and .Ltmp39
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp39-.Lfunc_begin2          // >> Call Site 3 <<
	.uleb128 .Ltmp40-.Ltmp39                //   Call between .Ltmp39 and .Ltmp40
	.uleb128 .Ltmp41-.Lfunc_begin2          //     jumps to .Ltmp41
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp40-.Lfunc_begin2          // >> Call Site 4 <<
	.uleb128 .Ltmp42-.Ltmp40                //   Call between .Ltmp40 and .Ltmp42
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp42-.Lfunc_begin2          // >> Call Site 5 <<
	.uleb128 .Ltmp43-.Ltmp42                //   Call between .Ltmp42 and .Ltmp43
	.uleb128 .Ltmp44-.Lfunc_begin2          //     jumps to .Ltmp44
	.byte	1                               //   On action: 1
	.uleb128 .Ltmp43-.Lfunc_begin2          // >> Call Site 6 <<
	.uleb128 .Lfunc_end3-.Ltmp43            //   Call between .Ltmp43 and .Lfunc_end3
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
.Lcst_end2:
	.byte	1                               // >> Action Record 1 <<
                                        //   Catch TypeInfo 1
	.byte	0                               //   No further actions
	.p2align	2, 0x0
                                        // >> Catch TypeInfos <<
	.xword	0                               // TypeInfo 1
.Lttbase2:
	.p2align	2, 0x0
                                        // -- End function
	.text
	.globl	t_finally_only                  // -- Begin function t_finally_only
	.p2align	2
	.type	t_finally_only,@function
t_finally_only:                         // @t_finally_only
.Lfunc_begin3:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gnustep_objc_personality_v0
	.cfi_lsda 28, .Lexception3
// %bb.0:
	sub	sp, sp, #80
	.cfi_def_cfa_offset 80
	stp	x29, x30, [sp, #64]             // 16-byte Folded Spill
	add	x29, sp, #64
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_remember_state
	mov	w8, wzr
	and	w8, w8, #0x1
	and	w8, w8, #0x1
	sturb	w8, [x29, #-9]
.Ltmp45:
	bl	t_get
	str	x0, [sp, #24]                   // 8-byte Folded Spill
.Ltmp46:
	b	.LBB4_1
.LBB4_1:
.Ltmp47:
	ldr	x0, [sp, #24]                   // 8-byte Folded Reload
	bl	t_use
.Ltmp48:
	b	.LBB4_2
.LBB4_2:
	str	wzr, [sp, #32]
	b	.LBB4_3
.LBB4_3:
	ldr	w8, [sp, #32]
	str	w8, [sp, #20]                   // 4-byte Folded Spill
.Ltmp50:
	mov	x0, xzr
	bl	t_use
.Ltmp51:
	b	.LBB4_4
.LBB4_4:
	ldurb	w8, [x29, #-9]
	tbz	w8, #0, .LBB4_7
	b	.LBB4_5
.LBB4_5:
	ldur	x0, [x29, #-8]
.Ltmp52:
	bl	objc_exception_rethrow
.Ltmp53:
	b	.LBB4_6
.LBB4_6:
.LBB4_7:
	ldr	w8, [sp, #20]                   // 4-byte Folded Reload
	str	w8, [sp, #32]
	ldr	w8, [sp, #32]
	cbz	w8, .LBB4_9
	b	.LBB4_8
.LBB4_8:
	b	.LBB4_18
.LBB4_9:
	.cfi_def_cfa wsp, 80
	ldp	x29, x30, [sp, #64]             // 16-byte Folded Reload
	add	sp, sp, #80
	.cfi_def_cfa_offset 0
	.cfi_restore w30
	.cfi_restore w29
	ret
.LBB4_10:
	.cfi_restore_state
.Ltmp49:
	stur	x0, [x29, #-24]
	mov	w8, w1
	stur	w8, [x29, #-28]
	b	.LBB4_11
.LBB4_11:
	ldur	x0, [x29, #-24]
	str	x0, [sp, #8]                    // 8-byte Folded Spill
	bl	objc_begin_catch
	ldr	x8, [sp, #8]                    // 8-byte Folded Reload
	stur	x8, [x29, #-8]
	mov	w8, #1                          // =0x1
	and	w8, w8, #0x1
	and	w8, w8, #0x1
	sturb	w8, [x29, #-9]
	mov	w8, #2                          // =0x2
	str	w8, [sp, #32]
	b	.LBB4_3
.LBB4_12:
.Ltmp54:
	stur	x0, [x29, #-24]
	mov	w8, w1
	stur	w8, [x29, #-28]
	ldurb	w8, [x29, #-9]
	tbz	w8, #0, .LBB4_15
	b	.LBB4_13
.LBB4_13:
.Ltmp55:
	bl	objc_end_catch
.Ltmp56:
	b	.LBB4_14
.LBB4_14:
	b	.LBB4_15
.LBB4_15:
	b	.LBB4_16
.LBB4_16:
	ldur	x0, [x29, #-24]
	bl	_Unwind_Resume
.LBB4_17:
.Ltmp57:
	bl	abort
.LBB4_18:
.Lfunc_end4:
	.size	t_finally_only, .Lfunc_end4-t_finally_only
	.cfi_endproc
	.section	.gcc_except_table,"a",@progbits
	.p2align	2, 0x0
GCC_except_table4:
.Lexception3:
	.byte	255                             // @LPStart Encoding = omit
	.byte	156                             // @TType Encoding = indirect pcrel sdata8
	.uleb128 .Lttbase3-.Lttbaseref3
.Lttbaseref3:
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end3-.Lcst_begin3
.Lcst_begin3:
	.uleb128 .Ltmp45-.Lfunc_begin3          // >> Call Site 1 <<
	.uleb128 .Ltmp48-.Ltmp45                //   Call between .Ltmp45 and .Ltmp48
	.uleb128 .Ltmp49-.Lfunc_begin3          //     jumps to .Ltmp49
	.byte	1                               //   On action: 1
	.uleb128 .Ltmp50-.Lfunc_begin3          // >> Call Site 2 <<
	.uleb128 .Ltmp53-.Ltmp50                //   Call between .Ltmp50 and .Ltmp53
	.uleb128 .Ltmp54-.Lfunc_begin3          //     jumps to .Ltmp54
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp53-.Lfunc_begin3          // >> Call Site 3 <<
	.uleb128 .Ltmp55-.Ltmp53                //   Call between .Ltmp53 and .Ltmp55
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp55-.Lfunc_begin3          // >> Call Site 4 <<
	.uleb128 .Ltmp56-.Ltmp55                //   Call between .Ltmp55 and .Ltmp56
	.uleb128 .Ltmp57-.Lfunc_begin3          //     jumps to .Ltmp57
	.byte	1                               //   On action: 1
	.uleb128 .Ltmp56-.Lfunc_begin3          // >> Call Site 5 <<
	.uleb128 .Lfunc_end4-.Ltmp56            //   Call between .Ltmp56 and .Lfunc_end4
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
.Lcst_end3:
	.byte	1                               // >> Action Record 1 <<
                                        //   Catch TypeInfo 1
	.byte	0                               //   No further actions
	.p2align	2, 0x0
                                        // >> Catch TypeInfos <<
	.xword	0                               // TypeInfo 1
.Lttbase3:
	.p2align	2, 0x0
                                        // -- End function
	.text
	.globl	t_send                          // -- Begin function t_send
	.p2align	2
	.type	t_send,@function
t_send:                                 // @t_send
.Lfunc_begin4:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gnustep_objc_personality_v0
	.cfi_lsda 28, .Lexception4
// %bb.0:
	sub	sp, sp, #48
	.cfi_def_cfa_offset 48
	stp	x29, x30, [sp, #32]             // 16-byte Folded Spill
	add	x29, sp, #32
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_remember_state
	stur	x0, [x29, #-8]
	ldur	x0, [x29, #-8]
.Ltmp58:
	adrp	x1, ".objc_selector_raise_v160:8"
	add	x1, x1, :lo12:".objc_selector_raise_v160:8"
	bl	objc_msgSend
.Ltmp59:
	b	.LBB5_1
.LBB5_1:
	b	.LBB5_2
.LBB5_2:
	.cfi_def_cfa wsp, 48
	ldp	x29, x30, [sp, #32]             // 16-byte Folded Reload
	add	sp, sp, #48
	.cfi_def_cfa_offset 0
	.cfi_restore w30
	.cfi_restore w29
	ret
.LBB5_3:
	.cfi_restore_state
.Ltmp60:
	str	x0, [sp, #16]
	mov	w8, w1
	str	w8, [sp, #12]
	b	.LBB5_4
.LBB5_4:
	ldr	w8, [sp, #12]
	subs	w8, w8, #1
	b.ne	.LBB5_6
	b	.LBB5_5
.LBB5_5:
	ldr	x0, [sp, #16]
	bl	objc_begin_catch
	str	x0, [sp]
	bl	objc_end_catch
	b	.LBB5_2
.LBB5_6:
	ldr	x0, [sp, #16]
	bl	_Unwind_Resume
.Lfunc_end5:
	.size	t_send, .Lfunc_end5-t_send
	.cfi_endproc
	.section	.gcc_except_table,"a",@progbits
	.p2align	2, 0x0
GCC_except_table5:
.Lexception4:
	.byte	255                             // @LPStart Encoding = omit
	.byte	156                             // @TType Encoding = indirect pcrel sdata8
	.uleb128 .Lttbase4-.Lttbaseref4
.Lttbaseref4:
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end4-.Lcst_begin4
.Lcst_begin4:
	.uleb128 .Ltmp58-.Lfunc_begin4          // >> Call Site 1 <<
	.uleb128 .Ltmp59-.Ltmp58                //   Call between .Ltmp58 and .Ltmp59
	.uleb128 .Ltmp60-.Lfunc_begin4          //     jumps to .Ltmp60
	.byte	1                               //   On action: 1
	.uleb128 .Ltmp59-.Lfunc_begin4          // >> Call Site 2 <<
	.uleb128 .Lfunc_end5-.Ltmp59            //   Call between .Ltmp59 and .Lfunc_end5
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
.Lcst_end4:
	.byte	1                               // >> Action Record 1 <<
                                        //   Catch TypeInfo 1
	.byte	0                               //   No further actions
	.p2align	2, 0x0
                                        // >> Catch TypeInfos <<
.Ltmp61:                                // TypeInfo 1
	.xword	.L.L__unnamed_3.DW.stub-.Ltmp61
.Lttbase4:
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
.Lfunc_end6:
	.size	.objcv2_load_function, .Lfunc_end6-.objcv2_load_function
	.cfi_endproc
                                        // -- End function
	.type	.L__unnamed_1,@object           // @0
	.section	.rodata.str1.1,"aMS",@progbits,1
.L__unnamed_1:
	.asciz	"Other"
	.size	.L__unnamed_1, 6

	.type	.L__unnamed_2,@object           // @1
.L__unnamed_2:
	.asciz	"Error"
	.size	.L__unnamed_2, 6

	.type	.L__unnamed_3,@object           // @2
.L__unnamed_3:
	.asciz	"@id"
	.size	.L__unnamed_3, 4

	.hidden	.objc_sel_name_raise            // @.objc_sel_name_raise
	.type	.objc_sel_name_raise,@object
	.section	.rodata..objc_sel_name_raise,"aG",@progbits,.objc_sel_name_raise,comdat
	.weak	.objc_sel_name_raise
	.p2align	2, 0x0
.objc_sel_name_raise:
	.asciz	"raise"
	.size	.objc_sel_name_raise, 6

	.hidden	".objc_sel_types_v160:8"        // @".objc_sel_types_v16\010:8"
	.type	".objc_sel_types_v160:8",@object
	.section	".rodata..objc_sel_types_v160:8","aG",@progbits,".objc_sel_types_v160:8",comdat
	.weak	".objc_sel_types_v160:8"
	.p2align	2, 0x0
".objc_sel_types_v160:8":
	.asciz	"v16@0:8"
	.size	".objc_sel_types_v160:8", 8

	.hidden	".objc_selector_raise_v160:8"   // @".objc_selector_raise_v16\010:8"
	.type	".objc_selector_raise_v160:8",@object
	.section	__objc_selectors,"awG",@progbits,".objc_selector_raise_v160:8",comdat
	.weak	".objc_selector_raise_v160:8"
	.p2align	3, 0x0
".objc_selector_raise_v160:8":
	.xword	.objc_sel_name_raise
	.xword	".objc_sel_types_v160:8"
	.size	".objc_selector_raise_v160:8", 16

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
.L.L__unnamed_2.DW.stub:
	.xword	.L__unnamed_2
.L.L__unnamed_3.DW.stub:
	.xword	.L__unnamed_3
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
	.addrsig_sym objc_exception_throw
	.addrsig_sym objc_begin_catch
	.addrsig_sym objc_end_catch
	.addrsig_sym objc_exception_rethrow
	.addrsig_sym t_use
	.addrsig_sym t_get
	.addrsig_sym __gnustep_objc_personality_v0
	.addrsig_sym abort
	.addrsig_sym objc_msgSend
	.addrsig_sym .objcv2_load_function
	.addrsig_sym __objc_load
	.addrsig_sym _Unwind_Resume
	.addrsig_sym .objc_sel_name_raise
	.addrsig_sym ".objc_sel_types_v160:8"
	.addrsig_sym ".objc_selector_raise_v160:8"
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
