	.text
	.p2align	2                               // -- Begin function _c_Loaded__load
	.type	_c_Loaded__load,@function
_c_Loaded__load:                        // @_c_Loaded__load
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
	mov	x0, xzr
	bl	t_use
	.cfi_def_cfa wsp, 32
	ldp	x29, x30, [sp, #16]             // 16-byte Folded Reload
	add	sp, sp, #32
	.cfi_def_cfa_offset 0
	.cfi_restore w30
	.cfi_restore w29
	ret
.Lfunc_end0:
	.size	_c_Loaded__load, .Lfunc_end0-_c_Loaded__load
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _c_Loaded__initialize
	.type	_c_Loaded__initialize,@function
_c_Loaded__initialize:                  // @_c_Loaded__initialize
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
	mov	x0, xzr
	bl	t_use
	.cfi_def_cfa wsp, 32
	ldp	x29, x30, [sp, #16]             // 16-byte Folded Reload
	add	sp, sp, #32
	.cfi_def_cfa_offset 0
	.cfi_restore w30
	.cfi_restore w29
	ret
.Lfunc_end1:
	.size	_c_Loaded__initialize, .Lfunc_end1-_c_Loaded__initialize
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _c_Loaded_Cat_load
	.type	_c_Loaded_Cat_load,@function
_c_Loaded_Cat_load:                     // @_c_Loaded_Cat_load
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
	mov	x0, xzr
	bl	t_use
	.cfi_def_cfa wsp, 32
	ldp	x29, x30, [sp, #16]             // 16-byte Folded Reload
	add	sp, sp, #32
	.cfi_def_cfa_offset 0
	.cfi_restore w30
	.cfi_restore w29
	ret
.Lfunc_end2:
	.size	_c_Loaded_Cat_load, .Lfunc_end2-_c_Loaded_Cat_load
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function t_ctor
	.type	t_ctor,@function
t_ctor:                                 // @t_ctor
	.cfi_startproc
// %bb.0:
	stp	x29, x30, [sp, #-16]!           // 16-byte Folded Spill
	.cfi_def_cfa_offset 16
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	mov	x0, xzr
	bl	t_use
	.cfi_def_cfa wsp, 16
	ldp	x29, x30, [sp], #16             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w30
	.cfi_restore w29
	ret
.Lfunc_end3:
	.size	t_ctor, .Lfunc_end3-t_ctor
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
	.asciz	"Loaded"
	.size	.L__unnamed_1, 7

	.hidden	.objc_sel_name_load             // @.objc_sel_name_load
	.type	.objc_sel_name_load,@object
	.section	.rodata..objc_sel_name_load,"aG",@progbits,.objc_sel_name_load,comdat
	.weak	.objc_sel_name_load
	.p2align	2, 0x0
.objc_sel_name_load:
	.asciz	"load"
	.size	.objc_sel_name_load, 5

	.hidden	".objc_sel_types_v160:8"        // @".objc_sel_types_v16\010:8"
	.type	".objc_sel_types_v160:8",@object
	.section	".rodata..objc_sel_types_v160:8","aG",@progbits,".objc_sel_types_v160:8",comdat
	.weak	".objc_sel_types_v160:8"
	.p2align	2, 0x0
".objc_sel_types_v160:8":
	.asciz	"v16@0:8"
	.size	".objc_sel_types_v160:8", 8

	.hidden	".objc_selector_load_v160:8"    // @".objc_selector_load_v16\010:8"
	.type	".objc_selector_load_v160:8",@object
	.section	__objc_selectors,"awG",@progbits,".objc_selector_load_v160:8",comdat
	.weak	".objc_selector_load_v160:8"
	.p2align	3, 0x0
".objc_selector_load_v160:8":
	.xword	.objc_sel_name_load
	.xword	".objc_sel_types_v160:8"
	.size	".objc_selector_load_v160:8", 16

	.type	.L__unnamed_2,@object           // @1
	.section	.rodata.str1.1,"aMS",@progbits,1
.L__unnamed_2:
	.asciz	"v16@0:8"
	.size	.L__unnamed_2, 8

	.hidden	.objc_sel_name_initialize       // @.objc_sel_name_initialize
	.type	.objc_sel_name_initialize,@object
	.section	.rodata..objc_sel_name_initialize,"aG",@progbits,.objc_sel_name_initialize,comdat
	.weak	.objc_sel_name_initialize
	.p2align	2, 0x0
.objc_sel_name_initialize:
	.asciz	"initialize"
	.size	.objc_sel_name_initialize, 11

	.hidden	".objc_selector_initialize_v160:8" // @".objc_selector_initialize_v16\010:8"
	.type	".objc_selector_initialize_v160:8",@object
	.section	__objc_selectors,"awG",@progbits,".objc_selector_initialize_v160:8",comdat
	.weak	".objc_selector_initialize_v160:8"
	.p2align	3, 0x0
".objc_selector_initialize_v160:8":
	.xword	.objc_sel_name_initialize
	.xword	".objc_sel_types_v160:8"
	.size	".objc_selector_initialize_v160:8", 16

	.type	.objc_method_list,@object       // @.objc_method_list
	.data
	.p2align	3, 0x0
.objc_method_list:
	.xword	0
	.word	2                               // 0x2
	.zero	4
	.xword	24                              // 0x18
	.xword	_c_Loaded__load
	.xword	".objc_selector_load_v160:8"
	.xword	.L__unnamed_2
	.xword	_c_Loaded__initialize
	.xword	".objc_selector_initialize_v160:8"
	.xword	.L__unnamed_2
	.size	.objc_method_list, 72

	.type	._OBJC_METACLASS_Loaded,@object // @._OBJC_METACLASS_Loaded
	.p2align	3, 0x0
._OBJC_METACLASS_Loaded:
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
	.size	._OBJC_METACLASS_Loaded, 136

	.type	._OBJC_CLASS_Loaded,@object     // @._OBJC_CLASS_Loaded
	.globl	._OBJC_CLASS_Loaded
	.p2align	3, 0x0
._OBJC_CLASS_Loaded:
	.xword	._OBJC_METACLASS_Loaded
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
	.size	._OBJC_CLASS_Loaded, 136

	.type	._OBJC_REF_CLASS_Loaded,@object // @._OBJC_REF_CLASS_Loaded
	.section	__objc_class_refs,"aw",@progbits
	.globl	._OBJC_REF_CLASS_Loaded
	.p2align	3, 0x0
._OBJC_REF_CLASS_Loaded:
	.xword	._OBJC_CLASS_Loaded
	.size	._OBJC_REF_CLASS_Loaded, 8

	.type	._OBJC_INIT_CLASS_Loaded,@object // @._OBJC_INIT_CLASS_Loaded
	.section	__objc_classes,"awR",@progbits,unique,1
	.globl	._OBJC_INIT_CLASS_Loaded
	.p2align	3, 0x0
._OBJC_INIT_CLASS_Loaded:
	.xword	._OBJC_CLASS_Loaded
	.size	._OBJC_INIT_CLASS_Loaded, 8

	.type	.L__unnamed_3,@object           // @2
	.section	.rodata.str1.1,"aMS",@progbits,1
.L__unnamed_3:
	.asciz	"Cat"
	.size	.L__unnamed_3, 4

	.type	.objc_method_list.1,@object     // @.objc_method_list.1
	.data
	.p2align	3, 0x0
.objc_method_list.1:
	.xword	0
	.word	1                               // 0x1
	.zero	4
	.xword	24                              // 0x18
	.xword	_c_Loaded_Cat_load
	.xword	".objc_selector_load_v160:8"
	.xword	.L__unnamed_2
	.size	.objc_method_list.1, 48

	.type	.objc_protocol_list,@object     // @.objc_protocol_list
	.local	.objc_protocol_list
	.comm	.objc_protocol_list,16,8
	.type	.objc_category_LoadedCat,@object // @.objc_category_LoadedCat
	.section	__objc_cats,"awR",@progbits,unique,2
	.p2align	3, 0x0
.objc_category_LoadedCat:
	.xword	.L__unnamed_3
	.xword	.L__unnamed_1
	.xword	0
	.xword	.objc_method_list.1
	.xword	.objc_protocol_list
	.xword	0
	.xword	0
	.size	.objc_category_LoadedCat, 56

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
	.section	.init_array,"awGR",@init_array,.objc_ctor,comdat,unique,3
	.weak	.objc_ctor
	.p2align	3, 0x0
.objc_ctor:
	.xword	.objcv2_load_function
	.size	.objc_ctor, 8

	.hidden	.objc_null_selector             // @.objc_null_selector
	.type	.objc_null_selector,@object
	.section	__objc_selectors,"awGR",@progbits,.objc_null_selector,comdat,unique,4
	.weak	.objc_null_selector
	.p2align	3, 0x0
.objc_null_selector:
	.zero	16
	.size	.objc_null_selector, 16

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

	.section	.init_array,"aw",@init_array
	.p2align	3, 0x0
	.xword	t_ctor
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym _c_Loaded__load
	.addrsig_sym t_use
	.addrsig_sym _c_Loaded__initialize
	.addrsig_sym _c_Loaded_Cat_load
	.addrsig_sym t_ctor
	.addrsig_sym .objcv2_load_function
	.addrsig_sym __objc_load
	.addrsig_sym .objc_sel_name_load
	.addrsig_sym ".objc_sel_types_v160:8"
	.addrsig_sym ".objc_selector_load_v160:8"
	.addrsig_sym .objc_sel_name_initialize
	.addrsig_sym ".objc_selector_initialize_v160:8"
	.addrsig_sym .objc_method_list
	.addrsig_sym ._OBJC_METACLASS_Loaded
	.addrsig_sym ._OBJC_CLASS_Object
	.addrsig_sym ._OBJC_CLASS_Loaded
	.addrsig_sym ._OBJC_INIT_CLASS_Loaded
	.addrsig_sym .objc_method_list.1
	.addrsig_sym .objc_protocol_list
	.addrsig_sym .objc_category_LoadedCat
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
	.addrsig_sym .objc_null_protocol
	.addrsig_sym .objc_null_protocol_ref
	.addrsig_sym .objc_null_class_alias
	.addrsig_sym .objc_null_constant_string
