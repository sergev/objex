	.text
	.p2align	2                               // -- Begin function _i_Mine_Extra_extra
	.type	_i_Mine_Extra_extra,@function
_i_Mine_Extra_extra:                    // @_i_Mine_Extra_extra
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
	.size	_i_Mine_Extra_extra, .Lfunc_end0-_i_Mine_Extra_extra
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _c_Mine_Extra_classExtra
	.type	_c_Mine_Extra_classExtra,@function
_c_Mine_Extra_classExtra:               // @_c_Mine_Extra_classExtra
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
	.size	_c_Mine_Extra_classExtra, .Lfunc_end1-_c_Mine_Extra_classExtra
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _i_Mine_Extra_print
	.type	_i_Mine_Extra_print,@function
_i_Mine_Extra_print:                    // @_i_Mine_Extra_print
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #16
	.cfi_def_cfa_offset 16
	str	x0, [sp, #8]
	str	x1, [sp]
	add	sp, sp, #16
	.cfi_def_cfa_offset 0
	ret
.Lfunc_end2:
	.size	_i_Mine_Extra_print, .Lfunc_end2-_i_Mine_Extra_print
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _i_Mine_Extra_computed
	.type	_i_Mine_Extra_computed,@function
_i_Mine_Extra_computed:                 // @_i_Mine_Extra_computed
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
.Lfunc_end3:
	.size	_i_Mine_Extra_computed, .Lfunc_end3-_i_Mine_Extra_computed
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _i_Object_Helpers_helper
	.type	_i_Object_Helpers_helper,@function
_i_Object_Helpers_helper:               // @_i_Object_Helpers_helper
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #16
	.cfi_def_cfa_offset 16
	str	x0, [sp, #8]
	str	x1, [sp]
	mov	w0, #4                          // =0x4
	add	sp, sp, #16
	.cfi_def_cfa_offset 0
	ret
.Lfunc_end4:
	.size	_i_Object_Helpers_helper, .Lfunc_end4-_i_Object_Helpers_helper
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _i_Ext__secret
	.type	_i_Ext__secret,@function
_i_Ext__secret:                         // @_i_Ext__secret
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #16
	.cfi_def_cfa_offset 16
	str	x0, [sp, #8]
	str	x1, [sp]
	mov	w0, #5                          // =0x5
	add	sp, sp, #16
	.cfi_def_cfa_offset 0
	ret
.Lfunc_end5:
	.size	_i_Ext__secret, .Lfunc_end5-_i_Ext__secret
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
	.type	.L__unnamed_1,@object           // @0
	.section	.rodata.str1.1,"aMS",@progbits,1
.L__unnamed_1:
	.asciz	"Mine"
	.size	.L__unnamed_1, 5

	.type	._OBJC_METACLASS_Mine,@object   // @._OBJC_METACLASS_Mine
	.data
	.p2align	3, 0x0
._OBJC_METACLASS_Mine:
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
	.size	._OBJC_METACLASS_Mine, 136

	.type	._OBJC_CLASS_Mine,@object       // @._OBJC_CLASS_Mine
	.globl	._OBJC_CLASS_Mine
	.p2align	3, 0x0
._OBJC_CLASS_Mine:
	.xword	._OBJC_METACLASS_Mine
	.xword	._OBJC_CLASS_Object
	.xword	.L__unnamed_1
	.xword	0                               // 0x0
	.xword	0                               // 0x0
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
	.size	._OBJC_CLASS_Mine, 136

	.type	._OBJC_REF_CLASS_Mine,@object   // @._OBJC_REF_CLASS_Mine
	.section	__objc_class_refs,"aw",@progbits
	.globl	._OBJC_REF_CLASS_Mine
	.p2align	3, 0x0
._OBJC_REF_CLASS_Mine:
	.xword	._OBJC_CLASS_Mine
	.size	._OBJC_REF_CLASS_Mine, 8

	.type	._OBJC_INIT_CLASS_Mine,@object  // @._OBJC_INIT_CLASS_Mine
	.section	__objc_classes,"awR",@progbits,unique,1
	.globl	._OBJC_INIT_CLASS_Mine
	.p2align	3, 0x0
._OBJC_INIT_CLASS_Mine:
	.xword	._OBJC_CLASS_Mine
	.size	._OBJC_INIT_CLASS_Mine, 8

	.type	.L__unnamed_2,@object           // @1
	.section	.rodata.str1.1,"aMS",@progbits,1
.L__unnamed_2:
	.asciz	"Extra"
	.size	.L__unnamed_2, 6

	.hidden	.objc_sel_name_extra            // @.objc_sel_name_extra
	.type	.objc_sel_name_extra,@object
	.section	.rodata..objc_sel_name_extra,"aG",@progbits,.objc_sel_name_extra,comdat
	.weak	.objc_sel_name_extra
	.p2align	2, 0x0
.objc_sel_name_extra:
	.asciz	"extra"
	.size	.objc_sel_name_extra, 6

	.hidden	".objc_sel_types_i160:8"        // @".objc_sel_types_i16\010:8"
	.type	".objc_sel_types_i160:8",@object
	.section	".rodata..objc_sel_types_i160:8","aG",@progbits,".objc_sel_types_i160:8",comdat
	.weak	".objc_sel_types_i160:8"
	.p2align	2, 0x0
".objc_sel_types_i160:8":
	.asciz	"i16@0:8"
	.size	".objc_sel_types_i160:8", 8

	.hidden	".objc_selector_extra_i160:8"   // @".objc_selector_extra_i16\010:8"
	.type	".objc_selector_extra_i160:8",@object
	.section	__objc_selectors,"awG",@progbits,".objc_selector_extra_i160:8",comdat
	.weak	".objc_selector_extra_i160:8"
	.p2align	3, 0x0
".objc_selector_extra_i160:8":
	.xword	.objc_sel_name_extra
	.xword	".objc_sel_types_i160:8"
	.size	".objc_selector_extra_i160:8", 16

	.type	.L__unnamed_3,@object           // @2
	.section	.rodata.str1.1,"aMS",@progbits,1
.L__unnamed_3:
	.asciz	"i16@0:8"
	.size	.L__unnamed_3, 8

	.hidden	.objc_sel_name_print            // @.objc_sel_name_print
	.type	.objc_sel_name_print,@object
	.section	.rodata..objc_sel_name_print,"aG",@progbits,.objc_sel_name_print,comdat
	.weak	.objc_sel_name_print
	.p2align	2, 0x0
.objc_sel_name_print:
	.asciz	"print"
	.size	.objc_sel_name_print, 6

	.hidden	".objc_sel_types_v160:8"        // @".objc_sel_types_v16\010:8"
	.type	".objc_sel_types_v160:8",@object
	.section	".rodata..objc_sel_types_v160:8","aG",@progbits,".objc_sel_types_v160:8",comdat
	.weak	".objc_sel_types_v160:8"
	.p2align	2, 0x0
".objc_sel_types_v160:8":
	.asciz	"v16@0:8"
	.size	".objc_sel_types_v160:8", 8

	.hidden	".objc_selector_print_v160:8"   // @".objc_selector_print_v16\010:8"
	.type	".objc_selector_print_v160:8",@object
	.section	__objc_selectors,"awG",@progbits,".objc_selector_print_v160:8",comdat
	.weak	".objc_selector_print_v160:8"
	.p2align	3, 0x0
".objc_selector_print_v160:8":
	.xword	.objc_sel_name_print
	.xword	".objc_sel_types_v160:8"
	.size	".objc_selector_print_v160:8", 16

	.type	.L__unnamed_4,@object           // @3
	.section	.rodata.str1.1,"aMS",@progbits,1
.L__unnamed_4:
	.asciz	"v16@0:8"
	.size	.L__unnamed_4, 8

	.hidden	.objc_sel_name_computed         // @.objc_sel_name_computed
	.type	.objc_sel_name_computed,@object
	.section	.rodata..objc_sel_name_computed,"aG",@progbits,.objc_sel_name_computed,comdat
	.weak	.objc_sel_name_computed
	.p2align	2, 0x0
.objc_sel_name_computed:
	.asciz	"computed"
	.size	.objc_sel_name_computed, 9

	.hidden	".objc_selector_computed_i160:8" // @".objc_selector_computed_i16\010:8"
	.type	".objc_selector_computed_i160:8",@object
	.section	__objc_selectors,"awG",@progbits,".objc_selector_computed_i160:8",comdat
	.weak	".objc_selector_computed_i160:8"
	.p2align	3, 0x0
".objc_selector_computed_i160:8":
	.xword	.objc_sel_name_computed
	.xword	".objc_sel_types_i160:8"
	.size	".objc_selector_computed_i160:8", 16

	.type	.objc_method_list,@object       // @.objc_method_list
	.data
	.p2align	3, 0x0
.objc_method_list:
	.xword	0
	.word	3                               // 0x3
	.zero	4
	.xword	24                              // 0x18
	.xword	_i_Mine_Extra_extra
	.xword	".objc_selector_extra_i160:8"
	.xword	.L__unnamed_3
	.xword	_i_Mine_Extra_print
	.xword	".objc_selector_print_v160:8"
	.xword	.L__unnamed_4
	.xword	_i_Mine_Extra_computed
	.xword	".objc_selector_computed_i160:8"
	.xword	.L__unnamed_3
	.size	.objc_method_list, 96

	.hidden	.objc_sel_name_classExtra       // @.objc_sel_name_classExtra
	.type	.objc_sel_name_classExtra,@object
	.section	.rodata..objc_sel_name_classExtra,"aG",@progbits,.objc_sel_name_classExtra,comdat
	.weak	.objc_sel_name_classExtra
	.p2align	2, 0x0
.objc_sel_name_classExtra:
	.asciz	"classExtra"
	.size	.objc_sel_name_classExtra, 11

	.hidden	".objc_selector_classExtra_i160:8" // @".objc_selector_classExtra_i16\010:8"
	.type	".objc_selector_classExtra_i160:8",@object
	.section	__objc_selectors,"awG",@progbits,".objc_selector_classExtra_i160:8",comdat
	.weak	".objc_selector_classExtra_i160:8"
	.p2align	3, 0x0
".objc_selector_classExtra_i160:8":
	.xword	.objc_sel_name_classExtra
	.xword	".objc_sel_types_i160:8"
	.size	".objc_selector_classExtra_i160:8", 16

	.type	.objc_method_list.1,@object     // @.objc_method_list.1
	.data
	.p2align	3, 0x0
.objc_method_list.1:
	.xword	0
	.word	1                               // 0x1
	.zero	4
	.xword	24                              // 0x18
	.xword	_c_Mine_Extra_classExtra
	.xword	".objc_selector_classExtra_i160:8"
	.xword	.L__unnamed_3
	.size	.objc_method_list.1, 48

	.type	.objc_protocol_list,@object     // @.objc_protocol_list
	.local	.objc_protocol_list
	.comm	.objc_protocol_list,16,8
	.type	.objc_protocol_method_list,@object // @.objc_protocol_method_list
	.p2align	3, 0x0
.objc_protocol_method_list:
	.word	1                               // 0x1
	.word	16                              // 0x10
	.xword	".objc_selector_print_v160:8"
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

	.type	.L__unnamed_5,@object           // @4
	.section	.rodata.str1.1,"aMS",@progbits,1
.L__unnamed_5:
	.asciz	"Printable"
	.size	.L__unnamed_5, 10

	.type	._OBJC_PROTOCOL_Printable,@object // @._OBJC_PROTOCOL_Printable
	.section	__objc_protocols,"awG",@progbits,._OBJC_PROTOCOL_Printable,comdat
	.globl	._OBJC_PROTOCOL_Printable
	.p2align	3, 0x0
._OBJC_PROTOCOL_Printable:
	.xword	4
	.xword	.L__unnamed_5
	.xword	.objc_protocol_list
	.xword	.objc_protocol_method_list
	.xword	.objc_protocol_method_list.3
	.xword	.objc_protocol_method_list.2
	.xword	.objc_protocol_method_list.4
	.xword	0
	.xword	0
	.xword	0
	.xword	0
	.size	._OBJC_PROTOCOL_Printable, 88

	.type	.objc_protocol_list.5,@object   // @.objc_protocol_list.5
	.data
	.p2align	3, 0x0
.objc_protocol_list.5:
	.xword	0
	.xword	1                               // 0x1
	.xword	._OBJC_PROTOCOL_Printable
	.size	.objc_protocol_list.5, 24

	.type	.L__unnamed_6,@object           // @5
	.section	.rodata.str1.1,"aMS",@progbits,1
.L__unnamed_6:
	.asciz	"computed"
	.size	.L__unnamed_6, 9

	.type	.L__unnamed_7,@object           // @6
.L__unnamed_7:
	.asciz	"Ti,R"
	.size	.L__unnamed_7, 5

	.type	.L__unnamed_8,@object           // @7
.L__unnamed_8:
	.asciz	"i"
	.size	.L__unnamed_8, 2

	.type	.objc_property_list,@object     // @.objc_property_list
	.data
	.p2align	3, 0x0
.objc_property_list:
	.word	1                               // 0x1
	.word	40                              // 0x28
	.xword	0
	.xword	.L__unnamed_6
	.xword	.L__unnamed_7
	.xword	.L__unnamed_8
	.xword	".objc_selector_computed_i160:8"
	.xword	0
	.size	.objc_property_list, 56

	.type	.objc_category_MineExtra,@object // @.objc_category_MineExtra
	.section	__objc_cats,"awR",@progbits,unique,2
	.p2align	3, 0x0
.objc_category_MineExtra:
	.xword	.L__unnamed_2
	.xword	.L__unnamed_1
	.xword	.objc_method_list
	.xword	.objc_method_list.1
	.xword	.objc_protocol_list.5
	.xword	.objc_property_list
	.xword	0
	.size	.objc_category_MineExtra, 56

	.type	.L__unnamed_9,@object           // @8
	.section	.rodata.str1.1,"aMS",@progbits,1
.L__unnamed_9:
	.asciz	"Helpers"
	.size	.L__unnamed_9, 8

	.type	.L__unnamed_10,@object          // @9
.L__unnamed_10:
	.asciz	"Object"
	.size	.L__unnamed_10, 7

	.hidden	.objc_sel_name_helper           // @.objc_sel_name_helper
	.type	.objc_sel_name_helper,@object
	.section	.rodata..objc_sel_name_helper,"aG",@progbits,.objc_sel_name_helper,comdat
	.weak	.objc_sel_name_helper
	.p2align	2, 0x0
.objc_sel_name_helper:
	.asciz	"helper"
	.size	.objc_sel_name_helper, 7

	.hidden	".objc_selector_helper_i160:8"  // @".objc_selector_helper_i16\010:8"
	.type	".objc_selector_helper_i160:8",@object
	.section	__objc_selectors,"awG",@progbits,".objc_selector_helper_i160:8",comdat
	.weak	".objc_selector_helper_i160:8"
	.p2align	3, 0x0
".objc_selector_helper_i160:8":
	.xword	.objc_sel_name_helper
	.xword	".objc_sel_types_i160:8"
	.size	".objc_selector_helper_i160:8", 16

	.type	.objc_method_list.6,@object     // @.objc_method_list.6
	.data
	.p2align	3, 0x0
.objc_method_list.6:
	.xword	0
	.word	1                               // 0x1
	.zero	4
	.xword	24                              // 0x18
	.xword	_i_Object_Helpers_helper
	.xword	".objc_selector_helper_i160:8"
	.xword	.L__unnamed_3
	.size	.objc_method_list.6, 48

	.type	.objc_protocol_list.7,@object   // @.objc_protocol_list.7
	.local	.objc_protocol_list.7
	.comm	.objc_protocol_list.7,16,8
	.type	.objc_category_ObjectHelpers,@object // @.objc_category_ObjectHelpers
	.section	__objc_cats,"awR",@progbits,unique,3
	.p2align	3, 0x0
.objc_category_ObjectHelpers:
	.xword	.L__unnamed_9
	.xword	.L__unnamed_10
	.xword	.objc_method_list.6
	.xword	0
	.xword	.objc_protocol_list.7
	.xword	0
	.xword	0
	.size	.objc_category_ObjectHelpers, 56

	.type	.L__unnamed_11,@object          // @10
	.section	.rodata.str1.1,"aMS",@progbits,1
.L__unnamed_11:
	.asciz	"Ext"
	.size	.L__unnamed_11, 4

	.type	._OBJC_METACLASS_Ext,@object    // @._OBJC_METACLASS_Ext
	.data
	.p2align	3, 0x0
._OBJC_METACLASS_Ext:
	.xword	0
	.xword	0
	.xword	.L__unnamed_11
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
	.size	._OBJC_METACLASS_Ext, 136

	.hidden	.objc_sel_name_secret           // @.objc_sel_name_secret
	.type	.objc_sel_name_secret,@object
	.section	.rodata..objc_sel_name_secret,"aG",@progbits,.objc_sel_name_secret,comdat
	.weak	.objc_sel_name_secret
	.p2align	2, 0x0
.objc_sel_name_secret:
	.asciz	"secret"
	.size	.objc_sel_name_secret, 7

	.hidden	".objc_selector_secret_i160:8"  // @".objc_selector_secret_i16\010:8"
	.type	".objc_selector_secret_i160:8",@object
	.section	__objc_selectors,"awG",@progbits,".objc_selector_secret_i160:8",comdat
	.weak	".objc_selector_secret_i160:8"
	.p2align	3, 0x0
".objc_selector_secret_i160:8":
	.xword	.objc_sel_name_secret
	.xword	".objc_sel_types_i160:8"
	.size	".objc_selector_secret_i160:8", 16

	.type	.objc_method_list.8,@object     // @.objc_method_list.8
	.data
	.p2align	3, 0x0
.objc_method_list.8:
	.xword	0
	.word	1                               // 0x1
	.zero	4
	.xword	24                              // 0x18
	.xword	_i_Ext__secret
	.xword	".objc_selector_secret_i160:8"
	.xword	.L__unnamed_3
	.size	.objc_method_list.8, 48

	.type	._OBJC_CLASS_Ext,@object        // @._OBJC_CLASS_Ext
	.globl	._OBJC_CLASS_Ext
	.p2align	3, 0x0
._OBJC_CLASS_Ext:
	.xword	._OBJC_METACLASS_Ext
	.xword	._OBJC_CLASS_Object
	.xword	.L__unnamed_11
	.xword	0                               // 0x0
	.xword	0                               // 0x0
	.xword	0                               // 0x0
	.xword	0
	.xword	.objc_method_list.8
	.xword	0
	.xword	0
	.xword	0
	.xword	0
	.xword	0
	.xword	0
	.xword	0
	.xword	0                               // 0x0
	.xword	0
	.size	._OBJC_CLASS_Ext, 136

	.type	._OBJC_REF_CLASS_Ext,@object    // @._OBJC_REF_CLASS_Ext
	.section	__objc_class_refs,"aw",@progbits
	.globl	._OBJC_REF_CLASS_Ext
	.p2align	3, 0x0
._OBJC_REF_CLASS_Ext:
	.xword	._OBJC_CLASS_Ext
	.size	._OBJC_REF_CLASS_Ext, 8

	.type	._OBJC_INIT_CLASS_Ext,@object   // @._OBJC_INIT_CLASS_Ext
	.section	__objc_classes,"awR",@progbits,unique,4
	.globl	._OBJC_INIT_CLASS_Ext
	.p2align	3, 0x0
._OBJC_INIT_CLASS_Ext:
	.xword	._OBJC_CLASS_Ext
	.size	._OBJC_INIT_CLASS_Ext, 8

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
	.section	.init_array,"awGR",@init_array,.objc_ctor,comdat,unique,5
	.weak	.objc_ctor
	.p2align	3, 0x0
.objc_ctor:
	.xword	.objcv2_load_function
	.size	.objc_ctor, 8

	.hidden	.objc_null_selector             // @.objc_null_selector
	.type	.objc_null_selector,@object
	.section	__objc_selectors,"awGR",@progbits,.objc_null_selector,comdat,unique,6
	.weak	.objc_null_selector
	.p2align	3, 0x0
.objc_null_selector:
	.zero	16
	.size	.objc_null_selector, 16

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

	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym _i_Mine_Extra_extra
	.addrsig_sym _c_Mine_Extra_classExtra
	.addrsig_sym _i_Mine_Extra_print
	.addrsig_sym _i_Mine_Extra_computed
	.addrsig_sym _i_Object_Helpers_helper
	.addrsig_sym _i_Ext__secret
	.addrsig_sym .objcv2_load_function
	.addrsig_sym __objc_load
	.addrsig_sym ._OBJC_METACLASS_Mine
	.addrsig_sym ._OBJC_CLASS_Object
	.addrsig_sym ._OBJC_CLASS_Mine
	.addrsig_sym ._OBJC_INIT_CLASS_Mine
	.addrsig_sym .objc_sel_name_extra
	.addrsig_sym ".objc_sel_types_i160:8"
	.addrsig_sym ".objc_selector_extra_i160:8"
	.addrsig_sym .objc_sel_name_print
	.addrsig_sym ".objc_sel_types_v160:8"
	.addrsig_sym ".objc_selector_print_v160:8"
	.addrsig_sym .objc_sel_name_computed
	.addrsig_sym ".objc_selector_computed_i160:8"
	.addrsig_sym .objc_method_list
	.addrsig_sym .objc_sel_name_classExtra
	.addrsig_sym ".objc_selector_classExtra_i160:8"
	.addrsig_sym .objc_method_list.1
	.addrsig_sym .objc_protocol_list
	.addrsig_sym .objc_protocol_method_list
	.addrsig_sym .objc_protocol_method_list.2
	.addrsig_sym .objc_protocol_method_list.3
	.addrsig_sym .objc_protocol_method_list.4
	.addrsig_sym ._OBJC_PROTOCOL_Printable
	.addrsig_sym .objc_protocol_list.5
	.addrsig_sym .objc_property_list
	.addrsig_sym .objc_category_MineExtra
	.addrsig_sym .objc_sel_name_helper
	.addrsig_sym ".objc_selector_helper_i160:8"
	.addrsig_sym .objc_method_list.6
	.addrsig_sym .objc_protocol_list.7
	.addrsig_sym .objc_category_ObjectHelpers
	.addrsig_sym ._OBJC_METACLASS_Ext
	.addrsig_sym .objc_sel_name_secret
	.addrsig_sym ".objc_selector_secret_i160:8"
	.addrsig_sym .objc_method_list.8
	.addrsig_sym ._OBJC_CLASS_Ext
	.addrsig_sym ._OBJC_INIT_CLASS_Ext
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
	.addrsig_sym .objc_null_protocol_ref
	.addrsig_sym .objc_null_class_alias
	.addrsig_sym .objc_null_constant_string
