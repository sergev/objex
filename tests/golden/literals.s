	.text
	.globl	t_short                         // -- Begin function t_short
	.p2align	2
	.type	t_short,@function
t_short:                                // @t_short
	.cfi_startproc
// %bb.0:
	mov	x0, #20                         // =0x14
	movk	x0, #53668, lsl #48
	ret
.Lfunc_end0:
	.size	t_short, .Lfunc_end0-t_short
	.cfi_endproc
                                        // -- End function
	.globl	t_eight                         // -- Begin function t_eight
	.p2align	2
	.type	t_eight,@function
t_eight:                                // @t_eight
	.cfi_startproc
// %bb.0:
	mov	x0, #59460                      // =0xe844
	movk	x0, #47539, lsl #16
	movk	x0, #7756, lsl #32
	movk	x0, #50059, lsl #48
	ret
.Lfunc_end1:
	.size	t_eight, .Lfunc_end1-t_eight
	.cfi_endproc
                                        // -- End function
	.globl	t_nine                          // -- Begin function t_nine
	.p2align	2
	.type	t_nine,@function
t_nine:                                 // @t_nine
	.cfi_startproc
// %bb.0:
	adrp	x0, .objc_str_abcdefghi
	add	x0, x0, :lo12:.objc_str_abcdefghi
	ret
.Lfunc_end2:
	.size	t_nine, .Lfunc_end2-t_nine
	.cfi_endproc
                                        // -- End function
	.globl	t_long                          // -- Begin function t_long
	.p2align	2
	.type	t_long,@function
t_long:                                 // @t_long
	.cfi_startproc
// %bb.0:
	adrp	x0, .objc_str_a_longer_constant_string
	add	x0, x0, :lo12:.objc_str_a_longer_constant_string
	ret
.Lfunc_end3:
	.size	t_long, .Lfunc_end3-t_long
	.cfi_endproc
                                        // -- End function
	.globl	t_utf                           // -- Begin function t_utf
	.p2align	2
	.type	t_utf,@function
t_utf:                                  // @t_utf
	.cfi_startproc
// %bb.0:
	adrp	x0, .L.objc_string
	add	x0, x0, :lo12:.L.objc_string
	ret
.Lfunc_end4:
	.size	t_utf, .Lfunc_end4-t_utf
	.cfi_endproc
                                        // -- End function
	.globl	t_same                          // -- Begin function t_same
	.p2align	2
	.type	t_same,@function
t_same:                                 // @t_same
	.cfi_startproc
// %bb.0:
	adrp	x0, .objc_str_a_longer_constant_string
	add	x0, x0, :lo12:.objc_str_a_longer_constant_string
	ret
.Lfunc_end5:
	.size	t_same, .Lfunc_end5-t_same
	.cfi_endproc
                                        // -- End function
	.globl	t_numbers                       // -- Begin function t_numbers
	.p2align	2
	.type	t_numbers,@function
