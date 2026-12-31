	.text
	.globl	t_known                         // -- Begin function t_known
	.p2align	2
	.type	t_known,@function
t_known:                                // @t_known
	.cfi_startproc
// %bb.0:
	adrp	x0, ".objc_selector_known:_"
	add	x0, x0, :lo12:".objc_selector_known:_"
	ret
.Lfunc_end0:
	.size	t_known, .Lfunc_end0-t_known
	.cfi_endproc
                                        // -- End function
	.globl	t_unknown                       // -- Begin function t_unknown
	.p2align	2
	.type	t_unknown,@function
t_unknown:                              // @t_unknown
	.cfi_startproc
// %bb.0:
	adrp	x0, ".objc_selector_neverDeclared:with:_"
	add	x0, x0, :lo12:".objc_selector_neverDeclared:with:_"
	ret
.Lfunc_end1:
	.size	t_unknown, .Lfunc_end1-t_unknown
	.cfi_endproc
                                        // -- End function
	.globl	t_same                          // -- Begin function t_same
	.p2align	2
	.type	t_same,@function
t_same:                                 // @t_same
	.cfi_startproc
// %bb.0:
	adrp	x0, ".objc_selector_known:_"
	add	x0, x0, :lo12:".objc_selector_known:_"
	ret
.Lfunc_end2:
	.size	t_same, .Lfunc_end2-t_same
	.cfi_endproc
                                        // -- End function
	.globl	t_equal                         // -- Begin function t_equal
	.p2align	2
	.type	t_equal,@function
t_equal:                                // @t_equal
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #16
	.cfi_def_cfa_offset 16
	str	x0, [sp, #8]
	ldr	x8, [sp, #8]
	adrp	x9, ".objc_selector_known:_"
	add	x9, x9, :lo12:".objc_selector_known:_"
	subs	x8, x8, x9
	cset	w0, eq
	add	sp, sp, #16
	.cfi_def_cfa_offset 0
	ret
.Lfunc_end3:
	.size	t_equal, .Lfunc_end3-t_equal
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
	.hidden	".objc_sel_name_known:"         // @".objc_sel_name_known:"
	.type	".objc_sel_name_known:",@object
	.section	".rodata..objc_sel_name_known:","aG",@progbits,".objc_sel_name_known:",comdat
	.weak	".objc_sel_name_known:"
	.p2align	2, 0x0
".objc_sel_name_known:":
	.asciz	"known:"
	.size	".objc_sel_name_known:", 7

	.hidden	".objc_selector_known:_"        // @".objc_selector_known:_"
	.type	".objc_selector_known:_",@object
	.section	__objc_selectors,"awG",@progbits,".objc_selector_known:_",comdat
	.weak	".objc_selector_known:_"
	.p2align	3, 0x0
".objc_selector_known:_":
	.xword	".objc_sel_name_known:"
	.xword	0
	.size	".objc_selector_known:_", 16

	.hidden	".objc_sel_name_neverDeclared:with:" // @".objc_sel_name_neverDeclared:with:"
	.type	".objc_sel_name_neverDeclared:with:",@object
	.section	".rodata..objc_sel_name_neverDeclared:with:","aG",@progbits,".objc_sel_name_neverDeclared:with:",comdat
	.weak	".objc_sel_name_neverDeclared:with:"
	.p2align	4, 0x0
".objc_sel_name_neverDeclared:with:":
	.asciz	"neverDeclared:with:"
	.size	".objc_sel_name_neverDeclared:with:", 20

	.hidden	".objc_selector_neverDeclared:with:_" // @".objc_selector_neverDeclared:with:_"
	.type	".objc_selector_neverDeclared:with:_",@object
	.section	__objc_selectors,"awG",@progbits,".objc_selector_neverDeclared:with:_",comdat
	.weak	".objc_selector_neverDeclared:with:_"
	.p2align	3, 0x0
".objc_selector_neverDeclared:with:_":
	.xword	".objc_sel_name_neverDeclared:with:"
	.xword	0
	.size	".objc_selector_neverDeclared:with:_", 16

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
	.section	.init_array,"awGR",@init_array,.objc_ctor,comdat,unique,1
	.weak	.objc_ctor
	.p2align	3, 0x0
.objc_ctor:
	.xword	.objcv2_load_function
	.size	.objc_ctor, 8

	.hidden	.objc_null_selector             // @.objc_null_selector
	.type	.objc_null_selector,@object
	.section	__objc_selectors,"awGR",@progbits,.objc_null_selector,comdat,unique,2
	.weak	.objc_null_selector
	.p2align	3, 0x0
.objc_null_selector:
	.zero	16
	.size	.objc_null_selector, 16

	.hidden	.objc_null_category             // @.objc_null_category
	.type	.objc_null_category,@object
	.section	__objc_cats,"awGR",@progbits,.objc_null_category,comdat,unique,3
	.weak	.objc_null_category
	.p2align	3, 0x0
.objc_null_category:
	.zero	56
	.size	.objc_null_category, 56

	.hidden	.objc_null_cls_init_ref         // @.objc_null_cls_init_ref
	.type	.objc_null_cls_init_ref,@object
	.section	__objc_classes,"awGR",@progbits,.objc_null_cls_init_ref,comdat,unique,4
	.weak	.objc_null_cls_init_ref
	.p2align	3, 0x0
.objc_null_cls_init_ref:
	.zero	8
	.size	.objc_null_cls_init_ref, 8

	.hidden	.objc_null_class_ref            // @.objc_null_class_ref
	.type	.objc_null_class_ref,@object
	.section	__objc_class_refs,"awGR",@progbits,.objc_null_class_ref,comdat,unique,5
	.weak	.objc_null_class_ref
	.p2align	3, 0x0
.objc_null_class_ref:
	.zero	16
	.size	.objc_null_class_ref, 16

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
	.addrsig_sym .objcv2_load_function
	.addrsig_sym __objc_load
	.addrsig_sym ".objc_sel_name_known:"
	.addrsig_sym ".objc_selector_known:_"
	.addrsig_sym ".objc_sel_name_neverDeclared:with:"
	.addrsig_sym ".objc_selector_neverDeclared:with:_"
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
	.addrsig_sym .objc_null_constant_string
