	.text
	.globl	t_dot                           // -- Begin function t_dot
	.p2align	2
	.type	t_dot,@function
t_dot:                                  // @t_dot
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
	ldur	x0, [x29, #-8]
	adrp	x1, ".objc_selector_setValue:_v200:8i16"
	add	x1, x1, :lo12:".objc_selector_setValue:_v200:8i16"
	str	x1, [sp, #32]                   // 8-byte Folded Spill
	mov	w2, #1                          // =0x1
	bl	objc_msgSend
	ldur	x0, [x29, #-8]
	str	x0, [sp]                        // 8-byte Folded Spill
	adrp	x1, ".objc_selector_value_i160:8"
	add	x1, x1, :lo12:".objc_selector_value_i160:8"
	str	x1, [sp, #16]                   // 8-byte Folded Spill
	bl	objc_msgSend
	ldr	x1, [sp, #32]                   // 8-byte Folded Reload
	mov	w8, w0
	ldr	x0, [sp]                        // 8-byte Folded Reload
	add	w2, w8, #2
	bl	objc_msgSend
	ldr	x1, [sp, #16]                   // 8-byte Folded Reload
	ldur	x0, [x29, #-8]
	str	x0, [sp, #8]                    // 8-byte Folded Spill
	bl	objc_msgSend
	ldr	x1, [sp, #32]                   // 8-byte Folded Reload
	mov	w8, w0
	ldr	x0, [sp, #8]                    // 8-byte Folded Reload
	add	w2, w8, #1
	bl	objc_msgSend
	ldr	x1, [sp, #16]                   // 8-byte Folded Reload
	ldur	x0, [x29, #-8]
	bl	objc_msgSend
	stur	w0, [x29, #-20]                 // 4-byte Folded Spill
	ldur	x0, [x29, #-8]
	adrp	x1, ".objc_selector_next_160:8"
	add	x1, x1, :lo12:".objc_selector_next_160:8"
	str	x1, [sp, #24]                   // 8-byte Folded Spill
	bl	objc_msgSend
	ldr	x1, [sp, #24]                   // 8-byte Folded Reload
	bl	objc_msgSend
	ldr	x1, [sp, #32]                   // 8-byte Folded Reload
	ldur	w2, [x29, #-20]                 // 4-byte Folded Reload
	bl	objc_msgSend
	adrp	x8, :got:._OBJC_REF_CLASS_Node
	ldr	x8, [x8, :got_lo12:._OBJC_REF_CLASS_Node]
	stur	x8, [x29, #-16]                 // 8-byte Folded Spill
	ldr	x0, [x8]
	adrp	x1, ".objc_selector_setCount:_v200:8i16"
	add	x1, x1, :lo12:".objc_selector_setCount:_v200:8i16"
	mov	w2, #3                          // =0x3
	bl	objc_msgSend
	ldur	x8, [x29, #-16]                 // 8-byte Folded Reload
	ldr	x0, [x8]
	adrp	x1, ".objc_selector_count_i160:8"
	add	x1, x1, :lo12:".objc_selector_count_i160:8"
	bl	objc_msgSend
	mov	w2, w0
	ldur	x0, [x29, #-8]
	adrp	x1, ".objc_selector_setImplicit:_v200:8i16"
	add	x1, x1, :lo12:".objc_selector_setImplicit:_v200:8i16"
	bl	objc_msgSend
	ldur	x0, [x29, #-8]
	adrp	x1, ".objc_selector_implicit_i160:8"
	add	x1, x1, :lo12:".objc_selector_implicit_i160:8"
	bl	objc_msgSend
	.cfi_def_cfa wsp, 80
	ldp	x29, x30, [sp, #64]             // 16-byte Folded Reload
	add	sp, sp, #80
	.cfi_def_cfa_offset 0
	.cfi_restore w30
	.cfi_restore w29
	ret
.Lfunc_end0:
	.size	t_dot, .Lfunc_end0-t_dot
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
.Lfunc_end1:
	.size	.objcv2_load_function, .Lfunc_end1-.objcv2_load_function
	.cfi_endproc
                                        // -- End function
	.hidden	".objc_sel_name_setValue:"      // @".objc_sel_name_setValue:"
	.type	".objc_sel_name_setValue:",@object
	.section	".rodata..objc_sel_name_setValue:","aG",@progbits,".objc_sel_name_setValue:",comdat
	.weak	".objc_sel_name_setValue:"
	.p2align	2, 0x0
".objc_sel_name_setValue:":
	.asciz	"setValue:"
	.size	".objc_sel_name_setValue:", 10

	.hidden	".objc_sel_types_v200:8i16"     // @".objc_sel_types_v20\010:8i16"
	.type	".objc_sel_types_v200:8i16",@object
	.section	".rodata..objc_sel_types_v200:8i16","aG",@progbits,".objc_sel_types_v200:8i16",comdat
	.weak	".objc_sel_types_v200:8i16"
	.p2align	2, 0x0
".objc_sel_types_v200:8i16":
	.asciz	"v20@0:8i16"
	.size	".objc_sel_types_v200:8i16", 11

	.hidden	".objc_selector_setValue:_v200:8i16" // @".objc_selector_setValue:_v20\010:8i16"
	.type	".objc_selector_setValue:_v200:8i16",@object
	.section	__objc_selectors,"awG",@progbits,".objc_selector_setValue:_v200:8i16",comdat
	.weak	".objc_selector_setValue:_v200:8i16"
	.p2align	3, 0x0
".objc_selector_setValue:_v200:8i16":
	.xword	".objc_sel_name_setValue:"
	.xword	".objc_sel_types_v200:8i16"
	.size	".objc_selector_setValue:_v200:8i16", 16

	.hidden	.objc_sel_name_value            // @.objc_sel_name_value
	.type	.objc_sel_name_value,@object
	.section	.rodata..objc_sel_name_value,"aG",@progbits,.objc_sel_name_value,comdat
	.weak	.objc_sel_name_value
	.p2align	2, 0x0
.objc_sel_name_value:
	.asciz	"value"
	.size	.objc_sel_name_value, 6

	.hidden	".objc_sel_types_i160:8"        // @".objc_sel_types_i16\010:8"
	.type	".objc_sel_types_i160:8",@object
	.section	".rodata..objc_sel_types_i160:8","aG",@progbits,".objc_sel_types_i160:8",comdat
	.weak	".objc_sel_types_i160:8"
	.p2align	2, 0x0
".objc_sel_types_i160:8":
	.asciz	"i16@0:8"
	.size	".objc_sel_types_i160:8", 8

	.hidden	".objc_selector_value_i160:8"   // @".objc_selector_value_i16\010:8"
	.type	".objc_selector_value_i160:8",@object
	.section	__objc_selectors,"awG",@progbits,".objc_selector_value_i160:8",comdat
	.weak	".objc_selector_value_i160:8"
	.p2align	3, 0x0
".objc_selector_value_i160:8":
	.xword	.objc_sel_name_value
	.xword	".objc_sel_types_i160:8"
	.size	".objc_selector_value_i160:8", 16

	.hidden	.objc_sel_name_next             // @.objc_sel_name_next
	.type	.objc_sel_name_next,@object
	.section	.rodata..objc_sel_name_next,"aG",@progbits,.objc_sel_name_next,comdat
	.weak	.objc_sel_name_next
	.p2align	2, 0x0
.objc_sel_name_next:
	.asciz	"next"
	.size	.objc_sel_name_next, 5

	.hidden	".objc_sel_types_160:8"         // @".objc_sel_types_\0116\010:8"
	.type	".objc_sel_types_160:8",@object
	.section	".rodata..objc_sel_types_160:8","aG",@progbits,".objc_sel_types_160:8",comdat
	.weak	".objc_sel_types_160:8"
	.p2align	2, 0x0
".objc_sel_types_160:8":
	.asciz	"@16@0:8"
	.size	".objc_sel_types_160:8", 8

	.hidden	".objc_selector_next_160:8"     // @".objc_selector_next_\0116\010:8"
	.type	".objc_selector_next_160:8",@object
	.section	__objc_selectors,"awG",@progbits,".objc_selector_next_160:8",comdat
	.weak	".objc_selector_next_160:8"
	.p2align	3, 0x0
".objc_selector_next_160:8":
	.xword	.objc_sel_name_next
	.xword	".objc_sel_types_160:8"
	.size	".objc_selector_next_160:8", 16

	.hidden	".objc_sel_name_setCount:"      // @".objc_sel_name_setCount:"
	.type	".objc_sel_name_setCount:",@object
	.section	".rodata..objc_sel_name_setCount:","aG",@progbits,".objc_sel_name_setCount:",comdat
	.weak	".objc_sel_name_setCount:"
	.p2align	2, 0x0
".objc_sel_name_setCount:":
	.asciz	"setCount:"
	.size	".objc_sel_name_setCount:", 10

	.hidden	".objc_selector_setCount:_v200:8i16" // @".objc_selector_setCount:_v20\010:8i16"
	.type	".objc_selector_setCount:_v200:8i16",@object
	.section	__objc_selectors,"awG",@progbits,".objc_selector_setCount:_v200:8i16",comdat
	.weak	".objc_selector_setCount:_v200:8i16"
	.p2align	3, 0x0
".objc_selector_setCount:_v200:8i16":
	.xword	".objc_sel_name_setCount:"
	.xword	".objc_sel_types_v200:8i16"
	.size	".objc_selector_setCount:_v200:8i16", 16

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

	.hidden	".objc_sel_name_setImplicit:"   // @".objc_sel_name_setImplicit:"
	.type	".objc_sel_name_setImplicit:",@object
	.section	".rodata..objc_sel_name_setImplicit:","aG",@progbits,".objc_sel_name_setImplicit:",comdat
	.weak	".objc_sel_name_setImplicit:"
	.p2align	2, 0x0
".objc_sel_name_setImplicit:":
	.asciz	"setImplicit:"
	.size	".objc_sel_name_setImplicit:", 13

	.hidden	".objc_selector_setImplicit:_v200:8i16" // @".objc_selector_setImplicit:_v20\010:8i16"
	.type	".objc_selector_setImplicit:_v200:8i16",@object
	.section	__objc_selectors,"awG",@progbits,".objc_selector_setImplicit:_v200:8i16",comdat
	.weak	".objc_selector_setImplicit:_v200:8i16"
	.p2align	3, 0x0
".objc_selector_setImplicit:_v200:8i16":
	.xword	".objc_sel_name_setImplicit:"
	.xword	".objc_sel_types_v200:8i16"
	.size	".objc_selector_setImplicit:_v200:8i16", 16

	.hidden	.objc_sel_name_implicit         // @.objc_sel_name_implicit
	.type	.objc_sel_name_implicit,@object
	.section	.rodata..objc_sel_name_implicit,"aG",@progbits,.objc_sel_name_implicit,comdat
	.weak	.objc_sel_name_implicit
	.p2align	2, 0x0
.objc_sel_name_implicit:
	.asciz	"implicit"
	.size	.objc_sel_name_implicit, 9

	.hidden	".objc_selector_implicit_i160:8" // @".objc_selector_implicit_i16\010:8"
	.type	".objc_selector_implicit_i160:8",@object
	.section	__objc_selectors,"awG",@progbits,".objc_selector_implicit_i160:8",comdat
	.weak	".objc_selector_implicit_i160:8"
	.p2align	3, 0x0
".objc_selector_implicit_i160:8":
	.xword	.objc_sel_name_implicit
	.xword	".objc_sel_types_i160:8"
	.size	".objc_selector_implicit_i160:8", 16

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
	.addrsig_sym objc_msgSend
	.addrsig_sym .objcv2_load_function
	.addrsig_sym __objc_load
	.addrsig_sym ".objc_sel_name_setValue:"
	.addrsig_sym ".objc_sel_types_v200:8i16"
	.addrsig_sym ".objc_selector_setValue:_v200:8i16"
	.addrsig_sym .objc_sel_name_value
	.addrsig_sym ".objc_sel_types_i160:8"
	.addrsig_sym ".objc_selector_value_i160:8"
	.addrsig_sym .objc_sel_name_next
	.addrsig_sym ".objc_sel_types_160:8"
	.addrsig_sym ".objc_selector_next_160:8"
	.addrsig_sym ._OBJC_REF_CLASS_Node
	.addrsig_sym ".objc_sel_name_setCount:"
	.addrsig_sym ".objc_selector_setCount:_v200:8i16"
	.addrsig_sym .objc_sel_name_count
	.addrsig_sym ".objc_selector_count_i160:8"
	.addrsig_sym ".objc_sel_name_setImplicit:"
	.addrsig_sym ".objc_selector_setImplicit:_v200:8i16"
	.addrsig_sym .objc_sel_name_implicit
	.addrsig_sym ".objc_selector_implicit_i160:8"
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
