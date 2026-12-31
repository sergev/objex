	.text
	.p2align	2                               // -- Begin function _i_Misc__cmd
	.type	_i_Misc__cmd,@function
_i_Misc__cmd:                           // @_i_Misc__cmd
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #16
	.cfi_def_cfa_offset 16
	str	x0, [sp, #8]
	str	x1, [sp]
	ldr	x0, [sp]
	add	sp, sp, #16
	.cfi_def_cfa_offset 0
	ret
.Lfunc_end0:
	.size	_i_Misc__cmd, .Lfunc_end0-_i_Misc__cmd
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _i_Misc__isaOf
	.type	_i_Misc__isaOf,@function
_i_Misc__isaOf:                         // @_i_Misc__isaOf
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #16
	.cfi_def_cfa_offset 16
	str	x0, [sp, #8]
	str	x1, [sp]
	ldr	x8, [sp, #8]
	adrp	x9, :got:"__objc_ivar_offset_Object.isa.#"
	ldr	x9, [x9, :got_lo12:"__objc_ivar_offset_Object.isa.#"]
	ldr	w9, [x9]
                                        // kill: def $x9 killed $w9
	ldr	x0, [x8, x9]
	add	sp, sp, #16
	.cfi_def_cfa_offset 0
	ret
.Lfunc_end1:
	.size	_i_Misc__isaOf, .Lfunc_end1-_i_Misc__isaOf
	.cfi_endproc
                                        // -- End function
	.p2align	2                               // -- Begin function _c_Misc__viaSelf
	.type	_c_Misc__viaSelf,@function
_c_Misc__viaSelf:                       // @_c_Misc__viaSelf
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
	.cfi_def_cfa wsp, 32
	ldp	x29, x30, [sp, #16]             // 16-byte Folded Reload
	add	sp, sp, #32
	.cfi_def_cfa_offset 0
	.cfi_restore w30
	.cfi_restore w29
	ret
.Lfunc_end2:
	.size	_c_Misc__viaSelf, .Lfunc_end2-_c_Misc__viaSelf
	.cfi_endproc
                                        // -- End function
	.globl	t_class                         // -- Begin function t_class
	.p2align	2
	.type	t_class,@function
t_class:                                // @t_class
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
	adrp	x1, ".objc_selector_class_#160:8"
	add	x1, x1, :lo12:".objc_selector_class_#160:8"
	bl	objc_msgSend
	.cfi_def_cfa wsp, 32
	ldp	x29, x30, [sp, #16]             // 16-byte Folded Reload
	add	sp, sp, #32
	.cfi_def_cfa_offset 0
	.cfi_restore w30
	.cfi_restore w29
	ret
.Lfunc_end3:
	.size	t_class, .Lfunc_end3-t_class
	.cfi_endproc
                                        // -- End function
	.globl	t_is                            // -- Begin function t_is
	.p2align	2
	.type	t_is,@function
t_is:                                   // @t_is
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
	ldr	x8, [sp, #8]
	str	x8, [sp]                        // 8-byte Folded Spill
	adrp	x8, :got:._OBJC_REF_CLASS_Misc
	ldr	x8, [x8, :got_lo12:._OBJC_REF_CLASS_Misc]
	ldr	x0, [x8]
	adrp	x1, ".objc_selector_class_#160:8"
	add	x1, x1, :lo12:".objc_selector_class_#160:8"
	bl	objc_msgSend
	ldr	x8, [sp]                        // 8-byte Folded Reload
	subs	x8, x8, x0
	cset	w0, eq
	.cfi_def_cfa wsp, 32
	ldp	x29, x30, [sp, #16]             // 16-byte Folded Reload
	add	sp, sp, #32
	.cfi_def_cfa_offset 0
	.cfi_restore w30
	.cfi_restore w29
	ret
.Lfunc_end4:
	.size	t_is, .Lfunc_end4-t_is
	.cfi_endproc
                                        // -- End function
	.globl	t_available                     // -- Begin function t_available
	.p2align	2
	.type	t_available,@function
t_available:                            // @t_available
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #16
	.cfi_def_cfa_offset 16
	mov	w8, #1                          // =0x1
	tbz	w8, #0, .LBB5_2
	b	.LBB5_1
.LBB5_1:
	mov	w8, #1                          // =0x1
	str	w8, [sp, #12]
	b	.LBB5_3
.LBB5_2:
	str	wzr, [sp, #12]
	b	.LBB5_3
.LBB5_3:
	ldr	w0, [sp, #12]
	add	sp, sp, #16
	.cfi_def_cfa_offset 0
	ret
.Lfunc_end5:
	.size	t_available, .Lfunc_end5-t_available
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
.Lfunc_end6:
	.size	.objcv2_load_function, .Lfunc_end6-.objcv2_load_function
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

	.type	.L__unnamed_1,@object           // @0
	.section	.rodata.str1.1,"aMS",@progbits,1
.L__unnamed_1:
	.asciz	"Misc"
	.size	.L__unnamed_1, 5

	.hidden	.objc_sel_name_viaSelf          // @.objc_sel_name_viaSelf
	.type	.objc_sel_name_viaSelf,@object
	.section	.rodata..objc_sel_name_viaSelf,"aG",@progbits,.objc_sel_name_viaSelf,comdat
	.weak	.objc_sel_name_viaSelf
	.p2align	2, 0x0
.objc_sel_name_viaSelf:
	.asciz	"viaSelf"
	.size	.objc_sel_name_viaSelf, 8

	.hidden	".objc_selector_viaSelf_160:8"  // @".objc_selector_viaSelf_\0116\010:8"
	.type	".objc_selector_viaSelf_160:8",@object
	.section	__objc_selectors,"awG",@progbits,".objc_selector_viaSelf_160:8",comdat
	.weak	".objc_selector_viaSelf_160:8"
	.p2align	3, 0x0
".objc_selector_viaSelf_160:8":
	.xword	.objc_sel_name_viaSelf
	.xword	".objc_sel_types_160:8"
	.size	".objc_selector_viaSelf_160:8", 16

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
	.xword	_c_Misc__viaSelf
	.xword	".objc_selector_viaSelf_160:8"
	.xword	.L__unnamed_2
	.size	.objc_method_list, 48

	.type	._OBJC_METACLASS_Misc,@object   // @._OBJC_METACLASS_Misc
	.p2align	3, 0x0
._OBJC_METACLASS_Misc:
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
	.size	._OBJC_METACLASS_Misc, 136

	.hidden	.objc_sel_name_cmd              // @.objc_sel_name_cmd
	.type	.objc_sel_name_cmd,@object
	.section	.rodata..objc_sel_name_cmd,"aG",@progbits,.objc_sel_name_cmd,comdat
	.weak	.objc_sel_name_cmd
	.p2align	2, 0x0
.objc_sel_name_cmd:
	.asciz	"cmd"
	.size	.objc_sel_name_cmd, 4

	.hidden	".objc_sel_types_:160:8"        // @".objc_sel_types_:16\010:8"
	.type	".objc_sel_types_:160:8",@object
	.section	".rodata..objc_sel_types_:160:8","aG",@progbits,".objc_sel_types_:160:8",comdat
	.weak	".objc_sel_types_:160:8"
	.p2align	2, 0x0
".objc_sel_types_:160:8":
	.asciz	":16@0:8"
	.size	".objc_sel_types_:160:8", 8

	.hidden	".objc_selector_cmd_:160:8"     // @".objc_selector_cmd_:16\010:8"
	.type	".objc_selector_cmd_:160:8",@object
	.section	__objc_selectors,"awG",@progbits,".objc_selector_cmd_:160:8",comdat
	.weak	".objc_selector_cmd_:160:8"
	.p2align	3, 0x0
".objc_selector_cmd_:160:8":
	.xword	.objc_sel_name_cmd
	.xword	".objc_sel_types_:160:8"
	.size	".objc_selector_cmd_:160:8", 16

	.type	.L__unnamed_3,@object           // @2
	.section	.rodata.str1.1,"aMS",@progbits,1
.L__unnamed_3:
	.asciz	":16@0:8"
	.size	.L__unnamed_3, 8

	.hidden	.objc_sel_name_isaOf            // @.objc_sel_name_isaOf
	.type	.objc_sel_name_isaOf,@object
	.section	.rodata..objc_sel_name_isaOf,"aG",@progbits,.objc_sel_name_isaOf,comdat
	.weak	.objc_sel_name_isaOf
	.p2align	2, 0x0
.objc_sel_name_isaOf:
	.asciz	"isaOf"
	.size	.objc_sel_name_isaOf, 6

	.hidden	".objc_sel_types_#160:8"        // @".objc_sel_types_#16\010:8"
	.type	".objc_sel_types_#160:8",@object
	.section	".rodata..objc_sel_types_#160:8","aG",@progbits,".objc_sel_types_#160:8",comdat
	.weak	".objc_sel_types_#160:8"
	.p2align	2, 0x0
".objc_sel_types_#160:8":
	.asciz	"#16@0:8"
	.size	".objc_sel_types_#160:8", 8

	.hidden	".objc_selector_isaOf_#160:8"   // @".objc_selector_isaOf_#16\010:8"
	.type	".objc_selector_isaOf_#160:8",@object
	.section	__objc_selectors,"awG",@progbits,".objc_selector_isaOf_#160:8",comdat
	.weak	".objc_selector_isaOf_#160:8"
	.p2align	3, 0x0
".objc_selector_isaOf_#160:8":
	.xword	.objc_sel_name_isaOf
	.xword	".objc_sel_types_#160:8"
	.size	".objc_selector_isaOf_#160:8", 16

	.type	.L__unnamed_4,@object           // @3
	.section	.rodata.str1.1,"aMS",@progbits,1
.L__unnamed_4:
	.asciz	"#16@0:8"
	.size	.L__unnamed_4, 8

	.type	.objc_method_list.1,@object     // @.objc_method_list.1
	.data
	.p2align	3, 0x0
.objc_method_list.1:
	.xword	0
	.word	2                               // 0x2
	.zero	4
	.xword	24                              // 0x18
	.xword	_i_Misc__cmd
	.xword	".objc_selector_cmd_:160:8"
	.xword	.L__unnamed_3
	.xword	_i_Misc__isaOf
	.xword	".objc_selector_isaOf_#160:8"
	.xword	.L__unnamed_4
	.size	.objc_method_list.1, 72

	.type	._OBJC_CLASS_Misc,@object       // @._OBJC_CLASS_Misc
	.globl	._OBJC_CLASS_Misc
	.p2align	3, 0x0
._OBJC_CLASS_Misc:
	.xword	._OBJC_METACLASS_Misc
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
	.size	._OBJC_CLASS_Misc, 136

	.type	._OBJC_REF_CLASS_Misc,@object   // @._OBJC_REF_CLASS_Misc
	.section	__objc_class_refs,"aw",@progbits
	.globl	._OBJC_REF_CLASS_Misc
	.p2align	3, 0x0
._OBJC_REF_CLASS_Misc:
	.xword	._OBJC_CLASS_Misc
	.size	._OBJC_REF_CLASS_Misc, 8

	.type	._OBJC_INIT_CLASS_Misc,@object  // @._OBJC_INIT_CLASS_Misc
	.section	__objc_classes,"awR",@progbits,unique,1
	.globl	._OBJC_INIT_CLASS_Misc
	.p2align	3, 0x0
._OBJC_INIT_CLASS_Misc:
	.xword	._OBJC_CLASS_Misc
	.size	._OBJC_INIT_CLASS_Misc, 8

	.type	.L__unnamed_5,@object           // @4
	.section	.rodata.str1.1,"aMS",@progbits,1
.L__unnamed_5:
	.asciz	"Renamed"
	.size	.L__unnamed_5, 8

	.type	._OBJC_METACLASS_Renamed,@object // @._OBJC_METACLASS_Renamed
	.data
	.p2align	3, 0x0
._OBJC_METACLASS_Renamed:
	.xword	0
	.xword	0
	.xword	.L__unnamed_5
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
	.size	._OBJC_METACLASS_Renamed, 136

	.type	._OBJC_CLASS_Renamed,@object    // @._OBJC_CLASS_Renamed
	.globl	._OBJC_CLASS_Renamed
	.p2align	3, 0x0
._OBJC_CLASS_Renamed:
	.xword	._OBJC_METACLASS_Renamed
	.xword	._OBJC_CLASS_Object
	.xword	.L__unnamed_5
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
	.size	._OBJC_CLASS_Renamed, 136

	.type	._OBJC_REF_CLASS_Renamed,@object // @._OBJC_REF_CLASS_Renamed
	.section	__objc_class_refs,"aw",@progbits
	.globl	._OBJC_REF_CLASS_Renamed
	.p2align	3, 0x0
._OBJC_REF_CLASS_Renamed:
	.xword	._OBJC_CLASS_Renamed
	.size	._OBJC_REF_CLASS_Renamed, 8

	.type	._OBJC_INIT_CLASS_Renamed,@object // @._OBJC_INIT_CLASS_Renamed
	.section	__objc_classes,"awR",@progbits,unique,2
	.globl	._OBJC_INIT_CLASS_Renamed
	.p2align	3, 0x0
._OBJC_INIT_CLASS_Renamed:
	.xword	._OBJC_CLASS_Renamed
	.size	._OBJC_INIT_CLASS_Renamed, 8

	.type	.L__unnamed_6,@object           // @5
	.section	.rodata.str1.1,"aMS",@progbits,1
.L__unnamed_6:
	.asciz	"Final"
	.size	.L__unnamed_6, 6

	.type	._OBJC_METACLASS_Final,@object  // @._OBJC_METACLASS_Final
	.data
	.p2align	3, 0x0
._OBJC_METACLASS_Final:
	.xword	0
	.xword	0
	.xword	.L__unnamed_6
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
	.size	._OBJC_METACLASS_Final, 136

	.type	._OBJC_CLASS_Final,@object      // @._OBJC_CLASS_Final
	.globl	._OBJC_CLASS_Final
	.p2align	3, 0x0
._OBJC_CLASS_Final:
	.xword	._OBJC_METACLASS_Final
	.xword	._OBJC_CLASS_Object
	.xword	.L__unnamed_6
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
	.size	._OBJC_CLASS_Final, 136

	.type	._OBJC_REF_CLASS_Final,@object  // @._OBJC_REF_CLASS_Final
	.section	__objc_class_refs,"aw",@progbits
	.globl	._OBJC_REF_CLASS_Final
	.p2align	3, 0x0
._OBJC_REF_CLASS_Final:
	.xword	._OBJC_CLASS_Final
	.size	._OBJC_REF_CLASS_Final, 8

	.type	._OBJC_INIT_CLASS_Final,@object // @._OBJC_INIT_CLASS_Final
	.section	__objc_classes,"awR",@progbits,unique,3
	.globl	._OBJC_INIT_CLASS_Final
	.p2align	3, 0x0
._OBJC_INIT_CLASS_Final:
	.xword	._OBJC_CLASS_Final
	.size	._OBJC_INIT_CLASS_Final, 8

	.type	.L__unnamed_7,@object           // @6
	.section	.rodata.str1.1,"aMS",@progbits,1
.L__unnamed_7:
	.asciz	"Eager"
	.size	.L__unnamed_7, 6

	.type	._OBJC_METACLASS_Eager,@object  // @._OBJC_METACLASS_Eager
	.data
	.p2align	3, 0x0
._OBJC_METACLASS_Eager:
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
	.size	._OBJC_METACLASS_Eager, 136

	.type	._OBJC_CLASS_Eager,@object      // @._OBJC_CLASS_Eager
	.globl	._OBJC_CLASS_Eager
	.p2align	3, 0x0
._OBJC_CLASS_Eager:
	.xword	._OBJC_METACLASS_Eager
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
	.size	._OBJC_CLASS_Eager, 136

	.type	._OBJC_REF_CLASS_Eager,@object  // @._OBJC_REF_CLASS_Eager
	.section	__objc_class_refs,"aw",@progbits
	.globl	._OBJC_REF_CLASS_Eager
	.p2align	3, 0x0
._OBJC_REF_CLASS_Eager:
	.xword	._OBJC_CLASS_Eager
	.size	._OBJC_REF_CLASS_Eager, 8

	.type	._OBJC_INIT_CLASS_Eager,@object // @._OBJC_INIT_CLASS_Eager
	.section	__objc_classes,"awR",@progbits,unique,4
	.globl	._OBJC_INIT_CLASS_Eager
	.p2align	3, 0x0
._OBJC_INIT_CLASS_Eager:
	.xword	._OBJC_CLASS_Eager
	.size	._OBJC_INIT_CLASS_Eager, 8

	.type	.L__unnamed_8,@object           // @7
	.section	.rodata.str1.1,"aMS",@progbits,1
.L__unnamed_8:
	.asciz	"Hidden"
	.size	.L__unnamed_8, 7

	.type	._OBJC_METACLASS_Hidden,@object // @._OBJC_METACLASS_Hidden
	.data
	.p2align	3, 0x0
._OBJC_METACLASS_Hidden:
	.xword	0
	.xword	0
	.xword	.L__unnamed_8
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
	.size	._OBJC_METACLASS_Hidden, 136

	.type	._OBJC_CLASS_Hidden,@object     // @._OBJC_CLASS_Hidden
	.globl	._OBJC_CLASS_Hidden
	.p2align	3, 0x0
._OBJC_CLASS_Hidden:
	.xword	._OBJC_METACLASS_Hidden
	.xword	._OBJC_CLASS_Object
	.xword	.L__unnamed_8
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
	.size	._OBJC_CLASS_Hidden, 136

	.type	._OBJC_REF_CLASS_Hidden,@object // @._OBJC_REF_CLASS_Hidden
	.section	__objc_class_refs,"aw",@progbits
	.globl	._OBJC_REF_CLASS_Hidden
	.p2align	3, 0x0
._OBJC_REF_CLASS_Hidden:
	.xword	._OBJC_CLASS_Hidden
	.size	._OBJC_REF_CLASS_Hidden, 8

	.type	._OBJC_INIT_CLASS_Hidden,@object // @._OBJC_INIT_CLASS_Hidden
	.section	__objc_classes,"awR",@progbits,unique,5
	.globl	._OBJC_INIT_CLASS_Hidden
	.p2align	3, 0x0
._OBJC_INIT_CLASS_Hidden:
	.xword	._OBJC_CLASS_Hidden
	.size	._OBJC_INIT_CLASS_Hidden, 8

	.hidden	.objc_sel_name_class            // @.objc_sel_name_class
	.type	.objc_sel_name_class,@object
	.section	.rodata..objc_sel_name_class,"aG",@progbits,.objc_sel_name_class,comdat
	.weak	.objc_sel_name_class
	.p2align	2, 0x0
.objc_sel_name_class:
	.asciz	"class"
	.size	.objc_sel_name_class, 6

	.hidden	".objc_selector_class_#160:8"   // @".objc_selector_class_#16\010:8"
	.type	".objc_selector_class_#160:8",@object
	.section	__objc_selectors,"awG",@progbits,".objc_selector_class_#160:8",comdat
	.weak	".objc_selector_class_#160:8"
	.p2align	3, 0x0
".objc_selector_class_#160:8":
	.xword	.objc_sel_name_class
	.xword	".objc_sel_types_#160:8"
	.size	".objc_selector_class_#160:8", 16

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
	.section	.init_array,"awGR",@init_array,.objc_ctor,comdat,unique,6
	.weak	.objc_ctor
	.p2align	3, 0x0
.objc_ctor:
	.xword	.objcv2_load_function
	.size	.objc_ctor, 8

	.hidden	.objc_null_selector             // @.objc_null_selector
	.type	.objc_null_selector,@object
	.section	__objc_selectors,"awGR",@progbits,.objc_null_selector,comdat,unique,7
	.weak	.objc_null_selector
	.p2align	3, 0x0
.objc_null_selector:
	.zero	16
	.size	.objc_null_selector, 16

	.hidden	.objc_null_category             // @.objc_null_category
	.type	.objc_null_category,@object
	.section	__objc_cats,"awGR",@progbits,.objc_null_category,comdat,unique,8
	.weak	.objc_null_category
	.p2align	3, 0x0
.objc_null_category:
	.zero	56
	.size	.objc_null_category, 56

	.hidden	.objc_null_protocol             // @.objc_null_protocol
	.type	.objc_null_protocol,@object
	.section	__objc_protocols,"awGR",@progbits,.objc_null_protocol,comdat,unique,9
	.weak	.objc_null_protocol
	.p2align	3, 0x0
.objc_null_protocol:
	.zero	88
	.size	.objc_null_protocol, 88

	.hidden	.objc_null_protocol_ref         // @.objc_null_protocol_ref
	.type	.objc_null_protocol_ref,@object
	.section	__objc_protocol_refs,"awGR",@progbits,.objc_null_protocol_ref,comdat,unique,10
	.weak	.objc_null_protocol_ref
	.p2align	3, 0x0
.objc_null_protocol_ref:
	.zero	8
	.size	.objc_null_protocol_ref, 8

	.hidden	.objc_null_class_alias          // @.objc_null_class_alias
	.type	.objc_null_class_alias,@object
	.section	__objc_class_aliases,"awGR",@progbits,.objc_null_class_alias,comdat,unique,11
	.weak	.objc_null_class_alias
	.p2align	3, 0x0
.objc_null_class_alias:
	.zero	16
	.size	.objc_null_class_alias, 16

	.hidden	.objc_null_constant_string      // @.objc_null_constant_string
	.type	.objc_null_constant_string,@object
	.section	__objc_constant_string,"awGR",@progbits,.objc_null_constant_string,comdat,unique,12
	.weak	.objc_null_constant_string
	.p2align	3, 0x0
.objc_null_constant_string:
	.zero	32
	.size	.objc_null_constant_string, 32

	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym _i_Misc__cmd
	.addrsig_sym _i_Misc__isaOf
	.addrsig_sym _c_Misc__viaSelf
	.addrsig_sym objc_msgSend
	.addrsig_sym .objcv2_load_function
	.addrsig_sym __objc_load
	.addrsig_sym "__objc_ivar_offset_Object.isa.#"
	.addrsig_sym .objc_sel_name_alloc
	.addrsig_sym ".objc_sel_types_160:8"
	.addrsig_sym ".objc_selector_alloc_160:8"
	.addrsig_sym .objc_sel_name_viaSelf
	.addrsig_sym ".objc_selector_viaSelf_160:8"
	.addrsig_sym .objc_method_list
	.addrsig_sym ._OBJC_METACLASS_Misc
	.addrsig_sym ._OBJC_CLASS_Object
	.addrsig_sym .objc_sel_name_cmd
	.addrsig_sym ".objc_sel_types_:160:8"
	.addrsig_sym ".objc_selector_cmd_:160:8"
	.addrsig_sym .objc_sel_name_isaOf
	.addrsig_sym ".objc_sel_types_#160:8"
	.addrsig_sym ".objc_selector_isaOf_#160:8"
	.addrsig_sym .objc_method_list.1
	.addrsig_sym ._OBJC_CLASS_Misc
	.addrsig_sym ._OBJC_REF_CLASS_Misc
	.addrsig_sym ._OBJC_INIT_CLASS_Misc
	.addrsig_sym ._OBJC_METACLASS_Renamed
	.addrsig_sym ._OBJC_CLASS_Renamed
	.addrsig_sym ._OBJC_INIT_CLASS_Renamed
	.addrsig_sym ._OBJC_METACLASS_Final
	.addrsig_sym ._OBJC_CLASS_Final
	.addrsig_sym ._OBJC_INIT_CLASS_Final
	.addrsig_sym ._OBJC_METACLASS_Eager
	.addrsig_sym ._OBJC_CLASS_Eager
	.addrsig_sym ._OBJC_INIT_CLASS_Eager
	.addrsig_sym ._OBJC_METACLASS_Hidden
	.addrsig_sym ._OBJC_CLASS_Hidden
	.addrsig_sym ._OBJC_INIT_CLASS_Hidden
	.addrsig_sym .objc_sel_name_class
	.addrsig_sym ".objc_selector_class_#160:8"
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