t_numbers:                              // @t_numbers
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #48
	.cfi_def_cfa_offset 48
	stp	x29, x30, [sp, #32]             // 16-byte Folded Spill
	add	x29, sp, #32
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	adrp	x8, :got:._OBJC_REF_CLASS_NSNumber
	ldr	x8, [x8, :got_lo12:._OBJC_REF_CLASS_NSNumber]
	str	x8, [sp, #16]                   // 8-byte Folded Spill
	ldr	x0, [x8]
	adrp	x1, ".objc_selector_numberWithUnsignedChar:_200:8C16"
	add	x1, x1, :lo12:".objc_selector_numberWithUnsignedChar:_200:8C16"
	mov	w2, #99                         // =0x63
	bl	objc_msgSend
	bl	t_use
	ldr	x8, [sp, #16]                   // 8-byte Folded Reload
	ldr	x0, [x8]
	adrp	x1, ".objc_selector_numberWithInt:_200:8i16"
	add	x1, x1, :lo12:".objc_selector_numberWithInt:_200:8i16"
	mov	w2, #42                         // =0x2a
	str	w2, [sp, #4]                    // 4-byte Folded Spill
	bl	objc_msgSend
	bl	t_use
	ldr	w2, [sp, #4]                    // 4-byte Folded Reload
	ldr	x8, [sp, #16]                   // 8-byte Folded Reload
	ldr	x0, [x8]
	adrp	x1, ".objc_selector_numberWithUnsignedInt:_200:8I16"
	add	x1, x1, :lo12:".objc_selector_numberWithUnsignedInt:_200:8I16"
	bl	objc_msgSend
	bl	t_use
	ldr	x8, [sp, #16]                   // 8-byte Folded Reload
	ldr	x0, [x8]
	adrp	x1, ".objc_selector_numberWithLong:_240:8q16"
	add	x1, x1, :lo12:".objc_selector_numberWithLong:_240:8q16"
	mov	x2, #42                         // =0x2a
	str	x2, [sp, #8]                    // 8-byte Folded Spill
	bl	objc_msgSend
	bl	t_use
	ldr	x2, [sp, #8]                    // 8-byte Folded Reload
	ldr	x8, [sp, #16]                   // 8-byte Folded Reload
	ldr	x0, [x8]
	adrp	x1, ".objc_selector_numberWithUnsignedLong:_240:8Q16"
	add	x1, x1, :lo12:".objc_selector_numberWithUnsignedLong:_240:8Q16"
	bl	objc_msgSend
	bl	t_use
	ldr	x2, [sp, #8]                    // 8-byte Folded Reload
	ldr	x8, [sp, #16]                   // 8-byte Folded Reload
	ldr	x0, [x8]
	adrp	x1, ".objc_selector_numberWithLongLong:_240:8q16"
	add	x1, x1, :lo12:".objc_selector_numberWithLongLong:_240:8q16"
	bl	objc_msgSend
	bl	t_use
	ldr	x2, [sp, #8]                    // 8-byte Folded Reload
	ldr	x8, [sp, #16]                   // 8-byte Folded Reload
	ldr	x0, [x8]
	adrp	x1, ".objc_selector_numberWithUnsignedLongLong:_240:8Q16"
	add	x1, x1, :lo12:".objc_selector_numberWithUnsignedLongLong:_240:8Q16"
	bl	objc_msgSend
	bl	t_use
	ldr	x8, [sp, #16]                   // 8-byte Folded Reload
	ldr	x0, [x8]
	adrp	x1, ".objc_selector_numberWithFloat:_200:8f16"
	add	x1, x1, :lo12:".objc_selector_numberWithFloat:_200:8f16"
	fmov	s0, #1.50000000
	bl	objc_msgSend
	bl	t_use
	ldr	x8, [sp, #16]                   // 8-byte Folded Reload
	ldr	x0, [x8]
	adrp	x1, ".objc_selector_numberWithDouble:_240:8d16"
	add	x1, x1, :lo12:".objc_selector_numberWithDouble:_240:8d16"
	fmov	d0, #2.50000000
	bl	objc_msgSend
	bl	t_use
	ldr	x8, [sp, #16]                   // 8-byte Folded Reload
	ldr	x0, [x8]
	adrp	x1, ".objc_selector_numberWithBool:_200:8B16"
	add	x1, x1, :lo12:".objc_selector_numberWithBool:_200:8B16"
	stur	x1, [x29, #-8]                  // 8-byte Folded Spill
	mov	w8, #1                          // =0x1
	and	w2, w8, #0x1
	bl	objc_msgSend
	bl	t_use
	ldr	x8, [sp, #16]                   // 8-byte Folded Reload
	ldur	x1, [x29, #-8]                  // 8-byte Folded Reload
	ldr	x0, [x8]
	mov	w8, wzr
	and	w2, w8, #0x1
	bl	objc_msgSend
	.cfi_def_cfa wsp, 48
	ldp	x29, x30, [sp, #32]             // 16-byte Folded Reload
	add	sp, sp, #48
	.cfi_def_cfa_offset 0
	.cfi_restore w30
	.cfi_restore w29
	ret
.Lfunc_end6:
	.size	t_numbers, .Lfunc_end6-t_numbers
	.cfi_endproc
                                        // -- End function
	.globl	t_boxed                         // -- Begin function t_boxed
	.p2align	2
	.type	t_boxed,@function
t_boxed:                                // @t_boxed
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #64
	.cfi_def_cfa_offset 64
	stp	x29, x30, [sp, #48]             // 16-byte Folded Spill
	add	x29, sp, #48
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	stur	d0, [x29, #-16]
	stur	d1, [x29, #-8]
	stur	w0, [x29, #-20]
	str	x1, [sp, #16]
	adrp	x8, :got:._OBJC_REF_CLASS_NSNumber
	ldr	x8, [x8, :got_lo12:._OBJC_REF_CLASS_NSNumber]
	ldr	x0, [x8]
	ldur	w8, [x29, #-20]
	add	w2, w8, #1
	adrp	x1, ".objc_selector_numberWithInt:_200:8i16"
	add	x1, x1, :lo12:".objc_selector_numberWithInt:_200:8i16"
	bl	objc_msgSend
	bl	t_use
	adrp	x8, :got:._OBJC_REF_CLASS_NSString
	ldr	x8, [x8, :got_lo12:._OBJC_REF_CLASS_NSString]
	ldr	x0, [x8]
	ldr	x2, [sp, #16]
	adrp	x1, ".objc_selector_stringWithUTF8String:_240:8r*16"
	add	x1, x1, :lo12:".objc_selector_stringWithUTF8String:_240:8r*16"
	bl	objc_msgSend
	bl	t_use
	adrp	x8, :got:._OBJC_REF_CLASS_NSValue
	ldr	x8, [x8, :got_lo12:._OBJC_REF_CLASS_NSValue]
	ldr	x0, [x8]
	ldur	q0, [x29, #-16]
	mov	x2, sp
	str	q0, [sp]
	adrp	x1, ".objc_selector_valueWithBytes:objCType:_320:8r^v16r*24"
	add	x1, x1, :lo12:".objc_selector_valueWithBytes:objCType:_320:8r^v16r*24"
	adrp	x3, .L.str.1
	add	x3, x3, :lo12:.L.str.1
	bl	objc_msgSend
	.cfi_def_cfa wsp, 64
	ldp	x29, x30, [sp, #48]             // 16-byte Folded Reload
	add	sp, sp, #64
	.cfi_def_cfa_offset 0
	.cfi_restore w30
	.cfi_restore w29
	ret
.Lfunc_end7:
	.size	t_boxed, .Lfunc_end7-t_boxed
	.cfi_endproc
                                        // -- End function
	.globl	t_array                         // -- Begin function t_array
	.p2align	2
	.type	t_array,@function
t_array:                                // @t_array
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #64
	.cfi_def_cfa_offset 64
	stp	x29, x30, [sp, #48]             // 16-byte Folded Spill
	add	x29, sp, #48
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	stur	x0, [x29, #-8]
	stur	x1, [x29, #-16]
	ldur	x8, [x29, #-8]
	add	x2, sp, #8
	str	x8, [sp, #8]
	ldur	x8, [x29, #-16]
	str	x8, [sp, #16]
	mov	x8, #12                         // =0xc
	movk	x8, #50688, lsl #48
	str	x8, [sp, #24]
	adrp	x8, :got:._OBJC_REF_CLASS_NSArray
	ldr	x8, [x8, :got_lo12:._OBJC_REF_CLASS_NSArray]
	ldr	x0, [x8]
	adrp	x1, ".objc_selector_arrayWithObjects:count:_320:8r^16Q24"
	add	x1, x1, :lo12:".objc_selector_arrayWithObjects:count:_320:8r^16Q24"
	mov	x3, #3                          // =0x3
	bl	objc_msgSend
	.cfi_def_cfa wsp, 64
	ldp	x29, x30, [sp, #48]             // 16-byte Folded Reload
	add	sp, sp, #64
	.cfi_def_cfa_offset 0
	.cfi_restore w30
	.cfi_restore w29
	ret
.Lfunc_end8:
	.size	t_array, .Lfunc_end8-t_array
	.cfi_endproc
                                        // -- End function
	.globl	t_dict                          // -- Begin function t_dict
	.p2align	2
	.type	t_dict,@function
t_dict:                                 // @t_dict
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #80
	.cfi_def_cfa_offset 80
	stp	x29, x30, [sp, #64]             // 16-byte Folded Spill
	add	x29, sp, #64
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	stur	x0, [x29, #-8]
	stur	x1, [x29, #-16]
	ldur	x8, [x29, #-8]
	add	x9, sp, #16
	str	x9, [sp, #8]                    // 8-byte Folded Spill
	str	x8, [sp, #16]
	ldur	x8, [x29, #-16]
	add	x9, sp, #32
	str	x9, [sp]                        // 8-byte Folded Spill
	str	x8, [sp, #32]
	mov	x8, #28                         // =0x1c
	movk	x8, #51200, lsl #32
	movk	x8, #55191, lsl #48
	str	x8, [sp, #24]
	adrp	x8, :got:._OBJC_REF_CLASS_NSNumber
	ldr	x8, [x8, :got_lo12:._OBJC_REF_CLASS_NSNumber]
	ldr	x0, [x8]
	adrp	x1, ".objc_selector_numberWithInt:_200:8i16"
	add	x1, x1, :lo12:".objc_selector_numberWithInt:_200:8i16"
	mov	w2, #1                          // =0x1
	bl	objc_msgSend
	ldr	x2, [sp]                        // 8-byte Folded Reload
	ldr	x3, [sp, #8]                    // 8-byte Folded Reload
	str	x0, [sp, #40]
	adrp	x8, :got:._OBJC_REF_CLASS_NSDictionary
	ldr	x8, [x8, :got_lo12:._OBJC_REF_CLASS_NSDictionary]
	ldr	x0, [x8]
	adrp	x1, ".objc_selector_dictionaryWithObjects:forKeys:count:_400:8r^16r^24Q32"
	add	x1, x1, :lo12:".objc_selector_dictionaryWithObjects:forKeys:count:_400:8r^16r^24Q32"
	mov	x4, #2                          // =0x2
	bl	objc_msgSend
	.cfi_def_cfa wsp, 80
	ldp	x29, x30, [sp, #64]             // 16-byte Folded Reload
	add	sp, sp, #80
	.cfi_def_cfa_offset 0
	.cfi_restore w30
	.cfi_restore w29
	ret
.Lfunc_end9:
	.size	t_dict, .Lfunc_end9-t_dict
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
	.type	.L__unnamed_1,@object           // @0
	.section	.rodata.str1.1,"aMS",@progbits,1
.L__unnamed_1:
	.asciz	"abcdefghi"
	.size	.L__unnamed_1, 10

	.hidden	.objc_str_abcdefghi             // @.objc_str_abcdefghi
	.type	.objc_str_abcdefghi,@object
	.section	__objc_constant_string,"awG",@progbits,.objc_str_abcdefghi,comdat
	.weak	.objc_str_abcdefghi
	.p2align	3, 0x0
.objc_str_abcdefghi:
	.xword	._OBJC_CLASS_NSConstantString
	.word	0                               // 0x0
	.word	9                               // 0x9
	.word	9                               // 0x9
	.word	0                               // 0x0
	.xword	.L__unnamed_1
	.size	.objc_str_abcdefghi, 32

	.type	.L__unnamed_2,@object           // @1
	.section	.rodata.str1.1,"aMS",@progbits,1
.L__unnamed_2:
	.asciz	"a longer constant string"
	.size	.L__unnamed_2, 25

	.hidden	.objc_str_a_longer_constant_string // @.objc_str_a_longer_constant_string
	.type	.objc_str_a_longer_constant_string,@object
	.section	__objc_constant_string,"awG",@progbits,.objc_str_a_longer_constant_string,comdat
	.weak	.objc_str_a_longer_constant_string
	.p2align	3, 0x0
.objc_str_a_longer_constant_string:
	.xword	._OBJC_CLASS_NSConstantString
	.word	0                               // 0x0
	.word	24                              // 0x18
	.word	24                              // 0x18
	.word	0                               // 0x0
	.xword	.L__unnamed_2
	.size	.objc_str_a_longer_constant_string, 32

	.type	.L.str,@object                  // @.str
	.section	.rodata.str2.4,"aMS",@progbits,2
	.p2align	2, 0x0
.L.str:
	.hword	960                             // 0x3c0
	.hword	8776                            // 0x2248
	.hword	51                              // 0x33
	.hword	46                              // 0x2e
	.hword	49                              // 0x31
	.hword	52                              // 0x34
	.hword	0                               // 0x0
	.size	.L.str, 14

	.type	.L.objc_string,@object          // @.objc_string
	.section	__objc_constant_string,"aw",@progbits,unique,1
	.p2align	3, 0x0
.L.objc_string:
	.xword	._OBJC_CLASS_NSConstantString
	.word	2                               // 0x2
	.word	6                               // 0x6
	.word	12                              // 0xc
	.word	0                               // 0x0
	.xword	.L.str
	.size	.L.objc_string, 32

	.hidden	".objc_sel_name_numberWithUnsignedChar:" // @".objc_sel_name_numberWithUnsignedChar:"
	.type	".objc_sel_name_numberWithUnsignedChar:",@object
	.section	".rodata..objc_sel_name_numberWithUnsignedChar:","aG",@progbits,".objc_sel_name_numberWithUnsignedChar:",comdat
	.weak	".objc_sel_name_numberWithUnsignedChar:"
	.p2align	4, 0x0
".objc_sel_name_numberWithUnsignedChar:":
	.asciz	"numberWithUnsignedChar:"
	.size	".objc_sel_name_numberWithUnsignedChar:", 24

	.hidden	".objc_sel_types_200:8C16"      // @".objc_sel_types_\0120\010:8C16"
	.type	".objc_sel_types_200:8C16",@object
	.section	".rodata..objc_sel_types_200:8C16","aG",@progbits,".objc_sel_types_200:8C16",comdat
	.weak	".objc_sel_types_200:8C16"
	.p2align	2, 0x0
".objc_sel_types_200:8C16":
	.asciz	"@20@0:8C16"
	.size	".objc_sel_types_200:8C16", 11

	.hidden	".objc_selector_numberWithUnsignedChar:_200:8C16" // @".objc_selector_numberWithUnsignedChar:_\0120\010:8C16"
	.type	".objc_selector_numberWithUnsignedChar:_200:8C16",@object
	.section	__objc_selectors,"awG",@progbits,".objc_selector_numberWithUnsignedChar:_200:8C16",comdat
	.weak	".objc_selector_numberWithUnsignedChar:_200:8C16"
	.p2align	3, 0x0
".objc_selector_numberWithUnsignedChar:_200:8C16":
	.xword	".objc_sel_name_numberWithUnsignedChar:"
	.xword	".objc_sel_types_200:8C16"
	.size	".objc_selector_numberWithUnsignedChar:_200:8C16", 16

	.hidden	".objc_sel_name_numberWithInt:" // @".objc_sel_name_numberWithInt:"
	.type	".objc_sel_name_numberWithInt:",@object
	.section	".rodata..objc_sel_name_numberWithInt:","aG",@progbits,".objc_sel_name_numberWithInt:",comdat
	.weak	".objc_sel_name_numberWithInt:"
	.p2align	2, 0x0
".objc_sel_name_numberWithInt:":
	.asciz	"numberWithInt:"
	.size	".objc_sel_name_numberWithInt:", 15

	.hidden	".objc_sel_types_200:8i16"      // @".objc_sel_types_\0120\010:8i16"
	.type	".objc_sel_types_200:8i16",@object
	.section	".rodata..objc_sel_types_200:8i16","aG",@progbits,".objc_sel_types_200:8i16",comdat
	.weak	".objc_sel_types_200:8i16"
	.p2align	2, 0x0
".objc_sel_types_200:8i16":
	.asciz	"@20@0:8i16"
	.size	".objc_sel_types_200:8i16", 11

	.hidden	".objc_selector_numberWithInt:_200:8i16" // @".objc_selector_numberWithInt:_\0120\010:8i16"
	.type	".objc_selector_numberWithInt:_200:8i16",@object
	.section	__objc_selectors,"awG",@progbits,".objc_selector_numberWithInt:_200:8i16",comdat
	.weak	".objc_selector_numberWithInt:_200:8i16"
	.p2align	3, 0x0
".objc_selector_numberWithInt:_200:8i16":
	.xword	".objc_sel_name_numberWithInt:"
	.xword	".objc_sel_types_200:8i16"
	.size	".objc_selector_numberWithInt:_200:8i16", 16

	.hidden	".objc_sel_name_numberWithUnsignedInt:" // @".objc_sel_name_numberWithUnsignedInt:"
	.type	".objc_sel_name_numberWithUnsignedInt:",@object
	.section	".rodata..objc_sel_name_numberWithUnsignedInt:","aG",@progbits,".objc_sel_name_numberWithUnsignedInt:",comdat
	.weak	".objc_sel_name_numberWithUnsignedInt:"
	.p2align	4, 0x0
".objc_sel_name_numberWithUnsignedInt:":
	.asciz	"numberWithUnsignedInt:"
	.size	".objc_sel_name_numberWithUnsignedInt:", 23

	.hidden	".objc_sel_types_200:8I16"      // @".objc_sel_types_\0120\010:8I16"
	.type	".objc_sel_types_200:8I16",@object
	.section	".rodata..objc_sel_types_200:8I16","aG",@progbits,".objc_sel_types_200:8I16",comdat
	.weak	".objc_sel_types_200:8I16"
	.p2align	2, 0x0
".objc_sel_types_200:8I16":
	.asciz	"@20@0:8I16"
	.size	".objc_sel_types_200:8I16", 11

	.hidden	".objc_selector_numberWithUnsignedInt:_200:8I16" // @".objc_selector_numberWithUnsignedInt:_\0120\010:8I16"
	.type	".objc_selector_numberWithUnsignedInt:_200:8I16",@object
	.section	__objc_selectors,"awG",@progbits,".objc_selector_numberWithUnsignedInt:_200:8I16",comdat
	.weak	".objc_selector_numberWithUnsignedInt:_200:8I16"
	.p2align	3, 0x0
".objc_selector_numberWithUnsignedInt:_200:8I16":
	.xword	".objc_sel_name_numberWithUnsignedInt:"
	.xword	".objc_sel_types_200:8I16"
	.size	".objc_selector_numberWithUnsignedInt:_200:8I16", 16

	.hidden	".objc_sel_name_numberWithLong:" // @".objc_sel_name_numberWithLong:"
	.type	".objc_sel_name_numberWithLong:",@object
	.section	".rodata..objc_sel_name_numberWithLong:","aG",@progbits,".objc_sel_name_numberWithLong:",comdat
	.weak	".objc_sel_name_numberWithLong:"
	.p2align	2, 0x0
".objc_sel_name_numberWithLong:":
	.asciz	"numberWithLong:"
	.size	".objc_sel_name_numberWithLong:", 16

	.hidden	".objc_sel_types_240:8q16"      // @".objc_sel_types_\0124\010:8q16"
	.type	".objc_sel_types_240:8q16",@object
	.section	".rodata..objc_sel_types_240:8q16","aG",@progbits,".objc_sel_types_240:8q16",comdat
	.weak	".objc_sel_types_240:8q16"
	.p2align	2, 0x0
".objc_sel_types_240:8q16":
	.asciz	"@24@0:8q16"
	.size	".objc_sel_types_240:8q16", 11

	.hidden	".objc_selector_numberWithLong:_240:8q16" // @".objc_selector_numberWithLong:_\0124\010:8q16"
	.type	".objc_selector_numberWithLong:_240:8q16",@object
	.section	__objc_selectors,"awG",@progbits,".objc_selector_numberWithLong:_240:8q16",comdat
	.weak	".objc_selector_numberWithLong:_240:8q16"
	.p2align	3, 0x0
".objc_selector_numberWithLong:_240:8q16":
	.xword	".objc_sel_name_numberWithLong:"
	.xword	".objc_sel_types_240:8q16"
	.size	".objc_selector_numberWithLong:_240:8q16", 16

	.hidden	".objc_sel_name_numberWithUnsignedLong:" // @".objc_sel_name_numberWithUnsignedLong:"
	.type	".objc_sel_name_numberWithUnsignedLong:",@object
	.section	".rodata..objc_sel_name_numberWithUnsignedLong:","aG",@progbits,".objc_sel_name_numberWithUnsignedLong:",comdat
	.weak	".objc_sel_name_numberWithUnsignedLong:"
	.p2align	4, 0x0
".objc_sel_name_numberWithUnsignedLong:":
	.asciz	"numberWithUnsignedLong:"
	.size	".objc_sel_name_numberWithUnsignedLong:", 24

	.hidden	".objc_sel_types_240:8Q16"      // @".objc_sel_types_\0124\010:8Q16"
	.type	".objc_sel_types_240:8Q16",@object
	.section	".rodata..objc_sel_types_240:8Q16","aG",@progbits,".objc_sel_types_240:8Q16",comdat
	.weak	".objc_sel_types_240:8Q16"
	.p2align	2, 0x0
".objc_sel_types_240:8Q16":
	.asciz	"@24@0:8Q16"
	.size	".objc_sel_types_240:8Q16", 11

	.hidden	".objc_selector_numberWithUnsignedLong:_240:8Q16" // @".objc_selector_numberWithUnsignedLong:_\0124\010:8Q16"
	.type	".objc_selector_numberWithUnsignedLong:_240:8Q16",@object
	.section	__objc_selectors,"awG",@progbits,".objc_selector_numberWithUnsignedLong:_240:8Q16",comdat
	.weak	".objc_selector_numberWithUnsignedLong:_240:8Q16"
	.p2align	3, 0x0
".objc_selector_numberWithUnsignedLong:_240:8Q16":
	.xword	".objc_sel_name_numberWithUnsignedLong:"
	.xword	".objc_sel_types_240:8Q16"
	.size	".objc_selector_numberWithUnsignedLong:_240:8Q16", 16

	.hidden	".objc_sel_name_numberWithLongLong:" // @".objc_sel_name_numberWithLongLong:"
	.type	".objc_sel_name_numberWithLongLong:",@object
	.section	".rodata..objc_sel_name_numberWithLongLong:","aG",@progbits,".objc_sel_name_numberWithLongLong:",comdat
	.weak	".objc_sel_name_numberWithLongLong:"
	.p2align	4, 0x0
".objc_sel_name_numberWithLongLong:":
	.asciz	"numberWithLongLong:"
	.size	".objc_sel_name_numberWithLongLong:", 20

	.hidden	".objc_selector_numberWithLongLong:_240:8q16" // @".objc_selector_numberWithLongLong:_\0124\010:8q16"
	.type	".objc_selector_numberWithLongLong:_240:8q16",@object
	.section	__objc_selectors,"awG",@progbits,".objc_selector_numberWithLongLong:_240:8q16",comdat
	.weak	".objc_selector_numberWithLongLong:_240:8q16"
	.p2align	3, 0x0
".objc_selector_numberWithLongLong:_240:8q16":
	.xword	".objc_sel_name_numberWithLongLong:"
	.xword	".objc_sel_types_240:8q16"
	.size	".objc_selector_numberWithLongLong:_240:8q16", 16

	.hidden	".objc_sel_name_numberWithUnsignedLongLong:" // @".objc_sel_name_numberWithUnsignedLongLong:"
	.type	".objc_sel_name_numberWithUnsignedLongLong:",@object
	.section	".rodata..objc_sel_name_numberWithUnsignedLongLong:","aG",@progbits,".objc_sel_name_numberWithUnsignedLongLong:",comdat
	.weak	".objc_sel_name_numberWithUnsignedLongLong:"
	.p2align	4, 0x0
".objc_sel_name_numberWithUnsignedLongLong:":
	.asciz	"numberWithUnsignedLongLong:"
	.size	".objc_sel_name_numberWithUnsignedLongLong:", 28

	.hidden	".objc_selector_numberWithUnsignedLongLong:_240:8Q16" // @".objc_selector_numberWithUnsignedLongLong:_\0124\010:8Q16"
	.type	".objc_selector_numberWithUnsignedLongLong:_240:8Q16",@object
	.section	__objc_selectors,"awG",@progbits,".objc_selector_numberWithUnsignedLongLong:_240:8Q16",comdat
	.weak	".objc_selector_numberWithUnsignedLongLong:_240:8Q16"
	.p2align	3, 0x0
".objc_selector_numberWithUnsignedLongLong:_240:8Q16":
	.xword	".objc_sel_name_numberWithUnsignedLongLong:"
	.xword	".objc_sel_types_240:8Q16"
	.size	".objc_selector_numberWithUnsignedLongLong:_240:8Q16", 16

	.hidden	".objc_sel_name_numberWithFloat:" // @".objc_sel_name_numberWithFloat:"
	.type	".objc_sel_name_numberWithFloat:",@object
	.section	".rodata..objc_sel_name_numberWithFloat:","aG",@progbits,".objc_sel_name_numberWithFloat:",comdat
	.weak	".objc_sel_name_numberWithFloat:"
	.p2align	4, 0x0
".objc_sel_name_numberWithFloat:":
	.asciz	"numberWithFloat:"
	.size	".objc_sel_name_numberWithFloat:", 17

	.hidden	".objc_sel_types_200:8f16"      // @".objc_sel_types_\0120\010:8f16"
	.type	".objc_sel_types_200:8f16",@object
	.section	".rodata..objc_sel_types_200:8f16","aG",@progbits,".objc_sel_types_200:8f16",comdat
	.weak	".objc_sel_types_200:8f16"
	.p2align	2, 0x0
".objc_sel_types_200:8f16":
	.asciz	"@20@0:8f16"
	.size	".objc_sel_types_200:8f16", 11

	.hidden	".objc_selector_numberWithFloat:_200:8f16" // @".objc_selector_numberWithFloat:_\0120\010:8f16"
	.type	".objc_selector_numberWithFloat:_200:8f16",@object
	.section	__objc_selectors,"awG",@progbits,".objc_selector_numberWithFloat:_200:8f16",comdat
	.weak	".objc_selector_numberWithFloat:_200:8f16"
	.p2align	3, 0x0
".objc_selector_numberWithFloat:_200:8f16":
	.xword	".objc_sel_name_numberWithFloat:"
	.xword	".objc_sel_types_200:8f16"
	.size	".objc_selector_numberWithFloat:_200:8f16", 16

	.hidden	".objc_sel_name_numberWithDouble:" // @".objc_sel_name_numberWithDouble:"
	.type	".objc_sel_name_numberWithDouble:",@object
	.section	".rodata..objc_sel_name_numberWithDouble:","aG",@progbits,".objc_sel_name_numberWithDouble:",comdat
	.weak	".objc_sel_name_numberWithDouble:"
	.p2align	4, 0x0
".objc_sel_name_numberWithDouble:":
	.asciz	"numberWithDouble:"
	.size	".objc_sel_name_numberWithDouble:", 18

	.hidden	".objc_sel_types_240:8d16"      // @".objc_sel_types_\0124\010:8d16"
	.type	".objc_sel_types_240:8d16",@object
	.section	".rodata..objc_sel_types_240:8d16","aG",@progbits,".objc_sel_types_240:8d16",comdat
	.weak	".objc_sel_types_240:8d16"
	.p2align	2, 0x0
".objc_sel_types_240:8d16":
	.asciz	"@24@0:8d16"
	.size	".objc_sel_types_240:8d16", 11

	.hidden	".objc_selector_numberWithDouble:_240:8d16" // @".objc_selector_numberWithDouble:_\0124\010:8d16"
	.type	".objc_selector_numberWithDouble:_240:8d16",@object
	.section	__objc_selectors,"awG",@progbits,".objc_selector_numberWithDouble:_240:8d16",comdat
	.weak	".objc_selector_numberWithDouble:_240:8d16"
	.p2align	3, 0x0
".objc_selector_numberWithDouble:_240:8d16":
	.xword	".objc_sel_name_numberWithDouble:"
	.xword	".objc_sel_types_240:8d16"
	.size	".objc_selector_numberWithDouble:_240:8d16", 16

	.hidden	".objc_sel_name_numberWithBool:" // @".objc_sel_name_numberWithBool:"
	.type	".objc_sel_name_numberWithBool:",@object
	.section	".rodata..objc_sel_name_numberWithBool:","aG",@progbits,".objc_sel_name_numberWithBool:",comdat
	.weak	".objc_sel_name_numberWithBool:"
	.p2align	2, 0x0
".objc_sel_name_numberWithBool:":
	.asciz	"numberWithBool:"
	.size	".objc_sel_name_numberWithBool:", 16

	.hidden	".objc_sel_types_200:8B16"      // @".objc_sel_types_\0120\010:8B16"
	.type	".objc_sel_types_200:8B16",@object
	.section	".rodata..objc_sel_types_200:8B16","aG",@progbits,".objc_sel_types_200:8B16",comdat
	.weak	".objc_sel_types_200:8B16"
	.p2align	2, 0x0
".objc_sel_types_200:8B16":
	.asciz	"@20@0:8B16"
	.size	".objc_sel_types_200:8B16", 11

	.hidden	".objc_selector_numberWithBool:_200:8B16" // @".objc_selector_numberWithBool:_\0120\010:8B16"
	.type	".objc_selector_numberWithBool:_200:8B16",@object
	.section	__objc_selectors,"awG",@progbits,".objc_selector_numberWithBool:_200:8B16",comdat
	.weak	".objc_selector_numberWithBool:_200:8B16"
	.p2align	3, 0x0
".objc_selector_numberWithBool:_200:8B16":
	.xword	".objc_sel_name_numberWithBool:"
	.xword	".objc_sel_types_200:8B16"
	.size	".objc_selector_numberWithBool:_200:8B16", 16

	.hidden	".objc_sel_name_stringWithUTF8String:" // @".objc_sel_name_stringWithUTF8String:"
	.type	".objc_sel_name_stringWithUTF8String:",@object
	.section	".rodata..objc_sel_name_stringWithUTF8String:","aG",@progbits,".objc_sel_name_stringWithUTF8String:",comdat
	.weak	".objc_sel_name_stringWithUTF8String:"
	.p2align	4, 0x0
".objc_sel_name_stringWithUTF8String:":
	.asciz	"stringWithUTF8String:"
	.size	".objc_sel_name_stringWithUTF8String:", 22

	.hidden	".objc_sel_types_240:8r*16"     // @".objc_sel_types_\0124\010:8r*16"
	.type	".objc_sel_types_240:8r*16",@object
	.section	".rodata..objc_sel_types_240:8r*16","aG",@progbits,".objc_sel_types_240:8r*16",comdat
	.weak	".objc_sel_types_240:8r*16"
	.p2align	2, 0x0
".objc_sel_types_240:8r*16":
	.asciz	"@24@0:8r*16"
	.size	".objc_sel_types_240:8r*16", 12

	.hidden	".objc_selector_stringWithUTF8String:_240:8r*16" // @".objc_selector_stringWithUTF8String:_\0124\010:8r*16"
	.type	".objc_selector_stringWithUTF8String:_240:8r*16",@object
	.section	__objc_selectors,"awG",@progbits,".objc_selector_stringWithUTF8String:_240:8r*16",comdat
	.weak	".objc_selector_stringWithUTF8String:_240:8r*16"
	.p2align	3, 0x0
".objc_selector_stringWithUTF8String:_240:8r*16":
	.xword	".objc_sel_name_stringWithUTF8String:"
	.xword	".objc_sel_types_240:8r*16"
	.size	".objc_selector_stringWithUTF8String:_240:8r*16", 16

	.type	.L.str.1,@object                // @.str.1
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.1:
	.asciz	"{?=dd}"
	.size	.L.str.1, 7

	.hidden	".objc_sel_name_valueWithBytes:objCType:" // @".objc_sel_name_valueWithBytes:objCType:"
	.type	".objc_sel_name_valueWithBytes:objCType:",@object
	.section	".rodata..objc_sel_name_valueWithBytes:objCType:","aG",@progbits,".objc_sel_name_valueWithBytes:objCType:",comdat
	.weak	".objc_sel_name_valueWithBytes:objCType:"
	.p2align	4, 0x0
".objc_sel_name_valueWithBytes:objCType:":
	.asciz	"valueWithBytes:objCType:"
	.size	".objc_sel_name_valueWithBytes:objCType:", 25

	.hidden	".objc_sel_types_320:8r^v16r*24" // @".objc_sel_types_\0132\010:8r^v16r*24"
	.type	".objc_sel_types_320:8r^v16r*24",@object
	.section	".rodata..objc_sel_types_320:8r^v16r*24","aG",@progbits,".objc_sel_types_320:8r^v16r*24",comdat
	.weak	".objc_sel_types_320:8r^v16r*24"
	.p2align	4, 0x0
".objc_sel_types_320:8r^v16r*24":
	.asciz	"@32@0:8r^v16r*24"
	.size	".objc_sel_types_320:8r^v16r*24", 17

	.hidden	".objc_selector_valueWithBytes:objCType:_320:8r^v16r*24" // @".objc_selector_valueWithBytes:objCType:_\0132\010:8r^v16r*24"
	.type	".objc_selector_valueWithBytes:objCType:_320:8r^v16r*24",@object
	.section	__objc_selectors,"awG",@progbits,".objc_selector_valueWithBytes:objCType:_320:8r^v16r*24",comdat
	.weak	".objc_selector_valueWithBytes:objCType:_320:8r^v16r*24"
	.p2align	3, 0x0
".objc_selector_valueWithBytes:objCType:_320:8r^v16r*24":
	.xword	".objc_sel_name_valueWithBytes:objCType:"
	.xword	".objc_sel_types_320:8r^v16r*24"
	.size	".objc_selector_valueWithBytes:objCType:_320:8r^v16r*24", 16

	.hidden	".objc_sel_name_arrayWithObjects:count:" // @".objc_sel_name_arrayWithObjects:count:"
	.type	".objc_sel_name_arrayWithObjects:count:",@object
	.section	".rodata..objc_sel_name_arrayWithObjects:count:","aG",@progbits,".objc_sel_name_arrayWithObjects:count:",comdat
	.weak	".objc_sel_name_arrayWithObjects:count:"
	.p2align	4, 0x0
".objc_sel_name_arrayWithObjects:count:":
	.asciz	"arrayWithObjects:count:"
	.size	".objc_sel_name_arrayWithObjects:count:", 24

	.hidden	".objc_sel_types_320:8r^16Q24"  // @".objc_sel_types_\0132\010:8r^\0116Q24"
	.type	".objc_sel_types_320:8r^16Q24",@object
	.section	".rodata..objc_sel_types_320:8r^16Q24","aG",@progbits,".objc_sel_types_320:8r^16Q24",comdat
	.weak	".objc_sel_types_320:8r^16Q24"
	.p2align	2, 0x0
".objc_sel_types_320:8r^16Q24":
	.asciz	"@32@0:8r^@16Q24"
	.size	".objc_sel_types_320:8r^16Q24", 16

	.hidden	".objc_selector_arrayWithObjects:count:_320:8r^16Q24" // @".objc_selector_arrayWithObjects:count:_\0132\010:8r^\0116Q24"
	.type	".objc_selector_arrayWithObjects:count:_320:8r^16Q24",@object
	.section	__objc_selectors,"awG",@progbits,".objc_selector_arrayWithObjects:count:_320:8r^16Q24",comdat
	.weak	".objc_selector_arrayWithObjects:count:_320:8r^16Q24"
	.p2align	3, 0x0
".objc_selector_arrayWithObjects:count:_320:8r^16Q24":
	.xword	".objc_sel_name_arrayWithObjects:count:"
	.xword	".objc_sel_types_320:8r^16Q24"
	.size	".objc_selector_arrayWithObjects:count:_320:8r^16Q24", 16

	.hidden	".objc_sel_name_dictionaryWithObjects:forKeys:count:" // @".objc_sel_name_dictionaryWithObjects:forKeys:count:"
	.type	".objc_sel_name_dictionaryWithObjects:forKeys:count:",@object
	.section	".rodata..objc_sel_name_dictionaryWithObjects:forKeys:count:","aG",@progbits,".objc_sel_name_dictionaryWithObjects:forKeys:count:",comdat
	.weak	".objc_sel_name_dictionaryWithObjects:forKeys:count:"
	.p2align	4, 0x0
".objc_sel_name_dictionaryWithObjects:forKeys:count:":
	.asciz	"dictionaryWithObjects:forKeys:count:"
	.size	".objc_sel_name_dictionaryWithObjects:forKeys:count:", 37

	.hidden	".objc_sel_types_400:8r^16r^24Q32" // @".objc_sel_types_\0140\010:8r^\0116r^\0124Q32"
	.type	".objc_sel_types_400:8r^16r^24Q32",@object
	.section	".rodata..objc_sel_types_400:8r^16r^24Q32","aG",@progbits,".objc_sel_types_400:8r^16r^24Q32",comdat
	.weak	".objc_sel_types_400:8r^16r^24Q32"
	.p2align	4, 0x0
".objc_sel_types_400:8r^16r^24Q32":
	.asciz	"@40@0:8r^@16r^@24Q32"
	.size	".objc_sel_types_400:8r^16r^24Q32", 21

	.hidden	".objc_selector_dictionaryWithObjects:forKeys:count:_400:8r^16r^24Q32" // @".objc_selector_dictionaryWithObjects:forKeys:count:_\0140\010:8r^\0116r^\0124Q32"
	.type	".objc_selector_dictionaryWithObjects:forKeys:count:_400:8r^16r^24Q32",@object
	.section	__objc_selectors,"awG",@progbits,".objc_selector_dictionaryWithObjects:forKeys:count:_400:8r^16r^24Q32",comdat
	.weak	".objc_selector_dictionaryWithObjects:forKeys:count:_400:8r^16r^24Q32"
	.p2align	3, 0x0
".objc_selector_dictionaryWithObjects:forKeys:count:_400:8r^16r^24Q32":
	.xword	".objc_sel_name_dictionaryWithObjects:forKeys:count:"
	.xword	".objc_sel_types_400:8r^16r^24Q32"
	.size	".objc_selector_dictionaryWithObjects:forKeys:count:_400:8r^16r^24Q32", 16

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

	.hidden	.objc_null_cls_init_ref         // @.objc_null_cls_init_ref
	.type	.objc_null_cls_init_ref,@object
	.section	__objc_classes,"awGR",@progbits,.objc_null_cls_init_ref,comdat,unique,5
	.weak	.objc_null_cls_init_ref
	.p2align	3, 0x0
.objc_null_cls_init_ref:
	.zero	8
	.size	.objc_null_cls_init_ref, 8

	.hidden	.objc_null_class_ref            // @.objc_null_class_ref
	.type	.objc_null_class_ref,@object
	.section	__objc_class_refs,"awGR",@progbits,.objc_null_class_ref,comdat,unique,6
	.weak	.objc_null_class_ref
	.p2align	3, 0x0
.objc_null_class_ref:
	.zero	16
	.size	.objc_null_class_ref, 16

	.hidden	.objc_null_protocol             // @.objc_null_protocol
	.type	.objc_null_protocol,@object
	.section	__objc_protocols,"awGR",@progbits,.objc_null_protocol,comdat,unique,7
	.weak	.objc_null_protocol
	.p2align	3, 0x0
.objc_null_protocol:
	.zero	88
	.size	.objc_null_protocol, 88

	.hidden	.objc_null_protocol_ref         // @.objc_null_protocol_ref
	.type	.objc_null_protocol_ref,@object
	.section	__objc_protocol_refs,"awGR",@progbits,.objc_null_protocol_ref,comdat,unique,8
	.weak	.objc_null_protocol_ref
	.p2align	3, 0x0
.objc_null_protocol_ref:
	.zero	8
	.size	.objc_null_protocol_ref, 8

	.hidden	.objc_null_class_alias          // @.objc_null_class_alias
	.type	.objc_null_class_alias,@object
	.section	__objc_class_aliases,"awGR",@progbits,.objc_null_class_alias,comdat,unique,9
	.weak	.objc_null_class_alias
	.p2align	3, 0x0
.objc_null_class_alias:
	.zero	16
	.size	.objc_null_class_alias, 16

	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym t_use
	.addrsig_sym objc_msgSend
	.addrsig_sym .objcv2_load_function
	.addrsig_sym __objc_load
	.addrsig_sym ._OBJC_CLASS_NSConstantString
	.addrsig_sym .objc_str_abcdefghi
	.addrsig_sym .objc_str_a_longer_constant_string
	.addrsig_sym .L.objc_string
	.addrsig_sym ._OBJC_REF_CLASS_NSNumber
	.addrsig_sym ".objc_sel_name_numberWithUnsignedChar:"
	.addrsig_sym ".objc_sel_types_200:8C16"
	.addrsig_sym ".objc_selector_numberWithUnsignedChar:_200:8C16"
	.addrsig_sym ".objc_sel_name_numberWithInt:"
	.addrsig_sym ".objc_sel_types_200:8i16"
	.addrsig_sym ".objc_selector_numberWithInt:_200:8i16"
	.addrsig_sym ".objc_sel_name_numberWithUnsignedInt:"
	.addrsig_sym ".objc_sel_types_200:8I16"
	.addrsig_sym ".objc_selector_numberWithUnsignedInt:_200:8I16"
	.addrsig_sym ".objc_sel_name_numberWithLong:"
	.addrsig_sym ".objc_sel_types_240:8q16"
	.addrsig_sym ".objc_selector_numberWithLong:_240:8q16"
	.addrsig_sym ".objc_sel_name_numberWithUnsignedLong:"
	.addrsig_sym ".objc_sel_types_240:8Q16"
	.addrsig_sym ".objc_selector_numberWithUnsignedLong:_240:8Q16"
	.addrsig_sym ".objc_sel_name_numberWithLongLong:"
	.addrsig_sym ".objc_selector_numberWithLongLong:_240:8q16"
	.addrsig_sym ".objc_sel_name_numberWithUnsignedLongLong:"
	.addrsig_sym ".objc_selector_numberWithUnsignedLongLong:_240:8Q16"
	.addrsig_sym ".objc_sel_name_numberWithFloat:"
	.addrsig_sym ".objc_sel_types_200:8f16"
	.addrsig_sym ".objc_selector_numberWithFloat:_200:8f16"
	.addrsig_sym ".objc_sel_name_numberWithDouble:"
	.addrsig_sym ".objc_sel_types_240:8d16"
	.addrsig_sym ".objc_selector_numberWithDouble:_240:8d16"
	.addrsig_sym ".objc_sel_name_numberWithBool:"
	.addrsig_sym ".objc_sel_types_200:8B16"
	.addrsig_sym ".objc_selector_numberWithBool:_200:8B16"
	.addrsig_sym ._OBJC_REF_CLASS_NSString
	.addrsig_sym ".objc_sel_name_stringWithUTF8String:"
	.addrsig_sym ".objc_sel_types_240:8r*16"
	.addrsig_sym ".objc_selector_stringWithUTF8String:_240:8r*16"
	.addrsig_sym ._OBJC_REF_CLASS_NSValue
	.addrsig_sym ".objc_sel_name_valueWithBytes:objCType:"
	.addrsig_sym ".objc_sel_types_320:8r^v16r*24"
	.addrsig_sym ".objc_selector_valueWithBytes:objCType:_320:8r^v16r*24"
	.addrsig_sym ._OBJC_REF_CLASS_NSArray
	.addrsig_sym ".objc_sel_name_arrayWithObjects:count:"
	.addrsig_sym ".objc_sel_types_320:8r^16Q24"
	.addrsig_sym ".objc_selector_arrayWithObjects:count:_320:8r^16Q24"
	.addrsig_sym ._OBJC_REF_CLASS_NSDictionary
	.addrsig_sym ".objc_sel_name_dictionaryWithObjects:forKeys:count:"
	.addrsig_sym ".objc_sel_types_400:8r^16r^24Q32"
	.addrsig_sym ".objc_selector_dictionaryWithObjects:forKeys:count:_400:8r^16r^24Q32"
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
