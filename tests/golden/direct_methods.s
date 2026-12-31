	.text
	.p2align	2                               // -- Begin function _i_Direct__direct
	.type	_i_Direct__direct,@function
_i_Direct__direct:                      // @_i_Direct__direct
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #16
	.cfi_def_cfa_offset 16
	str	x0, [sp, #8]
	str	x1, [sp]
	mov	w0, #1                          // =0x1
	add	sp, sp, #16
	.cfi_def_cfa_offset 0
	ret
.Lfunc_end0:
	.size	_i_Direct__direct, .Lfunc_end0-_i_Direct__direct
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _c_Direct__classDirect
	.type	_c_Direct__classDirect,@function
_c_Direct__classDirect:                 // @_c_Direct__classDirect
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #16
	.cfi_def_cfa_offset 16
	str	x0, [sp, #8]
	str	x1, [sp]
	mov	w0, #2                          // =0x2
	add	sp, sp, #16
	.cfi_def_cfa_offset 0
	ret
.Lfunc_end1:
	.size	_c_Direct__classDirect, .Lfunc_end1-_c_Direct__classDirect
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _i_Direct__dynamic
	.type	_i_Direct__dynamic,@function
_i_Direct__dynamic:                     // @_i_Direct__dynamic
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #16
	.cfi_def_cfa_offset 16
	str	x0, [sp, #8]
	str	x1, [sp]
	mov	w0, #3                          // =0x3
	add	sp, sp, #16
	.cfi_def_cfa_offset 0
	ret
.Lfunc_end2:
	.size	_i_Direct__dynamic, .Lfunc_end2-_i_Direct__dynamic
	.cfi_endproc
                                        // -- End function
	.hidden	_i_Direct__member               // -- Begin function _i_Direct__member
	.globl	_i_Direct__member
	.p2align	2
	.type	_i_Direct__member,@function
_i_Direct__member:                      // @_i_Direct__member
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #16
	.cfi_def_cfa_offset 16
	str	x0, [sp]
	ldr	x8, [sp]
	cbnz	x8, .LBB3_2
	b	.LBB3_1
.LBB3_1:
	str	wzr, [sp, #12]
	b	.LBB3_3
.LBB3_2:
	mov	w8, #4                          // =0x4
	str	w8, [sp, #12]
	b	.LBB3_3
.LBB3_3:
	ldr	w0, [sp, #12]
	add	sp, sp, #16
	.cfi_def_cfa_offset 0
	ret
.Lfunc_end3:
	.size	_i_Direct__member, .Lfunc_end3-_i_Direct__member
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _i_Direct__prop
	.type	_i_Direct__prop,@function
_i_Direct__prop:                        // @_i_Direct__prop
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #16
	.cfi_def_cfa_offset 16
	str	x0, [sp, #8]
	str	x1, [sp]
	ldr	x8, [sp, #8]
	adrp	x9, __objc_ivar_offset_Direct._prop.i
	ldr	w9, [x9, :lo12:__objc_ivar_offset_Direct._prop.i]
                                        // kill: def $x9 killed $w9
	ldr	w0, [x8, x9]
	add	sp, sp, #16
	.cfi_def_cfa_offset 0
	ret
.Lfunc_end4:
	.size	_i_Direct__prop, .Lfunc_end4-_i_Direct__prop
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _i_Direct__setProp_
	.type	_i_Direct__setProp_,@function
_i_Direct__setProp_:                    // @_i_Direct__setProp_
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #32
	.cfi_def_cfa_offset 32
	str	x0, [sp, #24]
	str	x1, [sp, #16]
	str	w2, [sp, #12]
	ldr	w8, [sp, #12]
	ldr	x9, [sp, #24]
	adrp	x10, __objc_ivar_offset_Direct._prop.i
	ldr	w10, [x10, :lo12:__objc_ivar_offset_Direct._prop.i]
                                        // kill: def $x10 killed $w10
	str	w8, [x9, x10]
	add	sp, sp, #32
	.cfi_def_cfa_offset 0
	ret
.Lfunc_end5:
	.size	_i_Direct__setProp_, .Lfunc_end5-_i_Direct__setProp_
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
	ldur	x0, [x29, #-8]
	adrp	x1, ".objc_selector_direct_i160:8"
	add	x1, x1, :lo12:".objc_selector_direct_i160:8"
	bl	objc_msgSend
	str	w0, [sp, #8]                    // 4-byte Folded Spill
	adrp	x8, :got:._OBJC_REF_CLASS_Direct
	ldr	x8, [x8, :got_lo12:._OBJC_REF_CLASS_Direct]
	ldr	x0, [x8]
	adrp	x1, ".objc_selector_classDirect_i160:8"
	add	x1, x1, :lo12:".objc_selector_classDirect_i160:8"
	bl	objc_msgSend
	mov	w8, w0
	ldr	w0, [sp, #8]                    // 4-byte Folded Reload
	add	w8, w0, w8
	str	w8, [sp, #12]                   // 4-byte Folded Spill
	ldur	x0, [x29, #-8]
	bl	_i_Direct__member
	ldr	w8, [sp, #12]                   // 4-byte Folded Reload
	add	w8, w8, w0
	str	w8, [sp, #16]                   // 4-byte Folded Spill
	ldur	x0, [x29, #-8]
	adrp	x1, ".objc_selector_prop_i160:8"
	add	x1, x1, :lo12:".objc_selector_prop_i160:8"
	bl	objc_msgSend
	ldr	w8, [sp, #16]                   // 4-byte Folded Reload
	add	w8, w8, w0
	stur	w8, [x29, #-12]                 // 4-byte Folded Spill
	ldur	x0, [x29, #-8]
	adrp	x1, ".objc_selector_dynamic_i160:8"
	add	x1, x1, :lo12:".objc_selector_dynamic_i160:8"
	bl	objc_msgSend
	ldur	w8, [x29, #-12]                 // 4-byte Folded Reload
	add	w0, w8, w0
	.cfi_def_cfa wsp, 48
	ldp	x29, x30, [sp, #32]             // 16-byte Folded Reload
	add	sp, sp, #48
	.cfi_def_cfa_offset 0
	.cfi_restore w30
	.cfi_restore w29
	ret
.Lfunc_end6:
	.size	t_call, .Lfunc_end6-t_call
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
.Lfunc_end7:
	.size	.objcv2_load_function, .Lfunc_end7-.objcv2_load_function
	.cfi_endproc
                                        // -- End function
	.hidden	__objc_ivar_offset_Direct._prop.i // @__objc_ivar_offset_Direct._prop.i
	.type	__objc_ivar_offset_Direct._prop.i,@object
	.bss
	.globl	__objc_ivar_offset_Direct._prop.i
	.p2align	2, 0x0
__objc_ivar_offset_Direct._prop.i:
	.word	0                               // 0x0
	.size	__objc_ivar_offset_Direct._prop.i, 4

	.type	.L__unnamed_1,@object           // @0
	.section	.rodata.str1.1,"aMS",@progbits,1
.L__unnamed_1:
	.asciz	"Direct"
	.size	.L__unnamed_1, 7

	.hidden	.objc_sel_name_classDirect      // @.objc_sel_name_classDirect
	.type	.objc_sel_name_classDirect,@object
	.section	.rodata..objc_sel_name_classDirect,"aG",@progbits,.objc_sel_name_classDirect,comdat
	.weak	.objc_sel_name_classDirect
	.p2align	2, 0x0
.objc_sel_name_classDirect:
	.asciz	"classDirect"
	.size	.objc_sel_name_classDirect, 12

	.hidden	".objc_sel_types_i160:8"        // @".objc_sel_types_i16\010:8"
	.type	".objc_sel_types_i160:8",@object
	.section	".rodata..objc_sel_types_i160:8","aG",@progbits,".objc_sel_types_i160:8",comdat
	.weak	".objc_sel_types_i160:8"
	.p2align	2, 0x0
".objc_sel_types_i160:8":
	.asciz	"i16@0:8"
	.size	".objc_sel_types_i160:8", 8

	.hidden	".objc_selector_classDirect_i160:8" // @".objc_selector_classDirect_i16\010:8"
	.type	".objc_selector_classDirect_i160:8",@object
	.section	__objc_selectors,"awG",@progbits,".objc_selector_classDirect_i160:8",comdat
	.weak	".objc_selector_classDirect_i160:8"
	.p2align	3, 0x0
".objc_selector_classDirect_i160:8":
	.xword	.objc_sel_name_classDirect
	.xword	".objc_sel_types_i160:8"
	.size	".objc_selector_classDirect_i160:8", 16

	.type	.L__unnamed_2,@object           // @1
	.section	.rodata.str1.1,"aMS",@progbits,1
.L__unnamed_2:
	.asciz	"i16@0:8"
	.size	.L__unnamed_2, 8

	.type	.objc_method_list,@object       // @.objc_method_list
	.data
	.p2align	3, 0x0
.objc_method_list:
	.xword	0
	.word	1                               // 0x1
	.zero	4
	.xword	24                              // 0x18
	.xword	_c_Direct__classDirect
	.xword	".objc_selector_classDirect_i160:8"
	.xword	.L__unnamed_2
	.size	.objc_method_list, 48

	.type	._OBJC_METACLASS_Direct,@object // @._OBJC_METACLASS_Direct
	.p2align	3, 0x0
._OBJC_METACLASS_Direct:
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
	.size	._OBJC_METACLASS_Direct, 136

	.type	.L__unnamed_3,@object           // @2
	.section	.rodata.str1.1,"aMS",@progbits,1
.L__unnamed_3:
	.asciz	"_prop"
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
	.xword	__objc_ivar_offset_Direct._prop.i
	.word	4                               // 0x4
	.word	20                              // 0x14
	.size	.L.objc_ivar_list, 48

	.hidden	.objc_sel_name_direct           // @.objc_sel_name_direct
	.type	.objc_sel_name_direct,@object
	.section	.rodata..objc_sel_name_direct,"aG",@progbits,.objc_sel_name_direct,comdat
	.weak	.objc_sel_name_direct
	.p2align	2, 0x0
.objc_sel_name_direct:
	.asciz	"direct"
	.size	.objc_sel_name_direct, 7

	.hidden	".objc_selector_direct_i160:8"  // @".objc_selector_direct_i16\010:8"
	.type	".objc_selector_direct_i160:8",@object
	.section	__objc_selectors,"awG",@progbits,".objc_selector_direct_i160:8",comdat
	.weak	".objc_selector_direct_i160:8"
	.p2align	3, 0x0
".objc_selector_direct_i160:8":
	.xword	.objc_sel_name_direct
	.xword	".objc_sel_types_i160:8"
	.size	".objc_selector_direct_i160:8", 16

	.hidden	.objc_sel_name_dynamic          // @.objc_sel_name_dynamic
	.type	.objc_sel_name_dynamic,@object
	.section	.rodata..objc_sel_name_dynamic,"aG",@progbits,.objc_sel_name_dynamic,comdat
	.weak	.objc_sel_name_dynamic
	.p2align	2, 0x0
.objc_sel_name_dynamic:
	.asciz	"dynamic"
	.size	.objc_sel_name_dynamic, 8

	.hidden	".objc_selector_dynamic_i160:8" // @".objc_selector_dynamic_i16\010:8"
	.type	".objc_selector_dynamic_i160:8",@object
	.section	__objc_selectors,"awG",@progbits,".objc_selector_dynamic_i160:8",comdat
	.weak	".objc_selector_dynamic_i160:8"
	.p2align	3, 0x0
".objc_selector_dynamic_i160:8":
	.xword	.objc_sel_name_dynamic
	.xword	".objc_sel_types_i160:8"
	.size	".objc_selector_dynamic_i160:8", 16

	.hidden	.objc_sel_name_member           // @.objc_sel_name_member
	.type	.objc_sel_name_member,@object
	.section	.rodata..objc_sel_name_member,"aG",@progbits,.objc_sel_name_member,comdat
	.weak	.objc_sel_name_member
	.p2align	2, 0x0
.objc_sel_name_member:
	.asciz	"member"
	.size	.objc_sel_name_member, 7

	.hidden	".objc_selector_member_i160:8"  // @".objc_selector_member_i16\010:8"
	.type	".objc_selector_member_i160:8",@object
	.section	__objc_selectors,"awG",@progbits,".objc_selector_member_i160:8",comdat
	.weak	".objc_selector_member_i160:8"
	.p2align	3, 0x0
".objc_selector_member_i160:8":
	.xword	.objc_sel_name_member
	.xword	".objc_sel_types_i160:8"
	.size	".objc_selector_member_i160:8", 16

	.hidden	.objc_sel_name_prop             // @.objc_sel_name_prop
	.type	.objc_sel_name_prop,@object
	.section	.rodata..objc_sel_name_prop,"aG",@progbits,.objc_sel_name_prop,comdat
	.weak	.objc_sel_name_prop
	.p2align	2, 0x0
.objc_sel_name_prop:
	.asciz	"prop"
	.size	.objc_sel_name_prop, 5

	.hidden	".objc_selector_prop_i160:8"    // @".objc_selector_prop_i16\010:8"
	.type	".objc_selector_prop_i160:8",@object
	.section	__objc_selectors,"awG",@progbits,".objc_selector_prop_i160:8",comdat
	.weak	".objc_selector_prop_i160:8"
	.p2align	3, 0x0
".objc_selector_prop_i160:8":
	.xword	.objc_sel_name_prop
	.xword	".objc_sel_types_i160:8"
	.size	".objc_selector_prop_i160:8", 16

	.hidden	".objc_sel_name_setProp:"       // @".objc_sel_name_setProp:"
	.type	".objc_sel_name_setProp:",@object
	.section	".rodata..objc_sel_name_setProp:","aG",@progbits,".objc_sel_name_setProp:",comdat
	.weak	".objc_sel_name_setProp:"
	.p2align	2, 0x0
".objc_sel_name_setProp:":
	.asciz	"setProp:"
	.size	".objc_sel_name_setProp:", 9

	.hidden	".objc_sel_types_v200:8i16"     // @".objc_sel_types_v20\010:8i16"
	.type	".objc_sel_types_v200:8i16",@object
	.section	".rodata..objc_sel_types_v200:8i16","aG",@progbits,".objc_sel_types_v200:8i16",comdat
	.weak	".objc_sel_types_v200:8i16"
	.p2align	2, 0x0
".objc_sel_types_v200:8i16":
	.asciz	"v20@0:8i16"
	.size	".objc_sel_types_v200:8i16", 11

	.hidden	".objc_selector_setProp:_v200:8i16" // @".objc_selector_setProp:_v20\010:8i16"
	.type	".objc_selector_setProp:_v200:8i16",@object
	.section	__objc_selectors,"awG",@progbits,".objc_selector_setProp:_v200:8i16",comdat
	.weak	".objc_selector_setProp:_v200:8i16"
	.p2align	3, 0x0
".objc_selector_setProp:_v200:8i16":
	.xword	".objc_sel_name_setProp:"
	.xword	".objc_sel_types_v200:8i16"
	.size	".objc_selector_setProp:_v200:8i16", 16

	.type	.L__unnamed_5,@object           // @4
	.section	.rodata.str1.1,"aMS",@progbits,1
.L__unnamed_5:
	.asciz	"v20@0:8i16"
	.size	.L__unnamed_5, 11

	.type	.objc_method_list.1,@object     // @.objc_method_list.1
	.data
	.p2align	3, 0x0
.objc_method_list.1:
	.xword	0
	.word	5                               // 0x5
	.zero	4
	.xword	24                              // 0x18
	.xword	_i_Direct__direct
	.xword	".objc_selector_direct_i160:8"
	.xword	.L__unnamed_2
	.xword	_i_Direct__dynamic
	.xword	".objc_selector_dynamic_i160:8"
	.xword	.L__unnamed_2
	.xword	_i_Direct__member
	.xword	".objc_selector_member_i160:8"
	.xword	.L__unnamed_2
	.xword	_i_Direct__prop
	.xword	".objc_selector_prop_i160:8"
	.xword	.L__unnamed_2
	.xword	_i_Direct__setProp_
	.xword	".objc_selector_setProp:_v200:8i16"
	.xword	.L__unnamed_5
	.size	.objc_method_list.1, 144

	.type	.L__unnamed_6,@object           // @5
	.section	.rodata.str1.1,"aMS",@progbits,1
.L__unnamed_6:
	.asciz	"prop"
	.size	.L__unnamed_6, 5

	.type	.L__unnamed_7,@object           // @6
.L__unnamed_7:
	.asciz	"Ti,N,V_prop"
	.size	.L__unnamed_7, 12

	.type	.objc_property_list,@object     // @.objc_property_list
	.data
	.p2align	3, 0x0
.objc_property_list:
	.word	1                               // 0x1
	.word	40                              // 0x28
	.xword	0
	.xword	.L__unnamed_6
	.xword	.L__unnamed_7
	.xword	.L__unnamed_4
	.xword	".objc_selector_prop_i160:8"
	.xword	".objc_selector_setProp:_v200:8i16"
	.size	.objc_property_list, 56

	.type	._OBJC_CLASS_Direct,@object     // @._OBJC_CLASS_Direct
	.globl	._OBJC_CLASS_Direct
	.p2align	3, 0x0
._OBJC_CLASS_Direct:
	.xword	._OBJC_METACLASS_Direct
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
	.xword	0
	.xword	0
	.xword	0                               // 0x0
	.xword	.objc_property_list
	.size	._OBJC_CLASS_Direct, 136

	.type	._OBJC_REF_CLASS_Direct,@object // @._OBJC_REF_CLASS_Direct
	.section	__objc_class_refs,"aw",@progbits
	.globl	._OBJC_REF_CLASS_Direct
	.p2align	3, 0x0
._OBJC_REF_CLASS_Direct:
	.xword	._OBJC_CLASS_Direct
	.size	._OBJC_REF_CLASS_Direct, 8

	.type	._OBJC_INIT_CLASS_Direct,@object // @._OBJC_INIT_CLASS_Direct
	.section	__objc_classes,"awR",@progbits,unique,1
	.globl	._OBJC_INIT_CLASS_Direct
	.p2align	3, 0x0
._OBJC_INIT_CLASS_Direct:
	.xword	._OBJC_CLASS_Direct
	.size	._OBJC_INIT_CLASS_Direct, 8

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
	.addrsig_sym _i_Direct__direct
	.addrsig_sym _c_Direct__classDirect
	.addrsig_sym _i_Direct__dynamic
	.addrsig_sym _i_Direct__member
	.addrsig_sym _i_Direct__prop
	.addrsig_sym _i_Direct__setProp_
	.addrsig_sym objc_msgSend
	.addrsig_sym .objcv2_load_function
	.addrsig_sym __objc_load
	.addrsig_sym __objc_ivar_offset_Direct._prop.i
	.addrsig_sym .objc_sel_name_classDirect
	.addrsig_sym ".objc_sel_types_i160:8"
	.addrsig_sym ".objc_selector_classDirect_i160:8"
	.addrsig_sym .objc_method_list
	.addrsig_sym ._OBJC_METACLASS_Direct
	.addrsig_sym ._OBJC_CLASS_Object
	.addrsig_sym .L.objc_ivar_list
	.addrsig_sym .objc_sel_name_direct
	.addrsig_sym ".objc_selector_direct_i160:8"
	.addrsig_sym .objc_sel_name_dynamic
	.addrsig_sym ".objc_selector_dynamic_i160:8"
	.addrsig_sym .objc_sel_name_member
	.addrsig_sym ".objc_selector_member_i160:8"
	.addrsig_sym .objc_sel_name_prop
	.addrsig_sym ".objc_selector_prop_i160:8"
	.addrsig_sym ".objc_sel_name_setProp:"
	.addrsig_sym ".objc_sel_types_v200:8i16"
	.addrsig_sym ".objc_selector_setProp:_v200:8i16"
	.addrsig_sym .objc_method_list.1
	.addrsig_sym .objc_property_list
	.addrsig_sym ._OBJC_CLASS_Direct
	.addrsig_sym ._OBJC_REF_CLASS_Direct
	.addrsig_sym ._OBJC_INIT_CLASS_Direct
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
