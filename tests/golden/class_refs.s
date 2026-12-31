	.text
	.globl	t_refs                          // -- Begin function t_refs
	.p2align	2
	.type	t_refs,@function
t_refs:                                 // @t_refs
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #48
	.cfi_def_cfa_offset 48
	stp	x29, x30, [sp, #32]             // 16-byte Folded Spill
	add	x29, sp, #32
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	adrp	x8, :got:._OBJC_REF_CLASS_Here
	ldr	x8, [x8, :got_lo12:._OBJC_REF_CLASS_Here]
	str	x8, [sp]                        // 8-byte Folded Spill
	ldr	x0, [x8]
	adrp	x1, ".objc_selector_alloc_160:8"
	add	x1, x1, :lo12:".objc_selector_alloc_160:8"
	stur	x1, [x29, #-8]                  // 8-byte Folded Spill
	bl	objc_msgSend
	bl	t_use
	ldur	x1, [x29, #-8]                  // 8-byte Folded Reload
	adrp	x8, :got:._OBJC_REF_CLASS_Elsewhere
	ldr	x8, [x8, :got_lo12:._OBJC_REF_CLASS_Elsewhere]
	str	x8, [sp, #8]                    // 8-byte Folded Spill
	ldr	x0, [x8]
	bl	objc_msgSend
	bl	t_use
	ldr	x8, [sp]                        // 8-byte Folded Reload
	ldr	x0, [x8]
	adrp	x1, ".objc_selector_class_#160:8"
	add	x1, x1, :lo12:".objc_selector_class_#160:8"
	str	x1, [sp, #16]                   // 8-byte Folded Spill
	bl	objc_msgSend
	bl	t_use
	ldr	x8, [sp, #8]                    // 8-byte Folded Reload
	ldr	x1, [sp, #16]                   // 8-byte Folded Reload
	ldr	x0, [x8]
	bl	objc_msgSend
	bl	t_use
	ldur	x1, [x29, #-8]                  // 8-byte Folded Reload
	adrp	x8, :got:._OBJC_WEAK_REF_CLASS_Weak
	ldr	x8, [x8, :got_lo12:._OBJC_WEAK_REF_CLASS_Weak]
	ldr	x0, [x8]
	bl	objc_msgSend
	bl	t_use
	.cfi_def_cfa wsp, 48
	ldp	x29, x30, [sp, #32]             // 16-byte Folded Reload
	add	sp, sp, #48
	.cfi_def_cfa_offset 0
	.cfi_restore w30
	.cfi_restore w29
	ret
.Lfunc_end0:
	.size	t_refs, .Lfunc_end0-t_refs
	.cfi_endproc
                                        // -- End function
	.globl	t_forward                       // -- Begin function t_forward
	.p2align	2
	.type	t_forward,@function
t_forward:                              // @t_forward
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
	bl	t_use
	.cfi_def_cfa wsp, 32
	ldp	x29, x30, [sp, #16]             // 16-byte Folded Reload
	add	sp, sp, #32
	.cfi_def_cfa_offset 0
	.cfi_restore w30
	.cfi_restore w29
	ret
.Lfunc_end1:
	.size	t_forward, .Lfunc_end1-t_forward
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
.Lfunc_end2:
	.size	.objcv2_load_function, .Lfunc_end2-.objcv2_load_function
	.cfi_endproc
                                        // -- End function
	.type	.L__unnamed_1,@object           // @0
	.section	.rodata.str1.1,"aMS",@progbits,1
.L__unnamed_1:
	.asciz	"Here"
	.size	.L__unnamed_1, 5

	.type	._OBJC_METACLASS_Here,@object   // @._OBJC_METACLASS_Here
	.data
	.p2align	3, 0x0
._OBJC_METACLASS_Here:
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
	.size	._OBJC_METACLASS_Here, 136

	.type	._OBJC_CLASS_Here,@object       // @._OBJC_CLASS_Here
	.globl	._OBJC_CLASS_Here
	.p2align	3, 0x0
._OBJC_CLASS_Here:
	.xword	._OBJC_METACLASS_Here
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
	.size	._OBJC_CLASS_Here, 136

	.type	._OBJC_REF_CLASS_Here,@object   // @._OBJC_REF_CLASS_Here
	.section	__objc_class_refs,"aw",@progbits
	.globl	._OBJC_REF_CLASS_Here
	.p2align	3, 0x0
._OBJC_REF_CLASS_Here:
	.xword	._OBJC_CLASS_Here
	.size	._OBJC_REF_CLASS_Here, 8

	.type	._OBJC_INIT_CLASS_Here,@object  // @._OBJC_INIT_CLASS_Here
	.section	__objc_classes,"awR",@progbits,unique,1
	.globl	._OBJC_INIT_CLASS_Here
	.p2align	3, 0x0
._OBJC_INIT_CLASS_Here:
	.xword	._OBJC_CLASS_Here
	.size	._OBJC_INIT_CLASS_Here, 8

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

	.hidden	.objc_sel_name_class            // @.objc_sel_name_class
	.type	.objc_sel_name_class,@object
	.section	.rodata..objc_sel_name_class,"aG",@progbits,.objc_sel_name_class,comdat
	.weak	.objc_sel_name_class
	.p2align	2, 0x0
.objc_sel_name_class:
	.asciz	"class"
	.size	.objc_sel_name_class, 6

	.hidden	".objc_sel_types_#160:8"        // @".objc_sel_types_#16\010:8"
	.type	".objc_sel_types_#160:8",@object
	.section	".rodata..objc_sel_types_#160:8","aG",@progbits,".objc_sel_types_#160:8",comdat
	.weak	".objc_sel_types_#160:8"
	.p2align	2, 0x0
".objc_sel_types_#160:8":
	.asciz	"#16@0:8"
	.size	".objc_sel_types_#160:8", 8

	.hidden	".objc_selector_class_#160:8"   // @".objc_selector_class_#16\010:8"
	.type	".objc_selector_class_#160:8",@object
	.section	__objc_selectors,"awG",@progbits,".objc_selector_class_#160:8",comdat
	.weak	".objc_selector_class_#160:8"
	.p2align	3, 0x0
".objc_selector_class_#160:8":
	.xword	.objc_sel_name_class
	.xword	".objc_sel_types_#160:8"
	.size	".objc_selector_class_#160:8", 16

	.type	._OBJC_WEAK_REF_CLASS_Weak,@object // @._OBJC_WEAK_REF_CLASS_Weak
	.data
	.globl	._OBJC_WEAK_REF_CLASS_Weak
	.p2align	3, 0x0
._OBJC_WEAK_REF_CLASS_Weak:
	.xword	._OBJC_CLASS_Weak
	.size	._OBJC_WEAK_REF_CLASS_Weak, 8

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

	.weak	._OBJC_CLASS_Weak
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym t_use
	.addrsig_sym objc_msgSend
	.addrsig_sym .objcv2_load_function
	.addrsig_sym __objc_load
	.addrsig_sym ._OBJC_METACLASS_Here
	.addrsig_sym ._OBJC_CLASS_Object
	.addrsig_sym ._OBJC_CLASS_Here
	.addrsig_sym ._OBJC_REF_CLASS_Here
	.addrsig_sym ._OBJC_INIT_CLASS_Here
	.addrsig_sym .objc_sel_name_alloc
	.addrsig_sym ".objc_sel_types_160:8"
	.addrsig_sym ".objc_selector_alloc_160:8"
	.addrsig_sym ._OBJC_REF_CLASS_Elsewhere
	.addrsig_sym .objc_sel_name_class
	.addrsig_sym ".objc_sel_types_#160:8"
	.addrsig_sym ".objc_selector_class_#160:8"
	.addrsig_sym ._OBJC_WEAK_REF_CLASS_Weak
	.addrsig_sym ._OBJC_CLASS_Weak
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
