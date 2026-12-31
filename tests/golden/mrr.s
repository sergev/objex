	.text
	.globl	t_mrr                           // -- Begin function t_mrr
	.p2align	2
	.type	t_mrr,@function
t_mrr:                                  // @t_mrr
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
	adrp	x1, ".objc_selector_retain_160:8"
	add	x1, x1, :lo12:".objc_selector_retain_160:8"
	bl	objc_msgSend
	ldr	x0, [sp, #8]
	adrp	x1, ".objc_selector_release_v160:8"
	add	x1, x1, :lo12:".objc_selector_release_v160:8"
	bl	objc_msgSend
	ldr	x0, [sp, #8]
	adrp	x1, ".objc_selector_autorelease_160:8"
	add	x1, x1, :lo12:".objc_selector_autorelease_160:8"
	bl	objc_msgSend
	.cfi_def_cfa wsp, 32
	ldp	x29, x30, [sp, #16]             // 16-byte Folded Reload
	add	sp, sp, #32
	.cfi_def_cfa_offset 0
	.cfi_restore w30
	.cfi_restore w29
	ret
.Lfunc_end0:
	.size	t_mrr, .Lfunc_end0-t_mrr
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _i_Owner__dealloc
	.type	_i_Owner__dealloc,@function
_i_Owner__dealloc:                      // @_i_Owner__dealloc
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #64
	.cfi_def_cfa_offset 64
	stp	x29, x30, [sp, #48]             // 16-byte Folded Spill
	add	x29, sp, #48
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	stur	x0, [x29, #-8]
	stur	x1, [x29, #-16]
	ldur	x8, [x29, #-8]
	adrp	x9, "__objc_ivar_offset_Owner.ivar."
	ldr	w9, [x9, :lo12:"__objc_ivar_offset_Owner.ivar."]
                                        // kill: def $x9 killed $w9
	ldr	x0, [x8, x9]
	adrp	x1, ".objc_selector_release_v160:8"
	add	x1, x1, :lo12:".objc_selector_release_v160:8"
	bl	objc_msgSend
	ldur	x9, [x29, #-8]
	str	x9, [sp, #8]                    // 8-byte Folded Spill
	adrp	x8, :got:._OBJC_REF_CLASS_Object
	ldr	x8, [x8, :got_lo12:._OBJC_REF_CLASS_Object]
	ldr	x8, [x8]
	add	x0, sp, #16
	str	x9, [sp, #16]
	str	x8, [sp, #24]
	adrp	x1, .objc_selector_dealloc_
	add	x1, x1, :lo12:.objc_selector_dealloc_
	str	x1, [sp]                        // 8-byte Folded Spill
	bl	objc_msg_lookup_super
	ldr	x1, [sp]                        // 8-byte Folded Reload
	mov	x8, x0
	ldr	x0, [sp, #8]                    // 8-byte Folded Reload
	blr	x8
	.cfi_def_cfa wsp, 64
	ldp	x29, x30, [sp, #48]             // 16-byte Folded Reload
	add	sp, sp, #64
	.cfi_def_cfa_offset 0
	.cfi_restore w30
	.cfi_restore w29
	ret
.Lfunc_end1:
	.size	_i_Owner__dealloc, .Lfunc_end1-_i_Owner__dealloc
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
	.hidden	.objc_sel_name_retain           // @.objc_sel_name_retain
	.type	.objc_sel_name_retain,@object
	.section	.rodata..objc_sel_name_retain,"aG",@progbits,.objc_sel_name_retain,comdat
	.weak	.objc_sel_name_retain
	.p2align	2, 0x0
.objc_sel_name_retain:
	.asciz	"retain"
	.size	.objc_sel_name_retain, 7

	.hidden	".objc_sel_types_160:8"         // @".objc_sel_types_\0116\010:8"
	.type	".objc_sel_types_160:8",@object
	.section	".rodata..objc_sel_types_160:8","aG",@progbits,".objc_sel_types_160:8",comdat
	.weak	".objc_sel_types_160:8"
	.p2align	2, 0x0
".objc_sel_types_160:8":
	.asciz	"@16@0:8"
	.size	".objc_sel_types_160:8", 8

	.hidden	".objc_selector_retain_160:8"   // @".objc_selector_retain_\0116\010:8"
	.type	".objc_selector_retain_160:8",@object
	.section	__objc_selectors,"awG",@progbits,".objc_selector_retain_160:8",comdat
	.weak	".objc_selector_retain_160:8"
	.p2align	3, 0x0
".objc_selector_retain_160:8":
	.xword	.objc_sel_name_retain
	.xword	".objc_sel_types_160:8"
	.size	".objc_selector_retain_160:8", 16

	.hidden	.objc_sel_name_release          // @.objc_sel_name_release
	.type	.objc_sel_name_release,@object
	.section	.rodata..objc_sel_name_release,"aG",@progbits,.objc_sel_name_release,comdat
	.weak	.objc_sel_name_release
	.p2align	2, 0x0
.objc_sel_name_release:
	.asciz	"release"
	.size	.objc_sel_name_release, 8

	.hidden	".objc_sel_types_v160:8"        // @".objc_sel_types_v16\010:8"
	.type	".objc_sel_types_v160:8",@object
	.section	".rodata..objc_sel_types_v160:8","aG",@progbits,".objc_sel_types_v160:8",comdat
	.weak	".objc_sel_types_v160:8"
	.p2align	2, 0x0
".objc_sel_types_v160:8":
	.asciz	"v16@0:8"
	.size	".objc_sel_types_v160:8", 8

	.hidden	".objc_selector_release_v160:8" // @".objc_selector_release_v16\010:8"
	.type	".objc_selector_release_v160:8",@object
	.section	__objc_selectors,"awG",@progbits,".objc_selector_release_v160:8",comdat
	.weak	".objc_selector_release_v160:8"
	.p2align	3, 0x0
".objc_selector_release_v160:8":
	.xword	.objc_sel_name_release
	.xword	".objc_sel_types_v160:8"
	.size	".objc_selector_release_v160:8", 16

	.hidden	.objc_sel_name_autorelease      // @.objc_sel_name_autorelease
	.type	.objc_sel_name_autorelease,@object
	.section	.rodata..objc_sel_name_autorelease,"aG",@progbits,.objc_sel_name_autorelease,comdat
	.weak	.objc_sel_name_autorelease
	.p2align	2, 0x0
.objc_sel_name_autorelease:
	.asciz	"autorelease"
	.size	.objc_sel_name_autorelease, 12

	.hidden	".objc_selector_autorelease_160:8" // @".objc_selector_autorelease_\0116\010:8"
	.type	".objc_selector_autorelease_160:8",@object
	.section	__objc_selectors,"awG",@progbits,".objc_selector_autorelease_160:8",comdat
	.weak	".objc_selector_autorelease_160:8"
	.p2align	3, 0x0
".objc_selector_autorelease_160:8":
	.xword	.objc_sel_name_autorelease
	.xword	".objc_sel_types_160:8"
	.size	".objc_selector_autorelease_160:8", 16

	.type	"__objc_ivar_offset_Owner.ivar.",@object // @"__objc_ivar_offset_Owner.ivar.\01"
	.bss
	.globl	"__objc_ivar_offset_Owner.ivar."
	.p2align	2, 0x0
"__objc_ivar_offset_Owner.ivar.":
	.word	0                               // 0x0
	.size	"__objc_ivar_offset_Owner.ivar.", 4

	.hidden	.objc_sel_name_dealloc          // @.objc_sel_name_dealloc
	.type	.objc_sel_name_dealloc,@object
	.section	.rodata..objc_sel_name_dealloc,"aG",@progbits,.objc_sel_name_dealloc,comdat
	.weak	.objc_sel_name_dealloc
	.p2align	2, 0x0
.objc_sel_name_dealloc:
	.asciz	"dealloc"
	.size	.objc_sel_name_dealloc, 8

	.hidden	.objc_selector_dealloc_         // @.objc_selector_dealloc_
	.type	.objc_selector_dealloc_,@object
	.section	__objc_selectors,"awG",@progbits,.objc_selector_dealloc_,comdat
	.weak	.objc_selector_dealloc_
	.p2align	3, 0x0
.objc_selector_dealloc_:
	.xword	.objc_sel_name_dealloc
	.xword	0
	.size	.objc_selector_dealloc_, 16

	.type	.L__unnamed_1,@object           // @0
	.section	.rodata.str1.1,"aMS",@progbits,1
.L__unnamed_1:
	.asciz	"Owner"
	.size	.L__unnamed_1, 6

	.type	._OBJC_METACLASS_Owner,@object  // @._OBJC_METACLASS_Owner
	.data
	.p2align	3, 0x0
._OBJC_METACLASS_Owner:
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
	.size	._OBJC_METACLASS_Owner, 136

	.type	.L__unnamed_2,@object           // @1
	.section	.rodata.str1.1,"aMS",@progbits,1
.L__unnamed_2:
	.asciz	"ivar"
	.size	.L__unnamed_2, 5

	.type	.L__unnamed_3,@object           // @2
.L__unnamed_3:
	.asciz	"@"
	.size	.L__unnamed_3, 2

	.type	.L.objc_ivar_list,@object       // @.objc_ivar_list
	.data
	.p2align	3, 0x0
.L.objc_ivar_list:
	.word	1                               // 0x1
	.zero	4
	.xword	32                              // 0x20
	.xword	.L__unnamed_2
	.xword	.L__unnamed_3
	.xword	"__objc_ivar_offset_Owner.ivar."
	.word	8                               // 0x8
	.word	28                              // 0x1c
	.size	.L.objc_ivar_list, 48

	.hidden	".objc_selector_dealloc_v160:8" // @".objc_selector_dealloc_v16\010:8"
	.type	".objc_selector_dealloc_v160:8",@object
	.section	__objc_selectors,"awG",@progbits,".objc_selector_dealloc_v160:8",comdat
	.weak	".objc_selector_dealloc_v160:8"
	.p2align	3, 0x0
".objc_selector_dealloc_v160:8":
	.xword	.objc_sel_name_dealloc
	.xword	".objc_sel_types_v160:8"
	.size	".objc_selector_dealloc_v160:8", 16

	.type	.L__unnamed_4,@object           // @3
	.section	.rodata.str1.1,"aMS",@progbits,1
.L__unnamed_4:
	.asciz	"v16@0:8"
	.size	.L__unnamed_4, 8

	.type	.objc_method_list,@object       // @.objc_method_list
	.data
	.p2align	3, 0x0
.objc_method_list:
	.xword	0
	.word	1                               // 0x1
	.zero	4
	.xword	24                              // 0x18
	.xword	_i_Owner__dealloc
	.xword	".objc_selector_dealloc_v160:8"
	.xword	.L__unnamed_4
	.size	.objc_method_list, 48

	.type	._OBJC_CLASS_Owner,@object      // @._OBJC_CLASS_Owner
	.globl	._OBJC_CLASS_Owner
	.p2align	3, 0x0
._OBJC_CLASS_Owner:
	.xword	._OBJC_METACLASS_Owner
	.xword	._OBJC_CLASS_Object
	.xword	.L__unnamed_1
	.xword	0                               // 0x0
	.xword	0                               // 0x0
	.xword	-8                              // 0xfffffffffffffff8
	.xword	.L.objc_ivar_list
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
	.size	._OBJC_CLASS_Owner, 136

	.type	._OBJC_REF_CLASS_Owner,@object  // @._OBJC_REF_CLASS_Owner
	.section	__objc_class_refs,"aw",@progbits
	.globl	._OBJC_REF_CLASS_Owner
	.p2align	3, 0x0
._OBJC_REF_CLASS_Owner:
	.xword	._OBJC_CLASS_Owner
	.size	._OBJC_REF_CLASS_Owner, 8

	.type	._OBJC_INIT_CLASS_Owner,@object // @._OBJC_INIT_CLASS_Owner
	.section	__objc_classes,"awR",@progbits,unique,1
	.globl	._OBJC_INIT_CLASS_Owner
	.p2align	3, 0x0
._OBJC_INIT_CLASS_Owner:
	.xword	._OBJC_CLASS_Owner
	.size	._OBJC_INIT_CLASS_Owner, 8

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
	.addrsig_sym objc_msgSend
	.addrsig_sym _i_Owner__dealloc
	.addrsig_sym objc_msg_lookup_super
	.addrsig_sym .objcv2_load_function
	.addrsig_sym __objc_load
	.addrsig_sym .objc_sel_name_retain
	.addrsig_sym ".objc_sel_types_160:8"
	.addrsig_sym ".objc_selector_retain_160:8"
	.addrsig_sym .objc_sel_name_release
	.addrsig_sym ".objc_sel_types_v160:8"
	.addrsig_sym ".objc_selector_release_v160:8"
	.addrsig_sym .objc_sel_name_autorelease
	.addrsig_sym ".objc_selector_autorelease_160:8"
	.addrsig_sym "__objc_ivar_offset_Owner.ivar."
	.addrsig_sym .objc_sel_name_dealloc
	.addrsig_sym .objc_selector_dealloc_
	.addrsig_sym ._OBJC_REF_CLASS_Object
	.addrsig_sym ._OBJC_METACLASS_Owner
	.addrsig_sym ._OBJC_CLASS_Object
	.addrsig_sym .L.objc_ivar_list
	.addrsig_sym ".objc_selector_dealloc_v160:8"
	.addrsig_sym .objc_method_list
	.addrsig_sym ._OBJC_CLASS_Owner
	.addrsig_sym ._OBJC_INIT_CLASS_Owner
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
