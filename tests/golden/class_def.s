	.text
	.p2align	2                               // -- Begin function _c_Root__alloc
	.type	_c_Root__alloc,@function
_c_Root__alloc:                         // @_c_Root__alloc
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
.Lfunc_end0:
	.size	_c_Root__alloc, .Lfunc_end0-_c_Root__alloc
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _i_Root__init
	.type	_i_Root__init,@function
_i_Root__init:                          // @_i_Root__init
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #16
	.cfi_def_cfa_offset 16
	str	x0, [sp, #8]
	str	x1, [sp]
	ldr	x0, [sp, #8]
	add	sp, sp, #16
	.cfi_def_cfa_offset 0
	ret
.Lfunc_end1:
	.size	_i_Root__init, .Lfunc_end1-_i_Root__init
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _i_Child__value
	.type	_i_Child__value,@function
_i_Child__value:                        // @_i_Child__value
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
.Lfunc_end2:
	.size	_i_Child__value, .Lfunc_end2-_i_Child__value
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _c_Child__count
	.type	_c_Child__count,@function
_c_Child__count:                        // @_c_Child__count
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
.Lfunc_end3:
	.size	_c_Child__count, .Lfunc_end3-_c_Child__count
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
	.asciz	"Root"
	.size	.L__unnamed_1, 5

	.hidden	.objc_sel_name_alloc            // @.objc_sel_name_alloc
	.type	.objc_sel_name_alloc,@object
	.section	.rodata..objc_sel_name_alloc,"aG",@progbits,.objc_sel_name_alloc,comdat
	.weak	.objc_sel_name_alloc
	.p2align	2, 0x0
.objc_sel_name_alloc:
	.asciz	"alloc"
	.size	.objc_sel_name_alloc, 6

	.hidden	".objc_sel_types_160:8"         // @".objc_sel_types_\0116\010:8"
	.type	".objc_sel_types_160:8",@object
	.section	".rodata..objc_sel_types_160:8","aG",@progbits,".objc_sel_types_160:8",comdat
	.weak	".objc_sel_types_160:8"
	.p2align	2, 0x0
".objc_sel_types_160:8":
	.asciz	"@16@0:8"
	.size	".objc_sel_types_160:8", 8

	.hidden	".objc_selector_alloc_160:8"    // @".objc_selector_alloc_\0116\010:8"
	.type	".objc_selector_alloc_160:8",@object
	.section	__objc_selectors,"awG",@progbits,".objc_selector_alloc_160:8",comdat
	.weak	".objc_selector_alloc_160:8"
	.p2align	3, 0x0
".objc_selector_alloc_160:8":
	.xword	.objc_sel_name_alloc
	.xword	".objc_sel_types_160:8"
	.size	".objc_selector_alloc_160:8", 16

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
	.xword	_c_Root__alloc
	.xword	".objc_selector_alloc_160:8"
	.xword	.L__unnamed_2
	.size	.objc_method_list, 48

	.type	._OBJC_METACLASS_Root,@object   // @._OBJC_METACLASS_Root
	.p2align	3, 0x0
._OBJC_METACLASS_Root:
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
	.size	._OBJC_METACLASS_Root, 136

	.type	.L__unnamed_3,@object           // @2
	.section	.rodata.str1.1,"aMS",@progbits,1
.L__unnamed_3:
	.asciz	"isa"
	.size	.L__unnamed_3, 4

	.type	.L__unnamed_4,@object           // @3
.L__unnamed_4:
	.asciz	"#"
	.size	.L__unnamed_4, 2

	.type	"__objc_ivar_offset_Root.isa.#",@object // @"__objc_ivar_offset_Root.isa.#"
	.bss
	.globl	"__objc_ivar_offset_Root.isa.#"
	.p2align	2, 0x0
"__objc_ivar_offset_Root.isa.#":
	.word	0                               // 0x0
	.size	"__objc_ivar_offset_Root.isa.#", 4

	.type	.L.objc_ivar_list,@object       // @.objc_ivar_list
	.data
	.p2align	3, 0x0
.L.objc_ivar_list:
	.word	1                               // 0x1
	.zero	4
	.xword	32                              // 0x20
	.xword	.L__unnamed_3
	.xword	.L__unnamed_4
	.xword	"__objc_ivar_offset_Root.isa.#"
	.word	8                               // 0x8
	.word	28                              // 0x1c
	.size	.L.objc_ivar_list, 48

	.hidden	.objc_sel_name_init             // @.objc_sel_name_init
	.type	.objc_sel_name_init,@object
	.section	.rodata..objc_sel_name_init,"aG",@progbits,.objc_sel_name_init,comdat
	.weak	.objc_sel_name_init
	.p2align	2, 0x0
.objc_sel_name_init:
	.asciz	"init"
	.size	.objc_sel_name_init, 5

	.hidden	".objc_selector_init_160:8"     // @".objc_selector_init_\0116\010:8"
	.type	".objc_selector_init_160:8",@object
	.section	__objc_selectors,"awG",@progbits,".objc_selector_init_160:8",comdat
	.weak	".objc_selector_init_160:8"
	.p2align	3, 0x0
".objc_selector_init_160:8":
	.xword	.objc_sel_name_init
	.xword	".objc_sel_types_160:8"
	.size	".objc_selector_init_160:8", 16

	.type	.objc_method_list.1,@object     // @.objc_method_list.1
	.data
	.p2align	3, 0x0
.objc_method_list.1:
	.xword	0
	.word	1                               // 0x1
	.zero	4
	.xword	24                              // 0x18
	.xword	_i_Root__init
	.xword	".objc_selector_init_160:8"
	.xword	.L__unnamed_2
	.size	.objc_method_list.1, 48

	.type	._OBJC_CLASS_Root,@object       // @._OBJC_CLASS_Root
	.globl	._OBJC_CLASS_Root
	.p2align	3, 0x0
._OBJC_CLASS_Root:
	.xword	._OBJC_METACLASS_Root
	.xword	0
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
	.xword	0
	.size	._OBJC_CLASS_Root, 136

	.type	._OBJC_REF_CLASS_Root,@object   // @._OBJC_REF_CLASS_Root
	.section	__objc_class_refs,"aw",@progbits
	.globl	._OBJC_REF_CLASS_Root
	.p2align	3, 0x0
._OBJC_REF_CLASS_Root:
	.xword	._OBJC_CLASS_Root
	.size	._OBJC_REF_CLASS_Root, 8

	.type	._OBJC_INIT_CLASS_Root,@object  // @._OBJC_INIT_CLASS_Root
	.section	__objc_classes,"awR",@progbits,unique,1
	.globl	._OBJC_INIT_CLASS_Root
	.p2align	3, 0x0
._OBJC_INIT_CLASS_Root:
	.xword	._OBJC_CLASS_Root
	.size	._OBJC_INIT_CLASS_Root, 8

	.type	.L__unnamed_5,@object           // @4
	.section	.rodata.str1.1,"aMS",@progbits,1
.L__unnamed_5:
	.asciz	"Child"
	.size	.L__unnamed_5, 6

	.hidden	.objc_sel_name_count            // @.objc_sel_name_count
	.type	.objc_sel_name_count,@object
	.section	.rodata..objc_sel_name_count,"aG",@progbits,.objc_sel_name_count,comdat
	.weak	.objc_sel_name_count
	.p2align	2, 0x0
.objc_sel_name_count:
	.asciz	"count"
	.size	.objc_sel_name_count, 6

	.hidden	".objc_sel_types_i160:8"        // @".objc_sel_types_i16\010:8"
	.type	".objc_sel_types_i160:8",@object
	.section	".rodata..objc_sel_types_i160:8","aG",@progbits,".objc_sel_types_i160:8",comdat
	.weak	".objc_sel_types_i160:8"
	.p2align	2, 0x0
".objc_sel_types_i160:8":
	.asciz	"i16@0:8"
	.size	".objc_sel_types_i160:8", 8

	.hidden	".objc_selector_count_i160:8"   // @".objc_selector_count_i16\010:8"
	.type	".objc_selector_count_i160:8",@object
	.section	__objc_selectors,"awG",@progbits,".objc_selector_count_i160:8",comdat
	.weak	".objc_selector_count_i160:8"
	.p2align	3, 0x0
".objc_selector_count_i160:8":
	.xword	.objc_sel_name_count
	.xword	".objc_sel_types_i160:8"
	.size	".objc_selector_count_i160:8", 16

	.type	.L__unnamed_6,@object           // @5
	.section	.rodata.str1.1,"aMS",@progbits,1
.L__unnamed_6:
	.asciz	"i16@0:8"
	.size	.L__unnamed_6, 8

	.type	.objc_method_list.2,@object     // @.objc_method_list.2
	.data
	.p2align	3, 0x0
.objc_method_list.2:
	.xword	0
	.word	1                               // 0x1
	.zero	4
	.xword	24                              // 0x18
	.xword	_c_Child__count
	.xword	".objc_selector_count_i160:8"
	.xword	.L__unnamed_6
	.size	.objc_method_list.2, 48

	.type	._OBJC_METACLASS_Child,@object  // @._OBJC_METACLASS_Child
	.p2align	3, 0x0
._OBJC_METACLASS_Child:
	.xword	0
	.xword	0
	.xword	.L__unnamed_5
	.xword	0                               // 0x0
	.xword	1                               // 0x1
	.xword	0                               // 0x0
	.xword	0
	.xword	.objc_method_list.2
	.xword	0
	.xword	0
	.xword	0
	.xword	0
	.xword	0
	.xword	0
	.xword	0
	.xword	0                               // 0x0
	.xword	0
	.size	._OBJC_METACLASS_Child, 136

	.hidden	.objc_sel_name_value            // @.objc_sel_name_value
	.type	.objc_sel_name_value,@object
	.section	.rodata..objc_sel_name_value,"aG",@progbits,.objc_sel_name_value,comdat
	.weak	.objc_sel_name_value
	.p2align	2, 0x0
.objc_sel_name_value:
	.asciz	"value"
	.size	.objc_sel_name_value, 6

	.hidden	".objc_selector_value_i160:8"   // @".objc_selector_value_i16\010:8"
	.type	".objc_selector_value_i160:8",@object
	.section	__objc_selectors,"awG",@progbits,".objc_selector_value_i160:8",comdat
	.weak	".objc_selector_value_i160:8"
	.p2align	3, 0x0
".objc_selector_value_i160:8":
	.xword	.objc_sel_name_value
	.xword	".objc_sel_types_i160:8"
	.size	".objc_selector_value_i160:8", 16

	.type	.objc_method_list.3,@object     // @.objc_method_list.3
	.data
	.p2align	3, 0x0
.objc_method_list.3:
	.xword	0
	.word	1                               // 0x1
	.zero	4
	.xword	24                              // 0x18
	.xword	_i_Child__value
	.xword	".objc_selector_value_i160:8"
	.xword	.L__unnamed_6
	.size	.objc_method_list.3, 48

	.type	._OBJC_CLASS_Child,@object      // @._OBJC_CLASS_Child
	.globl	._OBJC_CLASS_Child
	.p2align	3, 0x0
._OBJC_CLASS_Child:
	.xword	._OBJC_METACLASS_Child
	.xword	._OBJC_CLASS_Root
	.xword	.L__unnamed_5
	.xword	0                               // 0x0
	.xword	0                               // 0x0
	.xword	0                               // 0x0
	.xword	0
	.xword	.objc_method_list.3
	.xword	0
	.xword	0
	.xword	0
	.xword	0
	.xword	0
	.xword	0
	.xword	0
	.xword	0                               // 0x0
	.xword	0
	.size	._OBJC_CLASS_Child, 136

	.type	._OBJC_REF_CLASS_Child,@object  // @._OBJC_REF_CLASS_Child
	.section	__objc_class_refs,"aw",@progbits
	.globl	._OBJC_REF_CLASS_Child
	.p2align	3, 0x0
._OBJC_REF_CLASS_Child:
	.xword	._OBJC_CLASS_Child
	.size	._OBJC_REF_CLASS_Child, 8

	.type	._OBJC_INIT_CLASS_Child,@object // @._OBJC_INIT_CLASS_Child
	.section	__objc_classes,"awR",@progbits,unique,2
	.globl	._OBJC_INIT_CLASS_Child
	.p2align	3, 0x0
._OBJC_INIT_CLASS_Child:
	.xword	._OBJC_CLASS_Child
	.size	._OBJC_INIT_CLASS_Child, 8

	.type	.L__unnamed_7,@object           // @6
	.section	.rodata.str1.1,"aMS",@progbits,1
.L__unnamed_7:
	.asciz	"Local"
	.size	.L__unnamed_7, 6

	.type	._OBJC_METACLASS_Local,@object  // @._OBJC_METACLASS_Local
	.data
	.p2align	3, 0x0
._OBJC_METACLASS_Local:
	.xword	0
	.xword	0
	.xword	.L__unnamed_7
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
	.size	._OBJC_METACLASS_Local, 136

	.type	._OBJC_CLASS_Local,@object      // @._OBJC_CLASS_Local
	.globl	._OBJC_CLASS_Local
	.p2align	3, 0x0
._OBJC_CLASS_Local:
	.xword	._OBJC_METACLASS_Local
	.xword	._OBJC_CLASS_Object
	.xword	.L__unnamed_7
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
	.size	._OBJC_CLASS_Local, 136

	.type	._OBJC_REF_CLASS_Local,@object  // @._OBJC_REF_CLASS_Local
	.section	__objc_class_refs,"aw",@progbits
	.globl	._OBJC_REF_CLASS_Local
	.p2align	3, 0x0
._OBJC_REF_CLASS_Local:
	.xword	._OBJC_CLASS_Local
	.size	._OBJC_REF_CLASS_Local, 8

	.type	._OBJC_INIT_CLASS_Local,@object // @._OBJC_INIT_CLASS_Local
	.section	__objc_classes,"awR",@progbits,unique,3
	.globl	._OBJC_INIT_CLASS_Local
	.p2align	3, 0x0
._OBJC_INIT_CLASS_Local:
	.xword	._OBJC_CLASS_Local
	.size	._OBJC_INIT_CLASS_Local, 8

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
	.section	.init_array,"awGR",@init_array,.objc_ctor,comdat,unique,4
	.weak	.objc_ctor
	.p2align	3, 0x0
.objc_ctor:
	.xword	.objcv2_load_function
	.size	.objc_ctor, 8

	.hidden	.objc_null_selector             // @.objc_null_selector
	.type	.objc_null_selector,@object
	.section	__objc_selectors,"awGR",@progbits,.objc_null_selector,comdat,unique,5
	.weak	.objc_null_selector
	.p2align	3, 0x0
.objc_null_selector:
	.zero	16
	.size	.objc_null_selector, 16

	.hidden	.objc_null_category             // @.objc_null_category
	.type	.objc_null_category,@object
	.section	__objc_cats,"awGR",@progbits,.objc_null_category,comdat,unique,6
	.weak	.objc_null_category
	.p2align	3, 0x0
.objc_null_category:
	.zero	56
	.size	.objc_null_category, 56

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

	.hidden	.objc_null_constant_string      // @.objc_null_constant_string
	.type	.objc_null_constant_string,@object
	.section	__objc_constant_string,"awGR",@progbits,.objc_null_constant_string,comdat,unique,10
	.weak	.objc_null_constant_string
	.p2align	3, 0x0
.objc_null_constant_string:
	.zero	32
	.size	.objc_null_constant_string, 32

	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym _c_Root__alloc
	.addrsig_sym _i_Root__init
	.addrsig_sym _i_Child__value
	.addrsig_sym _c_Child__count
	.addrsig_sym .objcv2_load_function
	.addrsig_sym __objc_load
	.addrsig_sym .objc_sel_name_alloc
	.addrsig_sym ".objc_sel_types_160:8"
	.addrsig_sym ".objc_selector_alloc_160:8"
	.addrsig_sym .objc_method_list
	.addrsig_sym ._OBJC_METACLASS_Root
	.addrsig_sym "__objc_ivar_offset_Root.isa.#"
	.addrsig_sym .L.objc_ivar_list
	.addrsig_sym .objc_sel_name_init
	.addrsig_sym ".objc_selector_init_160:8"
	.addrsig_sym .objc_method_list.1
	.addrsig_sym ._OBJC_CLASS_Root
	.addrsig_sym ._OBJC_INIT_CLASS_Root
	.addrsig_sym .objc_sel_name_count
	.addrsig_sym ".objc_sel_types_i160:8"
	.addrsig_sym ".objc_selector_count_i160:8"
	.addrsig_sym .objc_method_list.2
	.addrsig_sym ._OBJC_METACLASS_Child
	.addrsig_sym .objc_sel_name_value
	.addrsig_sym ".objc_selector_value_i160:8"
	.addrsig_sym .objc_method_list.3
	.addrsig_sym ._OBJC_CLASS_Child
	.addrsig_sym ._OBJC_INIT_CLASS_Child
	.addrsig_sym ._OBJC_METACLASS_Local
	.addrsig_sym ._OBJC_CLASS_Object
	.addrsig_sym ._OBJC_CLASS_Local
	.addrsig_sym ._OBJC_INIT_CLASS_Local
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
