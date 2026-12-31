	.text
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
	adrp	x9, "__objc_ivar_offset_Owner.strongIvar."
	ldr	w9, [x9, :lo12:"__objc_ivar_offset_Owner.strongIvar."]
                                        // kill: def $x9 killed $w9
	ldr	x0, [x8, x9]
	bl	t_use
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
.Lfunc_end0:
	.size	_i_Owner__dealloc, .Lfunc_end0-_i_Owner__dealloc
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _i_Owner__prop
	.type	_i_Owner__prop,@function
_i_Owner__prop:                         // @_i_Owner__prop
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #16
	.cfi_def_cfa_offset 16
	str	x0, [sp, #8]
	str	x1, [sp]
	ldr	x1, [sp]
	ldr	x0, [sp, #8]
	adrp	x8, "__objc_ivar_offset_Owner._prop."
	ldr	w8, [x8, :lo12:"__objc_ivar_offset_Owner._prop."]
	mov	w2, w8
	mov	w8, #1                          // =0x1
	and	w3, w8, #0x1
	add	sp, sp, #16
	.cfi_def_cfa_offset 0
	b	objc_getProperty
.Lfunc_end1:
	.size	_i_Owner__prop, .Lfunc_end1-_i_Owner__prop
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _i_Owner__setProp_
	.type	_i_Owner__setProp_,@function
_i_Owner__setProp_:                     // @_i_Owner__setProp_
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
	ldr	x1, [sp, #16]
	ldur	x0, [x29, #-8]
	adrp	x8, "__objc_ivar_offset_Owner._prop."
	ldr	w8, [x8, :lo12:"__objc_ivar_offset_Owner._prop."]
	mov	w3, w8
	ldr	x2, [sp, #8]
	bl	objc_setProperty_atomic
	.cfi_def_cfa wsp, 48
	ldp	x29, x30, [sp, #32]             // 16-byte Folded Reload
	add	sp, sp, #48
	.cfi_def_cfa_offset 0
	.cfi_restore w30
	.cfi_restore w29
	ret
.Lfunc_end2:
	.size	_i_Owner__setProp_, .Lfunc_end2-_i_Owner__setProp_
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _i_Owner__.cxx_destruct
	.type	_i_Owner__.cxx_destruct,@function
_i_Owner__.cxx_destruct:                // @_i_Owner__.cxx_destruct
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
	ldur	x8, [x29, #-8]
	str	x8, [sp]                        // 8-byte Folded Spill
	adrp	x9, "__objc_ivar_offset_Owner._prop."
	ldr	w9, [x9, :lo12:"__objc_ivar_offset_Owner._prop."]
                                        // kill: def $x9 killed $w9
	add	x0, x8, x9
	mov	x1, xzr
	str	x1, [sp, #8]                    // 8-byte Folded Spill
	bl	objc_storeStrong
	ldr	x8, [sp]                        // 8-byte Folded Reload
	adrp	x9, "__objc_ivar_offset_Owner.weakIvar."
	ldr	w9, [x9, :lo12:"__objc_ivar_offset_Owner.weakIvar."]
                                        // kill: def $x9 killed $w9
	add	x0, x8, x9
	bl	objc_destroyWeak
	ldr	x8, [sp]                        // 8-byte Folded Reload
	ldr	x1, [sp, #8]                    // 8-byte Folded Reload
	adrp	x9, "__objc_ivar_offset_Owner.strongIvar."
	ldr	w9, [x9, :lo12:"__objc_ivar_offset_Owner.strongIvar."]
                                        // kill: def $x9 killed $w9
	add	x0, x8, x9
	bl	objc_storeStrong
	.cfi_def_cfa wsp, 48
	ldp	x29, x30, [sp, #32]             // 16-byte Folded Reload
	add	sp, sp, #48
	.cfi_def_cfa_offset 0
	.cfi_restore w30
	.cfi_restore w29
	ret
.Lfunc_end3:
	.size	_i_Owner__.cxx_destruct, .Lfunc_end3-_i_Owner__.cxx_destruct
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
	.type	"__objc_ivar_offset_Owner.strongIvar.",@object // @"__objc_ivar_offset_Owner.strongIvar.\01"
	.bss
	.globl	"__objc_ivar_offset_Owner.strongIvar."
	.p2align	2, 0x0
"__objc_ivar_offset_Owner.strongIvar.":
	.word	0                               // 0x0
	.size	"__objc_ivar_offset_Owner.strongIvar.", 4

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

	.hidden	"__objc_ivar_offset_Owner._prop." // @"__objc_ivar_offset_Owner._prop.\01"
	.type	"__objc_ivar_offset_Owner._prop.",@object
	.data
	.globl	"__objc_ivar_offset_Owner._prop."
	.p2align	2, 0x0
"__objc_ivar_offset_Owner._prop.":
	.word	32                              // 0x20
	.size	"__objc_ivar_offset_Owner._prop.", 4

	.type	"__objc_ivar_offset_Owner.weakIvar.",@object // @"__objc_ivar_offset_Owner.weakIvar.\01"
	.globl	"__objc_ivar_offset_Owner.weakIvar."
	.p2align	2, 0x0
"__objc_ivar_offset_Owner.weakIvar.":
	.word	8                               // 0x8
	.size	"__objc_ivar_offset_Owner.weakIvar.", 4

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
	.asciz	"strongIvar"
	.size	.L__unnamed_2, 11

	.type	.L__unnamed_3,@object           // @2
.L__unnamed_3:
	.asciz	"@"
	.size	.L__unnamed_3, 2

	.type	.L__unnamed_4,@object           // @3
.L__unnamed_4:
	.asciz	"weakIvar"
	.size	.L__unnamed_4, 9

	.type	.L__unnamed_5,@object           // @4
.L__unnamed_5:
	.asciz	"unsafeIvar"
	.size	.L__unnamed_5, 11

	.type	"__objc_ivar_offset_Owner.unsafeIvar.",@object // @"__objc_ivar_offset_Owner.unsafeIvar.\01"
	.data
	.globl	"__objc_ivar_offset_Owner.unsafeIvar."
	.p2align	2, 0x0
"__objc_ivar_offset_Owner.unsafeIvar.":
	.word	16                              // 0x10
	.size	"__objc_ivar_offset_Owner.unsafeIvar.", 4

	.type	.L__unnamed_6,@object           // @5
	.section	.rodata.str1.1,"aMS",@progbits,1
.L__unnamed_6:
	.asciz	"plain"
	.size	.L__unnamed_6, 6

	.type	.L__unnamed_7,@object           // @6
.L__unnamed_7:
	.asciz	"i"
	.size	.L__unnamed_7, 2

	.type	__objc_ivar_offset_Owner.plain.i,@object // @__objc_ivar_offset_Owner.plain.i
	.data
	.globl	__objc_ivar_offset_Owner.plain.i
	.p2align	2, 0x0
__objc_ivar_offset_Owner.plain.i:
	.word	24                              // 0x18
	.size	__objc_ivar_offset_Owner.plain.i, 4

	.type	.L__unnamed_8,@object           // @7
	.section	.rodata.str1.1,"aMS",@progbits,1
.L__unnamed_8:
	.asciz	"_prop"
	.size	.L__unnamed_8, 6

	.type	.L.objc_ivar_list,@object       // @.objc_ivar_list
	.data
	.p2align	3, 0x0
.L.objc_ivar_list:
	.word	5                               // 0x5
	.zero	4
	.xword	32                              // 0x20
	.xword	.L__unnamed_2
	.xword	.L__unnamed_3
	.xword	"__objc_ivar_offset_Owner.strongIvar."
	.word	8                               // 0x8
	.word	29                              // 0x1d
	.xword	.L__unnamed_4
	.xword	.L__unnamed_3
	.xword	"__objc_ivar_offset_Owner.weakIvar."
	.word	8                               // 0x8
	.word	30                              // 0x1e
	.xword	.L__unnamed_5
	.xword	.L__unnamed_3
	.xword	"__objc_ivar_offset_Owner.unsafeIvar."
	.word	8                               // 0x8
	.word	31                              // 0x1f
	.xword	.L__unnamed_6
	.xword	.L__unnamed_7
	.xword	__objc_ivar_offset_Owner.plain.i
	.word	4                               // 0x4
	.word	20                              // 0x14
	.xword	.L__unnamed_8
	.xword	.L__unnamed_3
	.xword	"__objc_ivar_offset_Owner._prop."
	.word	8                               // 0x8
	.word	29                              // 0x1d
	.size	.L.objc_ivar_list, 176

	.hidden	".objc_sel_types_v160:8"        // @".objc_sel_types_v16\010:8"
	.type	".objc_sel_types_v160:8",@object
	.section	".rodata..objc_sel_types_v160:8","aG",@progbits,".objc_sel_types_v160:8",comdat
	.weak	".objc_sel_types_v160:8"
	.p2align	2, 0x0
".objc_sel_types_v160:8":
	.asciz	"v16@0:8"
	.size	".objc_sel_types_v160:8", 8

	.hidden	".objc_selector_dealloc_v160:8" // @".objc_selector_dealloc_v16\010:8"
	.type	".objc_selector_dealloc_v160:8",@object
	.section	__objc_selectors,"awG",@progbits,".objc_selector_dealloc_v160:8",comdat
	.weak	".objc_selector_dealloc_v160:8"
	.p2align	3, 0x0
".objc_selector_dealloc_v160:8":
	.xword	.objc_sel_name_dealloc
	.xword	".objc_sel_types_v160:8"
	.size	".objc_selector_dealloc_v160:8", 16

	.type	.L__unnamed_9,@object           // @8
	.section	.rodata.str1.1,"aMS",@progbits,1
.L__unnamed_9:
	.asciz	"v16@0:8"
	.size	.L__unnamed_9, 8

	.hidden	.objc_sel_name_prop             // @.objc_sel_name_prop
	.type	.objc_sel_name_prop,@object
	.section	.rodata..objc_sel_name_prop,"aG",@progbits,.objc_sel_name_prop,comdat
	.weak	.objc_sel_name_prop
	.p2align	2, 0x0
.objc_sel_name_prop:
	.asciz	"prop"
	.size	.objc_sel_name_prop, 5

	.hidden	".objc_sel_types_160:8"         // @".objc_sel_types_\0116\010:8"
	.type	".objc_sel_types_160:8",@object
	.section	".rodata..objc_sel_types_160:8","aG",@progbits,".objc_sel_types_160:8",comdat
	.weak	".objc_sel_types_160:8"
	.p2align	2, 0x0
".objc_sel_types_160:8":
	.asciz	"@16@0:8"
	.size	".objc_sel_types_160:8", 8

	.hidden	".objc_selector_prop_160:8"     // @".objc_selector_prop_\0116\010:8"
	.type	".objc_selector_prop_160:8",@object
	.section	__objc_selectors,"awG",@progbits,".objc_selector_prop_160:8",comdat
	.weak	".objc_selector_prop_160:8"
	.p2align	3, 0x0
".objc_selector_prop_160:8":
	.xword	.objc_sel_name_prop
	.xword	".objc_sel_types_160:8"
	.size	".objc_selector_prop_160:8", 16

	.type	.L__unnamed_10,@object          // @9
	.section	.rodata.str1.1,"aMS",@progbits,1
.L__unnamed_10:
	.asciz	"@16@0:8"
	.size	.L__unnamed_10, 8

	.hidden	".objc_sel_name_setProp:"       // @".objc_sel_name_setProp:"
	.type	".objc_sel_name_setProp:",@object
	.section	".rodata..objc_sel_name_setProp:","aG",@progbits,".objc_sel_name_setProp:",comdat
	.weak	".objc_sel_name_setProp:"
	.p2align	2, 0x0
".objc_sel_name_setProp:":
	.asciz	"setProp:"
	.size	".objc_sel_name_setProp:", 9

	.hidden	".objc_sel_types_v240:816"      // @".objc_sel_types_v24\010:8\0116"
	.type	".objc_sel_types_v240:816",@object
	.section	".rodata..objc_sel_types_v240:816","aG",@progbits,".objc_sel_types_v240:816",comdat
	.weak	".objc_sel_types_v240:816"
	.p2align	2, 0x0
".objc_sel_types_v240:816":
	.asciz	"v24@0:8@16"
	.size	".objc_sel_types_v240:816", 11

	.hidden	".objc_selector_setProp:_v240:816" // @".objc_selector_setProp:_v24\010:8\0116"
	.type	".objc_selector_setProp:_v240:816",@object
	.section	__objc_selectors,"awG",@progbits,".objc_selector_setProp:_v240:816",comdat
	.weak	".objc_selector_setProp:_v240:816"
	.p2align	3, 0x0
".objc_selector_setProp:_v240:816":
	.xword	".objc_sel_name_setProp:"
	.xword	".objc_sel_types_v240:816"
	.size	".objc_selector_setProp:_v240:816", 16

	.type	.L__unnamed_11,@object          // @10
	.section	.rodata.str1.1,"aMS",@progbits,1
.L__unnamed_11:
	.asciz	"v24@0:8@16"
	.size	.L__unnamed_11, 11

	.hidden	.objc_sel_name_.cxx_destruct    // @.objc_sel_name_.cxx_destruct
	.type	.objc_sel_name_.cxx_destruct,@object
	.section	.rodata..objc_sel_name_.cxx_destruct,"aG",@progbits,.objc_sel_name_.cxx_destruct,comdat
	.weak	.objc_sel_name_.cxx_destruct
	.p2align	2, 0x0
.objc_sel_name_.cxx_destruct:
	.asciz	".cxx_destruct"
	.size	.objc_sel_name_.cxx_destruct, 14

	.hidden	".objc_selector_.cxx_destruct_v160:8" // @".objc_selector_.cxx_destruct_v16\010:8"
	.type	".objc_selector_.cxx_destruct_v160:8",@object
	.section	__objc_selectors,"awG",@progbits,".objc_selector_.cxx_destruct_v160:8",comdat
	.weak	".objc_selector_.cxx_destruct_v160:8"
	.p2align	3, 0x0
".objc_selector_.cxx_destruct_v160:8":
	.xword	.objc_sel_name_.cxx_destruct
	.xword	".objc_sel_types_v160:8"
	.size	".objc_selector_.cxx_destruct_v160:8", 16

	.type	.objc_method_list,@object       // @.objc_method_list
	.data
	.p2align	3, 0x0
.objc_method_list:
	.xword	0
	.word	4                               // 0x4
	.zero	4
	.xword	24                              // 0x18
	.xword	_i_Owner__dealloc
	.xword	".objc_selector_dealloc_v160:8"
	.xword	.L__unnamed_9
	.xword	_i_Owner__prop
	.xword	".objc_selector_prop_160:8"
	.xword	.L__unnamed_10
	.xword	_i_Owner__setProp_
	.xword	".objc_selector_setProp:_v240:816"
	.xword	.L__unnamed_11
	.xword	_i_Owner__.cxx_destruct
	.xword	".objc_selector_.cxx_destruct_v160:8"
	.xword	.L__unnamed_9
	.size	.objc_method_list, 120

	.type	.L__unnamed_12,@object          // @11
	.section	.rodata.str1.1,"aMS",@progbits,1
.L__unnamed_12:
	.asciz	"prop"
	.size	.L__unnamed_12, 5

	.type	.L__unnamed_13,@object          // @12
.L__unnamed_13:
	.asciz	"T@,&,V_prop"
	.size	.L__unnamed_13, 12

	.type	.objc_property_list,@object     // @.objc_property_list
	.data
	.p2align	3, 0x0
.objc_property_list:
	.word	1                               // 0x1
	.word	40                              // 0x28
	.xword	0
	.xword	.L__unnamed_12
	.xword	.L__unnamed_13
	.xword	.L__unnamed_3
	.xword	".objc_selector_prop_160:8"
	.xword	".objc_selector_setProp:_v240:816"
	.size	.objc_property_list, 56

	.type	._OBJC_CLASS_Owner,@object      // @._OBJC_CLASS_Owner
	.globl	._OBJC_CLASS_Owner
	.p2align	3, 0x0
._OBJC_CLASS_Owner:
	.xword	._OBJC_METACLASS_Owner
	.xword	._OBJC_CLASS_Object
	.xword	.L__unnamed_1
	.xword	0                               // 0x0
	.xword	0                               // 0x0
	.xword	-40                             // 0xffffffffffffffd8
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
	.xword	.objc_property_list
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

	.type	.L__unnamed_14,@object          // @13
	.section	.rodata.str1.1,"aMS",@progbits,1
.L__unnamed_14:
	.asciz	"Plain"
	.size	.L__unnamed_14, 6

	.type	._OBJC_METACLASS_Plain,@object  // @._OBJC_METACLASS_Plain
	.data
	.p2align	3, 0x0
._OBJC_METACLASS_Plain:
	.xword	0
	.xword	0
	.xword	.L__unnamed_14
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
	.size	._OBJC_METACLASS_Plain, 136

	.type	.L__unnamed_15,@object          // @14
	.section	.rodata.str1.1,"aMS",@progbits,1
.L__unnamed_15:
	.asciz	"x"
	.size	.L__unnamed_15, 2

	.type	__objc_ivar_offset_Plain.x.i,@object // @__objc_ivar_offset_Plain.x.i
	.bss
	.globl	__objc_ivar_offset_Plain.x.i
	.p2align	2, 0x0
__objc_ivar_offset_Plain.x.i:
	.word	0                               // 0x0
	.size	__objc_ivar_offset_Plain.x.i, 4

	.type	.L.objc_ivar_list.1,@object     // @.objc_ivar_list.1
	.data
	.p2align	3, 0x0
.L.objc_ivar_list.1:
	.word	1                               // 0x1
	.zero	4
	.xword	32                              // 0x20
	.xword	.L__unnamed_15
	.xword	.L__unnamed_7
	.xword	__objc_ivar_offset_Plain.x.i
	.word	4                               // 0x4
	.word	20                              // 0x14
	.size	.L.objc_ivar_list.1, 48

	.type	._OBJC_CLASS_Plain,@object      // @._OBJC_CLASS_Plain
	.globl	._OBJC_CLASS_Plain
	.p2align	3, 0x0
._OBJC_CLASS_Plain:
	.xword	._OBJC_METACLASS_Plain
	.xword	._OBJC_CLASS_Object
	.xword	.L__unnamed_14
	.xword	0                               // 0x0
	.xword	0                               // 0x0
	.xword	-8                              // 0xfffffffffffffff8
	.xword	.L.objc_ivar_list.1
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
	.size	._OBJC_CLASS_Plain, 136

	.type	._OBJC_REF_CLASS_Plain,@object  // @._OBJC_REF_CLASS_Plain
	.section	__objc_class_refs,"aw",@progbits
	.globl	._OBJC_REF_CLASS_Plain
	.p2align	3, 0x0
._OBJC_REF_CLASS_Plain:
	.xword	._OBJC_CLASS_Plain
	.size	._OBJC_REF_CLASS_Plain, 8

	.type	._OBJC_INIT_CLASS_Plain,@object // @._OBJC_INIT_CLASS_Plain
	.section	__objc_classes,"awR",@progbits,unique,2
	.globl	._OBJC_INIT_CLASS_Plain
	.p2align	3, 0x0
._OBJC_INIT_CLASS_Plain:
	.xword	._OBJC_CLASS_Plain
	.size	._OBJC_INIT_CLASS_Plain, 8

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
	.addrsig_sym _i_Owner__dealloc
	.addrsig_sym t_use
	.addrsig_sym objc_msg_lookup_super
	.addrsig_sym _i_Owner__prop
	.addrsig_sym objc_getProperty
	.addrsig_sym _i_Owner__setProp_
	.addrsig_sym objc_setProperty_atomic
	.addrsig_sym _i_Owner__.cxx_destruct
	.addrsig_sym .objcv2_load_function
	.addrsig_sym __objc_load
	.addrsig_sym objc_storeStrong
	.addrsig_sym objc_destroyWeak
	.addrsig_sym "__objc_ivar_offset_Owner.strongIvar."
	.addrsig_sym .objc_sel_name_dealloc
	.addrsig_sym .objc_selector_dealloc_
	.addrsig_sym ._OBJC_REF_CLASS_Object
	.addrsig_sym "__objc_ivar_offset_Owner._prop."
	.addrsig_sym "__objc_ivar_offset_Owner.weakIvar."
	.addrsig_sym ._OBJC_METACLASS_Owner
	.addrsig_sym ._OBJC_CLASS_Object
	.addrsig_sym "__objc_ivar_offset_Owner.unsafeIvar."
	.addrsig_sym __objc_ivar_offset_Owner.plain.i
	.addrsig_sym .L.objc_ivar_list
	.addrsig_sym ".objc_sel_types_v160:8"
	.addrsig_sym ".objc_selector_dealloc_v160:8"
	.addrsig_sym .objc_sel_name_prop
	.addrsig_sym ".objc_sel_types_160:8"
	.addrsig_sym ".objc_selector_prop_160:8"
	.addrsig_sym ".objc_sel_name_setProp:"
	.addrsig_sym ".objc_sel_types_v240:816"
	.addrsig_sym ".objc_selector_setProp:_v240:816"
	.addrsig_sym .objc_sel_name_.cxx_destruct
	.addrsig_sym ".objc_selector_.cxx_destruct_v160:8"
	.addrsig_sym .objc_method_list
	.addrsig_sym .objc_property_list
	.addrsig_sym ._OBJC_CLASS_Owner
	.addrsig_sym ._OBJC_INIT_CLASS_Owner
	.addrsig_sym ._OBJC_METACLASS_Plain
	.addrsig_sym __objc_ivar_offset_Plain.x.i
	.addrsig_sym .L.objc_ivar_list.1
	.addrsig_sym ._OBJC_CLASS_Plain
	.addrsig_sym ._OBJC_INIT_CLASS_Plain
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
