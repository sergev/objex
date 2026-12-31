	.text
	.p2align	2                               // -- Begin function _i_Base__m_
	.type	_i_Base__m_,@function
_i_Base__m_:                            // @_i_Base__m_
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #32
	.cfi_def_cfa_offset 32
	str	x0, [sp, #24]
	str	x1, [sp, #16]
	str	w2, [sp, #12]
	ldr	w0, [sp, #12]
	add	sp, sp, #32
	.cfi_def_cfa_offset 0
	ret
.Lfunc_end0:
	.size	_i_Base__m_, .Lfunc_end0-_i_Base__m_
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _c_Base__make
	.type	_c_Base__make,@function
_c_Base__make:                          // @_c_Base__make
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
	adrp	x1, ".objc_selector_alloc_160:8"
	add	x1, x1, :lo12:".objc_selector_alloc_160:8"
	bl	objc_msgSend
	adrp	x1, ".objc_selector_init_160:8"
	add	x1, x1, :lo12:".objc_selector_init_160:8"
	bl	objc_msgSend
	.cfi_def_cfa wsp, 32
	ldp	x29, x30, [sp, #16]             // 16-byte Folded Reload
	add	sp, sp, #32
	.cfi_def_cfa_offset 0
	.cfi_restore w30
	.cfi_restore w29
	ret
.Lfunc_end1:
	.size	_c_Base__make, .Lfunc_end1-_c_Base__make
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _i_Derived__m_
	.type	_i_Derived__m_,@function
_i_Derived__m_:                         // @_i_Derived__m_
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
	stur	x1, [x29, #-16]
	stur	w2, [x29, #-20]
	ldur	x9, [x29, #-8]
	str	x9, [sp, #16]                   // 8-byte Folded Spill
	ldur	w8, [x29, #-20]
	str	w8, [sp, #12]                   // 4-byte Folded Spill
	adrp	x8, :got:._OBJC_REF_CLASS_Base
	ldr	x8, [x8, :got_lo12:._OBJC_REF_CLASS_Base]
	ldr	x8, [x8]
	add	x0, sp, #24
	str	x9, [sp, #24]
	str	x8, [sp, #32]
	adrp	x1, ".objc_selector_m:_"
	add	x1, x1, :lo12:".objc_selector_m:_"
	str	x1, [sp]                        // 8-byte Folded Spill
	bl	objc_msg_lookup_super
	ldr	x1, [sp]                        // 8-byte Folded Reload
	ldr	w2, [sp, #12]                   // 4-byte Folded Reload
	mov	x8, x0
	ldr	x0, [sp, #16]                   // 8-byte Folded Reload
	blr	x8
	add	w0, w0, #1
	.cfi_def_cfa wsp, 80
	ldp	x29, x30, [sp, #64]             // 16-byte Folded Reload
	add	sp, sp, #80
	.cfi_def_cfa_offset 0
	.cfi_restore w30
	.cfi_restore w29
	ret
.Lfunc_end2:
	.size	_i_Derived__m_, .Lfunc_end2-_i_Derived__m_
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _c_Derived__make
	.type	_c_Derived__make,@function
_c_Derived__make:                       // @_c_Derived__make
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
	ldur	x9, [x29, #-8]
	str	x9, [sp, #8]                    // 8-byte Folded Spill
	adrp	x8, :got:._OBJC_REF_CLASS_Base
	ldr	x8, [x8, :got_lo12:._OBJC_REF_CLASS_Base]
	ldr	x8, [x8]
	ldr	x8, [x8]
	add	x0, sp, #16
	str	x9, [sp, #16]
	str	x8, [sp, #24]
	adrp	x1, .objc_selector_make_
	add	x1, x1, :lo12:.objc_selector_make_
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
.Lfunc_end3:
	.size	_c_Derived__make, .Lfunc_end3-_c_Derived__make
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

	.type	.L__unnamed_1,@object           // @0
	.section	.rodata.str1.1,"aMS",@progbits,1
.L__unnamed_1:
	.asciz	"Base"
	.size	.L__unnamed_1, 5

	.hidden	.objc_sel_name_make             // @.objc_sel_name_make
	.type	.objc_sel_name_make,@object
	.section	.rodata..objc_sel_name_make,"aG",@progbits,.objc_sel_name_make,comdat
	.weak	.objc_sel_name_make
	.p2align	2, 0x0
.objc_sel_name_make:
	.asciz	"make"
	.size	.objc_sel_name_make, 5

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
	.xword	_c_Base__make
	.xword	".objc_selector_make_160:8"
	.xword	.L__unnamed_2
	.size	.objc_method_list, 48

	.type	._OBJC_METACLASS_Base,@object   // @._OBJC_METACLASS_Base
	.p2align	3, 0x0
._OBJC_METACLASS_Base:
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
	.size	._OBJC_METACLASS_Base, 136

	.hidden	".objc_sel_name_m:"             // @".objc_sel_name_m:"
	.type	".objc_sel_name_m:",@object
	.section	".rodata..objc_sel_name_m:","aG",@progbits,".objc_sel_name_m:",comdat
	.weak	".objc_sel_name_m:"
	.p2align	2, 0x0
".objc_sel_name_m:":
	.asciz	"m:"
	.size	".objc_sel_name_m:", 3

	.hidden	".objc_sel_types_i200:8i16"     // @".objc_sel_types_i20\010:8i16"
	.type	".objc_sel_types_i200:8i16",@object
	.section	".rodata..objc_sel_types_i200:8i16","aG",@progbits,".objc_sel_types_i200:8i16",comdat
	.weak	".objc_sel_types_i200:8i16"
	.p2align	2, 0x0
".objc_sel_types_i200:8i16":
	.asciz	"i20@0:8i16"
	.size	".objc_sel_types_i200:8i16", 11

	.hidden	".objc_selector_m:_i200:8i16"   // @".objc_selector_m:_i20\010:8i16"
	.type	".objc_selector_m:_i200:8i16",@object
	.section	__objc_selectors,"awG",@progbits,".objc_selector_m:_i200:8i16",comdat
	.weak	".objc_selector_m:_i200:8i16"
	.p2align	3, 0x0
".objc_selector_m:_i200:8i16":
	.xword	".objc_sel_name_m:"
	.xword	".objc_sel_types_i200:8i16"
	.size	".objc_selector_m:_i200:8i16", 16

	.type	.L__unnamed_3,@object           // @2
	.section	.rodata.str1.1,"aMS",@progbits,1
.L__unnamed_3:
	.asciz	"i20@0:8i16"
	.size	.L__unnamed_3, 11

	.type	.objc_method_list.1,@object     // @.objc_method_list.1
	.data
	.p2align	3, 0x0
.objc_method_list.1:
	.xword	0
	.word	1                               // 0x1
	.zero	4
	.xword	24                              // 0x18
	.xword	_i_Base__m_
	.xword	".objc_selector_m:_i200:8i16"
	.xword	.L__unnamed_3
	.size	.objc_method_list.1, 48

	.type	._OBJC_CLASS_Base,@object       // @._OBJC_CLASS_Base
	.globl	._OBJC_CLASS_Base
	.p2align	3, 0x0
._OBJC_CLASS_Base:
	.xword	._OBJC_METACLASS_Base
	.xword	._OBJC_CLASS_Object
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
	.size	._OBJC_CLASS_Base, 136

	.type	._OBJC_REF_CLASS_Base,@object   // @._OBJC_REF_CLASS_Base
	.section	__objc_class_refs,"aw",@progbits
	.globl	._OBJC_REF_CLASS_Base
	.p2align	3, 0x0
._OBJC_REF_CLASS_Base:
	.xword	._OBJC_CLASS_Base
	.size	._OBJC_REF_CLASS_Base, 8

	.type	._OBJC_INIT_CLASS_Base,@object  // @._OBJC_INIT_CLASS_Base
	.section	__objc_classes,"awR",@progbits,unique,1
	.globl	._OBJC_INIT_CLASS_Base
	.p2align	3, 0x0
._OBJC_INIT_CLASS_Base:
	.xword	._OBJC_CLASS_Base
	.size	._OBJC_INIT_CLASS_Base, 8

	.hidden	".objc_selector_m:_"            // @".objc_selector_m:_"
	.type	".objc_selector_m:_",@object
	.section	__objc_selectors,"awG",@progbits,".objc_selector_m:_",comdat
	.weak	".objc_selector_m:_"
	.p2align	3, 0x0
".objc_selector_m:_":
	.xword	".objc_sel_name_m:"
	.xword	0
	.size	".objc_selector_m:_", 16

	.hidden	.objc_selector_make_            // @.objc_selector_make_
	.type	.objc_selector_make_,@object
	.section	__objc_selectors,"awG",@progbits,.objc_selector_make_,comdat
	.weak	.objc_selector_make_
	.p2align	3, 0x0
.objc_selector_make_:
	.xword	.objc_sel_name_make
	.xword	0
	.size	.objc_selector_make_, 16

	.type	.L__unnamed_4,@object           // @3
	.section	.rodata.str1.1,"aMS",@progbits,1
.L__unnamed_4:
	.asciz	"Derived"
	.size	.L__unnamed_4, 8

	.type	.objc_method_list.2,@object     // @.objc_method_list.2
	.data
	.p2align	3, 0x0
.objc_method_list.2:
	.xword	0
	.word	1                               // 0x1
	.zero	4
	.xword	24                              // 0x18
	.xword	_c_Derived__make
	.xword	".objc_selector_make_160:8"
	.xword	.L__unnamed_2
	.size	.objc_method_list.2, 48

	.type	._OBJC_METACLASS_Derived,@object // @._OBJC_METACLASS_Derived
	.p2align	3, 0x0
._OBJC_METACLASS_Derived:
	.xword	0
	.xword	0
	.xword	.L__unnamed_4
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
	.size	._OBJC_METACLASS_Derived, 136

	.type	.objc_method_list.3,@object     // @.objc_method_list.3
	.p2align	3, 0x0
.objc_method_list.3:
	.xword	0
	.word	1                               // 0x1
	.zero	4
	.xword	24                              // 0x18
	.xword	_i_Derived__m_
	.xword	".objc_selector_m:_i200:8i16"
	.xword	.L__unnamed_3
	.size	.objc_method_list.3, 48

	.type	._OBJC_CLASS_Derived,@object    // @._OBJC_CLASS_Derived
	.globl	._OBJC_CLASS_Derived
	.p2align	3, 0x0
._OBJC_CLASS_Derived:
	.xword	._OBJC_METACLASS_Derived
	.xword	._OBJC_CLASS_Base
	.xword	.L__unnamed_4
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
	.size	._OBJC_CLASS_Derived, 136

	.type	._OBJC_REF_CLASS_Derived,@object // @._OBJC_REF_CLASS_Derived
	.section	__objc_class_refs,"aw",@progbits
	.globl	._OBJC_REF_CLASS_Derived
	.p2align	3, 0x0
._OBJC_REF_CLASS_Derived:
	.xword	._OBJC_CLASS_Derived
	.size	._OBJC_REF_CLASS_Derived, 8

	.type	._OBJC_INIT_CLASS_Derived,@object // @._OBJC_INIT_CLASS_Derived
	.section	__objc_classes,"awR",@progbits,unique,2
	.globl	._OBJC_INIT_CLASS_Derived
	.p2align	3, 0x0
._OBJC_INIT_CLASS_Derived:
	.xword	._OBJC_CLASS_Derived
	.size	._OBJC_INIT_CLASS_Derived, 8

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
	.addrsig_sym _i_Base__m_
	.addrsig_sym _c_Base__make
	.addrsig_sym objc_msgSend
	.addrsig_sym _i_Derived__m_
	.addrsig_sym objc_msg_lookup_super
	.addrsig_sym _c_Derived__make
	.addrsig_sym .objcv2_load_function
	.addrsig_sym __objc_load
	.addrsig_sym .objc_sel_name_alloc
	.addrsig_sym ".objc_sel_types_160:8"
	.addrsig_sym ".objc_selector_alloc_160:8"
	.addrsig_sym .objc_sel_name_init
	.addrsig_sym ".objc_selector_init_160:8"
	.addrsig_sym .objc_sel_name_make
	.addrsig_sym ".objc_selector_make_160:8"
	.addrsig_sym .objc_method_list
	.addrsig_sym ._OBJC_METACLASS_Base
	.addrsig_sym ._OBJC_CLASS_Object
	.addrsig_sym ".objc_sel_name_m:"
	.addrsig_sym ".objc_sel_types_i200:8i16"
	.addrsig_sym ".objc_selector_m:_i200:8i16"
	.addrsig_sym .objc_method_list.1
	.addrsig_sym ._OBJC_CLASS_Base
	.addrsig_sym ._OBJC_REF_CLASS_Base
	.addrsig_sym ._OBJC_INIT_CLASS_Base
	.addrsig_sym ".objc_selector_m:_"
	.addrsig_sym .objc_selector_make_
	.addrsig_sym .objc_method_list.2
	.addrsig_sym ._OBJC_METACLASS_Derived
	.addrsig_sym .objc_method_list.3
	.addrsig_sym ._OBJC_CLASS_Derived
	.addrsig_sym ._OBJC_INIT_CLASS_Derived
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
