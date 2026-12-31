	.text
	.globl	t_make                          // -- Begin function t_make
	.p2align	2
	.type	t_make,@function
t_make:                                 // @t_make
	.cfi_startproc
// %bb.0:
	stp	x29, x30, [sp, #-16]!           // 16-byte Folded Spill
	.cfi_def_cfa_offset 16
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	adrp	x8, :got:._OBJC_REF_CLASS_Thing
	ldr	x8, [x8, :got_lo12:._OBJC_REF_CLASS_Thing]
	ldr	x0, [x8]
	adrp	x1, ".objc_selector_thing_160:8"
	add	x1, x1, :lo12:".objc_selector_thing_160:8"
	bl	objc_msgSend
	.cfi_def_cfa wsp, 16
	ldp	x29, x30, [sp], #16             // 16-byte Folded Reload
	.cfi_def_cfa_offset 0
	.cfi_restore w30
	.cfi_restore w29
	ret
.Lfunc_end0:
	.size	t_make, .Lfunc_end0-t_make
	.cfi_endproc
                                        // -- End function
	.globl	t_copy                          // -- Begin function t_copy
	.p2align	2
	.type	t_copy,@function
t_copy:                                 // @t_copy
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #48
	.cfi_def_cfa_offset 48
	stp	x29, x30, [sp, #32]             // 16-byte Folded Spill
	add	x29, sp, #32
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	mov	x1, x0
	sub	x0, x29, #8
	str	x0, [sp, #8]                    // 8-byte Folded Spill
	mov	x8, xzr
	str	x8, [sp]                        // 8-byte Folded Spill
	stur	xzr, [x29, #-8]
	bl	objc_storeStrong
	ldur	x0, [x29, #-8]
	adrp	x1, ".objc_selector_copy_160:8"
	add	x1, x1, :lo12:".objc_selector_copy_160:8"
	bl	objc_msgSend
	ldr	x1, [sp]                        // 8-byte Folded Reload
	mov	x2, x0
	ldr	x0, [sp, #8]                    // 8-byte Folded Reload
	str	x2, [sp, #16]                   // 8-byte Folded Spill
	bl	objc_storeStrong
	ldr	x0, [sp, #16]                   // 8-byte Folded Reload
	.cfi_def_cfa wsp, 48
	ldp	x29, x30, [sp, #32]             // 16-byte Folded Reload
	add	sp, sp, #48
	.cfi_def_cfa_offset 0
	.cfi_restore w30
	.cfi_restore w29
	b	objc_autoreleaseReturnValue
.Lfunc_end1:
	.size	t_copy, .Lfunc_end1-t_copy
	.cfi_endproc
                                        // -- End function
	.globl	t_assign                        // -- Begin function t_assign
	.p2align	2
	.type	t_assign,@function
t_assign:                               // @t_assign
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #96
	.cfi_def_cfa_offset 96
	stp	x29, x30, [sp, #80]             // 16-byte Folded Spill
	add	x29, sp, #80
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	str	x0, [sp, #8]                    // 8-byte Folded Spill
	mov	x0, x1
	ldr	x1, [sp, #8]                    // 8-byte Folded Reload
	str	x0, [sp, #16]                   // 8-byte Folded Spill
	sub	x0, x29, #8
	str	x0, [sp, #40]                   // 8-byte Folded Spill
	mov	x8, xzr
	stur	x8, [x29, #-32]                 // 8-byte Folded Spill
	stur	xzr, [x29, #-8]
	bl	objc_storeStrong
	ldr	x1, [sp, #16]                   // 8-byte Folded Reload
	sub	x0, x29, #16
	str	x0, [sp, #32]                   // 8-byte Folded Spill
	stur	xzr, [x29, #-16]
	bl	objc_storeStrong
	ldur	x0, [x29, #-8]
	adrp	x8, :got:objc_retain
	ldr	x8, [x8, :got_lo12:objc_retain]
	blr	x8
	mov	x8, x0
	sub	x0, x29, #24
	str	x0, [sp, #24]                   // 8-byte Folded Spill
	stur	x8, [x29, #-24]
	ldur	x1, [x29, #-16]
	bl	objc_storeStrong
	ldur	x1, [x29, #-24]
	adrp	x0, t_global
	add	x0, x0, :lo12:t_global
	bl	objc_storeStrong
	ldur	x0, [x29, #-24]
	bl	t_use
	ldr	x0, [sp, #24]                   // 8-byte Folded Reload
	ldur	x1, [x29, #-32]                 // 8-byte Folded Reload
	bl	objc_storeStrong
	ldr	x0, [sp, #32]                   // 8-byte Folded Reload
	ldur	x1, [x29, #-32]                 // 8-byte Folded Reload
	bl	objc_storeStrong
	ldr	x0, [sp, #40]                   // 8-byte Folded Reload
	ldur	x1, [x29, #-32]                 // 8-byte Folded Reload
	bl	objc_storeStrong
	.cfi_def_cfa wsp, 96
	ldp	x29, x30, [sp, #80]             // 16-byte Folded Reload
	add	sp, sp, #96
	.cfi_def_cfa_offset 0
	.cfi_restore w30
	.cfi_restore w29
	ret
.Lfunc_end2:
	.size	t_assign, .Lfunc_end2-t_assign
	.cfi_endproc
                                        // -- End function
	.globl	t_call                          // -- Begin function t_call
	.p2align	2
	.type	t_call,@function
t_call:                                 // @t_call
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #48
	.cfi_def_cfa_offset 48
	stp	x29, x30, [sp, #32]             // 16-byte Folded Spill
	add	x29, sp, #32
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	adrp	x8, :got:._OBJC_REF_CLASS_Thing
	ldr	x8, [x8, :got_lo12:._OBJC_REF_CLASS_Thing]
	ldr	x0, [x8]
	adrp	x1, ".objc_selector_thing_160:8"
	add	x1, x1, :lo12:".objc_selector_thing_160:8"
	bl	objc_msgSend
	//APP
	mov	x29, x29	// marker for objc_retainAutoreleaseReturnValue
	//NO_APP
	bl	objc_retainAutoreleasedReturnValue
	sub	x8, x29, #8
	str	x8, [sp, #16]                   // 8-byte Folded Spill
	stur	x0, [x29, #-8]
	ldur	x0, [x29, #-8]
	adrp	x1, ".objc_selector_peer_160:8"
	add	x1, x1, :lo12:".objc_selector_peer_160:8"
	bl	objc_msgSend
	//APP
	mov	x29, x29	// marker for objc_retainAutoreleaseReturnValue
	//NO_APP
	bl	objc_retainAutoreleasedReturnValue
	str	x0, [sp, #8]                    // 8-byte Folded Spill
	bl	t_use
	ldr	x0, [sp, #8]                    // 8-byte Folded Reload
	adrp	x8, :got:objc_release
	ldr	x8, [x8, :got_lo12:objc_release]
	blr	x8
	ldr	x0, [sp, #16]                   // 8-byte Folded Reload
	mov	x1, xzr
	bl	objc_storeStrong
	.cfi_def_cfa wsp, 48
	ldp	x29, x30, [sp, #32]             // 16-byte Folded Reload
	add	sp, sp, #48
	.cfi_def_cfa_offset 0
	.cfi_restore w30
	.cfi_restore w29
	ret
.Lfunc_end3:
	.size	t_call, .Lfunc_end3-t_call
	.cfi_endproc
                                        // -- End function
	.globl	t_return_arg                    // -- Begin function t_return_arg
	.p2align	2
	.type	t_return_arg,@function
t_return_arg:                           // @t_return_arg
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #48
	.cfi_def_cfa_offset 48
	stp	x29, x30, [sp, #32]             // 16-byte Folded Spill
	add	x29, sp, #32
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	mov	x1, x0
	sub	x0, x29, #8
	str	x0, [sp, #8]                    // 8-byte Folded Spill
	mov	x8, xzr
	str	x8, [sp]                        // 8-byte Folded Spill
	stur	xzr, [x29, #-8]
	bl	objc_storeStrong
	ldur	x0, [x29, #-8]
	adrp	x8, :got:objc_retain
	ldr	x8, [x8, :got_lo12:objc_retain]
	blr	x8
	ldr	x1, [sp]                        // 8-byte Folded Reload
	mov	x2, x0
	ldr	x0, [sp, #8]                    // 8-byte Folded Reload
	str	x2, [sp, #16]                   // 8-byte Folded Spill
	bl	objc_storeStrong
	ldr	x0, [sp, #16]                   // 8-byte Folded Reload
	.cfi_def_cfa wsp, 48
	ldp	x29, x30, [sp, #32]             // 16-byte Folded Reload
	add	sp, sp, #48
	.cfi_def_cfa_offset 0
	.cfi_restore w30
	.cfi_restore w29
	b	objc_autoreleaseReturnValue
.Lfunc_end4:
	.size	t_return_arg, .Lfunc_end4-t_return_arg
	.cfi_endproc
                                        // -- End function
	.globl	t_bridge                        // -- Begin function t_bridge
	.p2align	2
	.type	t_bridge,@function
t_bridge:                               // @t_bridge
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #48
	.cfi_def_cfa_offset 48
	stp	x29, x30, [sp, #32]             // 16-byte Folded Spill
	add	x29, sp, #32
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	mov	x1, x0
	sub	x0, x29, #8
	str	x0, [sp]                        // 8-byte Folded Spill
	mov	x8, xzr
	str	x8, [sp, #8]                    // 8-byte Folded Spill
	stur	xzr, [x29, #-8]
	bl	objc_storeStrong
	ldr	x0, [sp]                        // 8-byte Folded Reload
	ldr	x1, [sp, #8]                    // 8-byte Folded Reload
	ldur	x8, [x29, #-8]
	str	x8, [sp, #16]                   // 8-byte Folded Spill
	bl	objc_storeStrong
	ldr	x0, [sp, #16]                   // 8-byte Folded Reload
	.cfi_def_cfa wsp, 48
	ldp	x29, x30, [sp, #32]             // 16-byte Folded Reload
	add	sp, sp, #48
	.cfi_def_cfa_offset 0
	.cfi_restore w30
	.cfi_restore w29
	ret
.Lfunc_end5:
	.size	t_bridge, .Lfunc_end5-t_bridge
	.cfi_endproc
                                        // -- End function
	.globl	t_retained                      // -- Begin function t_retained
	.p2align	2
	.type	t_retained,@function
t_retained:                             // @t_retained
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #48
	.cfi_def_cfa_offset 48
	stp	x29, x30, [sp, #32]             // 16-byte Folded Spill
	add	x29, sp, #32
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	mov	x1, x0
	sub	x0, x29, #8
	str	x0, [sp, #8]                    // 8-byte Folded Spill
	mov	x8, xzr
	str	x8, [sp]                        // 8-byte Folded Spill
	stur	xzr, [x29, #-8]
	bl	objc_storeStrong
	ldur	x0, [x29, #-8]
	adrp	x8, :got:objc_retain
	ldr	x8, [x8, :got_lo12:objc_retain]
	blr	x8
	ldr	x1, [sp]                        // 8-byte Folded Reload
	mov	x2, x0
	ldr	x0, [sp, #8]                    // 8-byte Folded Reload
	str	x2, [sp, #16]                   // 8-byte Folded Spill
	bl	objc_storeStrong
	ldr	x0, [sp, #16]                   // 8-byte Folded Reload
	.cfi_def_cfa wsp, 48
	ldp	x29, x30, [sp, #32]             // 16-byte Folded Reload
	add	sp, sp, #48
	.cfi_def_cfa_offset 0
	.cfi_restore w30
	.cfi_restore w29
	ret
.Lfunc_end6:
	.size	t_retained, .Lfunc_end6-t_retained
	.cfi_endproc
                                        // -- End function
	.globl	t_transfer                      // -- Begin function t_transfer
	.p2align	2
	.type	t_transfer,@function
t_transfer:                             // @t_transfer
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #16
	.cfi_def_cfa_offset 16
	str	x0, [sp, #8]
	ldr	x0, [sp, #8]
	add	sp, sp, #16
	.cfi_def_cfa_offset 0
	b	objc_autoreleaseReturnValue
.Lfunc_end7:
	.size	t_transfer, .Lfunc_end7-t_transfer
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
.Lfunc_end8:
	.size	.objcv2_load_function, .Lfunc_end8-.objcv2_load_function
	.cfi_endproc
                                        // -- End function
	.hidden	.objc_sel_name_thing            // @.objc_sel_name_thing
	.type	.objc_sel_name_thing,@object
	.section	.rodata..objc_sel_name_thing,"aG",@progbits,.objc_sel_name_thing,comdat
	.weak	.objc_sel_name_thing
	.p2align	2, 0x0
.objc_sel_name_thing:
	.asciz	"thing"
	.size	.objc_sel_name_thing, 6

	.hidden	".objc_sel_types_160:8"         // @".objc_sel_types_\0116\010:8"
	.type	".objc_sel_types_160:8",@object
	.section	".rodata..objc_sel_types_160:8","aG",@progbits,".objc_sel_types_160:8",comdat
	.weak	".objc_sel_types_160:8"
	.p2align	2, 0x0
".objc_sel_types_160:8":
	.asciz	"@16@0:8"
	.size	".objc_sel_types_160:8", 8

	.hidden	".objc_selector_thing_160:8"    // @".objc_selector_thing_\0116\010:8"
	.type	".objc_selector_thing_160:8",@object
	.section	__objc_selectors,"awG",@progbits,".objc_selector_thing_160:8",comdat
	.weak	".objc_selector_thing_160:8"
	.p2align	3, 0x0
".objc_selector_thing_160:8":
	.xword	.objc_sel_name_thing
	.xword	".objc_sel_types_160:8"
	.size	".objc_selector_thing_160:8", 16

	.hidden	.objc_sel_name_copy             // @.objc_sel_name_copy
	.type	.objc_sel_name_copy,@object
	.section	.rodata..objc_sel_name_copy,"aG",@progbits,.objc_sel_name_copy,comdat
	.weak	.objc_sel_name_copy
	.p2align	2, 0x0
.objc_sel_name_copy:
	.asciz	"copy"
	.size	.objc_sel_name_copy, 5

	.hidden	".objc_selector_copy_160:8"     // @".objc_selector_copy_\0116\010:8"
	.type	".objc_selector_copy_160:8",@object
	.section	__objc_selectors,"awG",@progbits,".objc_selector_copy_160:8",comdat
	.weak	".objc_selector_copy_160:8"
	.p2align	3, 0x0
".objc_selector_copy_160:8":
	.xword	.objc_sel_name_copy
	.xword	".objc_sel_types_160:8"
	.size	".objc_selector_copy_160:8", 16

	.type	t_global,@object                // @t_global
	.bss
	.globl	t_global
	.p2align	3, 0x0
t_global:
	.xword	0
	.size	t_global, 8

	.hidden	.objc_sel_name_peer             // @.objc_sel_name_peer
	.type	.objc_sel_name_peer,@object
	.section	.rodata..objc_sel_name_peer,"aG",@progbits,.objc_sel_name_peer,comdat
	.weak	.objc_sel_name_peer
	.p2align	2, 0x0
.objc_sel_name_peer:
	.asciz	"peer"
	.size	.objc_sel_name_peer, 5

	.hidden	".objc_selector_peer_160:8"     // @".objc_selector_peer_\0116\010:8"
	.type	".objc_selector_peer_160:8",@object
	.section	__objc_selectors,"awG",@progbits,".objc_selector_peer_160:8",comdat
	.weak	".objc_selector_peer_160:8"
	.p2align	3, 0x0
".objc_selector_peer_160:8":
	.xword	.objc_sel_name_peer
	.xword	".objc_sel_types_160:8"
	.size	".objc_selector_peer_160:8", 16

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
	.addrsig_sym t_use
	.addrsig_sym .objcv2_load_function
	.addrsig_sym __objc_load
	.addrsig_sym objc_retainAutoreleasedReturnValue
	.addrsig_sym objc_storeStrong
	.addrsig_sym objc_autoreleaseReturnValue
	.addrsig_sym objc_retain
	.addrsig_sym objc_release
	.addrsig_sym ._OBJC_REF_CLASS_Thing
	.addrsig_sym .objc_sel_name_thing
	.addrsig_sym ".objc_sel_types_160:8"
	.addrsig_sym ".objc_selector_thing_160:8"
	.addrsig_sym .objc_sel_name_copy
	.addrsig_sym ".objc_selector_copy_160:8"
	.addrsig_sym t_global
	.addrsig_sym .objc_sel_name_peer
	.addrsig_sym ".objc_selector_peer_160:8"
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
