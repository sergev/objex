	.text
	.p2align	2                               // -- Begin function _i_Holder__.cxx_destruct
	.type	_i_Holder__.cxx_destruct,@function
_i_Holder__.cxx_destruct:               // @_i_Holder__.cxx_destruct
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
	ldr	x8, [sp, #8]
	adrp	x9, "__objc_ivar_offset_Holder.counter.{Counter=i}"
	ldr	w9, [x9, :lo12:"__objc_ivar_offset_Holder.counter.{Counter=i}"]
                                        // kill: def $x9 killed $w9
	add	x0, x8, x9
	bl	_ZN7CounterD2Ev
	.cfi_def_cfa wsp, 32
	ldp	x29, x30, [sp, #16]             // 16-byte Folded Reload
	add	sp, sp, #32
	.cfi_def_cfa_offset 0
	.cfi_restore w30
	.cfi_restore w29
	ret
.Lfunc_end0:
	.size	_i_Holder__.cxx_destruct, .Lfunc_end0-_i_Holder__.cxx_destruct
	.cfi_endproc
                                        // -- End function
	.section	.text._ZN7CounterD2Ev,"axG",@progbits,_ZN7CounterD2Ev,comdat
	.weak	_ZN7CounterD2Ev                 // -- Begin function _ZN7CounterD2Ev
	.p2align	2
	.type	_ZN7CounterD2Ev,@function
_ZN7CounterD2Ev:                        // @_ZN7CounterD2Ev
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #16
	.cfi_def_cfa_offset 16
	str	x0, [sp, #8]
	ldr	x8, [sp, #8]
	str	wzr, [x8]
	add	sp, sp, #16
	.cfi_def_cfa_offset 0
	ret
.Lfunc_end1:
	.size	_ZN7CounterD2Ev, .Lfunc_end1-_ZN7CounterD2Ev
	.cfi_endproc
                                        // -- End function
	.text
	.p2align	2                               // -- Begin function _i_Holder__.cxx_construct
	.type	_i_Holder__.cxx_construct,@function
_i_Holder__.cxx_construct:              // @_i_Holder__.cxx_construct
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
	ldr	x8, [sp, #8]
	adrp	x9, "__objc_ivar_offset_Holder.counter.{Counter=i}"
	ldr	w9, [x9, :lo12:"__objc_ivar_offset_Holder.counter.{Counter=i}"]
                                        // kill: def $x9 killed $w9
	add	x0, x8, x9
	bl	_ZN7CounterC2Ev
	ldr	x0, [sp, #8]
	.cfi_def_cfa wsp, 32
	ldp	x29, x30, [sp, #16]             // 16-byte Folded Reload
	add	sp, sp, #32
	.cfi_def_cfa_offset 0
	.cfi_restore w30
	.cfi_restore w29
	ret
.Lfunc_end2:
	.size	_i_Holder__.cxx_construct, .Lfunc_end2-_i_Holder__.cxx_construct
	.cfi_endproc
                                        // -- End function
	.section	.text._ZN7CounterC2Ev,"axG",@progbits,_ZN7CounterC2Ev,comdat
	.weak	_ZN7CounterC2Ev                 // -- Begin function _ZN7CounterC2Ev
	.p2align	2
	.type	_ZN7CounterC2Ev,@function
_ZN7CounterC2Ev:                        // @_ZN7CounterC2Ev
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #16
	.cfi_def_cfa_offset 16
	str	x0, [sp, #8]
	ldr	x9, [sp, #8]
	mov	w8, #1                          // =0x1
	str	w8, [x9]
	add	sp, sp, #16
	.cfi_def_cfa_offset 0
	ret
.Lfunc_end3:
	.size	_ZN7CounterC2Ev, .Lfunc_end3-_ZN7CounterC2Ev
	.cfi_endproc
                                        // -- End function
	.text
	.globl	_Z7t_mixedP11objc_object        // -- Begin function _Z7t_mixedP11objc_object
	.p2align	2
	.type	_Z7t_mixedP11objc_object,@function
_Z7t_mixedP11objc_object:               // @_Z7t_mixedP11objc_object
.Lfunc_begin0:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gnustep_objcxx_personality_v0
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
	stur	x0, [x29, #-8]
	mov	x0, #4                          // =0x4
	bl	__cxa_allocate_exception
	mov	w8, #1                          // =0x1
	str	w8, [x0]
.Ltmp2:
	adrp	x1, :got:_ZTIi
	ldr	x1, [x1, :got_lo12:_ZTIi]
	mov	x2, xzr
	bl	__cxa_throw
.Ltmp3:
	b	.LBB4_13
.LBB4_1:
.Ltmp4:
	stur	x0, [x29, #-24]
	mov	w8, w1
	stur	w8, [x29, #-28]
	b	.LBB4_2
.LBB4_2:
	ldur	w8, [x29, #-28]
	str	w8, [sp, #12]                   // 4-byte Folded Spill
	subs	w8, w8, #2
	b.eq	.LBB4_4
	b	.LBB4_3
.LBB4_3:
	ldr	w8, [sp, #12]                   // 4-byte Folded Reload
	subs	w8, w8, #1
	b.eq	.LBB4_7
	b	.LBB4_11
.LBB4_4:
	ldur	x0, [x29, #-24]
	bl	__cxa_begin_catch
	str	x0, [sp, #24]
	ldr	x0, [sp, #24]
.Ltmp8:
	bl	t_use
.Ltmp9:
	b	.LBB4_5
.LBB4_5:
	bl	__cxa_end_catch
	b	.LBB4_10
.LBB4_6:
.Ltmp10:
	stur	x0, [x29, #-24]
	mov	w8, w1
	stur	w8, [x29, #-28]
	bl	__cxa_end_catch
	b	.LBB4_11
.LBB4_7:
	ldur	x0, [x29, #-24]
	bl	__cxa_begin_catch
	str	x0, [sp, #16]
	ldr	x0, [sp, #16]
.Ltmp5:
	bl	t_use
.Ltmp6:
	b	.LBB4_8
.LBB4_8:
	bl	__cxa_end_catch
	b	.LBB4_10
.LBB4_9:
.Ltmp7:
	stur	x0, [x29, #-24]
	mov	w8, w1
	stur	w8, [x29, #-28]
	bl	__cxa_end_catch
	b	.LBB4_11
.LBB4_10:
	sub	x0, x29, #9
	bl	_ZN5GuardD2Ev
	.cfi_def_cfa wsp, 80
	ldp	x29, x30, [sp, #64]             // 16-byte Folded Reload
	add	sp, sp, #80
	.cfi_def_cfa_offset 0
	.cfi_restore w30
	.cfi_restore w29
	ret
.LBB4_11:
	.cfi_restore_state
	sub	x0, x29, #9
	bl	_ZN5GuardD2Ev
	b	.LBB4_12
.LBB4_12:
	ldur	x0, [x29, #-24]
	bl	_Unwind_Resume
.LBB4_13:
.Lfunc_end4:
	.size	_Z7t_mixedP11objc_object, .Lfunc_end4-_Z7t_mixedP11objc_object
	.cfi_endproc
	.section	.gcc_except_table,"a",@progbits
	.p2align	2, 0x0
GCC_except_table4:
.Lexception0:
	.byte	255                             // @LPStart Encoding = omit
	.byte	156                             // @TType Encoding = indirect pcrel sdata8
	.uleb128 .Lttbase0-.Lttbaseref0
.Lttbaseref0:
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end0-.Lcst_begin0
.Lcst_begin0:
	.uleb128 .Lfunc_begin0-.Lfunc_begin0    // >> Call Site 1 <<
	.uleb128 .Ltmp2-.Lfunc_begin0           //   Call between .Lfunc_begin0 and .Ltmp2
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp2-.Lfunc_begin0           // >> Call Site 2 <<
	.uleb128 .Ltmp3-.Ltmp2                  //   Call between .Ltmp2 and .Ltmp3
	.uleb128 .Ltmp4-.Lfunc_begin0           //     jumps to .Ltmp4
	.byte	7                               //   On action: 4
	.uleb128 .Ltmp3-.Lfunc_begin0           // >> Call Site 3 <<
	.uleb128 .Ltmp8-.Ltmp3                  //   Call between .Ltmp3 and .Ltmp8
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp8-.Lfunc_begin0           // >> Call Site 4 <<
	.uleb128 .Ltmp9-.Ltmp8                  //   Call between .Ltmp8 and .Ltmp9
	.uleb128 .Ltmp10-.Lfunc_begin0          //     jumps to .Ltmp10
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp9-.Lfunc_begin0           // >> Call Site 5 <<
	.uleb128 .Ltmp5-.Ltmp9                  //   Call between .Ltmp9 and .Ltmp5
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp5-.Lfunc_begin0           // >> Call Site 6 <<
	.uleb128 .Ltmp6-.Ltmp5                  //   Call between .Ltmp5 and .Ltmp6
	.uleb128 .Ltmp7-.Lfunc_begin0           //     jumps to .Ltmp7
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp6-.Lfunc_begin0           // >> Call Site 7 <<
	.uleb128 .Lfunc_end4-.Ltmp6             //   Call between .Ltmp6 and .Lfunc_end4
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
.Lcst_end0:
	.byte	0                               // >> Action Record 1 <<
                                        //   Cleanup
	.byte	0                               //   No further actions
	.byte	0                               // >> Action Record 2 <<
                                        //   Cleanup
	.byte	125                             //   Continue to action 1
	.byte	1                               // >> Action Record 3 <<
                                        //   Catch TypeInfo 1
	.byte	125                             //   Continue to action 2
	.byte	2                               // >> Action Record 4 <<
                                        //   Catch TypeInfo 2
	.byte	125                             //   Continue to action 3
	.p2align	2, 0x0
                                        // >> Catch TypeInfos <<
.Ltmp11:                                // TypeInfo 2
	.xword	.L__objc_eh_typeinfo_Holder.DW.stub-.Ltmp11
.Ltmp12:                                // TypeInfo 1
	.xword	.L__objc_id_type_info.DW.stub-.Ltmp12
.Lttbase0:
	.p2align	2, 0x0
                                        // -- End function
	.section	.text._ZN5GuardD2Ev,"axG",@progbits,_ZN5GuardD2Ev,comdat
	.weak	_ZN5GuardD2Ev                   // -- Begin function _ZN5GuardD2Ev
	.p2align	2
	.type	_ZN5GuardD2Ev,@function
_ZN5GuardD2Ev:                          // @_ZN5GuardD2Ev
.Lfunc_begin1:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gnustep_objcxx_personality_v0
	.cfi_lsda 28, .Lexception1
// %bb.0:
	sub	sp, sp, #32
	.cfi_def_cfa_offset 32
	stp	x29, x30, [sp, #16]             // 16-byte Folded Spill
	add	x29, sp, #16
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_remember_state
	str	x0, [sp, #8]
.Ltmp13:
	mov	x0, xzr
	bl	t_use
.Ltmp14:
	b	.LBB5_1
.LBB5_1:
	.cfi_def_cfa wsp, 32
	ldp	x29, x30, [sp, #16]             // 16-byte Folded Reload
	add	sp, sp, #32
	.cfi_def_cfa_offset 0
	.cfi_restore w30
	.cfi_restore w29
	ret
.LBB5_2:
	.cfi_restore_state
.Ltmp15:
	bl	__clang_call_terminate
.Lfunc_end5:
	.size	_ZN5GuardD2Ev, .Lfunc_end5-_ZN5GuardD2Ev
	.cfi_endproc
	.section	.gcc_except_table._ZN5GuardD2Ev,"aG",@progbits,_ZN5GuardD2Ev,comdat
	.p2align	2, 0x0
GCC_except_table5:
.Lexception1:
	.byte	255                             // @LPStart Encoding = omit
	.byte	156                             // @TType Encoding = indirect pcrel sdata8
	.uleb128 .Lttbase1-.Lttbaseref1
.Lttbaseref1:
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end1-.Lcst_begin1
.Lcst_begin1:
	.uleb128 .Ltmp13-.Lfunc_begin1          // >> Call Site 1 <<
	.uleb128 .Ltmp14-.Ltmp13                //   Call between .Ltmp13 and .Ltmp14
	.uleb128 .Ltmp15-.Lfunc_begin1          //     jumps to .Ltmp15
	.byte	1                               //   On action: 1
.Lcst_end1:
	.byte	1                               // >> Action Record 1 <<
                                        //   Catch TypeInfo 1
	.byte	0                               //   No further actions
	.p2align	2, 0x0
                                        // >> Catch TypeInfos <<
	.xword	0                               // TypeInfo 1
.Lttbase1:
	.p2align	2, 0x0
                                        // -- End function
	.text
	.globl	_Z16t_cxx_catch_objcv           // -- Begin function _Z16t_cxx_catch_objcv
	.p2align	2
	.type	_Z16t_cxx_catch_objcv,@function
_Z16t_cxx_catch_objcv:                  // @_Z16t_cxx_catch_objcv
.Lfunc_begin2:
	.cfi_startproc
	.cfi_personality 156, DW.ref.__gnustep_objcxx_personality_v0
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
.Ltmp16:
	bl	t_get
	str	x0, [sp]                        // 8-byte Folded Spill
.Ltmp17:
	b	.LBB6_1
.LBB6_1:
.Ltmp18:
	ldr	x0, [sp]                        // 8-byte Folded Reload
	bl	objc_exception_throw
.Ltmp19:
	b	.LBB6_2
.LBB6_2:
.LBB6_3:
.Ltmp20:
	stur	x0, [x29, #-8]
	mov	w8, w1
	stur	w8, [x29, #-12]
	b	.LBB6_4
.LBB6_4:
	ldur	w8, [x29, #-12]
	subs	w8, w8, #2
	b.ne	.LBB6_8
	b	.LBB6_5
.LBB6_5:
	ldur	x0, [x29, #-8]
	bl	__cxa_begin_catch
	str	x0, [sp, #8]
	ldr	x0, [sp, #8]
.Ltmp21:
	bl	t_use
.Ltmp22:
	b	.LBB6_6
.LBB6_6:
	bl	__cxa_end_catch
	b	.LBB6_7
.LBB6_7:
	.cfi_def_cfa wsp, 48
	ldp	x29, x30, [sp, #32]             // 16-byte Folded Reload
	add	sp, sp, #48
	.cfi_def_cfa_offset 0
	.cfi_restore w30
	.cfi_restore w29
	ret
.LBB6_8:
	.cfi_restore_state
	ldur	x0, [x29, #-8]
	bl	__cxa_begin_catch
	bl	__cxa_end_catch
	b	.LBB6_7
.LBB6_9:
.Ltmp23:
	stur	x0, [x29, #-8]
	mov	w8, w1
	stur	w8, [x29, #-12]
	bl	__cxa_end_catch
	b	.LBB6_10
.LBB6_10:
	ldur	x0, [x29, #-8]
	bl	_Unwind_Resume
.Lfunc_end6:
	.size	_Z16t_cxx_catch_objcv, .Lfunc_end6-_Z16t_cxx_catch_objcv
	.cfi_endproc
	.section	.gcc_except_table,"a",@progbits
	.p2align	2, 0x0
GCC_except_table6:
.Lexception2:
	.byte	255                             // @LPStart Encoding = omit
	.byte	156                             // @TType Encoding = indirect pcrel sdata8
	.uleb128 .Lttbase2-.Lttbaseref2
.Lttbaseref2:
	.byte	1                               // Call site Encoding = uleb128
	.uleb128 .Lcst_end2-.Lcst_begin2
.Lcst_begin2:
	.uleb128 .Ltmp16-.Lfunc_begin2          // >> Call Site 1 <<
	.uleb128 .Ltmp19-.Ltmp16                //   Call between .Ltmp16 and .Ltmp19
	.uleb128 .Ltmp20-.Lfunc_begin2          //     jumps to .Ltmp20
	.byte	3                               //   On action: 2
	.uleb128 .Ltmp19-.Lfunc_begin2          // >> Call Site 2 <<
	.uleb128 .Ltmp21-.Ltmp19                //   Call between .Ltmp19 and .Ltmp21
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp21-.Lfunc_begin2          // >> Call Site 3 <<
	.uleb128 .Ltmp22-.Ltmp21                //   Call between .Ltmp21 and .Ltmp22
	.uleb128 .Ltmp23-.Lfunc_begin2          //     jumps to .Ltmp23
	.byte	0                               //   On action: cleanup
	.uleb128 .Ltmp22-.Lfunc_begin2          // >> Call Site 4 <<
	.uleb128 .Lfunc_end6-.Ltmp22            //   Call between .Ltmp22 and .Lfunc_end6
	.byte	0                               //     has no landing pad
	.byte	0                               //   On action: cleanup
.Lcst_end2:
	.byte	1                               // >> Action Record 1 <<
                                        //   Catch TypeInfo 1
	.byte	0                               //   No further actions
	.byte	2                               // >> Action Record 2 <<
                                        //   Catch TypeInfo 2
	.byte	125                             //   Continue to action 1
	.p2align	2, 0x0
                                        // >> Catch TypeInfos <<
.Ltmp24:                                // TypeInfo 2
	.xword	.L__objc_eh_typeinfo_Holder.DW.stub-.Ltmp24
	.xword	0                               // TypeInfo 1
.Lttbase2:
	.p2align	2, 0x0
                                        // -- End function
	.section	.text.__clang_call_terminate,"axG",@progbits,__clang_call_terminate,comdat
	.hidden	__clang_call_terminate          // -- Begin function __clang_call_terminate
	.weak	__clang_call_terminate
	.p2align	2
	.type	__clang_call_terminate,@function
__clang_call_terminate:                 // @__clang_call_terminate
	.cfi_startproc
// %bb.0:
	stp	x29, x30, [sp, #-16]!           // 16-byte Folded Spill
	.cfi_def_cfa_offset 16
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	bl	__cxa_begin_catch
	bl	_ZSt9terminatev
.Lfunc_end7:
	.size	__clang_call_terminate, .Lfunc_end7-__clang_call_terminate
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
.Lfunc_end8:
	.size	.objcv2_load_function, .Lfunc_end8-.objcv2_load_function
	.cfi_endproc
                                        // -- End function
	.type	"__objc_ivar_offset_Holder.counter.{Counter=i}",@object // @"__objc_ivar_offset_Holder.counter.{Counter=i}"
	.bss
	.globl	"__objc_ivar_offset_Holder.counter.{Counter=i}"
	.p2align	2, 0x0
"__objc_ivar_offset_Holder.counter.{Counter=i}":
	.word	0                               // 0x0
	.size	"__objc_ivar_offset_Holder.counter.{Counter=i}", 4

	.type	.L__unnamed_1,@object           // @0
	.section	.rodata.str1.1,"aMS",@progbits,1
.L__unnamed_1:
	.asciz	"Holder"
	.size	.L__unnamed_1, 7

	.type	._OBJC_METACLASS_Holder,@object // @._OBJC_METACLASS_Holder
	.data
	.p2align	3, 0x0
._OBJC_METACLASS_Holder:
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
	.size	._OBJC_METACLASS_Holder, 136

	.type	.L__unnamed_2,@object           // @1
	.section	.rodata.str1.1,"aMS",@progbits,1
.L__unnamed_2:
	.asciz	"counter"
	.size	.L__unnamed_2, 8

	.type	.L__unnamed_3,@object           // @2
.L__unnamed_3:
	.asciz	"{Counter=i}"
	.size	.L__unnamed_3, 12

	.type	.L__unnamed_4,@object           // @3
.L__unnamed_4:
	.asciz	"plain"
	.size	.L__unnamed_4, 6

	.type	.L__unnamed_5,@object           // @4
.L__unnamed_5:
	.asciz	"i"
	.size	.L__unnamed_5, 2

	.type	__objc_ivar_offset_Holder.plain.i,@object // @__objc_ivar_offset_Holder.plain.i
	.data
	.globl	__objc_ivar_offset_Holder.plain.i
	.p2align	2, 0x0
__objc_ivar_offset_Holder.plain.i:
	.word	4                               // 0x4
	.size	__objc_ivar_offset_Holder.plain.i, 4

	.type	.L.objc_ivar_list,@object       // @.objc_ivar_list
	.p2align	3, 0x0
.L.objc_ivar_list:
	.word	2                               // 0x2
	.zero	4
	.xword	32                              // 0x20
	.xword	.L__unnamed_2
	.xword	.L__unnamed_3
	.xword	"__objc_ivar_offset_Holder.counter.{Counter=i}"
	.word	4                               // 0x4
	.word	20                              // 0x14
	.xword	.L__unnamed_4
	.xword	.L__unnamed_5
	.xword	__objc_ivar_offset_Holder.plain.i
	.word	4                               // 0x4
	.word	20                              // 0x14
	.size	.L.objc_ivar_list, 80

	.hidden	.objc_sel_name_.cxx_destruct    // @.objc_sel_name_.cxx_destruct
	.type	.objc_sel_name_.cxx_destruct,@object
	.section	.rodata..objc_sel_name_.cxx_destruct,"aG",@progbits,.objc_sel_name_.cxx_destruct,comdat
	.weak	.objc_sel_name_.cxx_destruct
	.p2align	2, 0x0
.objc_sel_name_.cxx_destruct:
	.asciz	".cxx_destruct"
	.size	.objc_sel_name_.cxx_destruct, 14

	.hidden	".objc_sel_types_v160:8"        // @".objc_sel_types_v16\010:8"
	.type	".objc_sel_types_v160:8",@object
	.section	".rodata..objc_sel_types_v160:8","aG",@progbits,".objc_sel_types_v160:8",comdat
	.weak	".objc_sel_types_v160:8"
	.p2align	2, 0x0
".objc_sel_types_v160:8":
	.asciz	"v16@0:8"
	.size	".objc_sel_types_v160:8", 8

	.hidden	".objc_selector_.cxx_destruct_v160:8" // @".objc_selector_.cxx_destruct_v16\010:8"
	.type	".objc_selector_.cxx_destruct_v160:8",@object
	.section	__objc_selectors,"awG",@progbits,".objc_selector_.cxx_destruct_v160:8",comdat
	.weak	".objc_selector_.cxx_destruct_v160:8"
	.p2align	3, 0x0
".objc_selector_.cxx_destruct_v160:8":
	.xword	.objc_sel_name_.cxx_destruct
	.xword	".objc_sel_types_v160:8"
	.size	".objc_selector_.cxx_destruct_v160:8", 16

	.type	.L__unnamed_6,@object           // @5
	.section	.rodata.str1.1,"aMS",@progbits,1
.L__unnamed_6:
	.asciz	"v16@0:8"
	.size	.L__unnamed_6, 8

	.hidden	.objc_sel_name_.cxx_construct   // @.objc_sel_name_.cxx_construct
	.type	.objc_sel_name_.cxx_construct,@object
	.section	.rodata..objc_sel_name_.cxx_construct,"aG",@progbits,.objc_sel_name_.cxx_construct,comdat
	.weak	.objc_sel_name_.cxx_construct
	.p2align	2, 0x0
.objc_sel_name_.cxx_construct:
	.asciz	".cxx_construct"
	.size	.objc_sel_name_.cxx_construct, 15

	.hidden	".objc_sel_types_160:8"         // @".objc_sel_types_\0116\010:8"
	.type	".objc_sel_types_160:8",@object
	.section	".rodata..objc_sel_types_160:8","aG",@progbits,".objc_sel_types_160:8",comdat
	.weak	".objc_sel_types_160:8"
	.p2align	2, 0x0
".objc_sel_types_160:8":
	.asciz	"@16@0:8"
	.size	".objc_sel_types_160:8", 8

	.hidden	".objc_selector_.cxx_construct_160:8" // @".objc_selector_.cxx_construct_\0116\010:8"
	.type	".objc_selector_.cxx_construct_160:8",@object
	.section	__objc_selectors,"awG",@progbits,".objc_selector_.cxx_construct_160:8",comdat
	.weak	".objc_selector_.cxx_construct_160:8"
	.p2align	3, 0x0
".objc_selector_.cxx_construct_160:8":
	.xword	.objc_sel_name_.cxx_construct
	.xword	".objc_sel_types_160:8"
	.size	".objc_selector_.cxx_construct_160:8", 16

	.type	.L__unnamed_7,@object           // @6
	.section	.rodata.str1.1,"aMS",@progbits,1
.L__unnamed_7:
	.asciz	"@16@0:8"
	.size	.L__unnamed_7, 8

	.type	.objc_method_list,@object       // @.objc_method_list
	.data
	.p2align	3, 0x0
.objc_method_list:
	.xword	0
	.word	2                               // 0x2
	.zero	4
	.xword	24                              // 0x18
	.xword	_i_Holder__.cxx_destruct
	.xword	".objc_selector_.cxx_destruct_v160:8"
	.xword	.L__unnamed_6
	.xword	_i_Holder__.cxx_construct
	.xword	".objc_selector_.cxx_construct_160:8"
	.xword	.L__unnamed_7
	.size	.objc_method_list, 72

	.type	._OBJC_CLASS_Holder,@object     // @._OBJC_CLASS_Holder
	.globl	._OBJC_CLASS_Holder
	.p2align	3, 0x0
._OBJC_CLASS_Holder:
	.xword	._OBJC_METACLASS_Holder
	.xword	._OBJC_CLASS_Object
	.xword	.L__unnamed_1
	.xword	0                               // 0x0
	.xword	0                               // 0x0
	.xword	-8                              // 0xfffffffffffffff8
	.xword	.L.objc_ivar_list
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
	.size	._OBJC_CLASS_Holder, 136

	.type	._OBJC_REF_CLASS_Holder,@object // @._OBJC_REF_CLASS_Holder
	.section	__objc_class_refs,"aw",@progbits
	.globl	._OBJC_REF_CLASS_Holder
	.p2align	3, 0x0
._OBJC_REF_CLASS_Holder:
	.xword	._OBJC_CLASS_Holder
	.size	._OBJC_REF_CLASS_Holder, 8

	.type	._OBJC_INIT_CLASS_Holder,@object // @._OBJC_INIT_CLASS_Holder
	.section	__objc_classes,"awR",@progbits,unique,1
	.globl	._OBJC_INIT_CLASS_Holder
	.p2align	3, 0x0
._OBJC_INIT_CLASS_Holder:
	.xword	._OBJC_CLASS_Holder
	.size	._OBJC_INIT_CLASS_Holder, 8

	.type	__objc_eh_typename_Holder,@object // @__objc_eh_typename_Holder
	.section	.rodata.__objc_eh_typename_Holder,"aG",@progbits,__objc_eh_typename_Holder,comdat
	.weak	__objc_eh_typename_Holder
	.p2align	2, 0x0
__objc_eh_typename_Holder:
	.asciz	"Holder"
	.size	__objc_eh_typename_Holder, 7

	.type	__objc_eh_typeinfo_Holder,@object // @__objc_eh_typeinfo_Holder
	.data
	.weak	__objc_eh_typeinfo_Holder
	.p2align	3, 0x0
__objc_eh_typeinfo_Holder:
	.xword	_ZTVN7gnustep7libobjc22__objc_class_type_infoE+16
	.xword	__objc_eh_typename_Holder
	.size	__objc_eh_typeinfo_Holder, 16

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

	.data
	.p2align	3, 0x0
.L__objc_eh_typeinfo_Holder.DW.stub:
	.xword	__objc_eh_typeinfo_Holder
.L__objc_id_type_info.DW.stub:
	.xword	__objc_id_type_info
	.hidden	DW.ref.__gnustep_objcxx_personality_v0
	.weak	DW.ref.__gnustep_objcxx_personality_v0
	.section	.data.DW.ref.__gnustep_objcxx_personality_v0,"awG",@progbits,DW.ref.__gnustep_objcxx_personality_v0,comdat
	.p2align	3, 0x0
	.type	DW.ref.__gnustep_objcxx_personality_v0,@object
	.size	DW.ref.__gnustep_objcxx_personality_v0, 8
DW.ref.__gnustep_objcxx_personality_v0:
	.xword	__gnustep_objcxx_personality_v0
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym _i_Holder__.cxx_destruct
	.addrsig_sym _i_Holder__.cxx_construct
	.addrsig_sym __cxa_begin_catch
	.addrsig_sym __cxa_end_catch
	.addrsig_sym __cxa_allocate_exception
	.addrsig_sym __cxa_throw
	.addrsig_sym __gnustep_objcxx_personality_v0
	.addrsig_sym t_use
	.addrsig_sym t_get
	.addrsig_sym objc_exception_throw
	.addrsig_sym __clang_call_terminate
	.addrsig_sym _ZSt9terminatev
	.addrsig_sym .objcv2_load_function
	.addrsig_sym __objc_load
	.addrsig_sym _Unwind_Resume
	.addrsig_sym "__objc_ivar_offset_Holder.counter.{Counter=i}"
	.addrsig_sym ._OBJC_METACLASS_Holder
	.addrsig_sym ._OBJC_CLASS_Object
	.addrsig_sym __objc_ivar_offset_Holder.plain.i
	.addrsig_sym .L.objc_ivar_list
	.addrsig_sym .objc_sel_name_.cxx_destruct
	.addrsig_sym ".objc_sel_types_v160:8"
	.addrsig_sym ".objc_selector_.cxx_destruct_v160:8"
	.addrsig_sym .objc_sel_name_.cxx_construct
	.addrsig_sym ".objc_sel_types_160:8"
	.addrsig_sym ".objc_selector_.cxx_construct_160:8"
	.addrsig_sym .objc_method_list
	.addrsig_sym ._OBJC_CLASS_Holder
	.addrsig_sym ._OBJC_INIT_CLASS_Holder
	.addrsig_sym _ZTVN7gnustep7libobjc22__objc_class_type_infoE
	.addrsig_sym __objc_eh_typename_Holder
	.addrsig_sym __objc_eh_typeinfo_Holder
	.addrsig_sym __objc_id_type_info
	.addrsig_sym _ZTIi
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
