	.text
	.p2align	2                               // -- Begin function _c_Props__classProp
	.type	_c_Props__classProp,@function
_c_Props__classProp:                    // @_c_Props__classProp
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #16
	.cfi_def_cfa_offset 16
	str	x0, [sp, #8]
	str	x1, [sp]
	mov	w0, wzr
	add	sp, sp, #16
	.cfi_def_cfa_offset 0
	ret
.Lfunc_end0:
	.size	_c_Props__classProp, .Lfunc_end0-_c_Props__classProp
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _c_Props__setClassProp_
	.type	_c_Props__setClassProp_,@function
_c_Props__setClassProp_:                // @_c_Props__setClassProp_
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #32
	.cfi_def_cfa_offset 32
	str	x0, [sp, #24]
	str	x1, [sp, #16]
	str	w2, [sp, #12]
	add	sp, sp, #32
	.cfi_def_cfa_offset 0
	ret
.Lfunc_end1:
	.size	_c_Props__setClassProp_, .Lfunc_end1-_c_Props__setClassProp_
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _i_Props__atomicInt
	.type	_i_Props__atomicInt,@function
_i_Props__atomicInt:                    // @_i_Props__atomicInt
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #16
	.cfi_def_cfa_offset 16
	str	x0, [sp, #8]
	str	x1, [sp]
	ldr	x8, [sp, #8]
	adrp	x9, __objc_ivar_offset_Props._renamed.i
	ldr	w9, [x9, :lo12:__objc_ivar_offset_Props._renamed.i]
                                        // kill: def $x9 killed $w9
	ldr	w0, [x8, x9]
	add	sp, sp, #16
	.cfi_def_cfa_offset 0
	ret
.Lfunc_end2:
	.size	_i_Props__atomicInt, .Lfunc_end2-_i_Props__atomicInt
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _i_Props__setAtomicInt_
	.type	_i_Props__setAtomicInt_,@function
_i_Props__setAtomicInt_:                // @_i_Props__setAtomicInt_
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #32
	.cfi_def_cfa_offset 32
	str	x0, [sp, #24]
	str	x1, [sp, #16]
	str	w2, [sp, #12]
	ldr	x9, [sp, #24]
	adrp	x8, __objc_ivar_offset_Props._renamed.i
	ldr	w8, [x8, :lo12:__objc_ivar_offset_Props._renamed.i]
	mov	w10, w8
	ldr	w8, [sp, #12]
	str	w8, [x9, x10]
	add	sp, sp, #32
	.cfi_def_cfa_offset 0
	ret
.Lfunc_end3:
	.size	_i_Props__setAtomicInt_, .Lfunc_end3-_i_Props__setAtomicInt_
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _i_Props__nonatomicInt
	.type	_i_Props__nonatomicInt,@function
_i_Props__nonatomicInt:                 // @_i_Props__nonatomicInt
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #16
	.cfi_def_cfa_offset 16
	str	x0, [sp, #8]
	str	x1, [sp]
	ldr	x8, [sp, #8]
	adrp	x9, __objc_ivar_offset_Props._nonatomicInt.i
	ldr	w9, [x9, :lo12:__objc_ivar_offset_Props._nonatomicInt.i]
                                        // kill: def $x9 killed $w9
	ldr	w0, [x8, x9]
	add	sp, sp, #16
	.cfi_def_cfa_offset 0
	ret
.Lfunc_end4:
	.size	_i_Props__nonatomicInt, .Lfunc_end4-_i_Props__nonatomicInt
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _i_Props__setNonatomicInt_
	.type	_i_Props__setNonatomicInt_,@function
_i_Props__setNonatomicInt_:             // @_i_Props__setNonatomicInt_
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #32
	.cfi_def_cfa_offset 32
	str	x0, [sp, #24]
	str	x1, [sp, #16]
	str	w2, [sp, #12]
	ldr	w8, [sp, #12]
	ldr	x9, [sp, #24]
	adrp	x10, __objc_ivar_offset_Props._nonatomicInt.i
	ldr	w10, [x10, :lo12:__objc_ivar_offset_Props._nonatomicInt.i]
                                        // kill: def $x10 killed $w10
	str	w8, [x9, x10]
	add	sp, sp, #32
	.cfi_def_cfa_offset 0
	ret
.Lfunc_end5:
	.size	_i_Props__setNonatomicInt_, .Lfunc_end5-_i_Props__setNonatomicInt_
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _i_Props__atomicStrong
	.type	_i_Props__atomicStrong,@function
_i_Props__atomicStrong:                 // @_i_Props__atomicStrong
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #16
	.cfi_def_cfa_offset 16
	str	x0, [sp, #8]
	str	x1, [sp]
	ldr	x1, [sp]
	ldr	x0, [sp, #8]
	adrp	x8, "__objc_ivar_offset_Props._atomicStrong."
	ldr	w8, [x8, :lo12:"__objc_ivar_offset_Props._atomicStrong."]
	mov	w2, w8
	mov	w8, #1                          // =0x1
	and	w3, w8, #0x1
	add	sp, sp, #16
	.cfi_def_cfa_offset 0
	b	objc_getProperty
.Lfunc_end6:
	.size	_i_Props__atomicStrong, .Lfunc_end6-_i_Props__atomicStrong
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _i_Props__setAtomicStrong_
	.type	_i_Props__setAtomicStrong_,@function
_i_Props__setAtomicStrong_:             // @_i_Props__setAtomicStrong_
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
	str	x2, [sp, #8]
	ldr	x1, [sp, #16]
	ldur	x0, [x29, #-8]
	adrp	x8, "__objc_ivar_offset_Props._atomicStrong."
	ldr	w8, [x8, :lo12:"__objc_ivar_offset_Props._atomicStrong."]
	mov	w3, w8
	ldr	x2, [sp, #8]
	bl	objc_setProperty_atomic
	.cfi_def_cfa wsp, 48
	ldp	x29, x30, [sp, #32]             // 16-byte Folded Reload
	add	sp, sp, #48
	.cfi_def_cfa_offset 0
	.cfi_restore w30
	.cfi_restore w29
	ret
.Lfunc_end7:
	.size	_i_Props__setAtomicStrong_, .Lfunc_end7-_i_Props__setAtomicStrong_
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _i_Props__nonatomicStrong
	.type	_i_Props__nonatomicStrong,@function
_i_Props__nonatomicStrong:              // @_i_Props__nonatomicStrong
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #16
	.cfi_def_cfa_offset 16
	str	x0, [sp, #8]
	str	x1, [sp]
	ldr	x8, [sp, #8]
	adrp	x9, "__objc_ivar_offset_Props._nonatomicStrong."
	ldr	w9, [x9, :lo12:"__objc_ivar_offset_Props._nonatomicStrong."]
                                        // kill: def $x9 killed $w9
	ldr	x0, [x8, x9]
	add	sp, sp, #16
	.cfi_def_cfa_offset 0
	ret
.Lfunc_end8:
	.size	_i_Props__nonatomicStrong, .Lfunc_end8-_i_Props__nonatomicStrong
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _i_Props__setNonatomicStrong_
	.type	_i_Props__setNonatomicStrong_,@function
_i_Props__setNonatomicStrong_:          // @_i_Props__setNonatomicStrong_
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
	str	x2, [sp, #8]
	ldr	x1, [sp, #8]
	ldur	x8, [x29, #-8]
	adrp	x9, "__objc_ivar_offset_Props._nonatomicStrong."
	ldr	w9, [x9, :lo12:"__objc_ivar_offset_Props._nonatomicStrong."]
                                        // kill: def $x9 killed $w9
	add	x0, x8, x9
	bl	objc_storeStrong
	.cfi_def_cfa wsp, 48
	ldp	x29, x30, [sp, #32]             // 16-byte Folded Reload
	add	sp, sp, #48
	.cfi_def_cfa_offset 0
	.cfi_restore w30
	.cfi_restore w29
	ret
.Lfunc_end9:
	.size	_i_Props__setNonatomicStrong_, .Lfunc_end9-_i_Props__setNonatomicStrong_
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _i_Props__atomicCopy
	.type	_i_Props__atomicCopy,@function
_i_Props__atomicCopy:                   // @_i_Props__atomicCopy
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #16
	.cfi_def_cfa_offset 16
	str	x0, [sp, #8]
	str	x1, [sp]
	ldr	x1, [sp]
	ldr	x0, [sp, #8]
	adrp	x8, "__objc_ivar_offset_Props._atomicCopy."
	ldr	w8, [x8, :lo12:"__objc_ivar_offset_Props._atomicCopy."]
	mov	w2, w8
	mov	w8, #1                          // =0x1
	and	w3, w8, #0x1
	add	sp, sp, #16
	.cfi_def_cfa_offset 0
	b	objc_getProperty
.Lfunc_end10:
	.size	_i_Props__atomicCopy, .Lfunc_end10-_i_Props__atomicCopy
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _i_Props__setAtomicCopy_
	.type	_i_Props__setAtomicCopy_,@function
_i_Props__setAtomicCopy_:               // @_i_Props__setAtomicCopy_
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
	str	x2, [sp, #8]
	ldr	x1, [sp, #16]
	ldur	x0, [x29, #-8]
	adrp	x8, "__objc_ivar_offset_Props._atomicCopy."
	ldr	w8, [x8, :lo12:"__objc_ivar_offset_Props._atomicCopy."]
	mov	w3, w8
	ldr	x2, [sp, #8]
	bl	objc_setProperty_atomic_copy
	.cfi_def_cfa wsp, 48
	ldp	x29, x30, [sp, #32]             // 16-byte Folded Reload
	add	sp, sp, #48
	.cfi_def_cfa_offset 0
	.cfi_restore w30
	.cfi_restore w29
	ret
.Lfunc_end11:
	.size	_i_Props__setAtomicCopy_, .Lfunc_end11-_i_Props__setAtomicCopy_
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _i_Props__nonatomicCopy
	.type	_i_Props__nonatomicCopy,@function
_i_Props__nonatomicCopy:                // @_i_Props__nonatomicCopy
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #16
	.cfi_def_cfa_offset 16
	str	x0, [sp, #8]
	str	x1, [sp]
	ldr	x8, [sp, #8]
	adrp	x9, "__objc_ivar_offset_Props._nonatomicCopy."
	ldr	w9, [x9, :lo12:"__objc_ivar_offset_Props._nonatomicCopy."]
                                        // kill: def $x9 killed $w9
	ldr	x0, [x8, x9]
	add	sp, sp, #16
	.cfi_def_cfa_offset 0
	ret
.Lfunc_end12:
	.size	_i_Props__nonatomicCopy, .Lfunc_end12-_i_Props__nonatomicCopy
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _i_Props__setNonatomicCopy_
	.type	_i_Props__setNonatomicCopy_,@function
_i_Props__setNonatomicCopy_:            // @_i_Props__setNonatomicCopy_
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
	str	x2, [sp, #8]
	ldr	x1, [sp, #16]
	ldur	x0, [x29, #-8]
	adrp	x8, "__objc_ivar_offset_Props._nonatomicCopy."
	ldr	w8, [x8, :lo12:"__objc_ivar_offset_Props._nonatomicCopy."]
	mov	w3, w8
	ldr	x2, [sp, #8]
	bl	objc_setProperty_nonatomic_copy
	.cfi_def_cfa wsp, 48
	ldp	x29, x30, [sp, #32]             // 16-byte Folded Reload
	add	sp, sp, #48
	.cfi_def_cfa_offset 0
	.cfi_restore w30
	.cfi_restore w29
	ret
.Lfunc_end13:
	.size	_i_Props__setNonatomicCopy_, .Lfunc_end13-_i_Props__setNonatomicCopy_
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _i_Props__atomicWeak
	.type	_i_Props__atomicWeak,@function
_i_Props__atomicWeak:                   // @_i_Props__atomicWeak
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
	adrp	x9, "__objc_ivar_offset_Props._atomicWeak."
	ldr	w9, [x9, :lo12:"__objc_ivar_offset_Props._atomicWeak."]
                                        // kill: def $x9 killed $w9
	add	x0, x8, x9
	bl	objc_loadWeakRetained
	.cfi_def_cfa wsp, 32
	ldp	x29, x30, [sp, #16]             // 16-byte Folded Reload
	add	sp, sp, #32
	.cfi_def_cfa_offset 0
	.cfi_restore w30
	.cfi_restore w29
	b	objc_autoreleaseReturnValue
.Lfunc_end14:
	.size	_i_Props__atomicWeak, .Lfunc_end14-_i_Props__atomicWeak
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _i_Props__setAtomicWeak_
	.type	_i_Props__setAtomicWeak_,@function
_i_Props__setAtomicWeak_:               // @_i_Props__setAtomicWeak_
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
	str	x2, [sp, #8]
	ldr	x1, [sp, #8]
	ldur	x8, [x29, #-8]
	adrp	x9, "__objc_ivar_offset_Props._atomicWeak."
	ldr	w9, [x9, :lo12:"__objc_ivar_offset_Props._atomicWeak."]
                                        // kill: def $x9 killed $w9
	add	x0, x8, x9
	bl	objc_storeWeak
	.cfi_def_cfa wsp, 48
	ldp	x29, x30, [sp, #32]             // 16-byte Folded Reload
	add	sp, sp, #48
	.cfi_def_cfa_offset 0
	.cfi_restore w30
	.cfi_restore w29
	ret
.Lfunc_end15:
	.size	_i_Props__setAtomicWeak_, .Lfunc_end15-_i_Props__setAtomicWeak_
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _i_Props__nonatomicWeak
	.type	_i_Props__nonatomicWeak,@function
_i_Props__nonatomicWeak:                // @_i_Props__nonatomicWeak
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
	adrp	x9, "__objc_ivar_offset_Props._nonatomicWeak."
	ldr	w9, [x9, :lo12:"__objc_ivar_offset_Props._nonatomicWeak."]
                                        // kill: def $x9 killed $w9
	add	x0, x8, x9
	bl	objc_loadWeakRetained
	.cfi_def_cfa wsp, 32
	ldp	x29, x30, [sp, #16]             // 16-byte Folded Reload
	add	sp, sp, #32
	.cfi_def_cfa_offset 0
	.cfi_restore w30
	.cfi_restore w29
	b	objc_autoreleaseReturnValue
.Lfunc_end16:
	.size	_i_Props__nonatomicWeak, .Lfunc_end16-_i_Props__nonatomicWeak
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _i_Props__setNonatomicWeak_
	.type	_i_Props__setNonatomicWeak_,@function
_i_Props__setNonatomicWeak_:            // @_i_Props__setNonatomicWeak_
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
	str	x2, [sp, #8]
	ldr	x1, [sp, #8]
	ldur	x8, [x29, #-8]
	adrp	x9, "__objc_ivar_offset_Props._nonatomicWeak."
	ldr	w9, [x9, :lo12:"__objc_ivar_offset_Props._nonatomicWeak."]
                                        // kill: def $x9 killed $w9
	add	x0, x8, x9
	bl	objc_storeWeak
	.cfi_def_cfa wsp, 48
	ldp	x29, x30, [sp, #32]             // 16-byte Folded Reload
	add	sp, sp, #48
	.cfi_def_cfa_offset 0
	.cfi_restore w30
	.cfi_restore w29
	ret
.Lfunc_end17:
	.size	_i_Props__setNonatomicWeak_, .Lfunc_end17-_i_Props__setNonatomicWeak_
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _i_Props__atomicRetain
	.type	_i_Props__atomicRetain,@function
_i_Props__atomicRetain:                 // @_i_Props__atomicRetain
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #16
	.cfi_def_cfa_offset 16
	str	x0, [sp, #8]
	str	x1, [sp]
	ldr	x1, [sp]
	ldr	x0, [sp, #8]
	adrp	x8, "__objc_ivar_offset_Props._atomicRetain."
	ldr	w8, [x8, :lo12:"__objc_ivar_offset_Props._atomicRetain."]
	mov	w2, w8
	mov	w8, #1                          // =0x1
	and	w3, w8, #0x1
	add	sp, sp, #16
	.cfi_def_cfa_offset 0
	b	objc_getProperty
.Lfunc_end18:
	.size	_i_Props__atomicRetain, .Lfunc_end18-_i_Props__atomicRetain
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _i_Props__setAtomicRetain_
	.type	_i_Props__setAtomicRetain_,@function
_i_Props__setAtomicRetain_:             // @_i_Props__setAtomicRetain_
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
	str	x2, [sp, #8]
	ldr	x1, [sp, #16]
	ldur	x0, [x29, #-8]
	adrp	x8, "__objc_ivar_offset_Props._atomicRetain."
	ldr	w8, [x8, :lo12:"__objc_ivar_offset_Props._atomicRetain."]
	mov	w3, w8
	ldr	x2, [sp, #8]
	bl	objc_setProperty_atomic
	.cfi_def_cfa wsp, 48
	ldp	x29, x30, [sp, #32]             // 16-byte Folded Reload
	add	sp, sp, #48
	.cfi_def_cfa_offset 0
	.cfi_restore w30
	.cfi_restore w29
	ret
.Lfunc_end19:
	.size	_i_Props__setAtomicRetain_, .Lfunc_end19-_i_Props__setAtomicRetain_
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _i_Props__assignObj
	.type	_i_Props__assignObj,@function
_i_Props__assignObj:                    // @_i_Props__assignObj
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #32
	.cfi_def_cfa_offset 32
	str	x0, [sp, #16]
	str	x1, [sp, #8]
	ldr	x8, [sp, #16]
	adrp	x9, "__objc_ivar_offset_Props._assignObj."
	ldr	w9, [x9, :lo12:"__objc_ivar_offset_Props._assignObj."]
                                        // kill: def $x9 killed $w9
	ldr	x8, [x8, x9]
	str	x8, [sp, #24]
	ldr	x0, [sp, #24]
	add	sp, sp, #32
	.cfi_def_cfa_offset 0
	ret
.Lfunc_end20:
	.size	_i_Props__assignObj, .Lfunc_end20-_i_Props__assignObj
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _i_Props__setAssignObj_
	.type	_i_Props__setAssignObj_,@function
_i_Props__setAssignObj_:                // @_i_Props__setAssignObj_
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #32
	.cfi_def_cfa_offset 32
	str	x0, [sp, #24]
	str	x1, [sp, #16]
	str	x2, [sp, #8]
	ldr	x9, [sp, #24]
	adrp	x8, "__objc_ivar_offset_Props._assignObj."
	ldr	w8, [x8, :lo12:"__objc_ivar_offset_Props._assignObj."]
	mov	w10, w8
	ldr	x8, [sp, #8]
	str	x8, [x9, x10]
	add	sp, sp, #32
	.cfi_def_cfa_offset 0
	ret
.Lfunc_end21:
	.size	_i_Props__setAssignObj_, .Lfunc_end21-_i_Props__setAssignObj_
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _i_Props__unsafeObj
	.type	_i_Props__unsafeObj,@function
_i_Props__unsafeObj:                    // @_i_Props__unsafeObj
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #32
	.cfi_def_cfa_offset 32
	str	x0, [sp, #16]
	str	x1, [sp, #8]
	ldr	x8, [sp, #16]
	adrp	x9, "__objc_ivar_offset_Props._unsafeObj."
	ldr	w9, [x9, :lo12:"__objc_ivar_offset_Props._unsafeObj."]
                                        // kill: def $x9 killed $w9
	ldr	x8, [x8, x9]
	str	x8, [sp, #24]
	ldr	x0, [sp, #24]
	add	sp, sp, #32
	.cfi_def_cfa_offset 0
	ret
.Lfunc_end22:
	.size	_i_Props__unsafeObj, .Lfunc_end22-_i_Props__unsafeObj
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _i_Props__setUnsafeObj_
	.type	_i_Props__setUnsafeObj_,@function
_i_Props__setUnsafeObj_:                // @_i_Props__setUnsafeObj_
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #32
	.cfi_def_cfa_offset 32
	str	x0, [sp, #24]
	str	x1, [sp, #16]
	str	x2, [sp, #8]
	ldr	x9, [sp, #24]
	adrp	x8, "__objc_ivar_offset_Props._unsafeObj."
	ldr	w8, [x8, :lo12:"__objc_ivar_offset_Props._unsafeObj."]
	mov	w10, w8
	ldr	x8, [sp, #8]
	str	x8, [x9, x10]
	add	sp, sp, #32
	.cfi_def_cfa_offset 0
	ret
.Lfunc_end23:
	.size	_i_Props__setUnsafeObj_, .Lfunc_end23-_i_Props__setUnsafeObj_
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _i_Props__readOnly
	.type	_i_Props__readOnly,@function
_i_Props__readOnly:                     // @_i_Props__readOnly
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #16
	.cfi_def_cfa_offset 16
	str	x0, [sp, #8]
	str	x1, [sp]
	ldr	x1, [sp]
	ldr	x0, [sp, #8]
	adrp	x8, "__objc_ivar_offset_Props._readOnly."
	ldr	w8, [x8, :lo12:"__objc_ivar_offset_Props._readOnly."]
	mov	w2, w8
	mov	w8, #1                          // =0x1
	and	w3, w8, #0x1
	add	sp, sp, #16
	.cfi_def_cfa_offset 0
	b	objc_getProperty
.Lfunc_end24:
	.size	_i_Props__readOnly, .Lfunc_end24-_i_Props__readOnly
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _i_Props__atomicPoint
	.type	_i_Props__atomicPoint,@function
_i_Props__atomicPoint:                  // @_i_Props__atomicPoint
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #48
	.cfi_def_cfa_offset 48
	stp	x29, x30, [sp, #32]             // 16-byte Folded Spill
	add	x29, sp, #32
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	str	x0, [sp, #8]
	str	x1, [sp]
	ldr	x8, [sp, #8]
	adrp	x9, "__objc_ivar_offset_Props._atomicPoint.{?=dd}"
	ldr	w9, [x9, :lo12:"__objc_ivar_offset_Props._atomicPoint.{?=dd}"]
                                        // kill: def $x9 killed $w9
	add	x0, sp, #16
	add	x1, x8, x9
	mov	x2, #16                         // =0x10
	mov	w8, #1                          // =0x1
	and	w3, w8, #0x1
	mov	w8, wzr
	and	w4, w8, #0x1
	bl	objc_getPropertyStruct
	ldr	d0, [sp, #16]
	ldr	d1, [sp, #24]
	.cfi_def_cfa wsp, 48
	ldp	x29, x30, [sp, #32]             // 16-byte Folded Reload
	add	sp, sp, #48
	.cfi_def_cfa_offset 0
	.cfi_restore w30
	.cfi_restore w29
	ret
.Lfunc_end25:
	.size	_i_Props__atomicPoint, .Lfunc_end25-_i_Props__atomicPoint
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _i_Props__setAtomicPoint_
	.type	_i_Props__setAtomicPoint_,@function
_i_Props__setAtomicPoint_:              // @_i_Props__setAtomicPoint_
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #48
	.cfi_def_cfa_offset 48
	stp	x29, x30, [sp, #32]             // 16-byte Folded Spill
	add	x29, sp, #32
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	mov	x8, x1
	add	x1, sp, #16
	str	d0, [sp, #16]
	str	d1, [sp, #24]
	str	x0, [sp, #8]
	str	x8, [sp]
	ldr	x8, [sp, #8]
	adrp	x9, "__objc_ivar_offset_Props._atomicPoint.{?=dd}"
	ldr	w9, [x9, :lo12:"__objc_ivar_offset_Props._atomicPoint.{?=dd}"]
                                        // kill: def $x9 killed $w9
	add	x0, x8, x9
	mov	x2, #16                         // =0x10
	mov	w8, #1                          // =0x1
	and	w3, w8, #0x1
	mov	w8, wzr
	and	w4, w8, #0x1
	bl	objc_setPropertyStruct
	.cfi_def_cfa wsp, 48
	ldp	x29, x30, [sp, #32]             // 16-byte Folded Reload
	add	sp, sp, #48
	.cfi_def_cfa_offset 0
	.cfi_restore w30
	.cfi_restore w29
	ret
.Lfunc_end26:
	.size	_i_Props__setAtomicPoint_, .Lfunc_end26-_i_Props__setAtomicPoint_
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _i_Props__nonatomicPoint
	.type	_i_Props__nonatomicPoint,@function
_i_Props__nonatomicPoint:               // @_i_Props__nonatomicPoint
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #32
	.cfi_def_cfa_offset 32
	str	x0, [sp, #8]
	str	x1, [sp]
	ldr	x8, [sp, #8]
	adrp	x9, "__objc_ivar_offset_Props._nonatomicPoint.{?=dd}"
	ldr	w9, [x9, :lo12:"__objc_ivar_offset_Props._nonatomicPoint.{?=dd}"]
                                        // kill: def $x9 killed $w9
	ldr	q0, [x8, x9]
	str	q0, [sp, #16]
	ldr	d0, [sp, #16]
	ldr	d1, [sp, #24]
	add	sp, sp, #32
	.cfi_def_cfa_offset 0
	ret
.Lfunc_end27:
	.size	_i_Props__nonatomicPoint, .Lfunc_end27-_i_Props__nonatomicPoint
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _i_Props__setNonatomicPoint_
	.type	_i_Props__setNonatomicPoint_,@function
_i_Props__setNonatomicPoint_:           // @_i_Props__setNonatomicPoint_
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #32
	.cfi_def_cfa_offset 32
	str	d0, [sp, #16]
	str	d1, [sp, #24]
	str	x0, [sp, #8]
	str	x1, [sp]
	ldr	x8, [sp, #8]
	adrp	x9, "__objc_ivar_offset_Props._nonatomicPoint.{?=dd}"
	ldr	w9, [x9, :lo12:"__objc_ivar_offset_Props._nonatomicPoint.{?=dd}"]
                                        // kill: def $x9 killed $w9
	ldr	q0, [sp, #16]
	str	q0, [x8, x9]
	add	sp, sp, #32
	.cfi_def_cfa_offset 0
	ret
.Lfunc_end28:
	.size	_i_Props__setNonatomicPoint_, .Lfunc_end28-_i_Props__setNonatomicPoint_
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _i_Props__atomicTiny
	.type	_i_Props__atomicTiny,@function
_i_Props__atomicTiny:                   // @_i_Props__atomicTiny
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #48
	.cfi_def_cfa_offset 48
	stp	x29, x30, [sp, #32]             // 16-byte Folded Spill
	add	x29, sp, #32
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	str	x0, [sp, #16]
	str	x1, [sp, #8]
	ldr	x8, [sp, #16]
	adrp	x9, "__objc_ivar_offset_Props._atomicTiny.{?=[3C]}"
	ldr	w9, [x9, :lo12:"__objc_ivar_offset_Props._atomicTiny.{?=[3C]}"]
                                        // kill: def $x9 killed $w9
	sub	x0, x29, #3
	add	x1, x8, x9
	mov	x2, #3                          // =0x3
	mov	w8, #1                          // =0x1
	and	w3, w8, #0x1
	mov	w8, wzr
	and	w4, w8, #0x1
	bl	objc_getPropertyStruct
	ldurh	w8, [x29, #-3]
	strh	w8, [sp, #4]
	ldurb	w8, [x29, #-1]
	strb	w8, [sp, #6]
	ldrh	w8, [sp, #4]
	ldrb	w9, [sp, #6]
	orr	w0, w8, w9, lsl #16
	.cfi_def_cfa wsp, 48
	ldp	x29, x30, [sp, #32]             // 16-byte Folded Reload
	add	sp, sp, #48
	.cfi_def_cfa_offset 0
	.cfi_restore w30
	.cfi_restore w29
	ret
.Lfunc_end29:
	.size	_i_Props__atomicTiny, .Lfunc_end29-_i_Props__atomicTiny
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _i_Props__setAtomicTiny_
	.type	_i_Props__setAtomicTiny_,@function
_i_Props__setAtomicTiny_:               // @_i_Props__setAtomicTiny_
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #48
	.cfi_def_cfa_offset 48
	stp	x29, x30, [sp, #32]             // 16-byte Folded Spill
	add	x29, sp, #32
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	mov	x8, x1
	sub	x1, x29, #3
	mov	w9, w2
	lsr	w9, w9, #16
	mov	w10, w2
	sturh	w10, [x29, #-3]
	sturb	w9, [x29, #-1]
	str	x0, [sp, #16]
	str	x8, [sp, #8]
	ldr	x8, [sp, #16]
	adrp	x9, "__objc_ivar_offset_Props._atomicTiny.{?=[3C]}"
	ldr	w9, [x9, :lo12:"__objc_ivar_offset_Props._atomicTiny.{?=[3C]}"]
                                        // kill: def $x9 killed $w9
	add	x0, x8, x9
	mov	x2, #3                          // =0x3
	mov	w8, #1                          // =0x1
	and	w3, w8, #0x1
	mov	w8, wzr
	and	w4, w8, #0x1
	bl	objc_setPropertyStruct
	.cfi_def_cfa wsp, 48
	ldp	x29, x30, [sp, #32]             // 16-byte Folded Reload
	add	sp, sp, #48
	.cfi_def_cfa_offset 0
	.cfi_restore w30
	.cfi_restore w29
	ret
.Lfunc_end30:
	.size	_i_Props__setAtomicTiny_, .Lfunc_end30-_i_Props__setAtomicTiny_
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _i_Props__atomicDouble
	.type	_i_Props__atomicDouble,@function
_i_Props__atomicDouble:                 // @_i_Props__atomicDouble
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #32
	.cfi_def_cfa_offset 32
	str	x0, [sp, #16]
	str	x1, [sp, #8]
	ldr	x8, [sp, #16]
	adrp	x9, __objc_ivar_offset_Props._atomicDouble.d
	ldr	w9, [x9, :lo12:__objc_ivar_offset_Props._atomicDouble.d]
                                        // kill: def $x9 killed $w9
	ldr	x8, [x8, x9]
	str	x8, [sp, #24]
	ldr	d0, [sp, #24]
	add	sp, sp, #32
	.cfi_def_cfa_offset 0
	ret
.Lfunc_end31:
	.size	_i_Props__atomicDouble, .Lfunc_end31-_i_Props__atomicDouble
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _i_Props__setAtomicDouble_
	.type	_i_Props__setAtomicDouble_,@function
_i_Props__setAtomicDouble_:             // @_i_Props__setAtomicDouble_
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #32
	.cfi_def_cfa_offset 32
	str	x0, [sp, #24]
	str	x1, [sp, #16]
	str	d0, [sp, #8]
	ldr	x9, [sp, #24]
	adrp	x8, __objc_ivar_offset_Props._atomicDouble.d
	ldr	w8, [x8, :lo12:__objc_ivar_offset_Props._atomicDouble.d]
	mov	w10, w8
	ldr	x8, [sp, #8]
	str	x8, [x9, x10]
	add	sp, sp, #32
	.cfi_def_cfa_offset 0
	ret
.Lfunc_end32:
	.size	_i_Props__setAtomicDouble_, .Lfunc_end32-_i_Props__setAtomicDouble_
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _i_Props__isOn
	.type	_i_Props__isOn,@function
_i_Props__isOn:                         // @_i_Props__isOn
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #16
	.cfi_def_cfa_offset 16
	str	x0, [sp, #8]
	str	x1, [sp]
	ldr	x8, [sp, #8]
	adrp	x9, __objc_ivar_offset_Props._on.B
	ldr	w9, [x9, :lo12:__objc_ivar_offset_Props._on.B]
                                        // kill: def $x9 killed $w9
	add	x8, x8, x9
	ldrb	w8, [x8]
	and	w0, w8, #0x1
	add	sp, sp, #16
	.cfi_def_cfa_offset 0
	ret
.Lfunc_end33:
	.size	_i_Props__isOn, .Lfunc_end33-_i_Props__isOn
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _i_Props__turn_
	.type	_i_Props__turn_,@function
_i_Props__turn_:                        // @_i_Props__turn_
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #32
	.cfi_def_cfa_offset 32
	str	x0, [sp, #24]
	str	x1, [sp, #16]
	strb	w2, [sp, #15]
	ldr	x9, [sp, #24]
	adrp	x8, __objc_ivar_offset_Props._on.B
	ldr	w8, [x8, :lo12:__objc_ivar_offset_Props._on.B]
	mov	w10, w8
	ldrb	w8, [sp, #15]
	add	x9, x9, x10
	strb	w8, [x9]
	add	sp, sp, #32
	.cfi_def_cfa_offset 0
	ret
.Lfunc_end34:
	.size	_i_Props__turn_, .Lfunc_end34-_i_Props__turn_
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _i_Props__.cxx_destruct
	.type	_i_Props__.cxx_destruct,@function
_i_Props__.cxx_destruct:                // @_i_Props__.cxx_destruct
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
	str	x8, [sp]                        // 8-byte Folded Spill
	adrp	x9, "__objc_ivar_offset_Props._readOnly."
	ldr	w9, [x9, :lo12:"__objc_ivar_offset_Props._readOnly."]
                                        // kill: def $x9 killed $w9
	add	x0, x8, x9
	mov	x1, xzr
	str	x1, [sp, #8]                    // 8-byte Folded Spill
	bl	objc_storeStrong
	ldr	x8, [sp]                        // 8-byte Folded Reload
	ldr	x1, [sp, #8]                    // 8-byte Folded Reload
	adrp	x9, "__objc_ivar_offset_Props._atomicRetain."
	ldr	w9, [x9, :lo12:"__objc_ivar_offset_Props._atomicRetain."]
                                        // kill: def $x9 killed $w9
	add	x0, x8, x9
	bl	objc_storeStrong
	ldr	x8, [sp]                        // 8-byte Folded Reload
	adrp	x9, "__objc_ivar_offset_Props._nonatomicWeak."
	ldr	w9, [x9, :lo12:"__objc_ivar_offset_Props._nonatomicWeak."]
                                        // kill: def $x9 killed $w9
	add	x0, x8, x9
	bl	objc_destroyWeak
	ldr	x8, [sp]                        // 8-byte Folded Reload
	adrp	x9, "__objc_ivar_offset_Props._atomicWeak."
	ldr	w9, [x9, :lo12:"__objc_ivar_offset_Props._atomicWeak."]
                                        // kill: def $x9 killed $w9
	add	x0, x8, x9
	bl	objc_destroyWeak
	ldr	x8, [sp]                        // 8-byte Folded Reload
	ldr	x1, [sp, #8]                    // 8-byte Folded Reload
	adrp	x9, "__objc_ivar_offset_Props._nonatomicCopy."
	ldr	w9, [x9, :lo12:"__objc_ivar_offset_Props._nonatomicCopy."]
                                        // kill: def $x9 killed $w9
	add	x0, x8, x9
	bl	objc_storeStrong
	ldr	x8, [sp]                        // 8-byte Folded Reload
	ldr	x1, [sp, #8]                    // 8-byte Folded Reload
	adrp	x9, "__objc_ivar_offset_Props._atomicCopy."
	ldr	w9, [x9, :lo12:"__objc_ivar_offset_Props._atomicCopy."]
                                        // kill: def $x9 killed $w9
	add	x0, x8, x9
	bl	objc_storeStrong
	ldr	x8, [sp]                        // 8-byte Folded Reload
	ldr	x1, [sp, #8]                    // 8-byte Folded Reload
	adrp	x9, "__objc_ivar_offset_Props._nonatomicStrong."
	ldr	w9, [x9, :lo12:"__objc_ivar_offset_Props._nonatomicStrong."]
                                        // kill: def $x9 killed $w9
	add	x0, x8, x9
	bl	objc_storeStrong
	ldr	x8, [sp]                        // 8-byte Folded Reload
	ldr	x1, [sp, #8]                    // 8-byte Folded Reload
	adrp	x9, "__objc_ivar_offset_Props._atomicStrong."
	ldr	w9, [x9, :lo12:"__objc_ivar_offset_Props._atomicStrong."]
                                        // kill: def $x9 killed $w9
	add	x0, x8, x9
	bl	objc_storeStrong
	.cfi_def_cfa wsp, 48
	ldp	x29, x30, [sp, #32]             // 16-byte Folded Reload
	add	sp, sp, #48
	.cfi_def_cfa_offset 0
	.cfi_restore w30
	.cfi_restore w29
	ret
.Lfunc_end35:
	.size	_i_Props__.cxx_destruct, .Lfunc_end35-_i_Props__.cxx_destruct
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
.Lfunc_end36:
	.size	.objcv2_load_function, .Lfunc_end36-.objcv2_load_function
	.cfi_endproc
                                        // -- End function
	.hidden	__objc_ivar_offset_Props._renamed.i // @__objc_ivar_offset_Props._renamed.i
	.type	__objc_ivar_offset_Props._renamed.i,@object
	.data
	.globl	__objc_ivar_offset_Props._renamed.i
	.p2align	2, 0x0
__objc_ivar_offset_Props._renamed.i:
	.word	4                               // 0x4
	.size	__objc_ivar_offset_Props._renamed.i, 4

	.hidden	__objc_ivar_offset_Props._nonatomicInt.i // @__objc_ivar_offset_Props._nonatomicInt.i
	.type	__objc_ivar_offset_Props._nonatomicInt.i,@object
	.globl	__objc_ivar_offset_Props._nonatomicInt.i
	.p2align	2, 0x0
__objc_ivar_offset_Props._nonatomicInt.i:
	.word	8                               // 0x8
	.size	__objc_ivar_offset_Props._nonatomicInt.i, 4

	.hidden	"__objc_ivar_offset_Props._atomicStrong." // @"__objc_ivar_offset_Props._atomicStrong.\01"
	.type	"__objc_ivar_offset_Props._atomicStrong.",@object
	.globl	"__objc_ivar_offset_Props._atomicStrong."
	.p2align	2, 0x0
"__objc_ivar_offset_Props._atomicStrong.":
	.word	16                              // 0x10
	.size	"__objc_ivar_offset_Props._atomicStrong.", 4

	.hidden	"__objc_ivar_offset_Props._nonatomicStrong." // @"__objc_ivar_offset_Props._nonatomicStrong.\01"
	.type	"__objc_ivar_offset_Props._nonatomicStrong.",@object
	.globl	"__objc_ivar_offset_Props._nonatomicStrong."
	.p2align	2, 0x0
"__objc_ivar_offset_Props._nonatomicStrong.":
	.word	24                              // 0x18
	.size	"__objc_ivar_offset_Props._nonatomicStrong.", 4

	.hidden	"__objc_ivar_offset_Props._atomicCopy." // @"__objc_ivar_offset_Props._atomicCopy.\01"
	.type	"__objc_ivar_offset_Props._atomicCopy.",@object
	.globl	"__objc_ivar_offset_Props._atomicCopy."
	.p2align	2, 0x0
"__objc_ivar_offset_Props._atomicCopy.":
	.word	32                              // 0x20
	.size	"__objc_ivar_offset_Props._atomicCopy.", 4

	.hidden	"__objc_ivar_offset_Props._nonatomicCopy." // @"__objc_ivar_offset_Props._nonatomicCopy.\01"
	.type	"__objc_ivar_offset_Props._nonatomicCopy.",@object
	.globl	"__objc_ivar_offset_Props._nonatomicCopy."
	.p2align	2, 0x0
"__objc_ivar_offset_Props._nonatomicCopy.":
	.word	40                              // 0x28
	.size	"__objc_ivar_offset_Props._nonatomicCopy.", 4

	.hidden	"__objc_ivar_offset_Props._atomicWeak." // @"__objc_ivar_offset_Props._atomicWeak.\01"
	.type	"__objc_ivar_offset_Props._atomicWeak.",@object
	.globl	"__objc_ivar_offset_Props._atomicWeak."
	.p2align	2, 0x0
"__objc_ivar_offset_Props._atomicWeak.":
	.word	48                              // 0x30
	.size	"__objc_ivar_offset_Props._atomicWeak.", 4

	.hidden	"__objc_ivar_offset_Props._nonatomicWeak." // @"__objc_ivar_offset_Props._nonatomicWeak.\01"
	.type	"__objc_ivar_offset_Props._nonatomicWeak.",@object
	.globl	"__objc_ivar_offset_Props._nonatomicWeak."
	.p2align	2, 0x0
"__objc_ivar_offset_Props._nonatomicWeak.":
	.word	56                              // 0x38
	.size	"__objc_ivar_offset_Props._nonatomicWeak.", 4

	.hidden	"__objc_ivar_offset_Props._atomicRetain." // @"__objc_ivar_offset_Props._atomicRetain.\01"
	.type	"__objc_ivar_offset_Props._atomicRetain.",@object
	.globl	"__objc_ivar_offset_Props._atomicRetain."
	.p2align	2, 0x0
"__objc_ivar_offset_Props._atomicRetain.":
	.word	64                              // 0x40
	.size	"__objc_ivar_offset_Props._atomicRetain.", 4

	.hidden	"__objc_ivar_offset_Props._assignObj." // @"__objc_ivar_offset_Props._assignObj.\01"
	.type	"__objc_ivar_offset_Props._assignObj.",@object
	.globl	"__objc_ivar_offset_Props._assignObj."
	.p2align	2, 0x0
"__objc_ivar_offset_Props._assignObj.":
	.word	72                              // 0x48
	.size	"__objc_ivar_offset_Props._assignObj.", 4

	.hidden	"__objc_ivar_offset_Props._unsafeObj." // @"__objc_ivar_offset_Props._unsafeObj.\01"
	.type	"__objc_ivar_offset_Props._unsafeObj.",@object
	.globl	"__objc_ivar_offset_Props._unsafeObj."
	.p2align	2, 0x0
"__objc_ivar_offset_Props._unsafeObj.":
	.word	80                              // 0x50
	.size	"__objc_ivar_offset_Props._unsafeObj.", 4

	.hidden	"__objc_ivar_offset_Props._readOnly." // @"__objc_ivar_offset_Props._readOnly.\01"
	.type	"__objc_ivar_offset_Props._readOnly.",@object
	.globl	"__objc_ivar_offset_Props._readOnly."
	.p2align	2, 0x0
"__objc_ivar_offset_Props._readOnly.":
	.word	88                              // 0x58
	.size	"__objc_ivar_offset_Props._readOnly.", 4

	.hidden	"__objc_ivar_offset_Props._atomicPoint.{?=dd}" // @"__objc_ivar_offset_Props._atomicPoint.{?=dd}"
	.type	"__objc_ivar_offset_Props._atomicPoint.{?=dd}",@object
	.globl	"__objc_ivar_offset_Props._atomicPoint.{?=dd}"
	.p2align	2, 0x0
"__objc_ivar_offset_Props._atomicPoint.{?=dd}":
	.word	104                             // 0x68
	.size	"__objc_ivar_offset_Props._atomicPoint.{?=dd}", 4

	.hidden	"__objc_ivar_offset_Props._nonatomicPoint.{?=dd}" // @"__objc_ivar_offset_Props._nonatomicPoint.{?=dd}"
	.type	"__objc_ivar_offset_Props._nonatomicPoint.{?=dd}",@object
	.globl	"__objc_ivar_offset_Props._nonatomicPoint.{?=dd}"
	.p2align	2, 0x0
"__objc_ivar_offset_Props._nonatomicPoint.{?=dd}":
	.word	120                             // 0x78
	.size	"__objc_ivar_offset_Props._nonatomicPoint.{?=dd}", 4

	.hidden	"__objc_ivar_offset_Props._atomicTiny.{?=[3C]}" // @"__objc_ivar_offset_Props._atomicTiny.{?=[3C]}"
	.type	"__objc_ivar_offset_Props._atomicTiny.{?=[3C]}",@object
	.globl	"__objc_ivar_offset_Props._atomicTiny.{?=[3C]}"
	.p2align	2, 0x0
"__objc_ivar_offset_Props._atomicTiny.{?=[3C]}":
	.word	1                               // 0x1
	.size	"__objc_ivar_offset_Props._atomicTiny.{?=[3C]}", 4

	.hidden	__objc_ivar_offset_Props._atomicDouble.d // @__objc_ivar_offset_Props._atomicDouble.d
	.type	__objc_ivar_offset_Props._atomicDouble.d,@object
	.globl	__objc_ivar_offset_Props._atomicDouble.d
	.p2align	2, 0x0
__objc_ivar_offset_Props._atomicDouble.d:
	.word	96                              // 0x60
	.size	__objc_ivar_offset_Props._atomicDouble.d, 4

	.hidden	__objc_ivar_offset_Props._on.B  // @__objc_ivar_offset_Props._on.B
	.type	__objc_ivar_offset_Props._on.B,@object
	.bss
	.globl	__objc_ivar_offset_Props._on.B
	.p2align	2, 0x0
__objc_ivar_offset_Props._on.B:
	.word	0                               // 0x0
	.size	__objc_ivar_offset_Props._on.B, 4

	.type	.L__unnamed_1,@object           // @0
	.section	.rodata.str1.1,"aMS",@progbits,1
.L__unnamed_1:
	.asciz	"Props"
	.size	.L__unnamed_1, 6

	.hidden	.objc_sel_name_classProp        // @.objc_sel_name_classProp
	.type	.objc_sel_name_classProp,@object
	.section	.rodata..objc_sel_name_classProp,"aG",@progbits,.objc_sel_name_classProp,comdat
	.weak	.objc_sel_name_classProp
	.p2align	2, 0x0
.objc_sel_name_classProp:
	.asciz	"classProp"
	.size	.objc_sel_name_classProp, 10

	.hidden	".objc_sel_types_i160:8"        // @".objc_sel_types_i16\010:8"
	.type	".objc_sel_types_i160:8",@object
	.section	".rodata..objc_sel_types_i160:8","aG",@progbits,".objc_sel_types_i160:8",comdat
	.weak	".objc_sel_types_i160:8"
	.p2align	2, 0x0
".objc_sel_types_i160:8":
	.asciz	"i16@0:8"
	.size	".objc_sel_types_i160:8", 8

	.hidden	".objc_selector_classProp_i160:8" // @".objc_selector_classProp_i16\010:8"
	.type	".objc_selector_classProp_i160:8",@object
	.section	__objc_selectors,"awG",@progbits,".objc_selector_classProp_i160:8",comdat
	.weak	".objc_selector_classProp_i160:8"
	.p2align	3, 0x0
".objc_selector_classProp_i160:8":
	.xword	.objc_sel_name_classProp
	.xword	".objc_sel_types_i160:8"
	.size	".objc_selector_classProp_i160:8", 16

	.type	.L__unnamed_2,@object           // @1
	.section	.rodata.str1.1,"aMS",@progbits,1
.L__unnamed_2:
	.asciz	"i16@0:8"
	.size	.L__unnamed_2, 8

	.hidden	".objc_sel_name_setClassProp:"  // @".objc_sel_name_setClassProp:"
	.type	".objc_sel_name_setClassProp:",@object
	.section	".rodata..objc_sel_name_setClassProp:","aG",@progbits,".objc_sel_name_setClassProp:",comdat
	.weak	".objc_sel_name_setClassProp:"
	.p2align	2, 0x0
".objc_sel_name_setClassProp:":
	.asciz	"setClassProp:"
	.size	".objc_sel_name_setClassProp:", 14

	.hidden	".objc_sel_types_v200:8i16"     // @".objc_sel_types_v20\010:8i16"
	.type	".objc_sel_types_v200:8i16",@object
	.section	".rodata..objc_sel_types_v200:8i16","aG",@progbits,".objc_sel_types_v200:8i16",comdat
	.weak	".objc_sel_types_v200:8i16"
	.p2align	2, 0x0
".objc_sel_types_v200:8i16":
	.asciz	"v20@0:8i16"
	.size	".objc_sel_types_v200:8i16", 11

	.hidden	".objc_selector_setClassProp:_v200:8i16" // @".objc_selector_setClassProp:_v20\010:8i16"
	.type	".objc_selector_setClassProp:_v200:8i16",@object
	.section	__objc_selectors,"awG",@progbits,".objc_selector_setClassProp:_v200:8i16",comdat
	.weak	".objc_selector_setClassProp:_v200:8i16"
	.p2align	3, 0x0
".objc_selector_setClassProp:_v200:8i16":
	.xword	".objc_sel_name_setClassProp:"
	.xword	".objc_sel_types_v200:8i16"
	.size	".objc_selector_setClassProp:_v200:8i16", 16

	.type	.L__unnamed_3,@object           // @2
	.section	.rodata.str1.1,"aMS",@progbits,1
.L__unnamed_3:
	.asciz	"v20@0:8i16"
	.size	.L__unnamed_3, 11

	.type	.objc_method_list,@object       // @.objc_method_list
	.data
	.p2align	3, 0x0
.objc_method_list:
	.xword	0
	.word	2                               // 0x2
	.zero	4
	.xword	24                              // 0x18
	.xword	_c_Props__classProp
	.xword	".objc_selector_classProp_i160:8"
	.xword	.L__unnamed_2
	.xword	_c_Props__setClassProp_
	.xword	".objc_selector_setClassProp:_v200:8i16"
	.xword	.L__unnamed_3
	.size	.objc_method_list, 72

	.type	.L__unnamed_4,@object           // @3
	.section	.rodata.str1.1,"aMS",@progbits,1
.L__unnamed_4:
	.asciz	"classProp"
	.size	.L__unnamed_4, 10

	.type	.L__unnamed_5,@object           // @4
.L__unnamed_5:
	.asciz	"Ti"
	.size	.L__unnamed_5, 3

	.type	.L__unnamed_6,@object           // @5
.L__unnamed_6:
	.asciz	"i"
	.size	.L__unnamed_6, 2

	.type	.objc_property_list,@object     // @.objc_property_list
	.data
	.p2align	3, 0x0
.objc_property_list:
	.word	1                               // 0x1
	.word	40                              // 0x28
	.xword	0
	.xword	.L__unnamed_4
	.xword	.L__unnamed_5
	.xword	.L__unnamed_6
	.xword	".objc_selector_classProp_i160:8"
	.xword	".objc_selector_setClassProp:_v200:8i16"
	.size	.objc_property_list, 56

	.type	._OBJC_METACLASS_Props,@object  // @._OBJC_METACLASS_Props
	.p2align	3, 0x0
._OBJC_METACLASS_Props:
	.xword	0
	.xword	0
	.xword	.L__unnamed_1
	.xword	0                               // 0x0
	.xword	1                               // 0x1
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
	.xword	.objc_property_list
	.size	._OBJC_METACLASS_Props, 136

	.type	.L__unnamed_7,@object           // @6
	.section	.rodata.str1.1,"aMS",@progbits,1
.L__unnamed_7:
	.asciz	"_on"
	.size	.L__unnamed_7, 4

	.type	.L__unnamed_8,@object           // @7
.L__unnamed_8:
	.asciz	"B"
	.size	.L__unnamed_8, 2

	.type	.L__unnamed_9,@object           // @8
.L__unnamed_9:
	.asciz	"_atomicTiny"
	.size	.L__unnamed_9, 12

	.type	.L__unnamed_10,@object          // @9
.L__unnamed_10:
	.asciz	"{?=[3C]}"
	.size	.L__unnamed_10, 9

	.type	.L__unnamed_11,@object          // @10
.L__unnamed_11:
	.asciz	"_renamed"
	.size	.L__unnamed_11, 9

	.type	.L__unnamed_12,@object          // @11
.L__unnamed_12:
	.asciz	"_nonatomicInt"
	.size	.L__unnamed_12, 14

	.type	.L__unnamed_13,@object          // @12
.L__unnamed_13:
	.asciz	"_atomicStrong"
	.size	.L__unnamed_13, 14

	.type	.L__unnamed_14,@object          // @13
.L__unnamed_14:
	.asciz	"@"
	.size	.L__unnamed_14, 2

	.type	.L__unnamed_15,@object          // @14
.L__unnamed_15:
	.asciz	"_nonatomicStrong"
	.size	.L__unnamed_15, 17

	.type	.L__unnamed_16,@object          // @15
.L__unnamed_16:
	.asciz	"_atomicCopy"
	.size	.L__unnamed_16, 12

	.type	.L__unnamed_17,@object          // @16
.L__unnamed_17:
	.asciz	"_nonatomicCopy"
	.size	.L__unnamed_17, 15

	.type	.L__unnamed_18,@object          // @17
.L__unnamed_18:
	.asciz	"_atomicWeak"
	.size	.L__unnamed_18, 12

	.type	.L__unnamed_19,@object          // @18
.L__unnamed_19:
	.asciz	"_nonatomicWeak"
	.size	.L__unnamed_19, 15

	.type	.L__unnamed_20,@object          // @19
.L__unnamed_20:
	.asciz	"_atomicRetain"
	.size	.L__unnamed_20, 14

	.type	.L__unnamed_21,@object          // @20
.L__unnamed_21:
	.asciz	"_assignObj"
	.size	.L__unnamed_21, 11

	.type	.L__unnamed_22,@object          // @21
.L__unnamed_22:
	.asciz	"_unsafeObj"
	.size	.L__unnamed_22, 11

	.type	.L__unnamed_23,@object          // @22
.L__unnamed_23:
	.asciz	"_readOnly"
	.size	.L__unnamed_23, 10

	.type	.L__unnamed_24,@object          // @23
.L__unnamed_24:
	.asciz	"_atomicDouble"
	.size	.L__unnamed_24, 14

	.type	.L__unnamed_25,@object          // @24
.L__unnamed_25:
	.asciz	"d"
	.size	.L__unnamed_25, 2

	.type	.L__unnamed_26,@object          // @25
.L__unnamed_26:
	.asciz	"_atomicPoint"
	.size	.L__unnamed_26, 13

	.type	.L__unnamed_27,@object          // @26
.L__unnamed_27:
	.asciz	"{?=dd}"
	.size	.L__unnamed_27, 7

	.type	.L__unnamed_28,@object          // @27
.L__unnamed_28:
	.asciz	"_nonatomicPoint"
	.size	.L__unnamed_28, 16

	.type	.L.objc_ivar_list,@object       // @.objc_ivar_list
	.data
	.p2align	3, 0x0
.L.objc_ivar_list:
	.word	17                              // 0x11
	.zero	4
	.xword	32                              // 0x20
	.xword	.L__unnamed_7
	.xword	.L__unnamed_8
	.xword	__objc_ivar_offset_Props._on.B
	.word	1                               // 0x1
	.word	4                               // 0x4
	.xword	.L__unnamed_9
	.xword	.L__unnamed_10
	.xword	"__objc_ivar_offset_Props._atomicTiny.{?=[3C]}"
	.word	3                               // 0x3
	.word	4                               // 0x4
	.xword	.L__unnamed_11
	.xword	.L__unnamed_6
	.xword	__objc_ivar_offset_Props._renamed.i
	.word	4                               // 0x4
	.word	20                              // 0x14
	.xword	.L__unnamed_12
	.xword	.L__unnamed_6
	.xword	__objc_ivar_offset_Props._nonatomicInt.i
	.word	4                               // 0x4
	.word	20                              // 0x14
	.xword	.L__unnamed_13
	.xword	.L__unnamed_14
	.xword	"__objc_ivar_offset_Props._atomicStrong."
	.word	8                               // 0x8
	.word	29                              // 0x1d
	.xword	.L__unnamed_15
	.xword	.L__unnamed_14
	.xword	"__objc_ivar_offset_Props._nonatomicStrong."
	.word	8                               // 0x8
	.word	29                              // 0x1d
	.xword	.L__unnamed_16
	.xword	.L__unnamed_14
	.xword	"__objc_ivar_offset_Props._atomicCopy."
	.word	8                               // 0x8
	.word	29                              // 0x1d
	.xword	.L__unnamed_17
	.xword	.L__unnamed_14
	.xword	"__objc_ivar_offset_Props._nonatomicCopy."
	.word	8                               // 0x8
	.word	29                              // 0x1d
	.xword	.L__unnamed_18
	.xword	.L__unnamed_14
	.xword	"__objc_ivar_offset_Props._atomicWeak."
	.word	8                               // 0x8
	.word	30                              // 0x1e
	.xword	.L__unnamed_19
	.xword	.L__unnamed_14
	.xword	"__objc_ivar_offset_Props._nonatomicWeak."
	.word	8                               // 0x8
	.word	30                              // 0x1e
	.xword	.L__unnamed_20
	.xword	.L__unnamed_14
	.xword	"__objc_ivar_offset_Props._atomicRetain."
	.word	8                               // 0x8
	.word	29                              // 0x1d
	.xword	.L__unnamed_21
	.xword	.L__unnamed_14
	.xword	"__objc_ivar_offset_Props._assignObj."
	.word	8                               // 0x8
	.word	31                              // 0x1f
	.xword	.L__unnamed_22
	.xword	.L__unnamed_14
	.xword	"__objc_ivar_offset_Props._unsafeObj."
	.word	8                               // 0x8
	.word	31                              // 0x1f
	.xword	.L__unnamed_23
	.xword	.L__unnamed_14
	.xword	"__objc_ivar_offset_Props._readOnly."
	.word	8                               // 0x8
	.word	29                              // 0x1d
	.xword	.L__unnamed_24
	.xword	.L__unnamed_25
	.xword	__objc_ivar_offset_Props._atomicDouble.d
	.word	8                               // 0x8
	.word	28                              // 0x1c
	.xword	.L__unnamed_26
	.xword	.L__unnamed_27
	.xword	"__objc_ivar_offset_Props._atomicPoint.{?=dd}"
	.word	16                              // 0x10
	.word	28                              // 0x1c
	.xword	.L__unnamed_28
	.xword	.L__unnamed_27
	.xword	"__objc_ivar_offset_Props._nonatomicPoint.{?=dd}"
	.word	16                              // 0x10
	.word	28                              // 0x1c
	.size	.L.objc_ivar_list, 560

	.hidden	.objc_sel_name_atomicInt        // @.objc_sel_name_atomicInt
	.type	.objc_sel_name_atomicInt,@object
	.section	.rodata..objc_sel_name_atomicInt,"aG",@progbits,.objc_sel_name_atomicInt,comdat
	.weak	.objc_sel_name_atomicInt
	.p2align	2, 0x0
.objc_sel_name_atomicInt:
	.asciz	"atomicInt"
	.size	.objc_sel_name_atomicInt, 10

	.hidden	".objc_selector_atomicInt_i160:8" // @".objc_selector_atomicInt_i16\010:8"
	.type	".objc_selector_atomicInt_i160:8",@object
	.section	__objc_selectors,"awG",@progbits,".objc_selector_atomicInt_i160:8",comdat
	.weak	".objc_selector_atomicInt_i160:8"
	.p2align	3, 0x0
".objc_selector_atomicInt_i160:8":
	.xword	.objc_sel_name_atomicInt
	.xword	".objc_sel_types_i160:8"
	.size	".objc_selector_atomicInt_i160:8", 16

	.hidden	".objc_sel_name_setAtomicInt:"  // @".objc_sel_name_setAtomicInt:"
	.type	".objc_sel_name_setAtomicInt:",@object
	.section	".rodata..objc_sel_name_setAtomicInt:","aG",@progbits,".objc_sel_name_setAtomicInt:",comdat
	.weak	".objc_sel_name_setAtomicInt:"
	.p2align	2, 0x0
".objc_sel_name_setAtomicInt:":
	.asciz	"setAtomicInt:"
	.size	".objc_sel_name_setAtomicInt:", 14

	.hidden	".objc_selector_setAtomicInt:_v200:8i16" // @".objc_selector_setAtomicInt:_v20\010:8i16"
	.type	".objc_selector_setAtomicInt:_v200:8i16",@object
	.section	__objc_selectors,"awG",@progbits,".objc_selector_setAtomicInt:_v200:8i16",comdat
	.weak	".objc_selector_setAtomicInt:_v200:8i16"
	.p2align	3, 0x0
".objc_selector_setAtomicInt:_v200:8i16":
	.xword	".objc_sel_name_setAtomicInt:"
	.xword	".objc_sel_types_v200:8i16"
	.size	".objc_selector_setAtomicInt:_v200:8i16", 16

	.hidden	.objc_sel_name_nonatomicInt     // @.objc_sel_name_nonatomicInt
	.type	.objc_sel_name_nonatomicInt,@object
	.section	.rodata..objc_sel_name_nonatomicInt,"aG",@progbits,.objc_sel_name_nonatomicInt,comdat
	.weak	.objc_sel_name_nonatomicInt
	.p2align	2, 0x0
.objc_sel_name_nonatomicInt:
	.asciz	"nonatomicInt"
	.size	.objc_sel_name_nonatomicInt, 13

	.hidden	".objc_selector_nonatomicInt_i160:8" // @".objc_selector_nonatomicInt_i16\010:8"
	.type	".objc_selector_nonatomicInt_i160:8",@object
	.section	__objc_selectors,"awG",@progbits,".objc_selector_nonatomicInt_i160:8",comdat
	.weak	".objc_selector_nonatomicInt_i160:8"
	.p2align	3, 0x0
".objc_selector_nonatomicInt_i160:8":
	.xword	.objc_sel_name_nonatomicInt
	.xword	".objc_sel_types_i160:8"
	.size	".objc_selector_nonatomicInt_i160:8", 16

	.hidden	".objc_sel_name_setNonatomicInt:" // @".objc_sel_name_setNonatomicInt:"
	.type	".objc_sel_name_setNonatomicInt:",@object
	.section	".rodata..objc_sel_name_setNonatomicInt:","aG",@progbits,".objc_sel_name_setNonatomicInt:",comdat
	.weak	".objc_sel_name_setNonatomicInt:"
	.p2align	4, 0x0
".objc_sel_name_setNonatomicInt:":
	.asciz	"setNonatomicInt:"
	.size	".objc_sel_name_setNonatomicInt:", 17

	.hidden	".objc_selector_setNonatomicInt:_v200:8i16" // @".objc_selector_setNonatomicInt:_v20\010:8i16"
	.type	".objc_selector_setNonatomicInt:_v200:8i16",@object
	.section	__objc_selectors,"awG",@progbits,".objc_selector_setNonatomicInt:_v200:8i16",comdat
	.weak	".objc_selector_setNonatomicInt:_v200:8i16"
	.p2align	3, 0x0
".objc_selector_setNonatomicInt:_v200:8i16":
	.xword	".objc_sel_name_setNonatomicInt:"
	.xword	".objc_sel_types_v200:8i16"
	.size	".objc_selector_setNonatomicInt:_v200:8i16", 16

	.hidden	.objc_sel_name_atomicStrong     // @.objc_sel_name_atomicStrong
	.type	.objc_sel_name_atomicStrong,@object
	.section	.rodata..objc_sel_name_atomicStrong,"aG",@progbits,.objc_sel_name_atomicStrong,comdat
	.weak	.objc_sel_name_atomicStrong
	.p2align	2, 0x0
.objc_sel_name_atomicStrong:
	.asciz	"atomicStrong"
	.size	.objc_sel_name_atomicStrong, 13

	.hidden	".objc_sel_types_160:8"         // @".objc_sel_types_\0116\010:8"
	.type	".objc_sel_types_160:8",@object
	.section	".rodata..objc_sel_types_160:8","aG",@progbits,".objc_sel_types_160:8",comdat
	.weak	".objc_sel_types_160:8"
	.p2align	2, 0x0
".objc_sel_types_160:8":
	.asciz	"@16@0:8"
	.size	".objc_sel_types_160:8", 8

	.hidden	".objc_selector_atomicStrong_160:8" // @".objc_selector_atomicStrong_\0116\010:8"
	.type	".objc_selector_atomicStrong_160:8",@object
	.section	__objc_selectors,"awG",@progbits,".objc_selector_atomicStrong_160:8",comdat
	.weak	".objc_selector_atomicStrong_160:8"
	.p2align	3, 0x0
".objc_selector_atomicStrong_160:8":
	.xword	.objc_sel_name_atomicStrong
	.xword	".objc_sel_types_160:8"
	.size	".objc_selector_atomicStrong_160:8", 16

	.type	.L__unnamed_29,@object          // @28
	.section	.rodata.str1.1,"aMS",@progbits,1
.L__unnamed_29:
	.asciz	"@16@0:8"
	.size	.L__unnamed_29, 8

	.hidden	".objc_sel_name_setAtomicStrong:" // @".objc_sel_name_setAtomicStrong:"
	.type	".objc_sel_name_setAtomicStrong:",@object
	.section	".rodata..objc_sel_name_setAtomicStrong:","aG",@progbits,".objc_sel_name_setAtomicStrong:",comdat
	.weak	".objc_sel_name_setAtomicStrong:"
	.p2align	4, 0x0
".objc_sel_name_setAtomicStrong:":
	.asciz	"setAtomicStrong:"
	.size	".objc_sel_name_setAtomicStrong:", 17

	.hidden	".objc_sel_types_v240:816"      // @".objc_sel_types_v24\010:8\0116"
	.type	".objc_sel_types_v240:816",@object
	.section	".rodata..objc_sel_types_v240:816","aG",@progbits,".objc_sel_types_v240:816",comdat
	.weak	".objc_sel_types_v240:816"
	.p2align	2, 0x0
".objc_sel_types_v240:816":
	.asciz	"v24@0:8@16"
	.size	".objc_sel_types_v240:816", 11

	.hidden	".objc_selector_setAtomicStrong:_v240:816" // @".objc_selector_setAtomicStrong:_v24\010:8\0116"
	.type	".objc_selector_setAtomicStrong:_v240:816",@object
	.section	__objc_selectors,"awG",@progbits,".objc_selector_setAtomicStrong:_v240:816",comdat
	.weak	".objc_selector_setAtomicStrong:_v240:816"
	.p2align	3, 0x0
".objc_selector_setAtomicStrong:_v240:816":
	.xword	".objc_sel_name_setAtomicStrong:"
	.xword	".objc_sel_types_v240:816"
	.size	".objc_selector_setAtomicStrong:_v240:816", 16

	.type	.L__unnamed_30,@object          // @29
	.section	.rodata.str1.1,"aMS",@progbits,1
.L__unnamed_30:
	.asciz	"v24@0:8@16"
	.size	.L__unnamed_30, 11

	.hidden	.objc_sel_name_nonatomicStrong  // @.objc_sel_name_nonatomicStrong
	.type	.objc_sel_name_nonatomicStrong,@object
	.section	.rodata..objc_sel_name_nonatomicStrong,"aG",@progbits,.objc_sel_name_nonatomicStrong,comdat
	.weak	.objc_sel_name_nonatomicStrong
	.p2align	2, 0x0
.objc_sel_name_nonatomicStrong:
	.asciz	"nonatomicStrong"
	.size	.objc_sel_name_nonatomicStrong, 16

	.hidden	".objc_selector_nonatomicStrong_160:8" // @".objc_selector_nonatomicStrong_\0116\010:8"
	.type	".objc_selector_nonatomicStrong_160:8",@object
	.section	__objc_selectors,"awG",@progbits,".objc_selector_nonatomicStrong_160:8",comdat
	.weak	".objc_selector_nonatomicStrong_160:8"
	.p2align	3, 0x0
".objc_selector_nonatomicStrong_160:8":
	.xword	.objc_sel_name_nonatomicStrong
	.xword	".objc_sel_types_160:8"
	.size	".objc_selector_nonatomicStrong_160:8", 16

	.hidden	".objc_sel_name_setNonatomicStrong:" // @".objc_sel_name_setNonatomicStrong:"
	.type	".objc_sel_name_setNonatomicStrong:",@object
	.section	".rodata..objc_sel_name_setNonatomicStrong:","aG",@progbits,".objc_sel_name_setNonatomicStrong:",comdat
	.weak	".objc_sel_name_setNonatomicStrong:"
	.p2align	4, 0x0
".objc_sel_name_setNonatomicStrong:":
	.asciz	"setNonatomicStrong:"
	.size	".objc_sel_name_setNonatomicStrong:", 20

	.hidden	".objc_selector_setNonatomicStrong:_v240:816" // @".objc_selector_setNonatomicStrong:_v24\010:8\0116"
	.type	".objc_selector_setNonatomicStrong:_v240:816",@object
	.section	__objc_selectors,"awG",@progbits,".objc_selector_setNonatomicStrong:_v240:816",comdat
	.weak	".objc_selector_setNonatomicStrong:_v240:816"
	.p2align	3, 0x0
".objc_selector_setNonatomicStrong:_v240:816":
	.xword	".objc_sel_name_setNonatomicStrong:"
	.xword	".objc_sel_types_v240:816"
	.size	".objc_selector_setNonatomicStrong:_v240:816", 16

	.hidden	.objc_sel_name_atomicCopy       // @.objc_sel_name_atomicCopy
	.type	.objc_sel_name_atomicCopy,@object
	.section	.rodata..objc_sel_name_atomicCopy,"aG",@progbits,.objc_sel_name_atomicCopy,comdat
	.weak	.objc_sel_name_atomicCopy
	.p2align	2, 0x0
.objc_sel_name_atomicCopy:
	.asciz	"atomicCopy"
	.size	.objc_sel_name_atomicCopy, 11

	.hidden	".objc_selector_atomicCopy_160:8" // @".objc_selector_atomicCopy_\0116\010:8"
	.type	".objc_selector_atomicCopy_160:8",@object
	.section	__objc_selectors,"awG",@progbits,".objc_selector_atomicCopy_160:8",comdat
	.weak	".objc_selector_atomicCopy_160:8"
	.p2align	3, 0x0
".objc_selector_atomicCopy_160:8":
	.xword	.objc_sel_name_atomicCopy
	.xword	".objc_sel_types_160:8"
	.size	".objc_selector_atomicCopy_160:8", 16

	.hidden	".objc_sel_name_setAtomicCopy:" // @".objc_sel_name_setAtomicCopy:"
	.type	".objc_sel_name_setAtomicCopy:",@object
	.section	".rodata..objc_sel_name_setAtomicCopy:","aG",@progbits,".objc_sel_name_setAtomicCopy:",comdat
	.weak	".objc_sel_name_setAtomicCopy:"
	.p2align	2, 0x0
".objc_sel_name_setAtomicCopy:":
	.asciz	"setAtomicCopy:"
	.size	".objc_sel_name_setAtomicCopy:", 15

	.hidden	".objc_selector_setAtomicCopy:_v240:816" // @".objc_selector_setAtomicCopy:_v24\010:8\0116"
	.type	".objc_selector_setAtomicCopy:_v240:816",@object
	.section	__objc_selectors,"awG",@progbits,".objc_selector_setAtomicCopy:_v240:816",comdat
	.weak	".objc_selector_setAtomicCopy:_v240:816"
	.p2align	3, 0x0
".objc_selector_setAtomicCopy:_v240:816":
	.xword	".objc_sel_name_setAtomicCopy:"
	.xword	".objc_sel_types_v240:816"
	.size	".objc_selector_setAtomicCopy:_v240:816", 16

	.hidden	.objc_sel_name_nonatomicCopy    // @.objc_sel_name_nonatomicCopy
	.type	.objc_sel_name_nonatomicCopy,@object
	.section	.rodata..objc_sel_name_nonatomicCopy,"aG",@progbits,.objc_sel_name_nonatomicCopy,comdat
	.weak	.objc_sel_name_nonatomicCopy
	.p2align	2, 0x0
.objc_sel_name_nonatomicCopy:
	.asciz	"nonatomicCopy"
	.size	.objc_sel_name_nonatomicCopy, 14

	.hidden	".objc_selector_nonatomicCopy_160:8" // @".objc_selector_nonatomicCopy_\0116\010:8"
	.type	".objc_selector_nonatomicCopy_160:8",@object
	.section	__objc_selectors,"awG",@progbits,".objc_selector_nonatomicCopy_160:8",comdat
	.weak	".objc_selector_nonatomicCopy_160:8"
	.p2align	3, 0x0
".objc_selector_nonatomicCopy_160:8":
	.xword	.objc_sel_name_nonatomicCopy
	.xword	".objc_sel_types_160:8"
	.size	".objc_selector_nonatomicCopy_160:8", 16

	.hidden	".objc_sel_name_setNonatomicCopy:" // @".objc_sel_name_setNonatomicCopy:"
	.type	".objc_sel_name_setNonatomicCopy:",@object
	.section	".rodata..objc_sel_name_setNonatomicCopy:","aG",@progbits,".objc_sel_name_setNonatomicCopy:",comdat
	.weak	".objc_sel_name_setNonatomicCopy:"
	.p2align	4, 0x0
".objc_sel_name_setNonatomicCopy:":
	.asciz	"setNonatomicCopy:"
	.size	".objc_sel_name_setNonatomicCopy:", 18

	.hidden	".objc_selector_setNonatomicCopy:_v240:816" // @".objc_selector_setNonatomicCopy:_v24\010:8\0116"
	.type	".objc_selector_setNonatomicCopy:_v240:816",@object
	.section	__objc_selectors,"awG",@progbits,".objc_selector_setNonatomicCopy:_v240:816",comdat
	.weak	".objc_selector_setNonatomicCopy:_v240:816"
	.p2align	3, 0x0
".objc_selector_setNonatomicCopy:_v240:816":
	.xword	".objc_sel_name_setNonatomicCopy:"
	.xword	".objc_sel_types_v240:816"
	.size	".objc_selector_setNonatomicCopy:_v240:816", 16

	.hidden	.objc_sel_name_atomicWeak       // @.objc_sel_name_atomicWeak
	.type	.objc_sel_name_atomicWeak,@object
	.section	.rodata..objc_sel_name_atomicWeak,"aG",@progbits,.objc_sel_name_atomicWeak,comdat
	.weak	.objc_sel_name_atomicWeak
	.p2align	2, 0x0
.objc_sel_name_atomicWeak:
	.asciz	"atomicWeak"
	.size	.objc_sel_name_atomicWeak, 11

	.hidden	".objc_selector_atomicWeak_160:8" // @".objc_selector_atomicWeak_\0116\010:8"
	.type	".objc_selector_atomicWeak_160:8",@object
	.section	__objc_selectors,"awG",@progbits,".objc_selector_atomicWeak_160:8",comdat
	.weak	".objc_selector_atomicWeak_160:8"
	.p2align	3, 0x0
".objc_selector_atomicWeak_160:8":
	.xword	.objc_sel_name_atomicWeak
	.xword	".objc_sel_types_160:8"
	.size	".objc_selector_atomicWeak_160:8", 16

	.hidden	".objc_sel_name_setAtomicWeak:" // @".objc_sel_name_setAtomicWeak:"
	.type	".objc_sel_name_setAtomicWeak:",@object
	.section	".rodata..objc_sel_name_setAtomicWeak:","aG",@progbits,".objc_sel_name_setAtomicWeak:",comdat
	.weak	".objc_sel_name_setAtomicWeak:"
	.p2align	2, 0x0
".objc_sel_name_setAtomicWeak:":
	.asciz	"setAtomicWeak:"
	.size	".objc_sel_name_setAtomicWeak:", 15

	.hidden	".objc_selector_setAtomicWeak:_v240:816" // @".objc_selector_setAtomicWeak:_v24\010:8\0116"
	.type	".objc_selector_setAtomicWeak:_v240:816",@object
	.section	__objc_selectors,"awG",@progbits,".objc_selector_setAtomicWeak:_v240:816",comdat
	.weak	".objc_selector_setAtomicWeak:_v240:816"
	.p2align	3, 0x0
".objc_selector_setAtomicWeak:_v240:816":
	.xword	".objc_sel_name_setAtomicWeak:"
	.xword	".objc_sel_types_v240:816"
	.size	".objc_selector_setAtomicWeak:_v240:816", 16

	.hidden	.objc_sel_name_nonatomicWeak    // @.objc_sel_name_nonatomicWeak
	.type	.objc_sel_name_nonatomicWeak,@object
	.section	.rodata..objc_sel_name_nonatomicWeak,"aG",@progbits,.objc_sel_name_nonatomicWeak,comdat
	.weak	.objc_sel_name_nonatomicWeak
	.p2align	2, 0x0
.objc_sel_name_nonatomicWeak:
	.asciz	"nonatomicWeak"
	.size	.objc_sel_name_nonatomicWeak, 14

	.hidden	".objc_selector_nonatomicWeak_160:8" // @".objc_selector_nonatomicWeak_\0116\010:8"
	.type	".objc_selector_nonatomicWeak_160:8",@object
	.section	__objc_selectors,"awG",@progbits,".objc_selector_nonatomicWeak_160:8",comdat
	.weak	".objc_selector_nonatomicWeak_160:8"
	.p2align	3, 0x0
".objc_selector_nonatomicWeak_160:8":
	.xword	.objc_sel_name_nonatomicWeak
	.xword	".objc_sel_types_160:8"
	.size	".objc_selector_nonatomicWeak_160:8", 16

	.hidden	".objc_sel_name_setNonatomicWeak:" // @".objc_sel_name_setNonatomicWeak:"
	.type	".objc_sel_name_setNonatomicWeak:",@object
	.section	".rodata..objc_sel_name_setNonatomicWeak:","aG",@progbits,".objc_sel_name_setNonatomicWeak:",comdat
	.weak	".objc_sel_name_setNonatomicWeak:"
	.p2align	4, 0x0
".objc_sel_name_setNonatomicWeak:":
	.asciz	"setNonatomicWeak:"
	.size	".objc_sel_name_setNonatomicWeak:", 18

	.hidden	".objc_selector_setNonatomicWeak:_v240:816" // @".objc_selector_setNonatomicWeak:_v24\010:8\0116"
	.type	".objc_selector_setNonatomicWeak:_v240:816",@object
	.section	__objc_selectors,"awG",@progbits,".objc_selector_setNonatomicWeak:_v240:816",comdat
	.weak	".objc_selector_setNonatomicWeak:_v240:816"
	.p2align	3, 0x0
".objc_selector_setNonatomicWeak:_v240:816":
	.xword	".objc_sel_name_setNonatomicWeak:"
	.xword	".objc_sel_types_v240:816"
	.size	".objc_selector_setNonatomicWeak:_v240:816", 16

	.hidden	.objc_sel_name_atomicRetain     // @.objc_sel_name_atomicRetain
	.type	.objc_sel_name_atomicRetain,@object
	.section	.rodata..objc_sel_name_atomicRetain,"aG",@progbits,.objc_sel_name_atomicRetain,comdat
	.weak	.objc_sel_name_atomicRetain
	.p2align	2, 0x0
.objc_sel_name_atomicRetain:
	.asciz	"atomicRetain"
	.size	.objc_sel_name_atomicRetain, 13

	.hidden	".objc_selector_atomicRetain_160:8" // @".objc_selector_atomicRetain_\0116\010:8"
	.type	".objc_selector_atomicRetain_160:8",@object
	.section	__objc_selectors,"awG",@progbits,".objc_selector_atomicRetain_160:8",comdat
	.weak	".objc_selector_atomicRetain_160:8"
	.p2align	3, 0x0
".objc_selector_atomicRetain_160:8":
	.xword	.objc_sel_name_atomicRetain
	.xword	".objc_sel_types_160:8"
	.size	".objc_selector_atomicRetain_160:8", 16

	.hidden	".objc_sel_name_setAtomicRetain:" // @".objc_sel_name_setAtomicRetain:"
	.type	".objc_sel_name_setAtomicRetain:",@object
	.section	".rodata..objc_sel_name_setAtomicRetain:","aG",@progbits,".objc_sel_name_setAtomicRetain:",comdat
	.weak	".objc_sel_name_setAtomicRetain:"
	.p2align	4, 0x0
".objc_sel_name_setAtomicRetain:":
	.asciz	"setAtomicRetain:"
	.size	".objc_sel_name_setAtomicRetain:", 17

	.hidden	".objc_selector_setAtomicRetain:_v240:816" // @".objc_selector_setAtomicRetain:_v24\010:8\0116"
	.type	".objc_selector_setAtomicRetain:_v240:816",@object
	.section	__objc_selectors,"awG",@progbits,".objc_selector_setAtomicRetain:_v240:816",comdat
	.weak	".objc_selector_setAtomicRetain:_v240:816"
	.p2align	3, 0x0
".objc_selector_setAtomicRetain:_v240:816":
	.xword	".objc_sel_name_setAtomicRetain:"
	.xword	".objc_sel_types_v240:816"
	.size	".objc_selector_setAtomicRetain:_v240:816", 16

	.hidden	.objc_sel_name_assignObj        // @.objc_sel_name_assignObj
	.type	.objc_sel_name_assignObj,@object
	.section	.rodata..objc_sel_name_assignObj,"aG",@progbits,.objc_sel_name_assignObj,comdat
	.weak	.objc_sel_name_assignObj
	.p2align	2, 0x0
.objc_sel_name_assignObj:
	.asciz	"assignObj"
	.size	.objc_sel_name_assignObj, 10

	.hidden	".objc_selector_assignObj_160:8" // @".objc_selector_assignObj_\0116\010:8"
	.type	".objc_selector_assignObj_160:8",@object
	.section	__objc_selectors,"awG",@progbits,".objc_selector_assignObj_160:8",comdat
	.weak	".objc_selector_assignObj_160:8"
	.p2align	3, 0x0
".objc_selector_assignObj_160:8":
	.xword	.objc_sel_name_assignObj
	.xword	".objc_sel_types_160:8"
	.size	".objc_selector_assignObj_160:8", 16

	.hidden	".objc_sel_name_setAssignObj:"  // @".objc_sel_name_setAssignObj:"
	.type	".objc_sel_name_setAssignObj:",@object
	.section	".rodata..objc_sel_name_setAssignObj:","aG",@progbits,".objc_sel_name_setAssignObj:",comdat
	.weak	".objc_sel_name_setAssignObj:"
	.p2align	2, 0x0
".objc_sel_name_setAssignObj:":
	.asciz	"setAssignObj:"
	.size	".objc_sel_name_setAssignObj:", 14

	.hidden	".objc_selector_setAssignObj:_v240:816" // @".objc_selector_setAssignObj:_v24\010:8\0116"
	.type	".objc_selector_setAssignObj:_v240:816",@object
	.section	__objc_selectors,"awG",@progbits,".objc_selector_setAssignObj:_v240:816",comdat
	.weak	".objc_selector_setAssignObj:_v240:816"
	.p2align	3, 0x0
".objc_selector_setAssignObj:_v240:816":
	.xword	".objc_sel_name_setAssignObj:"
	.xword	".objc_sel_types_v240:816"
	.size	".objc_selector_setAssignObj:_v240:816", 16

	.hidden	.objc_sel_name_unsafeObj        // @.objc_sel_name_unsafeObj
	.type	.objc_sel_name_unsafeObj,@object
	.section	.rodata..objc_sel_name_unsafeObj,"aG",@progbits,.objc_sel_name_unsafeObj,comdat
	.weak	.objc_sel_name_unsafeObj
	.p2align	2, 0x0
.objc_sel_name_unsafeObj:
	.asciz	"unsafeObj"
	.size	.objc_sel_name_unsafeObj, 10

	.hidden	".objc_selector_unsafeObj_160:8" // @".objc_selector_unsafeObj_\0116\010:8"
	.type	".objc_selector_unsafeObj_160:8",@object
	.section	__objc_selectors,"awG",@progbits,".objc_selector_unsafeObj_160:8",comdat
	.weak	".objc_selector_unsafeObj_160:8"
	.p2align	3, 0x0
".objc_selector_unsafeObj_160:8":
	.xword	.objc_sel_name_unsafeObj
	.xword	".objc_sel_types_160:8"
	.size	".objc_selector_unsafeObj_160:8", 16

	.hidden	".objc_sel_name_setUnsafeObj:"  // @".objc_sel_name_setUnsafeObj:"
	.type	".objc_sel_name_setUnsafeObj:",@object
	.section	".rodata..objc_sel_name_setUnsafeObj:","aG",@progbits,".objc_sel_name_setUnsafeObj:",comdat
	.weak	".objc_sel_name_setUnsafeObj:"
	.p2align	2, 0x0
".objc_sel_name_setUnsafeObj:":
	.asciz	"setUnsafeObj:"
	.size	".objc_sel_name_setUnsafeObj:", 14

	.hidden	".objc_selector_setUnsafeObj:_v240:816" // @".objc_selector_setUnsafeObj:_v24\010:8\0116"
	.type	".objc_selector_setUnsafeObj:_v240:816",@object
	.section	__objc_selectors,"awG",@progbits,".objc_selector_setUnsafeObj:_v240:816",comdat
	.weak	".objc_selector_setUnsafeObj:_v240:816"
	.p2align	3, 0x0
".objc_selector_setUnsafeObj:_v240:816":
	.xword	".objc_sel_name_setUnsafeObj:"
	.xword	".objc_sel_types_v240:816"
	.size	".objc_selector_setUnsafeObj:_v240:816", 16

	.hidden	.objc_sel_name_readOnly         // @.objc_sel_name_readOnly
	.type	.objc_sel_name_readOnly,@object
	.section	.rodata..objc_sel_name_readOnly,"aG",@progbits,.objc_sel_name_readOnly,comdat
	.weak	.objc_sel_name_readOnly
	.p2align	2, 0x0
.objc_sel_name_readOnly:
	.asciz	"readOnly"
	.size	.objc_sel_name_readOnly, 9

	.hidden	".objc_selector_readOnly_160:8" // @".objc_selector_readOnly_\0116\010:8"
	.type	".objc_selector_readOnly_160:8",@object
	.section	__objc_selectors,"awG",@progbits,".objc_selector_readOnly_160:8",comdat
	.weak	".objc_selector_readOnly_160:8"
	.p2align	3, 0x0
".objc_selector_readOnly_160:8":
	.xword	.objc_sel_name_readOnly
	.xword	".objc_sel_types_160:8"
	.size	".objc_selector_readOnly_160:8", 16

	.hidden	.objc_sel_name_atomicPoint      // @.objc_sel_name_atomicPoint
	.type	.objc_sel_name_atomicPoint,@object
	.section	.rodata..objc_sel_name_atomicPoint,"aG",@progbits,.objc_sel_name_atomicPoint,comdat
	.weak	.objc_sel_name_atomicPoint
	.p2align	2, 0x0
.objc_sel_name_atomicPoint:
	.asciz	"atomicPoint"
	.size	.objc_sel_name_atomicPoint, 12

	.hidden	".objc_sel_types_{?=dd}160:8"   // @".objc_sel_types_{?=dd}16\010:8"
	.type	".objc_sel_types_{?=dd}160:8",@object
	.section	".rodata..objc_sel_types_{?=dd}160:8","aG",@progbits,".objc_sel_types_{?=dd}160:8",comdat
	.weak	".objc_sel_types_{?=dd}160:8"
	.p2align	2, 0x0
".objc_sel_types_{?=dd}160:8":
	.asciz	"{?=dd}16@0:8"
	.size	".objc_sel_types_{?=dd}160:8", 13

	.hidden	".objc_selector_atomicPoint_{?=dd}160:8" // @".objc_selector_atomicPoint_{?=dd}16\010:8"
	.type	".objc_selector_atomicPoint_{?=dd}160:8",@object
	.section	__objc_selectors,"awG",@progbits,".objc_selector_atomicPoint_{?=dd}160:8",comdat
	.weak	".objc_selector_atomicPoint_{?=dd}160:8"
	.p2align	3, 0x0
".objc_selector_atomicPoint_{?=dd}160:8":
	.xword	.objc_sel_name_atomicPoint
	.xword	".objc_sel_types_{?=dd}160:8"
	.size	".objc_selector_atomicPoint_{?=dd}160:8", 16

	.type	.L__unnamed_31,@object          // @30
	.section	.rodata.str1.1,"aMS",@progbits,1
.L__unnamed_31:
	.asciz	"{?=dd}16@0:8"
	.size	.L__unnamed_31, 13

	.hidden	".objc_sel_name_setAtomicPoint:" // @".objc_sel_name_setAtomicPoint:"
	.type	".objc_sel_name_setAtomicPoint:",@object
	.section	".rodata..objc_sel_name_setAtomicPoint:","aG",@progbits,".objc_sel_name_setAtomicPoint:",comdat
	.weak	".objc_sel_name_setAtomicPoint:"
	.p2align	2, 0x0
".objc_sel_name_setAtomicPoint:":
	.asciz	"setAtomicPoint:"
	.size	".objc_sel_name_setAtomicPoint:", 16

	.hidden	".objc_sel_types_v320:8{?=dd}16" // @".objc_sel_types_v32\010:8{?=dd}16"
	.type	".objc_sel_types_v320:8{?=dd}16",@object
	.section	".rodata..objc_sel_types_v320:8{?=dd}16","aG",@progbits,".objc_sel_types_v320:8{?=dd}16",comdat
	.weak	".objc_sel_types_v320:8{?=dd}16"
	.p2align	2, 0x0
".objc_sel_types_v320:8{?=dd}16":
	.asciz	"v32@0:8{?=dd}16"
	.size	".objc_sel_types_v320:8{?=dd}16", 16

	.hidden	".objc_selector_setAtomicPoint:_v320:8{?=dd}16" // @".objc_selector_setAtomicPoint:_v32\010:8{?=dd}16"
	.type	".objc_selector_setAtomicPoint:_v320:8{?=dd}16",@object
	.section	__objc_selectors,"awG",@progbits,".objc_selector_setAtomicPoint:_v320:8{?=dd}16",comdat
	.weak	".objc_selector_setAtomicPoint:_v320:8{?=dd}16"
	.p2align	3, 0x0
".objc_selector_setAtomicPoint:_v320:8{?=dd}16":
	.xword	".objc_sel_name_setAtomicPoint:"
	.xword	".objc_sel_types_v320:8{?=dd}16"
	.size	".objc_selector_setAtomicPoint:_v320:8{?=dd}16", 16

	.type	.L__unnamed_32,@object          // @31
	.section	.rodata.str1.1,"aMS",@progbits,1
.L__unnamed_32:
	.asciz	"v32@0:8{?=dd}16"
	.size	.L__unnamed_32, 16

	.hidden	.objc_sel_name_nonatomicPoint   // @.objc_sel_name_nonatomicPoint
	.type	.objc_sel_name_nonatomicPoint,@object
	.section	.rodata..objc_sel_name_nonatomicPoint,"aG",@progbits,.objc_sel_name_nonatomicPoint,comdat
	.weak	.objc_sel_name_nonatomicPoint
	.p2align	2, 0x0
.objc_sel_name_nonatomicPoint:
	.asciz	"nonatomicPoint"
	.size	.objc_sel_name_nonatomicPoint, 15

	.hidden	".objc_selector_nonatomicPoint_{?=dd}160:8" // @".objc_selector_nonatomicPoint_{?=dd}16\010:8"
	.type	".objc_selector_nonatomicPoint_{?=dd}160:8",@object
	.section	__objc_selectors,"awG",@progbits,".objc_selector_nonatomicPoint_{?=dd}160:8",comdat
	.weak	".objc_selector_nonatomicPoint_{?=dd}160:8"
	.p2align	3, 0x0
".objc_selector_nonatomicPoint_{?=dd}160:8":
	.xword	.objc_sel_name_nonatomicPoint
	.xword	".objc_sel_types_{?=dd}160:8"
	.size	".objc_selector_nonatomicPoint_{?=dd}160:8", 16

	.hidden	".objc_sel_name_setNonatomicPoint:" // @".objc_sel_name_setNonatomicPoint:"
	.type	".objc_sel_name_setNonatomicPoint:",@object
	.section	".rodata..objc_sel_name_setNonatomicPoint:","aG",@progbits,".objc_sel_name_setNonatomicPoint:",comdat
	.weak	".objc_sel_name_setNonatomicPoint:"
	.p2align	4, 0x0
".objc_sel_name_setNonatomicPoint:":
	.asciz	"setNonatomicPoint:"
	.size	".objc_sel_name_setNonatomicPoint:", 19

	.hidden	".objc_selector_setNonatomicPoint:_v320:8{?=dd}16" // @".objc_selector_setNonatomicPoint:_v32\010:8{?=dd}16"
	.type	".objc_selector_setNonatomicPoint:_v320:8{?=dd}16",@object
	.section	__objc_selectors,"awG",@progbits,".objc_selector_setNonatomicPoint:_v320:8{?=dd}16",comdat
	.weak	".objc_selector_setNonatomicPoint:_v320:8{?=dd}16"
	.p2align	3, 0x0
".objc_selector_setNonatomicPoint:_v320:8{?=dd}16":
	.xword	".objc_sel_name_setNonatomicPoint:"
	.xword	".objc_sel_types_v320:8{?=dd}16"
	.size	".objc_selector_setNonatomicPoint:_v320:8{?=dd}16", 16

	.hidden	.objc_sel_name_atomicTiny       // @.objc_sel_name_atomicTiny
	.type	.objc_sel_name_atomicTiny,@object
	.section	.rodata..objc_sel_name_atomicTiny,"aG",@progbits,.objc_sel_name_atomicTiny,comdat
	.weak	.objc_sel_name_atomicTiny
	.p2align	2, 0x0
.objc_sel_name_atomicTiny:
	.asciz	"atomicTiny"
	.size	.objc_sel_name_atomicTiny, 11

	.hidden	".objc_sel_types_{?=[3C]}160:8" // @".objc_sel_types_{?=[3C]}16\010:8"
	.type	".objc_sel_types_{?=[3C]}160:8",@object
	.section	".rodata..objc_sel_types_{?=[3C]}160:8","aG",@progbits,".objc_sel_types_{?=[3C]}160:8",comdat
	.weak	".objc_sel_types_{?=[3C]}160:8"
	.p2align	2, 0x0
".objc_sel_types_{?=[3C]}160:8":
	.asciz	"{?=[3C]}16@0:8"
	.size	".objc_sel_types_{?=[3C]}160:8", 15

	.hidden	".objc_selector_atomicTiny_{?=[3C]}160:8" // @".objc_selector_atomicTiny_{?=[3C]}16\010:8"
	.type	".objc_selector_atomicTiny_{?=[3C]}160:8",@object
	.section	__objc_selectors,"awG",@progbits,".objc_selector_atomicTiny_{?=[3C]}160:8",comdat
	.weak	".objc_selector_atomicTiny_{?=[3C]}160:8"
	.p2align	3, 0x0
".objc_selector_atomicTiny_{?=[3C]}160:8":
	.xword	.objc_sel_name_atomicTiny
	.xword	".objc_sel_types_{?=[3C]}160:8"
	.size	".objc_selector_atomicTiny_{?=[3C]}160:8", 16

	.type	.L__unnamed_33,@object          // @32
	.section	.rodata.str1.1,"aMS",@progbits,1
.L__unnamed_33:
	.asciz	"{?=[3C]}16@0:8"
	.size	.L__unnamed_33, 15

	.hidden	".objc_sel_name_setAtomicTiny:" // @".objc_sel_name_setAtomicTiny:"
	.type	".objc_sel_name_setAtomicTiny:",@object
	.section	".rodata..objc_sel_name_setAtomicTiny:","aG",@progbits,".objc_sel_name_setAtomicTiny:",comdat
	.weak	".objc_sel_name_setAtomicTiny:"
	.p2align	2, 0x0
".objc_sel_name_setAtomicTiny:":
	.asciz	"setAtomicTiny:"
	.size	".objc_sel_name_setAtomicTiny:", 15

	.hidden	".objc_sel_types_v190:8{?=[3C]}16" // @".objc_sel_types_v19\010:8{?=[3C]}16"
	.type	".objc_sel_types_v190:8{?=[3C]}16",@object
	.section	".rodata..objc_sel_types_v190:8{?=[3C]}16","aG",@progbits,".objc_sel_types_v190:8{?=[3C]}16",comdat
	.weak	".objc_sel_types_v190:8{?=[3C]}16"
	.p2align	4, 0x0
".objc_sel_types_v190:8{?=[3C]}16":
	.asciz	"v19@0:8{?=[3C]}16"
	.size	".objc_sel_types_v190:8{?=[3C]}16", 18

	.hidden	".objc_selector_setAtomicTiny:_v190:8{?=[3C]}16" // @".objc_selector_setAtomicTiny:_v19\010:8{?=[3C]}16"
	.type	".objc_selector_setAtomicTiny:_v190:8{?=[3C]}16",@object
	.section	__objc_selectors,"awG",@progbits,".objc_selector_setAtomicTiny:_v190:8{?=[3C]}16",comdat
	.weak	".objc_selector_setAtomicTiny:_v190:8{?=[3C]}16"
	.p2align	3, 0x0
".objc_selector_setAtomicTiny:_v190:8{?=[3C]}16":
	.xword	".objc_sel_name_setAtomicTiny:"
	.xword	".objc_sel_types_v190:8{?=[3C]}16"
	.size	".objc_selector_setAtomicTiny:_v190:8{?=[3C]}16", 16

	.type	.L__unnamed_34,@object          // @33
	.section	.rodata.str1.1,"aMS",@progbits,1
.L__unnamed_34:
	.asciz	"v19@0:8{?=[3C]}16"
	.size	.L__unnamed_34, 18

	.hidden	.objc_sel_name_atomicDouble     // @.objc_sel_name_atomicDouble
	.type	.objc_sel_name_atomicDouble,@object
	.section	.rodata..objc_sel_name_atomicDouble,"aG",@progbits,.objc_sel_name_atomicDouble,comdat
	.weak	.objc_sel_name_atomicDouble
	.p2align	2, 0x0
.objc_sel_name_atomicDouble:
	.asciz	"atomicDouble"
	.size	.objc_sel_name_atomicDouble, 13

	.hidden	".objc_sel_types_d160:8"        // @".objc_sel_types_d16\010:8"
	.type	".objc_sel_types_d160:8",@object
	.section	".rodata..objc_sel_types_d160:8","aG",@progbits,".objc_sel_types_d160:8",comdat
	.weak	".objc_sel_types_d160:8"
	.p2align	2, 0x0
".objc_sel_types_d160:8":
	.asciz	"d16@0:8"
	.size	".objc_sel_types_d160:8", 8

	.hidden	".objc_selector_atomicDouble_d160:8" // @".objc_selector_atomicDouble_d16\010:8"
	.type	".objc_selector_atomicDouble_d160:8",@object
	.section	__objc_selectors,"awG",@progbits,".objc_selector_atomicDouble_d160:8",comdat
	.weak	".objc_selector_atomicDouble_d160:8"
	.p2align	3, 0x0
".objc_selector_atomicDouble_d160:8":
	.xword	.objc_sel_name_atomicDouble
	.xword	".objc_sel_types_d160:8"
	.size	".objc_selector_atomicDouble_d160:8", 16

	.type	.L__unnamed_35,@object          // @34
	.section	.rodata.str1.1,"aMS",@progbits,1
.L__unnamed_35:
	.asciz	"d16@0:8"
	.size	.L__unnamed_35, 8

	.hidden	".objc_sel_name_setAtomicDouble:" // @".objc_sel_name_setAtomicDouble:"
	.type	".objc_sel_name_setAtomicDouble:",@object
	.section	".rodata..objc_sel_name_setAtomicDouble:","aG",@progbits,".objc_sel_name_setAtomicDouble:",comdat
	.weak	".objc_sel_name_setAtomicDouble:"
	.p2align	4, 0x0
".objc_sel_name_setAtomicDouble:":
	.asciz	"setAtomicDouble:"
	.size	".objc_sel_name_setAtomicDouble:", 17

	.hidden	".objc_sel_types_v240:8d16"     // @".objc_sel_types_v24\010:8d16"
	.type	".objc_sel_types_v240:8d16",@object
	.section	".rodata..objc_sel_types_v240:8d16","aG",@progbits,".objc_sel_types_v240:8d16",comdat
	.weak	".objc_sel_types_v240:8d16"
	.p2align	2, 0x0
".objc_sel_types_v240:8d16":
	.asciz	"v24@0:8d16"
	.size	".objc_sel_types_v240:8d16", 11

	.hidden	".objc_selector_setAtomicDouble:_v240:8d16" // @".objc_selector_setAtomicDouble:_v24\010:8d16"
	.type	".objc_selector_setAtomicDouble:_v240:8d16",@object
	.section	__objc_selectors,"awG",@progbits,".objc_selector_setAtomicDouble:_v240:8d16",comdat
	.weak	".objc_selector_setAtomicDouble:_v240:8d16"
	.p2align	3, 0x0
".objc_selector_setAtomicDouble:_v240:8d16":
	.xword	".objc_sel_name_setAtomicDouble:"
	.xword	".objc_sel_types_v240:8d16"
	.size	".objc_selector_setAtomicDouble:_v240:8d16", 16

	.type	.L__unnamed_36,@object          // @35
	.section	.rodata.str1.1,"aMS",@progbits,1
.L__unnamed_36:
	.asciz	"v24@0:8d16"
	.size	.L__unnamed_36, 11

	.hidden	.objc_sel_name_isOn             // @.objc_sel_name_isOn
	.type	.objc_sel_name_isOn,@object
	.section	.rodata..objc_sel_name_isOn,"aG",@progbits,.objc_sel_name_isOn,comdat
	.weak	.objc_sel_name_isOn
	.p2align	2, 0x0
.objc_sel_name_isOn:
	.asciz	"isOn"
	.size	.objc_sel_name_isOn, 5

	.hidden	".objc_sel_types_B160:8"        // @".objc_sel_types_B16\010:8"
	.type	".objc_sel_types_B160:8",@object
	.section	".rodata..objc_sel_types_B160:8","aG",@progbits,".objc_sel_types_B160:8",comdat
	.weak	".objc_sel_types_B160:8"
	.p2align	2, 0x0
".objc_sel_types_B160:8":
	.asciz	"B16@0:8"
	.size	".objc_sel_types_B160:8", 8

	.hidden	".objc_selector_isOn_B160:8"    // @".objc_selector_isOn_B16\010:8"
	.type	".objc_selector_isOn_B160:8",@object
	.section	__objc_selectors,"awG",@progbits,".objc_selector_isOn_B160:8",comdat
	.weak	".objc_selector_isOn_B160:8"
	.p2align	3, 0x0
".objc_selector_isOn_B160:8":
	.xword	.objc_sel_name_isOn
	.xword	".objc_sel_types_B160:8"
	.size	".objc_selector_isOn_B160:8", 16

	.type	.L__unnamed_37,@object          // @36
	.section	.rodata.str1.1,"aMS",@progbits,1
.L__unnamed_37:
	.asciz	"B16@0:8"
	.size	.L__unnamed_37, 8

	.hidden	".objc_sel_name_turn:"          // @".objc_sel_name_turn:"
	.type	".objc_sel_name_turn:",@object
	.section	".rodata..objc_sel_name_turn:","aG",@progbits,".objc_sel_name_turn:",comdat
	.weak	".objc_sel_name_turn:"
	.p2align	2, 0x0
".objc_sel_name_turn:":
	.asciz	"turn:"
	.size	".objc_sel_name_turn:", 6

	.hidden	".objc_sel_types_v200:8B16"     // @".objc_sel_types_v20\010:8B16"
	.type	".objc_sel_types_v200:8B16",@object
	.section	".rodata..objc_sel_types_v200:8B16","aG",@progbits,".objc_sel_types_v200:8B16",comdat
	.weak	".objc_sel_types_v200:8B16"
	.p2align	2, 0x0
".objc_sel_types_v200:8B16":
	.asciz	"v20@0:8B16"
	.size	".objc_sel_types_v200:8B16", 11

	.hidden	".objc_selector_turn:_v200:8B16" // @".objc_selector_turn:_v20\010:8B16"
	.type	".objc_selector_turn:_v200:8B16",@object
	.section	__objc_selectors,"awG",@progbits,".objc_selector_turn:_v200:8B16",comdat
	.weak	".objc_selector_turn:_v200:8B16"
	.p2align	3, 0x0
".objc_selector_turn:_v200:8B16":
	.xword	".objc_sel_name_turn:"
	.xword	".objc_sel_types_v200:8B16"
	.size	".objc_selector_turn:_v200:8B16", 16

	.type	.L__unnamed_38,@object          // @37
	.section	.rodata.str1.1,"aMS",@progbits,1
.L__unnamed_38:
	.asciz	"v20@0:8B16"
	.size	.L__unnamed_38, 11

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

	.type	.L__unnamed_39,@object          // @38
	.section	.rodata.str1.1,"aMS",@progbits,1
.L__unnamed_39:
	.asciz	"v16@0:8"
	.size	.L__unnamed_39, 8

	.type	.objc_method_list.1,@object     // @.objc_method_list.1
	.data
	.p2align	3, 0x0
.objc_method_list.1:
	.xword	0
	.word	34                              // 0x22
	.zero	4
	.xword	24                              // 0x18
	.xword	_i_Props__atomicInt
	.xword	".objc_selector_atomicInt_i160:8"
	.xword	.L__unnamed_2
	.xword	_i_Props__setAtomicInt_
	.xword	".objc_selector_setAtomicInt:_v200:8i16"
	.xword	.L__unnamed_3
	.xword	_i_Props__nonatomicInt
	.xword	".objc_selector_nonatomicInt_i160:8"
	.xword	.L__unnamed_2
	.xword	_i_Props__setNonatomicInt_
	.xword	".objc_selector_setNonatomicInt:_v200:8i16"
	.xword	.L__unnamed_3
	.xword	_i_Props__atomicStrong
	.xword	".objc_selector_atomicStrong_160:8"
	.xword	.L__unnamed_29
	.xword	_i_Props__setAtomicStrong_
	.xword	".objc_selector_setAtomicStrong:_v240:816"
	.xword	.L__unnamed_30
	.xword	_i_Props__nonatomicStrong
	.xword	".objc_selector_nonatomicStrong_160:8"
	.xword	.L__unnamed_29
	.xword	_i_Props__setNonatomicStrong_
	.xword	".objc_selector_setNonatomicStrong:_v240:816"
	.xword	.L__unnamed_30
	.xword	_i_Props__atomicCopy
	.xword	".objc_selector_atomicCopy_160:8"
	.xword	.L__unnamed_29
	.xword	_i_Props__setAtomicCopy_
	.xword	".objc_selector_setAtomicCopy:_v240:816"
	.xword	.L__unnamed_30
	.xword	_i_Props__nonatomicCopy
	.xword	".objc_selector_nonatomicCopy_160:8"
	.xword	.L__unnamed_29
	.xword	_i_Props__setNonatomicCopy_
	.xword	".objc_selector_setNonatomicCopy:_v240:816"
	.xword	.L__unnamed_30
	.xword	_i_Props__atomicWeak
	.xword	".objc_selector_atomicWeak_160:8"
	.xword	.L__unnamed_29
	.xword	_i_Props__setAtomicWeak_
	.xword	".objc_selector_setAtomicWeak:_v240:816"
	.xword	.L__unnamed_30
	.xword	_i_Props__nonatomicWeak
	.xword	".objc_selector_nonatomicWeak_160:8"
	.xword	.L__unnamed_29
	.xword	_i_Props__setNonatomicWeak_
	.xword	".objc_selector_setNonatomicWeak:_v240:816"
	.xword	.L__unnamed_30
	.xword	_i_Props__atomicRetain
	.xword	".objc_selector_atomicRetain_160:8"
	.xword	.L__unnamed_29
	.xword	_i_Props__setAtomicRetain_
	.xword	".objc_selector_setAtomicRetain:_v240:816"
	.xword	.L__unnamed_30
	.xword	_i_Props__assignObj
	.xword	".objc_selector_assignObj_160:8"
	.xword	.L__unnamed_29
	.xword	_i_Props__setAssignObj_
	.xword	".objc_selector_setAssignObj:_v240:816"
	.xword	.L__unnamed_30
	.xword	_i_Props__unsafeObj
	.xword	".objc_selector_unsafeObj_160:8"
	.xword	.L__unnamed_29
	.xword	_i_Props__setUnsafeObj_
	.xword	".objc_selector_setUnsafeObj:_v240:816"
	.xword	.L__unnamed_30
	.xword	_i_Props__readOnly
	.xword	".objc_selector_readOnly_160:8"
	.xword	.L__unnamed_29
	.xword	_i_Props__atomicPoint
	.xword	".objc_selector_atomicPoint_{?=dd}160:8"
	.xword	.L__unnamed_31
	.xword	_i_Props__setAtomicPoint_
	.xword	".objc_selector_setAtomicPoint:_v320:8{?=dd}16"
	.xword	.L__unnamed_32
	.xword	_i_Props__nonatomicPoint
	.xword	".objc_selector_nonatomicPoint_{?=dd}160:8"
	.xword	.L__unnamed_31
	.xword	_i_Props__setNonatomicPoint_
	.xword	".objc_selector_setNonatomicPoint:_v320:8{?=dd}16"
	.xword	.L__unnamed_32
	.xword	_i_Props__atomicTiny
	.xword	".objc_selector_atomicTiny_{?=[3C]}160:8"
	.xword	.L__unnamed_33
	.xword	_i_Props__setAtomicTiny_
	.xword	".objc_selector_setAtomicTiny:_v190:8{?=[3C]}16"
	.xword	.L__unnamed_34
	.xword	_i_Props__atomicDouble
	.xword	".objc_selector_atomicDouble_d160:8"
	.xword	.L__unnamed_35
	.xword	_i_Props__setAtomicDouble_
	.xword	".objc_selector_setAtomicDouble:_v240:8d16"
	.xword	.L__unnamed_36
	.xword	_i_Props__isOn
	.xword	".objc_selector_isOn_B160:8"
	.xword	.L__unnamed_37
	.xword	_i_Props__turn_
	.xword	".objc_selector_turn:_v200:8B16"
	.xword	.L__unnamed_38
	.xword	_i_Props__.cxx_destruct
	.xword	".objc_selector_.cxx_destruct_v160:8"
	.xword	.L__unnamed_39
	.size	.objc_method_list.1, 840

	.type	.L__unnamed_40,@object          // @39
	.section	.rodata.str1.1,"aMS",@progbits,1
.L__unnamed_40:
	.asciz	"atomicInt"
	.size	.L__unnamed_40, 10

	.type	.L__unnamed_41,@object          // @40
.L__unnamed_41:
	.asciz	"Ti,V_renamed"
	.size	.L__unnamed_41, 13

	.type	.L__unnamed_42,@object          // @41
.L__unnamed_42:
	.asciz	"nonatomicInt"
	.size	.L__unnamed_42, 13

	.type	.L__unnamed_43,@object          // @42
.L__unnamed_43:
	.asciz	"Ti,N,V_nonatomicInt"
	.size	.L__unnamed_43, 20

	.type	.L__unnamed_44,@object          // @43
.L__unnamed_44:
	.asciz	"atomicStrong"
	.size	.L__unnamed_44, 13

	.type	.L__unnamed_45,@object          // @44
.L__unnamed_45:
	.asciz	"T@,&,V_atomicStrong"
	.size	.L__unnamed_45, 20

	.type	.L__unnamed_46,@object          // @45
.L__unnamed_46:
	.asciz	"nonatomicStrong"
	.size	.L__unnamed_46, 16

	.type	.L__unnamed_47,@object          // @46
.L__unnamed_47:
	.asciz	"T@,&,N,V_nonatomicStrong"
	.size	.L__unnamed_47, 25

	.type	.L__unnamed_48,@object          // @47
.L__unnamed_48:
	.asciz	"atomicCopy"
	.size	.L__unnamed_48, 11

	.type	.L__unnamed_49,@object          // @48
.L__unnamed_49:
	.asciz	"T@,C,V_atomicCopy"
	.size	.L__unnamed_49, 18

	.type	.L__unnamed_50,@object          // @49
.L__unnamed_50:
	.asciz	"nonatomicCopy"
	.size	.L__unnamed_50, 14

	.type	.L__unnamed_51,@object          // @50
.L__unnamed_51:
	.asciz	"T@,C,N,V_nonatomicCopy"
	.size	.L__unnamed_51, 23

	.type	.L__unnamed_52,@object          // @51
.L__unnamed_52:
	.asciz	"atomicWeak"
	.size	.L__unnamed_52, 11

	.type	.L__unnamed_53,@object          // @52
.L__unnamed_53:
	.asciz	"T@,W,V_atomicWeak"
	.size	.L__unnamed_53, 18

	.type	.L__unnamed_54,@object          // @53
.L__unnamed_54:
	.asciz	"nonatomicWeak"
	.size	.L__unnamed_54, 14

	.type	.L__unnamed_55,@object          // @54
.L__unnamed_55:
	.asciz	"T@,W,N,V_nonatomicWeak"
	.size	.L__unnamed_55, 23

	.type	.L__unnamed_56,@object          // @55
.L__unnamed_56:
	.asciz	"atomicRetain"
	.size	.L__unnamed_56, 13

	.type	.L__unnamed_57,@object          // @56
.L__unnamed_57:
	.asciz	"T@,&,V_atomicRetain"
	.size	.L__unnamed_57, 20

	.type	.L__unnamed_58,@object          // @57
.L__unnamed_58:
	.asciz	"assignObj"
	.size	.L__unnamed_58, 10

	.type	.L__unnamed_59,@object          // @58
.L__unnamed_59:
	.asciz	"T@,V_assignObj"
	.size	.L__unnamed_59, 15

	.type	.L__unnamed_60,@object          // @59
.L__unnamed_60:
	.asciz	"unsafeObj"
	.size	.L__unnamed_60, 10

	.type	.L__unnamed_61,@object          // @60
.L__unnamed_61:
	.asciz	"T@,V_unsafeObj"
	.size	.L__unnamed_61, 15

	.type	.L__unnamed_62,@object          // @61
.L__unnamed_62:
	.asciz	"readOnly"
	.size	.L__unnamed_62, 9

	.type	.L__unnamed_63,@object          // @62
.L__unnamed_63:
	.asciz	"T@,R,V_readOnly"
	.size	.L__unnamed_63, 16

	.type	.L__unnamed_64,@object          // @63
.L__unnamed_64:
	.asciz	"atomicPoint"
	.size	.L__unnamed_64, 12

	.type	.L__unnamed_65,@object          // @64
.L__unnamed_65:
	.asciz	"T{?=dd},V_atomicPoint"
	.size	.L__unnamed_65, 22

	.type	.L__unnamed_66,@object          // @65
.L__unnamed_66:
	.asciz	"nonatomicPoint"
	.size	.L__unnamed_66, 15

	.type	.L__unnamed_67,@object          // @66
.L__unnamed_67:
	.asciz	"T{?=dd},N,V_nonatomicPoint"
	.size	.L__unnamed_67, 27

	.type	.L__unnamed_68,@object          // @67
.L__unnamed_68:
	.asciz	"atomicTiny"
	.size	.L__unnamed_68, 11

	.type	.L__unnamed_69,@object          // @68
.L__unnamed_69:
	.asciz	"T{?=[3C]},V_atomicTiny"
	.size	.L__unnamed_69, 23

	.type	.L__unnamed_70,@object          // @69
.L__unnamed_70:
	.asciz	"atomicDouble"
	.size	.L__unnamed_70, 13

	.type	.L__unnamed_71,@object          // @70
.L__unnamed_71:
	.asciz	"Td,V_atomicDouble"
	.size	.L__unnamed_71, 18

	.type	.L__unnamed_72,@object          // @71
.L__unnamed_72:
	.asciz	"on"
	.size	.L__unnamed_72, 3

	.type	.L__unnamed_73,@object          // @72
.L__unnamed_73:
	.asciz	"TB,GisOn,Sturn:,V_on"
	.size	.L__unnamed_73, 21

	.type	.L__unnamed_74,@object          // @73
.L__unnamed_74:
	.asciz	"dynamicProp"
	.size	.L__unnamed_74, 12

	.type	.L__unnamed_75,@object          // @74
.L__unnamed_75:
	.asciz	"T@,&,D"
	.size	.L__unnamed_75, 7

	.hidden	.objc_sel_name_dynamicProp      // @.objc_sel_name_dynamicProp
	.type	.objc_sel_name_dynamicProp,@object
	.section	.rodata..objc_sel_name_dynamicProp,"aG",@progbits,.objc_sel_name_dynamicProp,comdat
	.weak	.objc_sel_name_dynamicProp
	.p2align	2, 0x0
.objc_sel_name_dynamicProp:
	.asciz	"dynamicProp"
	.size	.objc_sel_name_dynamicProp, 12

	.hidden	".objc_selector_dynamicProp_160:8" // @".objc_selector_dynamicProp_\0116\010:8"
	.type	".objc_selector_dynamicProp_160:8",@object
	.section	__objc_selectors,"awG",@progbits,".objc_selector_dynamicProp_160:8",comdat
	.weak	".objc_selector_dynamicProp_160:8"
	.p2align	3, 0x0
".objc_selector_dynamicProp_160:8":
	.xword	.objc_sel_name_dynamicProp
	.xword	".objc_sel_types_160:8"
	.size	".objc_selector_dynamicProp_160:8", 16

	.hidden	".objc_sel_name_setDynamicProp:" // @".objc_sel_name_setDynamicProp:"
	.type	".objc_sel_name_setDynamicProp:",@object
	.section	".rodata..objc_sel_name_setDynamicProp:","aG",@progbits,".objc_sel_name_setDynamicProp:",comdat
	.weak	".objc_sel_name_setDynamicProp:"
	.p2align	2, 0x0
".objc_sel_name_setDynamicProp:":
	.asciz	"setDynamicProp:"
	.size	".objc_sel_name_setDynamicProp:", 16

	.hidden	".objc_selector_setDynamicProp:_v240:816" // @".objc_selector_setDynamicProp:_v24\010:8\0116"
	.type	".objc_selector_setDynamicProp:_v240:816",@object
	.section	__objc_selectors,"awG",@progbits,".objc_selector_setDynamicProp:_v240:816",comdat
	.weak	".objc_selector_setDynamicProp:_v240:816"
	.p2align	3, 0x0
".objc_selector_setDynamicProp:_v240:816":
	.xword	".objc_sel_name_setDynamicProp:"
	.xword	".objc_sel_types_v240:816"
	.size	".objc_selector_setDynamicProp:_v240:816", 16

	.type	.objc_property_list.2,@object   // @.objc_property_list.2
	.data
	.p2align	3, 0x0
.objc_property_list.2:
	.word	18                              // 0x12
	.word	40                              // 0x28
	.xword	0
	.xword	.L__unnamed_40
	.xword	.L__unnamed_41
	.xword	.L__unnamed_6
	.xword	".objc_selector_atomicInt_i160:8"
	.xword	".objc_selector_setAtomicInt:_v200:8i16"
	.xword	.L__unnamed_42
	.xword	.L__unnamed_43
	.xword	.L__unnamed_6
	.xword	".objc_selector_nonatomicInt_i160:8"
	.xword	".objc_selector_setNonatomicInt:_v200:8i16"
	.xword	.L__unnamed_44
	.xword	.L__unnamed_45
	.xword	.L__unnamed_14
	.xword	".objc_selector_atomicStrong_160:8"
	.xword	".objc_selector_setAtomicStrong:_v240:816"
	.xword	.L__unnamed_46
	.xword	.L__unnamed_47
	.xword	.L__unnamed_14
	.xword	".objc_selector_nonatomicStrong_160:8"
	.xword	".objc_selector_setNonatomicStrong:_v240:816"
	.xword	.L__unnamed_48
	.xword	.L__unnamed_49
	.xword	.L__unnamed_14
	.xword	".objc_selector_atomicCopy_160:8"
	.xword	".objc_selector_setAtomicCopy:_v240:816"
	.xword	.L__unnamed_50
	.xword	.L__unnamed_51
	.xword	.L__unnamed_14
	.xword	".objc_selector_nonatomicCopy_160:8"
	.xword	".objc_selector_setNonatomicCopy:_v240:816"
	.xword	.L__unnamed_52
	.xword	.L__unnamed_53
	.xword	.L__unnamed_14
	.xword	".objc_selector_atomicWeak_160:8"
	.xword	".objc_selector_setAtomicWeak:_v240:816"
	.xword	.L__unnamed_54
	.xword	.L__unnamed_55
	.xword	.L__unnamed_14
	.xword	".objc_selector_nonatomicWeak_160:8"
	.xword	".objc_selector_setNonatomicWeak:_v240:816"
	.xword	.L__unnamed_56
	.xword	.L__unnamed_57
	.xword	.L__unnamed_14
	.xword	".objc_selector_atomicRetain_160:8"
	.xword	".objc_selector_setAtomicRetain:_v240:816"
	.xword	.L__unnamed_58
	.xword	.L__unnamed_59
	.xword	.L__unnamed_14
	.xword	".objc_selector_assignObj_160:8"
	.xword	".objc_selector_setAssignObj:_v240:816"
	.xword	.L__unnamed_60
	.xword	.L__unnamed_61
	.xword	.L__unnamed_14
	.xword	".objc_selector_unsafeObj_160:8"
	.xword	".objc_selector_setUnsafeObj:_v240:816"
	.xword	.L__unnamed_62
	.xword	.L__unnamed_63
	.xword	.L__unnamed_14
	.xword	".objc_selector_readOnly_160:8"
	.xword	0
	.xword	.L__unnamed_64
	.xword	.L__unnamed_65
	.xword	.L__unnamed_27
	.xword	".objc_selector_atomicPoint_{?=dd}160:8"
	.xword	".objc_selector_setAtomicPoint:_v320:8{?=dd}16"
	.xword	.L__unnamed_66
	.xword	.L__unnamed_67
	.xword	.L__unnamed_27
	.xword	".objc_selector_nonatomicPoint_{?=dd}160:8"
	.xword	".objc_selector_setNonatomicPoint:_v320:8{?=dd}16"
	.xword	.L__unnamed_68
	.xword	.L__unnamed_69
	.xword	.L__unnamed_10
	.xword	".objc_selector_atomicTiny_{?=[3C]}160:8"
	.xword	".objc_selector_setAtomicTiny:_v190:8{?=[3C]}16"
	.xword	.L__unnamed_70
	.xword	.L__unnamed_71
	.xword	.L__unnamed_25
	.xword	".objc_selector_atomicDouble_d160:8"
	.xword	".objc_selector_setAtomicDouble:_v240:8d16"
	.xword	.L__unnamed_72
	.xword	.L__unnamed_73
	.xword	.L__unnamed_8
	.xword	".objc_selector_isOn_B160:8"
	.xword	".objc_selector_turn:_v200:8B16"
	.xword	.L__unnamed_74
	.xword	.L__unnamed_75
	.xword	.L__unnamed_14
	.xword	".objc_selector_dynamicProp_160:8"
	.xword	".objc_selector_setDynamicProp:_v240:816"
	.size	.objc_property_list.2, 736

	.type	._OBJC_CLASS_Props,@object      // @._OBJC_CLASS_Props
	.globl	._OBJC_CLASS_Props
	.p2align	3, 0x0
._OBJC_CLASS_Props:
	.xword	._OBJC_METACLASS_Props
	.xword	._OBJC_CLASS_Object
	.xword	.L__unnamed_1
	.xword	0                               // 0x0
	.xword	0                               // 0x0
	.xword	-136                            // 0xffffffffffffff78
	.xword	.L.objc_ivar_list
	.xword	.objc_method_list.1
	.xword	0
	.xword	0
	.xword	0
	.xword	0
	.xword	0
	.xword	0
	.xword	0
	.xword	0                               // 0x0
	.xword	.objc_property_list.2
	.size	._OBJC_CLASS_Props, 136

	.type	._OBJC_REF_CLASS_Props,@object  // @._OBJC_REF_CLASS_Props
	.section	__objc_class_refs,"aw",@progbits
	.globl	._OBJC_REF_CLASS_Props
	.p2align	3, 0x0
._OBJC_REF_CLASS_Props:
	.xword	._OBJC_CLASS_Props
	.size	._OBJC_REF_CLASS_Props, 8

	.type	._OBJC_INIT_CLASS_Props,@object // @._OBJC_INIT_CLASS_Props
	.section	__objc_classes,"awR",@progbits,unique,1
	.globl	._OBJC_INIT_CLASS_Props
	.p2align	3, 0x0
._OBJC_INIT_CLASS_Props:
	.xword	._OBJC_CLASS_Props
	.size	._OBJC_INIT_CLASS_Props, 8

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
	.addrsig_sym _c_Props__classProp
	.addrsig_sym _c_Props__setClassProp_
	.addrsig_sym _i_Props__atomicInt
	.addrsig_sym _i_Props__setAtomicInt_
	.addrsig_sym _i_Props__nonatomicInt
	.addrsig_sym _i_Props__setNonatomicInt_
	.addrsig_sym _i_Props__atomicStrong
	.addrsig_sym objc_getProperty
	.addrsig_sym _i_Props__setAtomicStrong_
	.addrsig_sym objc_setProperty_atomic
	.addrsig_sym _i_Props__nonatomicStrong
	.addrsig_sym _i_Props__setNonatomicStrong_
	.addrsig_sym _i_Props__atomicCopy
	.addrsig_sym _i_Props__setAtomicCopy_
	.addrsig_sym objc_setProperty_atomic_copy
	.addrsig_sym _i_Props__nonatomicCopy
	.addrsig_sym _i_Props__setNonatomicCopy_
	.addrsig_sym objc_setProperty_nonatomic_copy
	.addrsig_sym _i_Props__atomicWeak
	.addrsig_sym _i_Props__setAtomicWeak_
	.addrsig_sym _i_Props__nonatomicWeak
	.addrsig_sym _i_Props__setNonatomicWeak_
	.addrsig_sym _i_Props__atomicRetain
	.addrsig_sym _i_Props__setAtomicRetain_
	.addrsig_sym _i_Props__assignObj
	.addrsig_sym _i_Props__setAssignObj_
	.addrsig_sym _i_Props__unsafeObj
	.addrsig_sym _i_Props__setUnsafeObj_
	.addrsig_sym _i_Props__readOnly
	.addrsig_sym _i_Props__atomicPoint
	.addrsig_sym objc_getPropertyStruct
	.addrsig_sym _i_Props__setAtomicPoint_
	.addrsig_sym objc_setPropertyStruct
	.addrsig_sym _i_Props__nonatomicPoint
	.addrsig_sym _i_Props__setNonatomicPoint_
	.addrsig_sym _i_Props__atomicTiny
	.addrsig_sym _i_Props__setAtomicTiny_
	.addrsig_sym _i_Props__atomicDouble
	.addrsig_sym _i_Props__setAtomicDouble_
	.addrsig_sym _i_Props__isOn
	.addrsig_sym _i_Props__turn_
	.addrsig_sym _i_Props__.cxx_destruct
	.addrsig_sym .objcv2_load_function
	.addrsig_sym __objc_load
	.addrsig_sym objc_storeStrong
	.addrsig_sym objc_loadWeakRetained
	.addrsig_sym objc_autoreleaseReturnValue
	.addrsig_sym objc_storeWeak
	.addrsig_sym objc_destroyWeak
	.addrsig_sym __objc_ivar_offset_Props._renamed.i
	.addrsig_sym __objc_ivar_offset_Props._nonatomicInt.i
	.addrsig_sym "__objc_ivar_offset_Props._atomicStrong."
	.addrsig_sym "__objc_ivar_offset_Props._nonatomicStrong."
	.addrsig_sym "__objc_ivar_offset_Props._atomicCopy."
	.addrsig_sym "__objc_ivar_offset_Props._nonatomicCopy."
	.addrsig_sym "__objc_ivar_offset_Props._atomicWeak."
	.addrsig_sym "__objc_ivar_offset_Props._nonatomicWeak."
	.addrsig_sym "__objc_ivar_offset_Props._atomicRetain."
	.addrsig_sym "__objc_ivar_offset_Props._assignObj."
	.addrsig_sym "__objc_ivar_offset_Props._unsafeObj."
	.addrsig_sym "__objc_ivar_offset_Props._readOnly."
	.addrsig_sym "__objc_ivar_offset_Props._atomicPoint.{?=dd}"
	.addrsig_sym "__objc_ivar_offset_Props._nonatomicPoint.{?=dd}"
	.addrsig_sym "__objc_ivar_offset_Props._atomicTiny.{?=[3C]}"
	.addrsig_sym __objc_ivar_offset_Props._atomicDouble.d
	.addrsig_sym __objc_ivar_offset_Props._on.B
	.addrsig_sym .objc_sel_name_classProp
	.addrsig_sym ".objc_sel_types_i160:8"
	.addrsig_sym ".objc_selector_classProp_i160:8"
	.addrsig_sym ".objc_sel_name_setClassProp:"
	.addrsig_sym ".objc_sel_types_v200:8i16"
	.addrsig_sym ".objc_selector_setClassProp:_v200:8i16"
	.addrsig_sym .objc_method_list
	.addrsig_sym .objc_property_list
	.addrsig_sym ._OBJC_METACLASS_Props
	.addrsig_sym ._OBJC_CLASS_Object
	.addrsig_sym .L.objc_ivar_list
	.addrsig_sym .objc_sel_name_atomicInt
	.addrsig_sym ".objc_selector_atomicInt_i160:8"
	.addrsig_sym ".objc_sel_name_setAtomicInt:"
	.addrsig_sym ".objc_selector_setAtomicInt:_v200:8i16"
	.addrsig_sym .objc_sel_name_nonatomicInt
	.addrsig_sym ".objc_selector_nonatomicInt_i160:8"
	.addrsig_sym ".objc_sel_name_setNonatomicInt:"
	.addrsig_sym ".objc_selector_setNonatomicInt:_v200:8i16"
	.addrsig_sym .objc_sel_name_atomicStrong
	.addrsig_sym ".objc_sel_types_160:8"
	.addrsig_sym ".objc_selector_atomicStrong_160:8"
	.addrsig_sym ".objc_sel_name_setAtomicStrong:"
	.addrsig_sym ".objc_sel_types_v240:816"
	.addrsig_sym ".objc_selector_setAtomicStrong:_v240:816"
	.addrsig_sym .objc_sel_name_nonatomicStrong
	.addrsig_sym ".objc_selector_nonatomicStrong_160:8"
	.addrsig_sym ".objc_sel_name_setNonatomicStrong:"
	.addrsig_sym ".objc_selector_setNonatomicStrong:_v240:816"
	.addrsig_sym .objc_sel_name_atomicCopy
	.addrsig_sym ".objc_selector_atomicCopy_160:8"
	.addrsig_sym ".objc_sel_name_setAtomicCopy:"
	.addrsig_sym ".objc_selector_setAtomicCopy:_v240:816"
	.addrsig_sym .objc_sel_name_nonatomicCopy
	.addrsig_sym ".objc_selector_nonatomicCopy_160:8"
	.addrsig_sym ".objc_sel_name_setNonatomicCopy:"
	.addrsig_sym ".objc_selector_setNonatomicCopy:_v240:816"
	.addrsig_sym .objc_sel_name_atomicWeak
	.addrsig_sym ".objc_selector_atomicWeak_160:8"
	.addrsig_sym ".objc_sel_name_setAtomicWeak:"
	.addrsig_sym ".objc_selector_setAtomicWeak:_v240:816"
	.addrsig_sym .objc_sel_name_nonatomicWeak
	.addrsig_sym ".objc_selector_nonatomicWeak_160:8"
	.addrsig_sym ".objc_sel_name_setNonatomicWeak:"
	.addrsig_sym ".objc_selector_setNonatomicWeak:_v240:816"
	.addrsig_sym .objc_sel_name_atomicRetain
	.addrsig_sym ".objc_selector_atomicRetain_160:8"
	.addrsig_sym ".objc_sel_name_setAtomicRetain:"
	.addrsig_sym ".objc_selector_setAtomicRetain:_v240:816"
	.addrsig_sym .objc_sel_name_assignObj
	.addrsig_sym ".objc_selector_assignObj_160:8"
	.addrsig_sym ".objc_sel_name_setAssignObj:"
	.addrsig_sym ".objc_selector_setAssignObj:_v240:816"
	.addrsig_sym .objc_sel_name_unsafeObj
	.addrsig_sym ".objc_selector_unsafeObj_160:8"
	.addrsig_sym ".objc_sel_name_setUnsafeObj:"
	.addrsig_sym ".objc_selector_setUnsafeObj:_v240:816"
	.addrsig_sym .objc_sel_name_readOnly
	.addrsig_sym ".objc_selector_readOnly_160:8"
	.addrsig_sym .objc_sel_name_atomicPoint
	.addrsig_sym ".objc_sel_types_{?=dd}160:8"
	.addrsig_sym ".objc_selector_atomicPoint_{?=dd}160:8"
	.addrsig_sym ".objc_sel_name_setAtomicPoint:"
	.addrsig_sym ".objc_sel_types_v320:8{?=dd}16"
	.addrsig_sym ".objc_selector_setAtomicPoint:_v320:8{?=dd}16"
	.addrsig_sym .objc_sel_name_nonatomicPoint
	.addrsig_sym ".objc_selector_nonatomicPoint_{?=dd}160:8"
	.addrsig_sym ".objc_sel_name_setNonatomicPoint:"
	.addrsig_sym ".objc_selector_setNonatomicPoint:_v320:8{?=dd}16"
	.addrsig_sym .objc_sel_name_atomicTiny
	.addrsig_sym ".objc_sel_types_{?=[3C]}160:8"
	.addrsig_sym ".objc_selector_atomicTiny_{?=[3C]}160:8"
	.addrsig_sym ".objc_sel_name_setAtomicTiny:"
	.addrsig_sym ".objc_sel_types_v190:8{?=[3C]}16"
	.addrsig_sym ".objc_selector_setAtomicTiny:_v190:8{?=[3C]}16"
	.addrsig_sym .objc_sel_name_atomicDouble
	.addrsig_sym ".objc_sel_types_d160:8"
	.addrsig_sym ".objc_selector_atomicDouble_d160:8"
	.addrsig_sym ".objc_sel_name_setAtomicDouble:"
	.addrsig_sym ".objc_sel_types_v240:8d16"
	.addrsig_sym ".objc_selector_setAtomicDouble:_v240:8d16"
	.addrsig_sym .objc_sel_name_isOn
	.addrsig_sym ".objc_sel_types_B160:8"
	.addrsig_sym ".objc_selector_isOn_B160:8"
	.addrsig_sym ".objc_sel_name_turn:"
	.addrsig_sym ".objc_sel_types_v200:8B16"
	.addrsig_sym ".objc_selector_turn:_v200:8B16"
	.addrsig_sym .objc_sel_name_.cxx_destruct
	.addrsig_sym ".objc_sel_types_v160:8"
	.addrsig_sym ".objc_selector_.cxx_destruct_v160:8"
	.addrsig_sym .objc_method_list.1
	.addrsig_sym .objc_sel_name_dynamicProp
	.addrsig_sym ".objc_selector_dynamicProp_160:8"
	.addrsig_sym ".objc_sel_name_setDynamicProp:"
	.addrsig_sym ".objc_selector_setDynamicProp:_v240:816"
	.addrsig_sym .objc_property_list.2
	.addrsig_sym ._OBJC_CLASS_Props
	.addrsig_sym ._OBJC_INIT_CLASS_Props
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
