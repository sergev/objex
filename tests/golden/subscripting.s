	.text
	.globl	t_get_index                     // -- Begin function t_get_index
	.p2align	2
	.type	t_get_index,@function
t_get_index:                            // @t_get_index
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
	ldr	x0, [sp, #8]
	adrp	x1, ".objc_selector_objectAtIndexedSubscript:_240:8Q16"
	add	x1, x1, :lo12:".objc_selector_objectAtIndexedSubscript:_240:8Q16"
	mov	x2, #2                          // =0x2
	bl	objc_msgSend
	.cfi_def_cfa wsp, 32
	ldp	x29, x30, [sp, #16]             // 16-byte Folded Reload
	add	sp, sp, #32
	.cfi_def_cfa_offset 0
	.cfi_restore w30
	.cfi_restore w29
	ret
.Lfunc_end0:
	.size	t_get_index, .Lfunc_end0-t_get_index
	.cfi_endproc
                                        // -- End function
	.globl	t_set_index                     // -- Begin function t_set_index
	.p2align	2
	.type	t_set_index,@function
t_set_index:                            // @t_set_index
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
	ldr	x2, [sp]
	ldr	x0, [sp, #8]
	adrp	x1, ".objc_selector_setObject:atIndexedSubscript:_v320:816Q24"
	add	x1, x1, :lo12:".objc_selector_setObject:atIndexedSubscript:_v320:816Q24"
	mov	x3, #3                          // =0x3
	bl	objc_msgSend
	.cfi_def_cfa wsp, 32
	ldp	x29, x30, [sp, #16]             // 16-byte Folded Reload
	add	sp, sp, #32
	.cfi_def_cfa_offset 0
	.cfi_restore w30
	.cfi_restore w29
	ret
.Lfunc_end1:
	.size	t_set_index, .Lfunc_end1-t_set_index
	.cfi_endproc
                                        // -- End function
	.globl	t_get_key                       // -- Begin function t_get_key
	.p2align	2
	.type	t_get_key,@function
t_get_key:                              // @t_get_key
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
	ldr	x0, [sp, #8]
	ldr	x2, [sp]
	adrp	x1, ".objc_selector_objectForKeyedSubscript:_240:816"
	add	x1, x1, :lo12:".objc_selector_objectForKeyedSubscript:_240:816"
	bl	objc_msgSend
	.cfi_def_cfa wsp, 32
	ldp	x29, x30, [sp, #16]             // 16-byte Folded Reload
	add	sp, sp, #32
	.cfi_def_cfa_offset 0
	.cfi_restore w30
	.cfi_restore w29
	ret
.Lfunc_end2:
	.size	t_get_key, .Lfunc_end2-t_get_key
	.cfi_endproc
                                        // -- End function
	.globl	t_set_key                       // -- Begin function t_set_key
	.p2align	2
	.type	t_set_key,@function
t_set_key:                              // @t_set_key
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
	str	x1, [sp, #16]
	str	x2, [sp, #8]
	ldr	x2, [sp, #8]
	ldur	x0, [x29, #-8]
	ldr	x3, [sp, #16]
	adrp	x1, ".objc_selector_setObject:forKeyedSubscript:_v320:81624"
	add	x1, x1, :lo12:".objc_selector_setObject:forKeyedSubscript:_v320:81624"
	bl	objc_msgSend
	.cfi_def_cfa wsp, 48
	ldp	x29, x30, [sp, #32]             // 16-byte Folded Reload
	add	sp, sp, #48
	.cfi_def_cfa_offset 0
	.cfi_restore w30
	.cfi_restore w29
	ret
.Lfunc_end3:
	.size	t_set_key, .Lfunc_end3-t_set_key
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
	.hidden	".objc_sel_name_objectAtIndexedSubscript:" // @".objc_sel_name_objectAtIndexedSubscript:"
	.type	".objc_sel_name_objectAtIndexedSubscript:",@object
	.section	".rodata..objc_sel_name_objectAtIndexedSubscript:","aG",@progbits,".objc_sel_name_objectAtIndexedSubscript:",comdat
	.weak	".objc_sel_name_objectAtIndexedSubscript:"
	.p2align	4, 0x0
".objc_sel_name_objectAtIndexedSubscript:":
	.asciz	"objectAtIndexedSubscript:"
	.size	".objc_sel_name_objectAtIndexedSubscript:", 26

	.hidden	".objc_sel_types_240:8Q16"      // @".objc_sel_types_\0124\010:8Q16"
	.type	".objc_sel_types_240:8Q16",@object
	.section	".rodata..objc_sel_types_240:8Q16","aG",@progbits,".objc_sel_types_240:8Q16",comdat
	.weak	".objc_sel_types_240:8Q16"
	.p2align	2, 0x0
".objc_sel_types_240:8Q16":
	.asciz	"@24@0:8Q16"
	.size	".objc_sel_types_240:8Q16", 11

	.hidden	".objc_selector_objectAtIndexedSubscript:_240:8Q16" // @".objc_selector_objectAtIndexedSubscript:_\0124\010:8Q16"
	.type	".objc_selector_objectAtIndexedSubscript:_240:8Q16",@object
	.section	__objc_selectors,"awG",@progbits,".objc_selector_objectAtIndexedSubscript:_240:8Q16",comdat
	.weak	".objc_selector_objectAtIndexedSubscript:_240:8Q16"
	.p2align	3, 0x0
".objc_selector_objectAtIndexedSubscript:_240:8Q16":
	.xword	".objc_sel_name_objectAtIndexedSubscript:"
	.xword	".objc_sel_types_240:8Q16"
	.size	".objc_selector_objectAtIndexedSubscript:_240:8Q16", 16

	.hidden	".objc_sel_name_setObject:atIndexedSubscript:" // @".objc_sel_name_setObject:atIndexedSubscript:"
	.type	".objc_sel_name_setObject:atIndexedSubscript:",@object
	.section	".rodata..objc_sel_name_setObject:atIndexedSubscript:","aG",@progbits,".objc_sel_name_setObject:atIndexedSubscript:",comdat
	.weak	".objc_sel_name_setObject:atIndexedSubscript:"
	.p2align	4, 0x0
".objc_sel_name_setObject:atIndexedSubscript:":
	.asciz	"setObject:atIndexedSubscript:"
	.size	".objc_sel_name_setObject:atIndexedSubscript:", 30

	.hidden	".objc_sel_types_v320:816Q24"   // @".objc_sel_types_v32\010:8\0116Q24"
	.type	".objc_sel_types_v320:816Q24",@object
	.section	".rodata..objc_sel_types_v320:816Q24","aG",@progbits,".objc_sel_types_v320:816Q24",comdat
	.weak	".objc_sel_types_v320:816Q24"
	.p2align	2, 0x0
".objc_sel_types_v320:816Q24":
	.asciz	"v32@0:8@16Q24"
	.size	".objc_sel_types_v320:816Q24", 14

	.hidden	".objc_selector_setObject:atIndexedSubscript:_v320:816Q24" // @".objc_selector_setObject:atIndexedSubscript:_v32\010:8\0116Q24"
	.type	".objc_selector_setObject:atIndexedSubscript:_v320:816Q24",@object
	.section	__objc_selectors,"awG",@progbits,".objc_selector_setObject:atIndexedSubscript:_v320:816Q24",comdat
	.weak	".objc_selector_setObject:atIndexedSubscript:_v320:816Q24"
	.p2align	3, 0x0
".objc_selector_setObject:atIndexedSubscript:_v320:816Q24":
	.xword	".objc_sel_name_setObject:atIndexedSubscript:"
	.xword	".objc_sel_types_v320:816Q24"
	.size	".objc_selector_setObject:atIndexedSubscript:_v320:816Q24", 16

	.hidden	".objc_sel_name_objectForKeyedSubscript:" // @".objc_sel_name_objectForKeyedSubscript:"
	.type	".objc_sel_name_objectForKeyedSubscript:",@object
	.section	".rodata..objc_sel_name_objectForKeyedSubscript:","aG",@progbits,".objc_sel_name_objectForKeyedSubscript:",comdat
	.weak	".objc_sel_name_objectForKeyedSubscript:"
	.p2align	4, 0x0
".objc_sel_name_objectForKeyedSubscript:":
	.asciz	"objectForKeyedSubscript:"
	.size	".objc_sel_name_objectForKeyedSubscript:", 25

	.hidden	".objc_sel_types_240:816"       // @".objc_sel_types_\0124\010:8\0116"
	.type	".objc_sel_types_240:816",@object
	.section	".rodata..objc_sel_types_240:816","aG",@progbits,".objc_sel_types_240:816",comdat
	.weak	".objc_sel_types_240:816"
	.p2align	2, 0x0
".objc_sel_types_240:816":
	.asciz	"@24@0:8@16"
	.size	".objc_sel_types_240:816", 11

	.hidden	".objc_selector_objectForKeyedSubscript:_240:816" // @".objc_selector_objectForKeyedSubscript:_\0124\010:8\0116"
	.type	".objc_selector_objectForKeyedSubscript:_240:816",@object
	.section	__objc_selectors,"awG",@progbits,".objc_selector_objectForKeyedSubscript:_240:816",comdat
	.weak	".objc_selector_objectForKeyedSubscript:_240:816"
	.p2align	3, 0x0
".objc_selector_objectForKeyedSubscript:_240:816":
	.xword	".objc_sel_name_objectForKeyedSubscript:"
	.xword	".objc_sel_types_240:816"
	.size	".objc_selector_objectForKeyedSubscript:_240:816", 16

	.hidden	".objc_sel_name_setObject:forKeyedSubscript:" // @".objc_sel_name_setObject:forKeyedSubscript:"
	.type	".objc_sel_name_setObject:forKeyedSubscript:",@object
	.section	".rodata..objc_sel_name_setObject:forKeyedSubscript:","aG",@progbits,".objc_sel_name_setObject:forKeyedSubscript:",comdat
	.weak	".objc_sel_name_setObject:forKeyedSubscript:"
	.p2align	4, 0x0
".objc_sel_name_setObject:forKeyedSubscript:":
	.asciz	"setObject:forKeyedSubscript:"
	.size	".objc_sel_name_setObject:forKeyedSubscript:", 29

	.hidden	".objc_sel_types_v320:81624"    // @".objc_sel_types_v32\010:8\0116\0124"
	.type	".objc_sel_types_v320:81624",@object
	.section	".rodata..objc_sel_types_v320:81624","aG",@progbits,".objc_sel_types_v320:81624",comdat
	.weak	".objc_sel_types_v320:81624"
	.p2align	2, 0x0
".objc_sel_types_v320:81624":
	.asciz	"v32@0:8@16@24"
	.size	".objc_sel_types_v320:81624", 14

	.hidden	".objc_selector_setObject:forKeyedSubscript:_v320:81624" // @".objc_selector_setObject:forKeyedSubscript:_v32\010:8\0116\0124"
	.type	".objc_selector_setObject:forKeyedSubscript:_v320:81624",@object
	.section	__objc_selectors,"awG",@progbits,".objc_selector_setObject:forKeyedSubscript:_v320:81624",comdat
	.weak	".objc_selector_setObject:forKeyedSubscript:_v320:81624"
	.p2align	3, 0x0
".objc_selector_setObject:forKeyedSubscript:_v320:81624":
	.xword	".objc_sel_name_setObject:forKeyedSubscript:"
	.xword	".objc_sel_types_v320:81624"
	.size	".objc_selector_setObject:forKeyedSubscript:_v320:81624", 16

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
	.addrsig_sym ".objc_sel_name_objectAtIndexedSubscript:"
	.addrsig_sym ".objc_sel_types_240:8Q16"
	.addrsig_sym ".objc_selector_objectAtIndexedSubscript:_240:8Q16"
	.addrsig_sym ".objc_sel_name_setObject:atIndexedSubscript:"
	.addrsig_sym ".objc_sel_types_v320:816Q24"
	.addrsig_sym ".objc_selector_setObject:atIndexedSubscript:_v320:816Q24"
	.addrsig_sym ".objc_sel_name_objectForKeyedSubscript:"
	.addrsig_sym ".objc_sel_types_240:816"
	.addrsig_sym ".objc_selector_objectForKeyedSubscript:_240:816"
	.addrsig_sym ".objc_sel_name_setObject:forKeyedSubscript:"
	.addrsig_sym ".objc_sel_types_v320:81624"
	.addrsig_sym ".objc_selector_setObject:forKeyedSubscript:_v320:81624"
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
