	.text
	.p2align	2                               // -- Begin function _c_Bare__make
	.type	_c_Bare__make,@function
_c_Bare__make:                          // @_c_Bare__make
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
	.size	_c_Bare__make, .Lfunc_end0-_c_Bare__make
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _i_Bare__answer
	.type	_i_Bare__answer,@function
_i_Bare__answer:                        // @_i_Bare__answer
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #16
	.cfi_def_cfa_offset 16
	str	x0, [sp, #8]
	str	x1, [sp]
	mov	w0, #42                         // =0x2a
	add	sp, sp, #16
	.cfi_def_cfa_offset 0
	ret
.Lfunc_end1:
	.size	_i_Bare__answer, .Lfunc_end1-_i_Bare__answer
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _i_Leaf__count
	.type	_i_Leaf__count,@function
_i_Leaf__count:                         // @_i_Leaf__count
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #16
	.cfi_def_cfa_offset 16
	str	x0, [sp, #8]
	str	x1, [sp]
	ldr	x8, [sp, #8]
	adrp	x9, __objc_ivar_offset_Leaf.n.i
	ldr	w9, [x9, :lo12:__objc_ivar_offset_Leaf.n.i]
                                        // kill: def $x9 killed $w9
	ldr	w0, [x8, x9]
	add	sp, sp, #16
	.cfi_def_cfa_offset 0
	ret
.Lfunc_end2:
	.size	_i_Leaf__count, .Lfunc_end2-_i_Leaf__count
	.cfi_endproc
                                        // -- End function
	.globl	t_bare                          // -- Begin function t_bare
	.p2align	2
	.type	t_bare,@function
t_bare:                                 // @t_bare
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #32
	.cfi_def_cfa_offset 32
	stp	x29, x30, [sp, #16]             // 16-byte Folded Spill
	add	x29, sp, #16
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	adrp	x8, :got:._OBJC_REF_CLASS_Leaf
	ldr	x8, [x8, :got_lo12:._OBJC_REF_CLASS_Leaf]
	ldr	x0, [x8]
	adrp	x1, ".objc_selector_make_160:8"
	add	x1, x1, :lo12:".objc_selector_make_160:8"
	bl	objc_msgSend
	str	x0, [sp, #8]
	ldr	x0, [sp, #8]
	adrp	x1, ".objc_selector_answer_i160:8"
	add	x1, x1, :lo12:".objc_selector_answer_i160:8"
	bl	objc_msgSend
	str	w0, [sp, #4]                    // 4-byte Folded Spill
	ldr	x0, [sp, #8]
	adrp	x1, ".objc_selector_count_i160:8"
	add	x1, x1, :lo12:".objc_selector_count_i160:8"
	bl	objc_msgSend
	mov	w8, w0
	ldr	w0, [sp, #4]                    // 4-byte Folded Reload
	add	w0, w0, w8
	.cfi_def_cfa wsp, 32
	ldp	x29, x30, [sp, #16]             // 16-byte Folded Reload
	add	sp, sp, #32
	.cfi_def_cfa_offset 0
	.cfi_restore w30
	.cfi_restore w29
	ret
.Lfunc_end3:
	.size	t_bare, .Lfunc_end3-t_bare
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
	.asciz	"Bare"
	.size	.L__unnamed_1, 5

	.hidden	.objc_sel_name_make             // @.objc_sel_name_make
	.type	.objc_sel_name_make,@object
	.section	.rodata..objc_sel_name_make,"aG",@progbits,.objc_sel_name_make,comdat
	.weak	.objc_sel_name_make
	.p2align	2, 0x0
.objc_sel_name_make:
	.asciz	"make"
	.size	.objc_sel_name_make, 5

	.hidden	".objc_sel_types_160:8"         // @".objc_sel_types_\0116\010:8"
	.type	".objc_sel_types_160:8",@object
	.section	".rodata..objc_sel_types_160:8","aG",@progbits,".objc_sel_types_160:8",comdat
	.weak	".objc_sel_types_160:8"
	.p2align	2, 0x0
".objc_sel_types_160:8":
	.asciz	"@16@0:8"
	.size	".objc_sel_types_160:8", 8

	.hidden	".objc_selector_make_160:8"     // @".objc_selector_make_\0116\010:8"
	.type	".objc_selector_make_160:8",@object
	.section	__objc_selectors,"awG",@progbits,".objc_selector_make_160:8",comdat
	.weak	".objc_selector_make_160:8"
	.p2align	3, 0x0
".objc_selector_make_160:8":
	.xword	.objc_sel_name_make
	.xword	".objc_sel_types_160:8"
	.size	".objc_selector_make_160:8", 16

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
	.xword	_c_Bare__make
	.xword	".objc_selector_make_160:8"
	.xword	.L__unnamed_2
	.size	.objc_method_list, 48

	.type	._OBJC_METACLASS_Bare,@object   // @._OBJC_METACLASS_Bare
	.p2align	3, 0x0
._OBJC_METACLASS_Bare:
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
	.size	._OBJC_METACLASS_Bare, 136

	.hidden	.objc_sel_name_answer           // @.objc_sel_name_answer
	.type	.objc_sel_name_answer,@object
	.section	.rodata..objc_sel_name_answer,"aG",@progbits,.objc_sel_name_answer,comdat
	.weak	.objc_sel_name_answer
	.p2align	2, 0x0
.objc_sel_name_answer:
	.asciz	"answer"
	.size	.objc_sel_name_answer, 7

	.hidden	".objc_sel_types_i160:8"        // @".objc_sel_types_i16\010:8"
	.type	".objc_sel_types_i160:8",@object
	.section	".rodata..objc_sel_types_i160:8","aG",@progbits,".objc_sel_types_i160:8",comdat
	.weak	".objc_sel_types_i160:8"
	.p2align	2, 0x0
".objc_sel_types_i160:8":
	.asciz	"i16@0:8"
	.size	".objc_sel_types_i160:8", 8

	.hidden	".objc_selector_answer_i160:8"  // @".objc_selector_answer_i16\010:8"
	.type	".objc_selector_answer_i160:8",@object
	.section	__objc_selectors,"awG",@progbits,".objc_selector_answer_i160:8",comdat
	.weak	".objc_selector_answer_i160:8"
	.p2align	3, 0x0
".objc_selector_answer_i160:8":
	.xword	.objc_sel_name_answer
	.xword	".objc_sel_types_i160:8"
	.size	".objc_selector_answer_i160:8", 16

	.type	.L__unnamed_3,@object           // @2
	.section	.rodata.str1.1,"aMS",@progbits,1
.L__unnamed_3:
	.asciz	"i16@0:8"
	.size	.L__unnamed_3, 8

	.type	.objc_method_list.1,@object     // @.objc_method_list.1
	.data
	.p2align	3, 0x0
.objc_method_list.1:
	.xword	0
	.word	1                               // 0x1
	.zero	4
	.xword	24                              // 0x18
	.xword	_i_Bare__answer
	.xword	".objc_selector_answer_i160:8"
	.xword	.L__unnamed_3
	.size	.objc_method_list.1, 48

	.type	._OBJC_CLASS_Bare,@object       // @._OBJC_CLASS_Bare
	.globl	._OBJC_CLASS_Bare
	.p2align	3, 0x0
._OBJC_CLASS_Bare:
	.xword	._OBJC_METACLASS_Bare
	.xword	0
	.xword	.L__unnamed_1
	.xword	0                               // 0x0
	.xword	0                               // 0x0
	.xword	0                               // 0x0
	.xword	0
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
	.size	._OBJC_CLASS_Bare, 136

	.type	._OBJC_REF_CLASS_Bare,@object   // @._OBJC_REF_CLASS_Bare
	.section	__objc_class_refs,"aw",@progbits
	.globl	._OBJC_REF_CLASS_Bare
	.p2align	3, 0x0
._OBJC_REF_CLASS_Bare:
	.xword	._OBJC_CLASS_Bare
	.size	._OBJC_REF_CLASS_Bare, 8

	.type	._OBJC_INIT_CLASS_Bare,@object  // @._OBJC_INIT_CLASS_Bare
	.section	__objc_classes,"awR",@progbits,unique,1
	.globl	._OBJC_INIT_CLASS_Bare
	.p2align	3, 0x0
._OBJC_INIT_CLASS_Bare:
	.xword	._OBJC_CLASS_Bare
	.size	._OBJC_INIT_CLASS_Bare, 8

	.type	__objc_ivar_offset_Leaf.n.i,@object // @__objc_ivar_offset_Leaf.n.i
	.bss
	.globl	__objc_ivar_offset_Leaf.n.i
	.p2align	2, 0x0
__objc_ivar_offset_Leaf.n.i:
	.word	0                               // 0x0
	.size	__objc_ivar_offset_Leaf.n.i, 4

	.type	.L__unnamed_4,@object           // @3
	.section	.rodata.str1.1,"aMS",@progbits,1
.L__unnamed_4:
	.asciz	"Leaf"
	.size	.L__unnamed_4, 5

	.type	._OBJC_METACLASS_Leaf,@object   // @._OBJC_METACLASS_Leaf
	.data
	.p2align	3, 0x0
._OBJC_METACLASS_Leaf:
	.xword	0
	.xword	0
	.xword	.L__unnamed_4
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
	.size	._OBJC_METACLASS_Leaf, 136

	.type	.L__unnamed_5,@object           // @4
	.section	.rodata.str1.1,"aMS",@progbits,1
.L__unnamed_5:
	.asciz	"n"
	.size	.L__unnamed_5, 2

	.type	.L__unnamed_6,@object           // @5
.L__unnamed_6:
	.asciz	"i"
	.size	.L__unnamed_6, 2

	.type	.L.objc_ivar_list,@object       // @.objc_ivar_list
	.data
	.p2align	3, 0x0
.L.objc_ivar_list:
	.word	1                               // 0x1
	.zero	4
	.xword	32                              // 0x20
	.xword	.L__unnamed_5
	.xword	.L__unnamed_6
	.xword	__objc_ivar_offset_Leaf.n.i
	.word	4                               // 0x4
	.word	20                              // 0x14
	.size	.L.objc_ivar_list, 48

	.hidden	.objc_sel_name_count            // @.objc_sel_name_count
	.type	.objc_sel_name_count,@object
	.section	.rodata..objc_sel_name_count,"aG",@progbits,.objc_sel_name_count,comdat
	.weak	.objc_sel_name_count
	.p2align	2, 0x0
.objc_sel_name_count:
	.asciz	"count"
	.size	.objc_sel_name_count, 6

	.hidden	".objc_selector_count_i160:8"   // @".objc_selector_count_i16\010:8"
	.type	".objc_selector_count_i160:8",@object
	.section	__objc_selectors,"awG",@progbits,".objc_selector_count_i160:8",comdat
	.weak	".objc_selector_count_i160:8"
	.p2align	3, 0x0
".objc_selector_count_i160:8":
	.xword	.objc_sel_name_count
	.xword	".objc_sel_types_i160:8"
	.size	".objc_selector_count_i160:8", 16

	.type	.objc_method_list.2,@object     // @.objc_method_list.2
	.data
	.p2align	3, 0x0
.objc_method_list.2:
	.xword	0
	.word	1                               // 0x1
	.zero	4
	.xword	24                              // 0x18
	.xword	_i_Leaf__count
	.xword	".objc_selector_count_i160:8"
	.xword	.L__unnamed_3
	.size	.objc_method_list.2, 48

	.type	._OBJC_CLASS_Leaf,@object       // @._OBJC_CLASS_Leaf
	.globl	._OBJC_CLASS_Leaf
	.p2align	3, 0x0
._OBJC_CLASS_Leaf:
	.xword	._OBJC_METACLASS_Leaf
	.xword	._OBJC_CLASS_Bare
	.xword	.L__unnamed_4
	.xword	0                               // 0x0
	.xword	0                               // 0x0
	.xword	-4                              // 0xfffffffffffffffc
	.xword	.L.objc_ivar_list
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
	.size	._OBJC_CLASS_Leaf, 136

	.type	._OBJC_REF_CLASS_Leaf,@object   // @._OBJC_REF_CLASS_Leaf
	.section	__objc_class_refs,"aw",@progbits
	.globl	._OBJC_REF_CLASS_Leaf
	.p2align	3, 0x0
._OBJC_REF_CLASS_Leaf:
	.xword	._OBJC_CLASS_Leaf
	.size	._OBJC_REF_CLASS_Leaf, 8

	.type	._OBJC_INIT_CLASS_Leaf,@object  // @._OBJC_INIT_CLASS_Leaf
	.section	__objc_classes,"awR",@progbits,unique,2
	.globl	._OBJC_INIT_CLASS_Leaf
	.p2align	3, 0x0
._OBJC_INIT_CLASS_Leaf:
	.xword	._OBJC_CLASS_Leaf
	.size	._OBJC_INIT_CLASS_Leaf, 8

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

	.hidden	.objc_null_category             // @.objc_null_category
	.type	.objc_null_category,@object
	.section	__objc_cats,"awGR",@progbits,.objc_null_category,comdat,unique,5
	.weak	.objc_null_category
	.p2align	3, 0x0
.objc_null_category:
	.zero	56
	.size	.objc_null_category, 56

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

	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym _c_Bare__make
	.addrsig_sym _i_Bare__answer
	.addrsig_sym _i_Leaf__count
	.addrsig_sym objc_msgSend
	.addrsig_sym .objcv2_load_function
	.addrsig_sym __objc_load
	.addrsig_sym .objc_sel_name_make
	.addrsig_sym ".objc_sel_types_160:8"
	.addrsig_sym ".objc_selector_make_160:8"
	.addrsig_sym .objc_method_list
	.addrsig_sym ._OBJC_METACLASS_Bare
	.addrsig_sym .objc_sel_name_answer
	.addrsig_sym ".objc_sel_types_i160:8"
	.addrsig_sym ".objc_selector_answer_i160:8"
	.addrsig_sym .objc_method_list.1
	.addrsig_sym ._OBJC_CLASS_Bare
	.addrsig_sym ._OBJC_INIT_CLASS_Bare
	.addrsig_sym __objc_ivar_offset_Leaf.n.i
	.addrsig_sym ._OBJC_METACLASS_Leaf
	.addrsig_sym .L.objc_ivar_list
	.addrsig_sym .objc_sel_name_count
	.addrsig_sym ".objc_selector_count_i160:8"
	.addrsig_sym .objc_method_list.2
	.addrsig_sym ._OBJC_CLASS_Leaf
	.addrsig_sym ._OBJC_REF_CLASS_Leaf
	.addrsig_sym ._OBJC_INIT_CLASS_Leaf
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
