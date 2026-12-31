	.text
	.p2align	2                               // -- Begin function _i_Enc__m_b_c_d_e_f_
	.type	_i_Enc__m_b_c_d_e_f_,@function
_i_Enc__m_b_c_d_e_f_:                   // @_i_Enc__m_b_c_d_e_f_
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #80
	.cfi_def_cfa_offset 80
	str	x0, [sp, #56]
	str	x1, [sp, #48]
	str	w2, [sp, #44]
	str	x3, [sp, #32]
	str	x4, [sp, #24]
	str	x5, [sp, #16]
	str	x6, [sp, #8]
	str	x7, [sp]
	ldr	x8, [sp, #8]
	ldr	q0, [x8]
	str	q0, [sp, #64]
	ldr	d0, [sp, #64]
	ldr	d1, [sp, #72]
	add	sp, sp, #80
	.cfi_def_cfa_offset 0
	ret
.Lfunc_end0:
	.size	_i_Enc__m_b_c_d_e_f_, .Lfunc_end0-_i_Enc__m_b_c_d_e_f_
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _i_Enc__async
	.type	_i_Enc__async,@function
_i_Enc__async:                          // @_i_Enc__async
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #16
	.cfi_def_cfa_offset 16
	str	x0, [sp, #8]
	str	x1, [sp]
	add	sp, sp, #16
	.cfi_def_cfa_offset 0
	ret
.Lfunc_end1:
	.size	_i_Enc__async, .Lfunc_end1-_i_Enc__async
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _i_Enc__inout_in_out_bycopy_byref_
	.type	_i_Enc__inout_in_out_bycopy_byref_,@function
_i_Enc__inout_in_out_bycopy_byref_:     // @_i_Enc__inout_in_out_bycopy_byref_
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #64
	.cfi_def_cfa_offset 64
	str	x0, [sp, #56]
	str	x1, [sp, #48]
	str	x2, [sp, #40]
	str	x3, [sp, #32]
	str	x4, [sp, #24]
	str	x5, [sp, #16]
	str	x6, [sp, #8]
	add	sp, sp, #64
	.cfi_def_cfa_offset 0
	ret
.Lfunc_end2:
	.size	_i_Enc__inout_in_out_bycopy_byref_, .Lfunc_end2-_i_Enc__inout_in_out_bycopy_byref_
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _i_Enc__g
	.type	_i_Enc__g,@function
_i_Enc__g:                              // @_i_Enc__g
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #16
	.cfi_def_cfa_offset 16
	str	x0, [sp, #8]
	str	x1, [sp]
	mov	x0, xzr
	add	sp, sp, #16
	.cfi_def_cfa_offset 0
	ret
.Lfunc_end3:
	.size	_i_Enc__g, .Lfunc_end3-_i_Enc__g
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
.Lfunc_end4:
	.size	.objcv2_load_function, .Lfunc_end4-.objcv2_load_function
	.cfi_endproc
                                        // -- End function
	.type	.L__unnamed_1,@object           // @0
	.section	.rodata.str1.1,"aMS",@progbits,1
.L__unnamed_1:
	.asciz	"Enc"
	.size	.L__unnamed_1, 4

	.type	._OBJC_METACLASS_Enc,@object    // @._OBJC_METACLASS_Enc
	.data
	.p2align	3, 0x0
._OBJC_METACLASS_Enc:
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
	.size	._OBJC_METACLASS_Enc, 136

	.type	.L__unnamed_2,@object           // @1
	.section	.rodata.str1.1,"aMS",@progbits,1
.L__unnamed_2:
	.asciz	"c"
	.size	.L__unnamed_2, 2

	.type	.L__unnamed_3,@object           // @2
.L__unnamed_3:
	.asciz	"C"
	.size	.L__unnamed_3, 2

	.type	__objc_ivar_offset_Enc.c.C,@object // @__objc_ivar_offset_Enc.c.C
	.bss
	.globl	__objc_ivar_offset_Enc.c.C
	.p2align	2, 0x0
__objc_ivar_offset_Enc.c.C:
	.word	0                               // 0x0
	.size	__objc_ivar_offset_Enc.c.C, 4

	.type	.L__unnamed_4,@object           // @3
	.section	.rodata.str1.1,"aMS",@progbits,1
.L__unnamed_4:
	.asciz	"uc"
	.size	.L__unnamed_4, 3

	.type	__objc_ivar_offset_Enc.uc.C,@object // @__objc_ivar_offset_Enc.uc.C
	.data
	.globl	__objc_ivar_offset_Enc.uc.C
	.p2align	2, 0x0
__objc_ivar_offset_Enc.uc.C:
	.word	1                               // 0x1
	.size	__objc_ivar_offset_Enc.uc.C, 4

	.type	.L__unnamed_5,@object           // @4
	.section	.rodata.str1.1,"aMS",@progbits,1
.L__unnamed_5:
	.asciz	"s"
	.size	.L__unnamed_5, 2

	.type	__objc_ivar_offset_Enc.s.s,@object // @__objc_ivar_offset_Enc.s.s
	.data
	.globl	__objc_ivar_offset_Enc.s.s
	.p2align	2, 0x0
__objc_ivar_offset_Enc.s.s:
	.word	2                               // 0x2
	.size	__objc_ivar_offset_Enc.s.s, 4

	.type	.L__unnamed_6,@object           // @5
	.section	.rodata.str1.1,"aMS",@progbits,1
.L__unnamed_6:
	.asciz	"us"
	.size	.L__unnamed_6, 3

	.type	.L__unnamed_7,@object           // @6
.L__unnamed_7:
	.asciz	"S"
	.size	.L__unnamed_7, 2

	.type	__objc_ivar_offset_Enc.us.S,@object // @__objc_ivar_offset_Enc.us.S
	.data
	.globl	__objc_ivar_offset_Enc.us.S
	.p2align	2, 0x0
__objc_ivar_offset_Enc.us.S:
	.word	4                               // 0x4
	.size	__objc_ivar_offset_Enc.us.S, 4

	.type	.L__unnamed_8,@object           // @7
	.section	.rodata.str1.1,"aMS",@progbits,1
.L__unnamed_8:
	.asciz	"i"
	.size	.L__unnamed_8, 2

	.type	__objc_ivar_offset_Enc.i.i,@object // @__objc_ivar_offset_Enc.i.i
	.data
	.globl	__objc_ivar_offset_Enc.i.i
	.p2align	2, 0x0
__objc_ivar_offset_Enc.i.i:
	.word	8                               // 0x8
	.size	__objc_ivar_offset_Enc.i.i, 4

	.type	.L__unnamed_9,@object           // @8
	.section	.rodata.str1.1,"aMS",@progbits,1
.L__unnamed_9:
	.asciz	"ui"
	.size	.L__unnamed_9, 3

	.type	.L__unnamed_10,@object          // @9
.L__unnamed_10:
	.asciz	"I"
	.size	.L__unnamed_10, 2

	.type	__objc_ivar_offset_Enc.ui.I,@object // @__objc_ivar_offset_Enc.ui.I
	.data
	.globl	__objc_ivar_offset_Enc.ui.I
	.p2align	2, 0x0
__objc_ivar_offset_Enc.ui.I:
	.word	12                              // 0xc
	.size	__objc_ivar_offset_Enc.ui.I, 4

	.type	.L__unnamed_11,@object          // @10
	.section	.rodata.str1.1,"aMS",@progbits,1
.L__unnamed_11:
	.asciz	"l"
	.size	.L__unnamed_11, 2

	.type	.L__unnamed_12,@object          // @11
.L__unnamed_12:
	.asciz	"q"
	.size	.L__unnamed_12, 2

	.type	__objc_ivar_offset_Enc.l.q,@object // @__objc_ivar_offset_Enc.l.q
	.data
	.globl	__objc_ivar_offset_Enc.l.q
	.p2align	2, 0x0
__objc_ivar_offset_Enc.l.q:
	.word	16                              // 0x10
	.size	__objc_ivar_offset_Enc.l.q, 4

	.type	.L__unnamed_13,@object          // @12
	.section	.rodata.str1.1,"aMS",@progbits,1
.L__unnamed_13:
	.asciz	"ul"
	.size	.L__unnamed_13, 3

	.type	.L__unnamed_14,@object          // @13
.L__unnamed_14:
	.asciz	"Q"
	.size	.L__unnamed_14, 2

	.type	__objc_ivar_offset_Enc.ul.Q,@object // @__objc_ivar_offset_Enc.ul.Q
	.data
	.globl	__objc_ivar_offset_Enc.ul.Q
	.p2align	2, 0x0
__objc_ivar_offset_Enc.ul.Q:
	.word	24                              // 0x18
	.size	__objc_ivar_offset_Enc.ul.Q, 4

	.type	.L__unnamed_15,@object          // @14
	.section	.rodata.str1.1,"aMS",@progbits,1
.L__unnamed_15:
	.asciz	"ll"
	.size	.L__unnamed_15, 3

	.type	__objc_ivar_offset_Enc.ll.q,@object // @__objc_ivar_offset_Enc.ll.q
	.data
	.globl	__objc_ivar_offset_Enc.ll.q
	.p2align	2, 0x0
__objc_ivar_offset_Enc.ll.q:
	.word	32                              // 0x20
	.size	__objc_ivar_offset_Enc.ll.q, 4

	.type	.L__unnamed_16,@object          // @15
	.section	.rodata.str1.1,"aMS",@progbits,1
.L__unnamed_16:
	.asciz	"ull"
	.size	.L__unnamed_16, 4

	.type	__objc_ivar_offset_Enc.ull.Q,@object // @__objc_ivar_offset_Enc.ull.Q
	.data
	.globl	__objc_ivar_offset_Enc.ull.Q
	.p2align	2, 0x0
__objc_ivar_offset_Enc.ull.Q:
	.word	40                              // 0x28
	.size	__objc_ivar_offset_Enc.ull.Q, 4

	.type	.L__unnamed_17,@object          // @16
	.section	.rodata.str1.1,"aMS",@progbits,1
.L__unnamed_17:
	.asciz	"f"
	.size	.L__unnamed_17, 2

	.type	__objc_ivar_offset_Enc.f.f,@object // @__objc_ivar_offset_Enc.f.f
	.data
	.globl	__objc_ivar_offset_Enc.f.f
	.p2align	2, 0x0
__objc_ivar_offset_Enc.f.f:
	.word	48                              // 0x30
	.size	__objc_ivar_offset_Enc.f.f, 4

	.type	.L__unnamed_18,@object          // @17
	.section	.rodata.str1.1,"aMS",@progbits,1
.L__unnamed_18:
	.asciz	"d"
	.size	.L__unnamed_18, 2

	.type	__objc_ivar_offset_Enc.d.d,@object // @__objc_ivar_offset_Enc.d.d
	.data
	.globl	__objc_ivar_offset_Enc.d.d
	.p2align	2, 0x0
__objc_ivar_offset_Enc.d.d:
	.word	56                              // 0x38
	.size	__objc_ivar_offset_Enc.d.d, 4

	.type	.L__unnamed_19,@object          // @18
	.section	.rodata.str1.1,"aMS",@progbits,1
.L__unnamed_19:
	.asciz	"ld"
	.size	.L__unnamed_19, 3

	.type	.L__unnamed_20,@object          // @19
.L__unnamed_20:
	.asciz	"D"
	.size	.L__unnamed_20, 2

	.type	__objc_ivar_offset_Enc.ld.D,@object // @__objc_ivar_offset_Enc.ld.D
	.data
	.globl	__objc_ivar_offset_Enc.ld.D
	.p2align	2, 0x0
__objc_ivar_offset_Enc.ld.D:
	.word	72                              // 0x48
	.size	__objc_ivar_offset_Enc.ld.D, 4

	.type	.L__unnamed_21,@object          // @20
	.section	.rodata.str1.1,"aMS",@progbits,1
.L__unnamed_21:
	.asciz	"b"
	.size	.L__unnamed_21, 2

	.type	.L__unnamed_22,@object          // @21
.L__unnamed_22:
	.asciz	"B"
	.size	.L__unnamed_22, 2

	.type	__objc_ivar_offset_Enc.b.B,@object // @__objc_ivar_offset_Enc.b.B
	.data
	.globl	__objc_ivar_offset_Enc.b.B
	.p2align	2, 0x0
__objc_ivar_offset_Enc.b.B:
	.word	88                              // 0x58
	.size	__objc_ivar_offset_Enc.b.B, 4

	.type	.L__unnamed_23,@object          // @22
	.section	.rodata.str1.1,"aMS",@progbits,1
.L__unnamed_23:
	.asciz	"str"
	.size	.L__unnamed_23, 4

	.type	.L__unnamed_24,@object          // @23
.L__unnamed_24:
	.asciz	"*"
	.size	.L__unnamed_24, 2

	.type	"__objc_ivar_offset_Enc.str.*",@object // @"__objc_ivar_offset_Enc.str.*"
	.data
	.globl	"__objc_ivar_offset_Enc.str.*"
	.p2align	2, 0x0
"__objc_ivar_offset_Enc.str.*":
	.word	96                              // 0x60
	.size	"__objc_ivar_offset_Enc.str.*", 4

	.type	.L__unnamed_25,@object          // @24
	.section	.rodata.str1.1,"aMS",@progbits,1
.L__unnamed_25:
	.asciz	"ptr"
	.size	.L__unnamed_25, 4

	.type	.L__unnamed_26,@object          // @25
.L__unnamed_26:
	.asciz	"^v"
	.size	.L__unnamed_26, 3

	.type	"__objc_ivar_offset_Enc.ptr.^v",@object // @"__objc_ivar_offset_Enc.ptr.^v"
	.data
	.globl	"__objc_ivar_offset_Enc.ptr.^v"
	.p2align	2, 0x0
"__objc_ivar_offset_Enc.ptr.^v":
	.word	104                             // 0x68
	.size	"__objc_ivar_offset_Enc.ptr.^v", 4

	.type	.L__unnamed_27,@object          // @26
	.section	.rodata.str1.1,"aMS",@progbits,1
.L__unnamed_27:
	.asciz	"ip"
	.size	.L__unnamed_27, 3

	.type	.L__unnamed_28,@object          // @27
.L__unnamed_28:
	.asciz	"^i"
	.size	.L__unnamed_28, 3

	.type	"__objc_ivar_offset_Enc.ip.^i",@object // @"__objc_ivar_offset_Enc.ip.^i"
	.data
	.globl	"__objc_ivar_offset_Enc.ip.^i"
	.p2align	2, 0x0
"__objc_ivar_offset_Enc.ip.^i":
	.word	112                             // 0x70
	.size	"__objc_ivar_offset_Enc.ip.^i", 4

	.type	.L__unnamed_29,@object          // @28
	.section	.rodata.str1.1,"aMS",@progbits,1
.L__unnamed_29:
	.asciz	"o"
	.size	.L__unnamed_29, 2

	.type	.L__unnamed_30,@object          // @29
.L__unnamed_30:
	.asciz	"@"
	.size	.L__unnamed_30, 2

	.type	"__objc_ivar_offset_Enc.o.",@object // @"__objc_ivar_offset_Enc.o.\01"
	.data
	.globl	"__objc_ivar_offset_Enc.o."
	.p2align	2, 0x0
"__objc_ivar_offset_Enc.o.":
	.word	120                             // 0x78
	.size	"__objc_ivar_offset_Enc.o.", 4

	.type	.L__unnamed_31,@object          // @30
	.section	.rodata.str1.1,"aMS",@progbits,1
.L__unnamed_31:
	.asciz	"cls"
	.size	.L__unnamed_31, 4

	.type	.L__unnamed_32,@object          // @31
.L__unnamed_32:
	.asciz	"#"
	.size	.L__unnamed_32, 2

	.type	"__objc_ivar_offset_Enc.cls.#",@object // @"__objc_ivar_offset_Enc.cls.#"
	.data
	.globl	"__objc_ivar_offset_Enc.cls.#"
	.p2align	2, 0x0
"__objc_ivar_offset_Enc.cls.#":
	.word	128                             // 0x80
	.size	"__objc_ivar_offset_Enc.cls.#", 4

	.type	.L__unnamed_33,@object          // @32
	.section	.rodata.str1.1,"aMS",@progbits,1
.L__unnamed_33:
	.asciz	"sel"
	.size	.L__unnamed_33, 4

	.type	.L__unnamed_34,@object          // @33
.L__unnamed_34:
	.asciz	":"
	.size	.L__unnamed_34, 2

	.type	"__objc_ivar_offset_Enc.sel.:",@object // @"__objc_ivar_offset_Enc.sel.:"
	.data
	.globl	"__objc_ivar_offset_Enc.sel.:"
	.p2align	2, 0x0
"__objc_ivar_offset_Enc.sel.:":
	.word	136                             // 0x88
	.size	"__objc_ivar_offset_Enc.sel.:", 4

	.type	.L__unnamed_35,@object          // @34
	.section	.rodata.str1.1,"aMS",@progbits,1
.L__unnamed_35:
	.asciz	"pt"
	.size	.L__unnamed_35, 3

	.type	.L__unnamed_36,@object          // @35
.L__unnamed_36:
	.asciz	"{Point=dd}"
	.size	.L__unnamed_36, 11

	.type	"__objc_ivar_offset_Enc.pt.{Point=dd}",@object // @"__objc_ivar_offset_Enc.pt.{Point=dd}"
	.data
	.globl	"__objc_ivar_offset_Enc.pt.{Point=dd}"
	.p2align	2, 0x0
"__objc_ivar_offset_Enc.pt.{Point=dd}":
	.word	144                             // 0x90
	.size	"__objc_ivar_offset_Enc.pt.{Point=dd}", 4

	.type	.L__unnamed_37,@object          // @36
	.section	.rodata.str1.1,"aMS",@progbits,1
.L__unnamed_37:
	.asciz	"u"
	.size	.L__unnamed_37, 2

	.type	.L__unnamed_38,@object          // @37
.L__unnamed_38:
	.asciz	"(U=if)"
	.size	.L__unnamed_38, 7

	.type	"__objc_ivar_offset_Enc.u.(U=if)",@object // @"__objc_ivar_offset_Enc.u.(U=if)"
	.data
	.globl	"__objc_ivar_offset_Enc.u.(U=if)"
	.p2align	2, 0x0
"__objc_ivar_offset_Enc.u.(U=if)":
	.word	160                             // 0xa0
	.size	"__objc_ivar_offset_Enc.u.(U=if)", 4

	.type	.L__unnamed_39,@object          // @38
	.section	.rodata.str1.1,"aMS",@progbits,1
.L__unnamed_39:
	.asciz	"bits"
	.size	.L__unnamed_39, 5

	.type	.L__unnamed_40,@object          // @39
.L__unnamed_40:
	.asciz	"{Bits=b0I3b3I5}"
	.size	.L__unnamed_40, 16

	.type	"__objc_ivar_offset_Enc.bits.{Bits=b0I3b3I5}",@object // @"__objc_ivar_offset_Enc.bits.{Bits=b0I3b3I5}"
	.data
	.globl	"__objc_ivar_offset_Enc.bits.{Bits=b0I3b3I5}"
	.p2align	2, 0x0
"__objc_ivar_offset_Enc.bits.{Bits=b0I3b3I5}":
	.word	164                             // 0xa4
	.size	"__objc_ivar_offset_Enc.bits.{Bits=b0I3b3I5}", 4

	.type	.L__unnamed_41,@object          // @40
	.section	.rodata.str1.1,"aMS",@progbits,1
.L__unnamed_41:
	.asciz	"arr"
	.size	.L__unnamed_41, 4

	.type	.L__unnamed_42,@object          // @41
.L__unnamed_42:
	.asciz	"[4i]"
	.size	.L__unnamed_42, 5

	.type	"__objc_ivar_offset_Enc.arr.[4i]",@object // @"__objc_ivar_offset_Enc.arr.[4i]"
	.data
	.globl	"__objc_ivar_offset_Enc.arr.[4i]"
	.p2align	2, 0x0
"__objc_ivar_offset_Enc.arr.[4i]":
	.word	168                             // 0xa8
	.size	"__objc_ivar_offset_Enc.arr.[4i]", 4

	.type	.L__unnamed_43,@object          // @42
	.section	.rodata.str1.1,"aMS",@progbits,1
.L__unnamed_43:
	.asciz	"blk"
	.size	.L__unnamed_43, 4

	.type	.L__unnamed_44,@object          // @43
.L__unnamed_44:
	.asciz	"@?<v@?>"
	.size	.L__unnamed_44, 8

	.type	"__objc_ivar_offset_Enc.blk.?",@object // @"__objc_ivar_offset_Enc.blk.\01?"
	.data
	.globl	"__objc_ivar_offset_Enc.blk.?"
	.p2align	2, 0x0
"__objc_ivar_offset_Enc.blk.?":
	.word	184                             // 0xb8
	.size	"__objc_ivar_offset_Enc.blk.?", 4

	.type	.L__unnamed_45,@object          // @44
	.section	.rodata.str1.1,"aMS",@progbits,1
.L__unnamed_45:
	.asciz	"typed"
	.size	.L__unnamed_45, 6

	.type	.L__unnamed_46,@object          // @45
.L__unnamed_46:
	.asciz	"@\"Enc\""
	.size	.L__unnamed_46, 7

	.type	"__objc_ivar_offset_Enc.typed.",@object // @"__objc_ivar_offset_Enc.typed.\01"
	.data
	.globl	"__objc_ivar_offset_Enc.typed."
	.p2align	2, 0x0
"__objc_ivar_offset_Enc.typed.":
	.word	192                             // 0xc0
	.size	"__objc_ivar_offset_Enc.typed.", 4

	.type	.L__unnamed_47,@object          // @46
	.section	.rodata.str1.1,"aMS",@progbits,1
.L__unnamed_47:
	.asciz	"cd"
	.size	.L__unnamed_47, 3

	.type	.L__unnamed_48,@object          // @47
.L__unnamed_48:
	.asciz	"jd"
	.size	.L__unnamed_48, 3

	.type	__objc_ivar_offset_Enc.cd.jd,@object // @__objc_ivar_offset_Enc.cd.jd
	.data
	.globl	__objc_ivar_offset_Enc.cd.jd
	.p2align	2, 0x0
__objc_ivar_offset_Enc.cd.jd:
	.word	200                             // 0xc8
	.size	__objc_ivar_offset_Enc.cd.jd, 4

	.type	.L__unnamed_49,@object          // @48
	.section	.rodata.str1.1,"aMS",@progbits,1
.L__unnamed_49:
	.asciz	"i128"
	.size	.L__unnamed_49, 5

	.type	.L__unnamed_50,@object          // @49
.L__unnamed_50:
	.asciz	"t"
	.size	.L__unnamed_50, 2

	.type	__objc_ivar_offset_Enc.i128.t,@object // @__objc_ivar_offset_Enc.i128.t
	.data
	.globl	__objc_ivar_offset_Enc.i128.t
	.p2align	2, 0x0
__objc_ivar_offset_Enc.i128.t:
	.word	216                             // 0xd8
	.size	__objc_ivar_offset_Enc.i128.t, 4

	.type	.L.objc_ivar_list,@object       // @.objc_ivar_list
	.p2align	3, 0x0
.L.objc_ivar_list:
	.word	28                              // 0x1c
	.zero	4
	.xword	32                              // 0x20
	.xword	.L__unnamed_2
	.xword	.L__unnamed_3
	.xword	__objc_ivar_offset_Enc.c.C
	.word	1                               // 0x1
	.word	4                               // 0x4
	.xword	.L__unnamed_4
	.xword	.L__unnamed_3
	.xword	__objc_ivar_offset_Enc.uc.C
	.word	1                               // 0x1
	.word	4                               // 0x4
	.xword	.L__unnamed_5
	.xword	.L__unnamed_5
	.xword	__objc_ivar_offset_Enc.s.s
	.word	2                               // 0x2
	.word	12                              // 0xc
	.xword	.L__unnamed_6
	.xword	.L__unnamed_7
	.xword	__objc_ivar_offset_Enc.us.S
	.word	2                               // 0x2
	.word	12                              // 0xc
	.xword	.L__unnamed_8
	.xword	.L__unnamed_8
	.xword	__objc_ivar_offset_Enc.i.i
	.word	4                               // 0x4
	.word	20                              // 0x14
	.xword	.L__unnamed_9
	.xword	.L__unnamed_10
	.xword	__objc_ivar_offset_Enc.ui.I
	.word	4                               // 0x4
	.word	20                              // 0x14
	.xword	.L__unnamed_11
	.xword	.L__unnamed_12
	.xword	__objc_ivar_offset_Enc.l.q
	.word	8                               // 0x8
	.word	28                              // 0x1c
	.xword	.L__unnamed_13
	.xword	.L__unnamed_14
	.xword	__objc_ivar_offset_Enc.ul.Q
	.word	8                               // 0x8
	.word	28                              // 0x1c
	.xword	.L__unnamed_15
	.xword	.L__unnamed_12
	.xword	__objc_ivar_offset_Enc.ll.q
	.word	8                               // 0x8
	.word	28                              // 0x1c
	.xword	.L__unnamed_16
	.xword	.L__unnamed_14
	.xword	__objc_ivar_offset_Enc.ull.Q
	.word	8                               // 0x8
	.word	28                              // 0x1c
	.xword	.L__unnamed_17
	.xword	.L__unnamed_17
	.xword	__objc_ivar_offset_Enc.f.f
	.word	4                               // 0x4
	.word	20                              // 0x14
	.xword	.L__unnamed_18
	.xword	.L__unnamed_18
	.xword	__objc_ivar_offset_Enc.d.d
	.word	8                               // 0x8
	.word	28                              // 0x1c
	.xword	.L__unnamed_19
	.xword	.L__unnamed_20
	.xword	__objc_ivar_offset_Enc.ld.D
	.word	16                              // 0x10
	.word	36                              // 0x24
	.xword	.L__unnamed_21
	.xword	.L__unnamed_22
	.xword	__objc_ivar_offset_Enc.b.B
	.word	1                               // 0x1
	.word	4                               // 0x4
	.xword	.L__unnamed_23
	.xword	.L__unnamed_24
	.xword	"__objc_ivar_offset_Enc.str.*"
	.word	8                               // 0x8
	.word	28                              // 0x1c
	.xword	.L__unnamed_25
	.xword	.L__unnamed_26
	.xword	"__objc_ivar_offset_Enc.ptr.^v"
	.word	8                               // 0x8
	.word	28                              // 0x1c
	.xword	.L__unnamed_27
	.xword	.L__unnamed_28
	.xword	"__objc_ivar_offset_Enc.ip.^i"
	.word	8                               // 0x8
	.word	28                              // 0x1c
	.xword	.L__unnamed_29
	.xword	.L__unnamed_30
	.xword	"__objc_ivar_offset_Enc.o."
	.word	8                               // 0x8
	.word	28                              // 0x1c
	.xword	.L__unnamed_31
	.xword	.L__unnamed_32
	.xword	"__objc_ivar_offset_Enc.cls.#"
	.word	8                               // 0x8
	.word	28                              // 0x1c
	.xword	.L__unnamed_33
	.xword	.L__unnamed_34
	.xword	"__objc_ivar_offset_Enc.sel.:"
	.word	8                               // 0x8
	.word	28                              // 0x1c
	.xword	.L__unnamed_35
	.xword	.L__unnamed_36
	.xword	"__objc_ivar_offset_Enc.pt.{Point=dd}"
	.word	16                              // 0x10
	.word	28                              // 0x1c
	.xword	.L__unnamed_37
	.xword	.L__unnamed_38
	.xword	"__objc_ivar_offset_Enc.u.(U=if)"
	.word	4                               // 0x4
	.word	20                              // 0x14
	.xword	.L__unnamed_39
	.xword	.L__unnamed_40
	.xword	"__objc_ivar_offset_Enc.bits.{Bits=b0I3b3I5}"
	.word	4                               // 0x4
	.word	20                              // 0x14
	.xword	.L__unnamed_41
	.xword	.L__unnamed_42
	.xword	"__objc_ivar_offset_Enc.arr.[4i]"
	.word	16                              // 0x10
	.word	20                              // 0x14
	.xword	.L__unnamed_43
	.xword	.L__unnamed_44
	.xword	"__objc_ivar_offset_Enc.blk.?"
	.word	8                               // 0x8
	.word	28                              // 0x1c
	.xword	.L__unnamed_45
	.xword	.L__unnamed_46
	.xword	"__objc_ivar_offset_Enc.typed."
	.word	8                               // 0x8
	.word	28                              // 0x1c
	.xword	.L__unnamed_47
	.xword	.L__unnamed_48
	.xword	__objc_ivar_offset_Enc.cd.jd
	.word	16                              // 0x10
	.word	28                              // 0x1c
	.xword	.L__unnamed_49
	.xword	.L__unnamed_50
	.xword	__objc_ivar_offset_Enc.i128.t
	.word	16                              // 0x10
	.word	36                              // 0x24
	.size	.L.objc_ivar_list, 912

	.hidden	".objc_sel_name_m:b:c:d:e:f:"   // @".objc_sel_name_m:b:c:d:e:f:"
	.type	".objc_sel_name_m:b:c:d:e:f:",@object
	.section	".rodata..objc_sel_name_m:b:c:d:e:f:","aG",@progbits,".objc_sel_name_m:b:c:d:e:f:",comdat
	.weak	".objc_sel_name_m:b:c:d:e:f:"
	.p2align	2, 0x0
".objc_sel_name_m:b:c:d:e:f:":
	.asciz	"m:b:c:d:e:f:"
	.size	".objc_sel_name_m:b:c:d:e:f:", 13

	.hidden	".objc_sel_types_{Point=dd}600:8i1620:28*36^{Point=dd}44?52" // @".objc_sel_types_{Point=dd}60\010:8i16\0120:28*36^{Point=dd}44\01?52"
	.type	".objc_sel_types_{Point=dd}600:8i1620:28*36^{Point=dd}44?52",@object
	.section	".rodata..objc_sel_types_{Point=dd}600:8i1620:28*36^{Point=dd}44?52","aG",@progbits,".objc_sel_types_{Point=dd}600:8i1620:28*36^{Point=dd}44?52",comdat
	.weak	".objc_sel_types_{Point=dd}600:8i1620:28*36^{Point=dd}44?52"
	.p2align	4, 0x0
".objc_sel_types_{Point=dd}600:8i1620:28*36^{Point=dd}44?52":
	.asciz	"{Point=dd}60@0:8i16@20:28*36^{Point=dd}44@?52"
	.size	".objc_sel_types_{Point=dd}600:8i1620:28*36^{Point=dd}44?52", 46

	.hidden	".objc_selector_m:b:c:d:e:f:_{Point=dd}600:8i1620:28*36^{Point=dd}44?52" // @".objc_selector_m:b:c:d:e:f:_{Point=dd}60\010:8i16\0120:28*36^{Point=dd}44\01?52"
	.type	".objc_selector_m:b:c:d:e:f:_{Point=dd}600:8i1620:28*36^{Point=dd}44?52",@object
	.section	__objc_selectors,"awG",@progbits,".objc_selector_m:b:c:d:e:f:_{Point=dd}600:8i1620:28*36^{Point=dd}44?52",comdat
	.weak	".objc_selector_m:b:c:d:e:f:_{Point=dd}600:8i1620:28*36^{Point=dd}44?52"
	.p2align	3, 0x0
".objc_selector_m:b:c:d:e:f:_{Point=dd}600:8i1620:28*36^{Point=dd}44?52":
	.xword	".objc_sel_name_m:b:c:d:e:f:"
	.xword	".objc_sel_types_{Point=dd}600:8i1620:28*36^{Point=dd}44?52"
	.size	".objc_selector_m:b:c:d:e:f:_{Point=dd}600:8i1620:28*36^{Point=dd}44?52", 16

	.type	.L__unnamed_51,@object          // @50
	.section	.rodata.str1.1,"aMS",@progbits,1
.L__unnamed_51:
	.asciz	"{Point=dd}60@0:8i16@20:28*36^{Point=dd}44@?<v@?>52"
	.size	.L__unnamed_51, 51

	.hidden	.objc_sel_name_async            // @.objc_sel_name_async
	.type	.objc_sel_name_async,@object
	.section	.rodata..objc_sel_name_async,"aG",@progbits,.objc_sel_name_async,comdat
	.weak	.objc_sel_name_async
	.p2align	2, 0x0
.objc_sel_name_async:
	.asciz	"async"
	.size	.objc_sel_name_async, 6

	.hidden	".objc_sel_types_Vv160:8"       // @".objc_sel_types_Vv16\010:8"
	.type	".objc_sel_types_Vv160:8",@object
	.section	".rodata..objc_sel_types_Vv160:8","aG",@progbits,".objc_sel_types_Vv160:8",comdat
	.weak	".objc_sel_types_Vv160:8"
	.p2align	2, 0x0
".objc_sel_types_Vv160:8":
	.asciz	"Vv16@0:8"
	.size	".objc_sel_types_Vv160:8", 9

	.hidden	".objc_selector_async_Vv160:8"  // @".objc_selector_async_Vv16\010:8"
	.type	".objc_selector_async_Vv160:8",@object
	.section	__objc_selectors,"awG",@progbits,".objc_selector_async_Vv160:8",comdat
	.weak	".objc_selector_async_Vv160:8"
	.p2align	3, 0x0
".objc_selector_async_Vv160:8":
	.xword	.objc_sel_name_async
	.xword	".objc_sel_types_Vv160:8"
	.size	".objc_selector_async_Vv160:8", 16

	.type	.L__unnamed_52,@object          // @51
	.section	.rodata.str1.1,"aMS",@progbits,1
.L__unnamed_52:
	.asciz	"Vv16@0:8"
	.size	.L__unnamed_52, 9

	.hidden	".objc_sel_name_inout:in:out:bycopy:byref:" // @".objc_sel_name_inout:in:out:bycopy:byref:"
	.type	".objc_sel_name_inout:in:out:bycopy:byref:",@object
	.section	".rodata..objc_sel_name_inout:in:out:bycopy:byref:","aG",@progbits,".objc_sel_name_inout:in:out:bycopy:byref:",comdat
	.weak	".objc_sel_name_inout:in:out:bycopy:byref:"
	.p2align	4, 0x0
".objc_sel_name_inout:in:out:bycopy:byref:":
	.asciz	"inout:in:out:bycopy:byref:"
	.size	".objc_sel_name_inout:in:out:bycopy:byref:", 27

	.hidden	".objc_sel_types_v560:8N^i16n^i24o^i32O40R48" // @".objc_sel_types_v56\010:8N^i16n^i24o^i32O\0140R\0148"
	.type	".objc_sel_types_v560:8N^i16n^i24o^i32O40R48",@object
	.section	".rodata..objc_sel_types_v560:8N^i16n^i24o^i32O40R48","aG",@progbits,".objc_sel_types_v560:8N^i16n^i24o^i32O40R48",comdat
	.weak	".objc_sel_types_v560:8N^i16n^i24o^i32O40R48"
	.p2align	4, 0x0
".objc_sel_types_v560:8N^i16n^i24o^i32O40R48":
	.asciz	"v56@0:8N^i16n^i24o^i32O@40R@48"
	.size	".objc_sel_types_v560:8N^i16n^i24o^i32O40R48", 31

	.hidden	".objc_selector_inout:in:out:bycopy:byref:_v560:8N^i16n^i24o^i32O40R48" // @".objc_selector_inout:in:out:bycopy:byref:_v56\010:8N^i16n^i24o^i32O\0140R\0148"
	.type	".objc_selector_inout:in:out:bycopy:byref:_v560:8N^i16n^i24o^i32O40R48",@object
	.section	__objc_selectors,"awG",@progbits,".objc_selector_inout:in:out:bycopy:byref:_v560:8N^i16n^i24o^i32O40R48",comdat
	.weak	".objc_selector_inout:in:out:bycopy:byref:_v560:8N^i16n^i24o^i32O40R48"
	.p2align	3, 0x0
".objc_selector_inout:in:out:bycopy:byref:_v560:8N^i16n^i24o^i32O40R48":
	.xword	".objc_sel_name_inout:in:out:bycopy:byref:"
	.xword	".objc_sel_types_v560:8N^i16n^i24o^i32O40R48"
	.size	".objc_selector_inout:in:out:bycopy:byref:_v560:8N^i16n^i24o^i32O40R48", 16

	.type	.L__unnamed_53,@object          // @52
	.section	.rodata.str1.1,"aMS",@progbits,1
.L__unnamed_53:
	.asciz	"v56@0:8N^i16n^i24o^i32O@40R@48"
	.size	.L__unnamed_53, 31

	.hidden	.objc_sel_name_g                // @.objc_sel_name_g
	.type	.objc_sel_name_g,@object
	.section	.rodata..objc_sel_name_g,"aG",@progbits,.objc_sel_name_g,comdat
	.weak	.objc_sel_name_g
	.p2align	2, 0x0
.objc_sel_name_g:
	.asciz	"g"
	.size	.objc_sel_name_g, 2

	.hidden	".objc_sel_types_160:8"         // @".objc_sel_types_\0116\010:8"
	.type	".objc_sel_types_160:8",@object
	.section	".rodata..objc_sel_types_160:8","aG",@progbits,".objc_sel_types_160:8",comdat
	.weak	".objc_sel_types_160:8"
	.p2align	2, 0x0
".objc_sel_types_160:8":
	.asciz	"@16@0:8"
	.size	".objc_sel_types_160:8", 8

	.hidden	".objc_selector_g_160:8"        // @".objc_selector_g_\0116\010:8"
	.type	".objc_selector_g_160:8",@object
	.section	__objc_selectors,"awG",@progbits,".objc_selector_g_160:8",comdat
	.weak	".objc_selector_g_160:8"
	.p2align	3, 0x0
".objc_selector_g_160:8":
	.xword	.objc_sel_name_g
	.xword	".objc_sel_types_160:8"
	.size	".objc_selector_g_160:8", 16

	.type	.L__unnamed_54,@object          // @53
	.section	.rodata.str1.1,"aMS",@progbits,1
.L__unnamed_54:
	.asciz	"@16@0:8"
	.size	.L__unnamed_54, 8

	.type	.objc_method_list,@object       // @.objc_method_list
	.data
	.p2align	3, 0x0
.objc_method_list:
	.xword	0
	.word	4                               // 0x4
	.zero	4
	.xword	24                              // 0x18
	.xword	_i_Enc__m_b_c_d_e_f_
	.xword	".objc_selector_m:b:c:d:e:f:_{Point=dd}600:8i1620:28*36^{Point=dd}44?52"
	.xword	.L__unnamed_51
	.xword	_i_Enc__async
	.xword	".objc_selector_async_Vv160:8"
	.xword	.L__unnamed_52
	.xword	_i_Enc__inout_in_out_bycopy_byref_
	.xword	".objc_selector_inout:in:out:bycopy:byref:_v560:8N^i16n^i24o^i32O40R48"
	.xword	.L__unnamed_53
	.xword	_i_Enc__g
	.xword	".objc_selector_g_160:8"
	.xword	.L__unnamed_54
	.size	.objc_method_list, 120

	.type	.L__unnamed_55,@object          // @54
	.section	.rodata.str1.1,"aMS",@progbits,1
.L__unnamed_55:
	.asciz	"prop"
	.size	.L__unnamed_55, 5

	.type	.L__unnamed_56,@object          // @55
.L__unnamed_56:
	.asciz	"T@,R,C,N,Gg"
	.size	.L__unnamed_56, 12

	.type	.objc_property_list,@object     // @.objc_property_list
	.data
	.p2align	3, 0x0
.objc_property_list:
	.word	1                               // 0x1
	.word	40                              // 0x28
	.xword	0
	.xword	.L__unnamed_55
	.xword	.L__unnamed_56
	.xword	.L__unnamed_30
	.xword	".objc_selector_g_160:8"
	.xword	0
	.size	.objc_property_list, 56

	.type	._OBJC_CLASS_Enc,@object        // @._OBJC_CLASS_Enc
	.globl	._OBJC_CLASS_Enc
	.p2align	3, 0x0
._OBJC_CLASS_Enc:
	.xword	._OBJC_METACLASS_Enc
	.xword	._OBJC_CLASS_Object
	.xword	.L__unnamed_1
	.xword	0                               // 0x0
	.xword	0                               // 0x0
	.xword	-232                            // 0xffffffffffffff18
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
	.xword	.objc_property_list
	.size	._OBJC_CLASS_Enc, 136

	.type	._OBJC_REF_CLASS_Enc,@object    // @._OBJC_REF_CLASS_Enc
	.section	__objc_class_refs,"aw",@progbits
	.globl	._OBJC_REF_CLASS_Enc
	.p2align	3, 0x0
._OBJC_REF_CLASS_Enc:
	.xword	._OBJC_CLASS_Enc
	.size	._OBJC_REF_CLASS_Enc, 8

	.type	._OBJC_INIT_CLASS_Enc,@object   // @._OBJC_INIT_CLASS_Enc
	.section	__objc_classes,"awR",@progbits,unique,1
	.globl	._OBJC_INIT_CLASS_Enc
	.p2align	3, 0x0
._OBJC_INIT_CLASS_Enc:
	.xword	._OBJC_CLASS_Enc
	.size	._OBJC_INIT_CLASS_Enc, 8

	.type	.L.str,@object                  // @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"v"
	.size	.L.str, 2

	.type	.L.str.1,@object                // @.str.1
.L.str.1:
	.asciz	"@?"
	.size	.L.str.1, 3

	.type	.L.str.2,@object                // @.str.2
.L.str.2:
	.asciz	"r^i"
	.size	.L.str.2, 4

	.type	.L.str.3,@object                // @.str.3
.L.str.3:
	.asciz	"^{Point=dd}"
	.size	.L.str.3, 12

	.type	t_encodings,@object             // @t_encodings
	.data
	.globl	t_encodings
	.p2align	3, 0x0
t_encodings:
	.xword	.L__unnamed_3
	.xword	.L__unnamed_3
	.xword	.L__unnamed_5
	.xword	.L__unnamed_8
	.xword	.L__unnamed_12
	.xword	.L__unnamed_12
	.xword	.L__unnamed_14
	.xword	.L__unnamed_17
	.xword	.L__unnamed_18
	.xword	.L__unnamed_20
	.xword	.L__unnamed_22
	.xword	.L.str
	.xword	.L__unnamed_24
	.xword	.L__unnamed_26
	.xword	.L__unnamed_30
	.xword	.L__unnamed_32
	.xword	.L__unnamed_34
	.xword	.L__unnamed_30
	.xword	.L__unnamed_36
	.xword	.L__unnamed_38
	.xword	.L__unnamed_40
	.xword	.L__unnamed_42
	.xword	.L.str.1
	.xword	.L.str.2
	.xword	.L__unnamed_48
	.xword	.L.str.3
	.xword	.L__unnamed_50
	.size	t_encodings, 216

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
	.addrsig_sym _i_Enc__m_b_c_d_e_f_
	.addrsig_sym _i_Enc__async
	.addrsig_sym _i_Enc__inout_in_out_bycopy_byref_
	.addrsig_sym _i_Enc__g
	.addrsig_sym .objcv2_load_function
	.addrsig_sym __objc_load
	.addrsig_sym ._OBJC_METACLASS_Enc
	.addrsig_sym ._OBJC_CLASS_Object
	.addrsig_sym __objc_ivar_offset_Enc.c.C
	.addrsig_sym __objc_ivar_offset_Enc.uc.C
	.addrsig_sym __objc_ivar_offset_Enc.s.s
	.addrsig_sym __objc_ivar_offset_Enc.us.S
	.addrsig_sym __objc_ivar_offset_Enc.i.i
	.addrsig_sym __objc_ivar_offset_Enc.ui.I
	.addrsig_sym __objc_ivar_offset_Enc.l.q
	.addrsig_sym __objc_ivar_offset_Enc.ul.Q
	.addrsig_sym __objc_ivar_offset_Enc.ll.q
	.addrsig_sym __objc_ivar_offset_Enc.ull.Q
	.addrsig_sym __objc_ivar_offset_Enc.f.f
	.addrsig_sym __objc_ivar_offset_Enc.d.d
	.addrsig_sym __objc_ivar_offset_Enc.ld.D
	.addrsig_sym __objc_ivar_offset_Enc.b.B
	.addrsig_sym "__objc_ivar_offset_Enc.str.*"
	.addrsig_sym "__objc_ivar_offset_Enc.ptr.^v"
	.addrsig_sym "__objc_ivar_offset_Enc.ip.^i"
	.addrsig_sym "__objc_ivar_offset_Enc.o."
	.addrsig_sym "__objc_ivar_offset_Enc.cls.#"
	.addrsig_sym "__objc_ivar_offset_Enc.sel.:"
	.addrsig_sym "__objc_ivar_offset_Enc.pt.{Point=dd}"
	.addrsig_sym "__objc_ivar_offset_Enc.u.(U=if)"
	.addrsig_sym "__objc_ivar_offset_Enc.bits.{Bits=b0I3b3I5}"
	.addrsig_sym "__objc_ivar_offset_Enc.arr.[4i]"
	.addrsig_sym "__objc_ivar_offset_Enc.blk.?"
	.addrsig_sym "__objc_ivar_offset_Enc.typed."
	.addrsig_sym __objc_ivar_offset_Enc.cd.jd
	.addrsig_sym __objc_ivar_offset_Enc.i128.t
	.addrsig_sym .L.objc_ivar_list
	.addrsig_sym ".objc_sel_name_m:b:c:d:e:f:"
	.addrsig_sym ".objc_sel_types_{Point=dd}600:8i1620:28*36^{Point=dd}44?52"
	.addrsig_sym ".objc_selector_m:b:c:d:e:f:_{Point=dd}600:8i1620:28*36^{Point=dd}44?52"
	.addrsig_sym .objc_sel_name_async
	.addrsig_sym ".objc_sel_types_Vv160:8"
	.addrsig_sym ".objc_selector_async_Vv160:8"
	.addrsig_sym ".objc_sel_name_inout:in:out:bycopy:byref:"
	.addrsig_sym ".objc_sel_types_v560:8N^i16n^i24o^i32O40R48"
	.addrsig_sym ".objc_selector_inout:in:out:bycopy:byref:_v560:8N^i16n^i24o^i32O40R48"
	.addrsig_sym .objc_sel_name_g
	.addrsig_sym ".objc_sel_types_160:8"
	.addrsig_sym ".objc_selector_g_160:8"
	.addrsig_sym .objc_method_list
	.addrsig_sym .objc_property_list
	.addrsig_sym ._OBJC_CLASS_Enc
	.addrsig_sym ._OBJC_INIT_CLASS_Enc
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
