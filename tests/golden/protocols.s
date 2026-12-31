	.text
	.p2align	2                               // -- Begin function _i_Circle__base
	.type	_i_Circle__base,@function
_i_Circle__base:                        // @_i_Circle__base
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #16
	.cfi_def_cfa_offset 16
	str	x0, [sp, #8]
	str	x1, [sp]
	add	sp, sp, #16
	.cfi_def_cfa_offset 0
	ret
.Lfunc_end0:
	.size	_i_Circle__base, .Lfunc_end0-_i_Circle__base
	.cfi_endproc
                                        // -- End function
	.section	.rodata.cst8,"aM",@progbits,8
	.p2align	3, 0x0                          // -- Begin function _i_Circle__area
.LCPI1_0:
	.xword	0x40091eb851eb851f              // double 3.1400000000000001
	.text
	.p2align	2
	.type	_i_Circle__area,@function
_i_Circle__area:                        // @_i_Circle__area
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #16
	.cfi_def_cfa_offset 16
	str	x0, [sp, #8]
	str	x1, [sp]
	adrp	x8, .LCPI1_0
	ldr	d0, [x8, :lo12:.LCPI1_0]
	add	sp, sp, #16
	.cfi_def_cfa_offset 0
	ret
.Lfunc_end1:
	.size	_i_Circle__area, .Lfunc_end1-_i_Circle__area
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _c_Circle__unit
	.type	_c_Circle__unit,@function
_c_Circle__unit:                        // @_c_Circle__unit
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
.Lfunc_end2:
	.size	_c_Circle__unit, .Lfunc_end2-_c_Circle__unit
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _i_Circle__sides
	.type	_i_Circle__sides,@function
_i_Circle__sides:                       // @_i_Circle__sides
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #16
	.cfi_def_cfa_offset 16
	str	x0, [sp, #8]
	str	x1, [sp]
	ldr	x8, [sp, #8]
	adrp	x9, __objc_ivar_offset_Circle.sides.i
	ldr	w9, [x9, :lo12:__objc_ivar_offset_Circle.sides.i]
                                        // kill: def $x9 killed $w9
	ldr	w0, [x8, x9]
	add	sp, sp, #16
	.cfi_def_cfa_offset 0
	ret
.Lfunc_end3:
	.size	_i_Circle__sides, .Lfunc_end3-_i_Circle__sides
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _i_Circle__setSides_
	.type	_i_Circle__setSides_,@function
_i_Circle__setSides_:                   // @_i_Circle__setSides_
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #32
	.cfi_def_cfa_offset 32
	str	x0, [sp, #24]
	str	x1, [sp, #16]
	str	w2, [sp, #12]
	ldr	w8, [sp, #12]
	ldr	x9, [sp, #24]
	adrp	x10, __objc_ivar_offset_Circle.sides.i
	ldr	w10, [x10, :lo12:__objc_ivar_offset_Circle.sides.i]
                                        // kill: def $x10 killed $w10
	str	w8, [x9, x10]
	add	sp, sp, #32
	.cfi_def_cfa_offset 0
	ret
.Lfunc_end4:
	.size	_i_Circle__setSides_, .Lfunc_end4-_i_Circle__setSides_
	.cfi_endproc
                                        // -- End function
	.globl	t_proto                         // -- Begin function t_proto
	.p2align	2
	.type	t_proto,@function
t_proto:                                // @t_proto
	.cfi_startproc
// %bb.0:
	adrp	x8, :got:._OBJC_REF_PROTOCOL_Shape
	ldr	x8, [x8, :got_lo12:._OBJC_REF_PROTOCOL_Shape]
	ldr	x0, [x8]
	ret
.Lfunc_end5:
	.size	t_proto, .Lfunc_end5-t_proto
	.cfi_endproc
                                        // -- End function
	.globl	t_base                          // -- Begin function t_base
	.p2align	2
	.type	t_base,@function
t_base:                                 // @t_base
	.cfi_startproc
// %bb.0:
	adrp	x8, :got:._OBJC_REF_PROTOCOL_Base
	ldr	x8, [x8, :got_lo12:._OBJC_REF_PROTOCOL_Base]
	ldr	x0, [x8]
	ret
.Lfunc_end6:
	.size	t_base, .Lfunc_end6-t_base
	.cfi_endproc
                                        // -- End function
	.globl	t_call                          // -- Begin function t_call
	.p2align	2
	.type	t_call,@function
t_call:                                 // @t_call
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
	ldur	x8, [x29, #-8]
	str	x8, [sp, #8]                    // 8-byte Folded Spill
	movi	d0, #0000000000000000
	str	d0, [sp, #16]                   // 8-byte Folded Spill
	cbz	x8, .LBB7_2
	b	.LBB7_1
.LBB7_1:
	ldr	x0, [sp, #8]                    // 8-byte Folded Reload
	adrp	x1, ".objc_selector_area_d160:8"
	add	x1, x1, :lo12:".objc_selector_area_d160:8"
	bl	objc_msgSend
	str	d0, [sp, #16]                   // 8-byte Folded Spill
	b	.LBB7_2
.LBB7_2:
	ldr	d0, [sp, #16]                   // 8-byte Folded Reload
	.cfi_def_cfa wsp, 48
	ldp	x29, x30, [sp, #32]             // 16-byte Folded Reload
	add	sp, sp, #48
	.cfi_def_cfa_offset 0
	.cfi_restore w30
	.cfi_restore w29
	ret
.Lfunc_end7:
	.size	t_call, .Lfunc_end7-t_call
	.cfi_endproc
                                        // -- End function
	.globl	t_remote                        // -- Begin function t_remote
	.p2align	2
	.type	t_remote,@function
t_remote:                               // @t_remote
	.cfi_startproc
// %bb.0:
	adrp	x8, :got:._OBJC_REF_PROTOCOL_Remote
	ldr	x8, [x8, :got_lo12:._OBJC_REF_PROTOCOL_Remote]
	ldr	x0, [x8]
	ret
.Lfunc_end8:
	.size	t_remote, .Lfunc_end8-t_remote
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
.Lfunc_end9:
	.size	.objcv2_load_function, .Lfunc_end9-.objcv2_load_function
	.cfi_endproc
                                        // -- End function
	.hidden	__objc_ivar_offset_Circle.sides.i // @__objc_ivar_offset_Circle.sides.i
	.type	__objc_ivar_offset_Circle.sides.i,@object
	.bss
	.globl	__objc_ivar_offset_Circle.sides.i
	.p2align	2, 0x0
__objc_ivar_offset_Circle.sides.i:
	.word	0                               // 0x0
	.size	__objc_ivar_offset_Circle.sides.i, 4

	.type	.L__unnamed_1,@object           // @0
	.section	.rodata.str1.1,"aMS",@progbits,1
.L__unnamed_1:
	.asciz	"Circle"
	.size	.L__unnamed_1, 7

	.hidden	.objc_sel_name_unit             // @.objc_sel_name_unit
	.type	.objc_sel_name_unit,@object
	.section	.rodata..objc_sel_name_unit,"aG",@progbits,.objc_sel_name_unit,comdat
	.weak	.objc_sel_name_unit
	.p2align	2, 0x0
.objc_sel_name_unit:
	.asciz	"unit"
	.size	.objc_sel_name_unit, 5

	.hidden	".objc_sel_types_160:8"         // @".objc_sel_types_\0116\010:8"
	.type	".objc_sel_types_160:8",@object
	.section	".rodata..objc_sel_types_160:8","aG",@progbits,".objc_sel_types_160:8",comdat
	.weak	".objc_sel_types_160:8"
	.p2align	2, 0x0
".objc_sel_types_160:8":
	.asciz	"@16@0:8"
	.size	".objc_sel_types_160:8", 8

	.hidden	".objc_selector_unit_160:8"     // @".objc_selector_unit_\0116\010:8"
	.type	".objc_selector_unit_160:8",@object
	.section	__objc_selectors,"awG",@progbits,".objc_selector_unit_160:8",comdat
	.weak	".objc_selector_unit_160:8"
	.p2align	3, 0x0
".objc_selector_unit_160:8":
	.xword	.objc_sel_name_unit
	.xword	".objc_sel_types_160:8"
	.size	".objc_selector_unit_160:8", 16

	.type	.L__unnamed_2,@object           // @1
	.section	.rodata.str1.1,"aMS",@progbits,1
.L__unnamed_2:
	.asciz	"@16@0:8"
	.size	.L__unnamed_2, 8

	.type	.objc_method_list,@object       // @.objc_method_list
	.data
	.p2align	3, 0x0
.objc_method_list:
	.xword	0
	.word	1                               // 0x1
	.zero	4
	.xword	24                              // 0x18
	.xword	_c_Circle__unit
	.xword	".objc_selector_unit_160:8"
	.xword	.L__unnamed_2
	.size	.objc_method_list, 48

	.type	._OBJC_METACLASS_Circle,@object // @._OBJC_METACLASS_Circle
	.p2align	3, 0x0
._OBJC_METACLASS_Circle:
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
	.xword	0
	.size	._OBJC_METACLASS_Circle, 136

	.type	.L__unnamed_3,@object           // @2
	.section	.rodata.str1.1,"aMS",@progbits,1
.L__unnamed_3:
	.asciz	"sides"
	.size	.L__unnamed_3, 6

	.type	.L__unnamed_4,@object           // @3
.L__unnamed_4:
	.asciz	"i"
	.size	.L__unnamed_4, 2

	.type	.L.objc_ivar_list,@object       // @.objc_ivar_list
	.data
	.p2align	3, 0x0
.L.objc_ivar_list:
	.word	1                               // 0x1
	.zero	4
	.xword	32                              // 0x20
	.xword	.L__unnamed_3
	.xword	.L__unnamed_4
	.xword	__objc_ivar_offset_Circle.sides.i
	.word	4                               // 0x4
	.word	20                              // 0x14
	.size	.L.objc_ivar_list, 48

	.hidden	.objc_sel_name_base             // @.objc_sel_name_base
	.type	.objc_sel_name_base,@object
	.section	.rodata..objc_sel_name_base,"aG",@progbits,.objc_sel_name_base,comdat
	.weak	.objc_sel_name_base
	.p2align	2, 0x0
.objc_sel_name_base:
	.asciz	"base"
	.size	.objc_sel_name_base, 5

	.hidden	".objc_sel_types_v160:8"        // @".objc_sel_types_v16\010:8"
	.type	".objc_sel_types_v160:8",@object
	.section	".rodata..objc_sel_types_v160:8","aG",@progbits,".objc_sel_types_v160:8",comdat
	.weak	".objc_sel_types_v160:8"
	.p2align	2, 0x0
".objc_sel_types_v160:8":
	.asciz	"v16@0:8"
	.size	".objc_sel_types_v160:8", 8

	.hidden	".objc_selector_base_v160:8"    // @".objc_selector_base_v16\010:8"
	.type	".objc_selector_base_v160:8",@object
	.section	__objc_selectors,"awG",@progbits,".objc_selector_base_v160:8",comdat
	.weak	".objc_selector_base_v160:8"
	.p2align	3, 0x0
".objc_selector_base_v160:8":
	.xword	.objc_sel_name_base
	.xword	".objc_sel_types_v160:8"
	.size	".objc_selector_base_v160:8", 16

	.type	.L__unnamed_5,@object           // @4
	.section	.rodata.str1.1,"aMS",@progbits,1
.L__unnamed_5:
	.asciz	"v16@0:8"
	.size	.L__unnamed_5, 8

	.hidden	.objc_sel_name_area             // @.objc_sel_name_area
	.type	.objc_sel_name_area,@object
	.section	.rodata..objc_sel_name_area,"aG",@progbits,.objc_sel_name_area,comdat
	.weak	.objc_sel_name_area
	.p2align	2, 0x0
.objc_sel_name_area:
	.asciz	"area"
	.size	.objc_sel_name_area, 5

	.hidden	".objc_sel_types_d160:8"        // @".objc_sel_types_d16\010:8"
	.type	".objc_sel_types_d160:8",@object
	.section	".rodata..objc_sel_types_d160:8","aG",@progbits,".objc_sel_types_d160:8",comdat
	.weak	".objc_sel_types_d160:8"
	.p2align	2, 0x0
".objc_sel_types_d160:8":
	.asciz	"d16@0:8"
	.size	".objc_sel_types_d160:8", 8

	.hidden	".objc_selector_area_d160:8"    // @".objc_selector_area_d16\010:8"
	.type	".objc_selector_area_d160:8",@object
	.section	__objc_selectors,"awG",@progbits,".objc_selector_area_d160:8",comdat
	.weak	".objc_selector_area_d160:8"
	.p2align	3, 0x0
".objc_selector_area_d160:8":
	.xword	.objc_sel_name_area
	.xword	".objc_sel_types_d160:8"
	.size	".objc_selector_area_d160:8", 16

	.type	.L__unnamed_6,@object           // @5
	.section	.rodata.str1.1,"aMS",@progbits,1
.L__unnamed_6:
	.asciz	"d16@0:8"
	.size	.L__unnamed_6, 8

	.hidden	.objc_sel_name_sides            // @.objc_sel_name_sides
	.type	.objc_sel_name_sides,@object
	.section	.rodata..objc_sel_name_sides,"aG",@progbits,.objc_sel_name_sides,comdat
	.weak	.objc_sel_name_sides
	.p2align	2, 0x0
.objc_sel_name_sides:
	.asciz	"sides"
	.size	.objc_sel_name_sides, 6

	.hidden	".objc_sel_types_i160:8"        // @".objc_sel_types_i16\010:8"
	.type	".objc_sel_types_i160:8",@object
	.section	".rodata..objc_sel_types_i160:8","aG",@progbits,".objc_sel_types_i160:8",comdat
	.weak	".objc_sel_types_i160:8"
	.p2align	2, 0x0
".objc_sel_types_i160:8":
	.asciz	"i16@0:8"
	.size	".objc_sel_types_i160:8", 8

	.hidden	".objc_selector_sides_i160:8"   // @".objc_selector_sides_i16\010:8"
	.type	".objc_selector_sides_i160:8",@object
	.section	__objc_selectors,"awG",@progbits,".objc_selector_sides_i160:8",comdat
	.weak	".objc_selector_sides_i160:8"
	.p2align	3, 0x0
".objc_selector_sides_i160:8":
	.xword	.objc_sel_name_sides
	.xword	".objc_sel_types_i160:8"
	.size	".objc_selector_sides_i160:8", 16

	.type	.L__unnamed_7,@object           // @6
	.section	.rodata.str1.1,"aMS",@progbits,1
.L__unnamed_7:
	.asciz	"i16@0:8"
	.size	.L__unnamed_7, 8

	.hidden	".objc_sel_name_setSides:"      // @".objc_sel_name_setSides:"
	.type	".objc_sel_name_setSides:",@object
	.section	".rodata..objc_sel_name_setSides:","aG",@progbits,".objc_sel_name_setSides:",comdat
	.weak	".objc_sel_name_setSides:"
	.p2align	2, 0x0
".objc_sel_name_setSides:":
	.asciz	"setSides:"
	.size	".objc_sel_name_setSides:", 10

	.hidden	".objc_sel_types_v200:8i16"     // @".objc_sel_types_v20\010:8i16"
	.type	".objc_sel_types_v200:8i16",@object
	.section	".rodata..objc_sel_types_v200:8i16","aG",@progbits,".objc_sel_types_v200:8i16",comdat
	.weak	".objc_sel_types_v200:8i16"
	.p2align	2, 0x0
".objc_sel_types_v200:8i16":
	.asciz	"v20@0:8i16"
	.size	".objc_sel_types_v200:8i16", 11

	.hidden	".objc_selector_setSides:_v200:8i16" // @".objc_selector_setSides:_v20\010:8i16"
	.type	".objc_selector_setSides:_v200:8i16",@object
	.section	__objc_selectors,"awG",@progbits,".objc_selector_setSides:_v200:8i16",comdat
	.weak	".objc_selector_setSides:_v200:8i16"
	.p2align	3, 0x0
".objc_selector_setSides:_v200:8i16":
	.xword	".objc_sel_name_setSides:"
	.xword	".objc_sel_types_v200:8i16"
	.size	".objc_selector_setSides:_v200:8i16", 16

	.type	.L__unnamed_8,@object           // @7
	.section	.rodata.str1.1,"aMS",@progbits,1
.L__unnamed_8:
	.asciz	"v20@0:8i16"
	.size	.L__unnamed_8, 11

	.type	.objc_method_list.1,@object     // @.objc_method_list.1
	.data
	.p2align	3, 0x0
.objc_method_list.1:
	.xword	0
	.word	4                               // 0x4
	.zero	4
	.xword	24                              // 0x18
	.xword	_i_Circle__base
	.xword	".objc_selector_base_v160:8"
	.xword	.L__unnamed_5
	.xword	_i_Circle__area
	.xword	".objc_selector_area_d160:8"
	.xword	.L__unnamed_6
	.xword	_i_Circle__sides
	.xword	".objc_selector_sides_i160:8"
	.xword	.L__unnamed_7
	.xword	_i_Circle__setSides_
	.xword	".objc_selector_setSides:_v200:8i16"
	.xword	.L__unnamed_8
	.size	.objc_method_list.1, 120

	.type	.objc_protocol_list,@object     // @.objc_protocol_list
	.local	.objc_protocol_list
	.comm	.objc_protocol_list,16,8
	.type	.objc_protocol_method_list,@object // @.objc_protocol_method_list
	.p2align	3, 0x0
.objc_protocol_method_list:
	.word	1                               // 0x1
	.word	16                              // 0x10
	.xword	".objc_selector_base_v160:8"
	.xword	".objc_sel_types_v160:8"
	.size	.objc_protocol_method_list, 24

	.type	.objc_protocol_method_list.2,@object // @.objc_protocol_method_list.2
	.p2align	3, 0x0
.objc_protocol_method_list.2:
	.word	0                               // 0x0
	.word	16                              // 0x10
	.size	.objc_protocol_method_list.2, 8

	.type	.objc_protocol_method_list.3,@object // @.objc_protocol_method_list.3
	.p2align	3, 0x0
.objc_protocol_method_list.3:
	.word	0                               // 0x0
	.word	16                              // 0x10
	.size	.objc_protocol_method_list.3, 8

	.type	.objc_protocol_method_list.4,@object // @.objc_protocol_method_list.4
	.p2align	3, 0x0
.objc_protocol_method_list.4:
	.word	0                               // 0x0
	.word	16                              // 0x10
	.size	.objc_protocol_method_list.4, 8

	.type	.L__unnamed_9,@object           // @8
	.section	.rodata.str1.1,"aMS",@progbits,1
.L__unnamed_9:
	.asciz	"Base"
	.size	.L__unnamed_9, 5

	.type	._OBJC_PROTOCOL_Base,@object    // @._OBJC_PROTOCOL_Base
	.section	__objc_protocols,"awG",@progbits,._OBJC_PROTOCOL_Base,comdat
	.globl	._OBJC_PROTOCOL_Base
	.p2align	3, 0x0
._OBJC_PROTOCOL_Base:
	.xword	4
	.xword	.L__unnamed_9
	.xword	.objc_protocol_list
	.xword	.objc_protocol_method_list
	.xword	.objc_protocol_method_list.3
	.xword	.objc_protocol_method_list.2
	.xword	.objc_protocol_method_list.4
	.xword	0
	.xword	0
	.xword	0
	.xword	0
	.size	._OBJC_PROTOCOL_Base, 88

	.type	.objc_protocol_list.5,@object   // @.objc_protocol_list.5
	.data
	.p2align	3, 0x0
.objc_protocol_list.5:
	.xword	0
	.xword	1                               // 0x1
	.xword	._OBJC_PROTOCOL_Base
	.size	.objc_protocol_list.5, 24

	.type	.objc_protocol_method_list.6,@object // @.objc_protocol_method_list.6
	.p2align	3, 0x0
.objc_protocol_method_list.6:
	.word	1                               // 0x1
	.word	16                              // 0x10
	.xword	".objc_selector_area_d160:8"
	.xword	".objc_sel_types_d160:8"
	.size	.objc_protocol_method_list.6, 24

	.hidden	.objc_sel_name_draw             // @.objc_sel_name_draw
	.type	.objc_sel_name_draw,@object
	.section	.rodata..objc_sel_name_draw,"aG",@progbits,.objc_sel_name_draw,comdat
	.weak	.objc_sel_name_draw
	.p2align	2, 0x0
.objc_sel_name_draw:
	.asciz	"draw"
	.size	.objc_sel_name_draw, 5

	.hidden	".objc_selector_draw_v160:8"    // @".objc_selector_draw_v16\010:8"
	.type	".objc_selector_draw_v160:8",@object
	.section	__objc_selectors,"awG",@progbits,".objc_selector_draw_v160:8",comdat
	.weak	".objc_selector_draw_v160:8"
	.p2align	3, 0x0
".objc_selector_draw_v160:8":
	.xword	.objc_sel_name_draw
	.xword	".objc_sel_types_v160:8"
	.size	".objc_selector_draw_v160:8", 16

	.type	.objc_protocol_method_list.7,@object // @.objc_protocol_method_list.7
	.data
	.p2align	3, 0x0
.objc_protocol_method_list.7:
	.word	3                               // 0x3
	.word	16                              // 0x10
	.xword	".objc_selector_draw_v160:8"
	.xword	".objc_sel_types_v160:8"
	.xword	".objc_selector_sides_i160:8"
	.xword	".objc_sel_types_i160:8"
	.xword	".objc_selector_setSides:_v200:8i16"
	.xword	".objc_sel_types_v200:8i16"
	.size	.objc_protocol_method_list.7, 56

	.type	.objc_protocol_method_list.8,@object // @.objc_protocol_method_list.8
	.p2align	3, 0x0
.objc_protocol_method_list.8:
	.word	1                               // 0x1
	.word	16                              // 0x10
	.xword	".objc_selector_unit_160:8"
	.xword	".objc_sel_types_160:8"
	.size	.objc_protocol_method_list.8, 24

	.hidden	.objc_sel_name_reset            // @.objc_sel_name_reset
	.type	.objc_sel_name_reset,@object
	.section	.rodata..objc_sel_name_reset,"aG",@progbits,.objc_sel_name_reset,comdat
	.weak	.objc_sel_name_reset
	.p2align	2, 0x0
.objc_sel_name_reset:
	.asciz	"reset"
	.size	.objc_sel_name_reset, 6

	.hidden	".objc_selector_reset_v160:8"   // @".objc_selector_reset_v16\010:8"
	.type	".objc_selector_reset_v160:8",@object
	.section	__objc_selectors,"awG",@progbits,".objc_selector_reset_v160:8",comdat
	.weak	".objc_selector_reset_v160:8"
	.p2align	3, 0x0
".objc_selector_reset_v160:8":
	.xword	.objc_sel_name_reset
	.xword	".objc_sel_types_v160:8"
	.size	".objc_selector_reset_v160:8", 16

	.type	.objc_protocol_method_list.9,@object // @.objc_protocol_method_list.9
	.data
	.p2align	3, 0x0
.objc_protocol_method_list.9:
	.word	1                               // 0x1
	.word	16                              // 0x10
	.xword	".objc_selector_reset_v160:8"
	.xword	".objc_sel_types_v160:8"
	.size	.objc_protocol_method_list.9, 24

	.type	.L__unnamed_10,@object          // @9
	.section	.rodata.str1.1,"aMS",@progbits,1
.L__unnamed_10:
	.asciz	"Shape"
	.size	.L__unnamed_10, 6

	.type	.L__unnamed_11,@object          // @10
.L__unnamed_11:
	.asciz	"Ti,?,N"
	.size	.L__unnamed_11, 7

	.type	.objc_property_list,@object     // @.objc_property_list
	.data
	.p2align	3, 0x0
.objc_property_list:
	.word	1                               // 0x1
	.word	40                              // 0x28
	.xword	0
	.xword	.L__unnamed_3
	.xword	.L__unnamed_11
	.xword	.L__unnamed_4
	.xword	".objc_selector_sides_i160:8"
	.xword	".objc_selector_setSides:_v200:8i16"
	.size	.objc_property_list, 56

	.type	._OBJC_PROTOCOL_Shape,@object   // @._OBJC_PROTOCOL_Shape
	.section	__objc_protocols,"awG",@progbits,._OBJC_PROTOCOL_Shape,comdat
	.globl	._OBJC_PROTOCOL_Shape
	.p2align	3, 0x0
._OBJC_PROTOCOL_Shape:
	.xword	4
	.xword	.L__unnamed_10
	.xword	.objc_protocol_list.5
	.xword	.objc_protocol_method_list.6
	.xword	.objc_protocol_method_list.8
	.xword	.objc_protocol_method_list.7
	.xword	.objc_protocol_method_list.9
	.xword	0
	.xword	.objc_property_list
	.xword	0
	.xword	0
	.size	._OBJC_PROTOCOL_Shape, 88

	.type	.objc_protocol_list.10,@object  // @.objc_protocol_list.10
	.data
	.p2align	3, 0x0
.objc_protocol_list.10:
	.xword	0
	.xword	1                               // 0x1
	.xword	._OBJC_PROTOCOL_Shape
	.size	.objc_protocol_list.10, 24

	.type	.L__unnamed_12,@object          // @11
	.section	.rodata.str1.1,"aMS",@progbits,1
.L__unnamed_12:
	.asciz	"Ti,?,N,Vsides"
	.size	.L__unnamed_12, 14

	.type	.objc_property_list.11,@object  // @.objc_property_list.11
	.data
	.p2align	3, 0x0
.objc_property_list.11:
	.word	1                               // 0x1
	.word	40                              // 0x28
	.xword	0
	.xword	.L__unnamed_3
	.xword	.L__unnamed_12
	.xword	.L__unnamed_4
	.xword	".objc_selector_sides_i160:8"
	.xword	".objc_selector_setSides:_v200:8i16"
	.size	.objc_property_list.11, 56

	.type	._OBJC_CLASS_Circle,@object     // @._OBJC_CLASS_Circle
	.globl	._OBJC_CLASS_Circle
	.p2align	3, 0x0
._OBJC_CLASS_Circle:
	.xword	._OBJC_METACLASS_Circle
	.xword	._OBJC_CLASS_Object
	.xword	.L__unnamed_1
	.xword	0                               // 0x0
	.xword	0                               // 0x0
	.xword	-8                              // 0xfffffffffffffff8
	.xword	.L.objc_ivar_list
	.xword	.objc_method_list.1
	.xword	0
	.xword	0
	.xword	0
	.xword	0
	.xword	0
	.xword	.objc_protocol_list.10
	.xword	0
	.xword	0                               // 0x0
	.xword	.objc_property_list.11
	.size	._OBJC_CLASS_Circle, 136

	.type	._OBJC_REF_CLASS_Circle,@object // @._OBJC_REF_CLASS_Circle
	.section	__objc_class_refs,"aw",@progbits
	.globl	._OBJC_REF_CLASS_Circle
	.p2align	3, 0x0
._OBJC_REF_CLASS_Circle:
	.xword	._OBJC_CLASS_Circle
	.size	._OBJC_REF_CLASS_Circle, 8

	.type	._OBJC_INIT_CLASS_Circle,@object // @._OBJC_INIT_CLASS_Circle
	.section	__objc_classes,"awR",@progbits,unique,1
	.globl	._OBJC_INIT_CLASS_Circle
	.p2align	3, 0x0
._OBJC_INIT_CLASS_Circle:
	.xword	._OBJC_CLASS_Circle
	.size	._OBJC_INIT_CLASS_Circle, 8

	.type	._OBJC_REF_PROTOCOL_Shape,@object // @._OBJC_REF_PROTOCOL_Shape
	.section	__objc_protocol_refs,"awG",@progbits,._OBJC_REF_PROTOCOL_Shape,comdat
	.weak	._OBJC_REF_PROTOCOL_Shape
	.p2align	3, 0x0
._OBJC_REF_PROTOCOL_Shape:
	.xword	._OBJC_PROTOCOL_Shape
	.size	._OBJC_REF_PROTOCOL_Shape, 8

	.type	._OBJC_REF_PROTOCOL_Base,@object // @._OBJC_REF_PROTOCOL_Base
	.section	__objc_protocol_refs,"awG",@progbits,._OBJC_REF_PROTOCOL_Base,comdat
	.weak	._OBJC_REF_PROTOCOL_Base
	.p2align	3, 0x0
._OBJC_REF_PROTOCOL_Base:
	.xword	._OBJC_PROTOCOL_Base
	.size	._OBJC_REF_PROTOCOL_Base, 8

	.type	._OBJC_REF_PROTOCOL_Remote,@object // @._OBJC_REF_PROTOCOL_Remote
	.section	__objc_protocol_refs,"awG",@progbits,._OBJC_REF_PROTOCOL_Remote,comdat
	.weak	._OBJC_REF_PROTOCOL_Remote
	.p2align	3, 0x0
._OBJC_REF_PROTOCOL_Remote:
	.xword	._OBJC_PROTOCOL_Remote
	.size	._OBJC_REF_PROTOCOL_Remote, 8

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

	.hidden	.objc_null_class_alias          // @.objc_null_class_alias
	.type	.objc_null_class_alias,@object
	.section	__objc_class_aliases,"awGR",@progbits,.objc_null_class_alias,comdat,unique,5
	.weak	.objc_null_class_alias
	.p2align	3, 0x0
.objc_null_class_alias:
	.zero	16
	.size	.objc_null_class_alias, 16

	.hidden	.objc_null_constant_string      // @.objc_null_constant_string
	.type	.objc_null_constant_string,@object
	.section	__objc_constant_string,"awGR",@progbits,.objc_null_constant_string,comdat,unique,6
	.weak	.objc_null_constant_string
	.p2align	3, 0x0
.objc_null_constant_string:
	.zero	32
	.size	.objc_null_constant_string, 32

	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym _i_Circle__base
	.addrsig_sym _i_Circle__area
	.addrsig_sym _c_Circle__unit
	.addrsig_sym _i_Circle__sides
	.addrsig_sym _i_Circle__setSides_
	.addrsig_sym objc_msgSend
	.addrsig_sym .objcv2_load_function
	.addrsig_sym __objc_load
	.addrsig_sym __objc_ivar_offset_Circle.sides.i
	.addrsig_sym .objc_sel_name_unit
	.addrsig_sym ".objc_sel_types_160:8"
	.addrsig_sym ".objc_selector_unit_160:8"
	.addrsig_sym .objc_method_list
	.addrsig_sym ._OBJC_METACLASS_Circle
	.addrsig_sym ._OBJC_CLASS_Object
	.addrsig_sym .L.objc_ivar_list
	.addrsig_sym .objc_sel_name_base
	.addrsig_sym ".objc_sel_types_v160:8"
	.addrsig_sym ".objc_selector_base_v160:8"
	.addrsig_sym .objc_sel_name_area
	.addrsig_sym ".objc_sel_types_d160:8"
	.addrsig_sym ".objc_selector_area_d160:8"
	.addrsig_sym .objc_sel_name_sides
	.addrsig_sym ".objc_sel_types_i160:8"
	.addrsig_sym ".objc_selector_sides_i160:8"
	.addrsig_sym ".objc_sel_name_setSides:"
	.addrsig_sym ".objc_sel_types_v200:8i16"
	.addrsig_sym ".objc_selector_setSides:_v200:8i16"
	.addrsig_sym .objc_method_list.1
	.addrsig_sym .objc_protocol_list
	.addrsig_sym .objc_protocol_method_list
	.addrsig_sym .objc_protocol_method_list.2
	.addrsig_sym .objc_protocol_method_list.3
	.addrsig_sym .objc_protocol_method_list.4
	.addrsig_sym ._OBJC_PROTOCOL_Base
	.addrsig_sym .objc_protocol_list.5
	.addrsig_sym .objc_protocol_method_list.6
	.addrsig_sym .objc_sel_name_draw
	.addrsig_sym ".objc_selector_draw_v160:8"
	.addrsig_sym .objc_protocol_method_list.7
	.addrsig_sym .objc_protocol_method_list.8
	.addrsig_sym .objc_sel_name_reset
	.addrsig_sym ".objc_selector_reset_v160:8"
	.addrsig_sym .objc_protocol_method_list.9
	.addrsig_sym .objc_property_list
	.addrsig_sym ._OBJC_PROTOCOL_Shape
	.addrsig_sym .objc_protocol_list.10
	.addrsig_sym .objc_property_list.11
	.addrsig_sym ._OBJC_CLASS_Circle
	.addrsig_sym ._OBJC_INIT_CLASS_Circle
	.addrsig_sym ._OBJC_REF_PROTOCOL_Shape
	.addrsig_sym ._OBJC_REF_PROTOCOL_Base
	.addrsig_sym ._OBJC_PROTOCOL_Remote
	.addrsig_sym ._OBJC_REF_PROTOCOL_Remote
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
	.addrsig_sym .objc_null_class_alias
	.addrsig_sym .objc_null_constant_string
