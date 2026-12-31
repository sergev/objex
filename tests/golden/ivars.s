	.text
	.p2align	2                               // -- Begin function _i_Shape__touch
	.type	_i_Shape__touch,@function
_i_Shape__touch:                        // @_i_Shape__touch
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #16
	.cfi_def_cfa_offset 16
	str	x0, [sp, #8]
	str	x1, [sp]
	ldr	x8, [sp, #8]
	adrp	x9, __objc_ivar_offset_Shape.pub.i
	ldr	w9, [x9, :lo12:__objc_ivar_offset_Shape.pub.i]
                                        // kill: def $x9 killed $w9
	mov	w10, #1                         // =0x1
	str	w10, [x8, x9]
	ldr	x8, [sp, #8]
	adrp	x9, __objc_ivar_offset_Shape.c.C
	ldr	w9, [x9, :lo12:__objc_ivar_offset_Shape.c.C]
                                        // kill: def $x9 killed $w9
	add	x9, x8, x9
	mov	w8, #99                         // =0x63
	strb	w8, [x9]
	ldr	x8, [sp, #8]
	adrp	x9, "__objc_ivar_offset_Shape.origin.{?=dd}"
	ldr	w9, [x9, :lo12:"__objc_ivar_offset_Shape.origin.{?=dd}"]
                                        // kill: def $x9 killed $w9
	add	x8, x8, x9
	fmov	d0, #2.00000000
	str	d0, [x8, #8]
	ldr	x8, [sp, #8]
	adrp	x9, __objc_ivar_offset_Shape.flag.I
	ldr	w9, [x9, :lo12:__objc_ivar_offset_Shape.flag.I]
                                        // kill: def $x9 killed $w9
	add	x9, x8, x9
	ldrb	w8, [x9]
	and	w8, w8, #0xfffffffe
	orr	w8, w8, w10
	strb	w8, [x9]
	ldr	x8, [sp, #8]
	adrp	x9, __objc_ivar_offset_Shape.kind.I
	ldr	w9, [x9, :lo12:__objc_ivar_offset_Shape.kind.I]
                                        // kill: def $x9 killed $w9
	add	x9, x8, x9
	ldrb	w8, [x9]
	and	w8, w8, #0xfffffff1
	mov	w10, #10                        // =0xa
	orr	w8, w8, w10
	strb	w8, [x9]
	ldr	x8, [sp, #8]
	adrp	x9, __objc_ivar_offset_Shape.weight.d
	ldr	w9, [x9, :lo12:__objc_ivar_offset_Shape.weight.d]
                                        // kill: def $x9 killed $w9
	fmov	d0, #3.00000000
	str	d0, [x8, x9]
	ldr	x9, [sp, #8]
	adrp	x8, __objc_ivar_offset_Shape.hidden.q
	ldr	w8, [x8, :lo12:__objc_ivar_offset_Shape.hidden.q]
	mov	w10, w8
	mov	x8, #4                          // =0x4
	str	x8, [x9, x10]
	ldr	x8, [sp, #8]
	adrp	x9, __objc_ivar_offset_Shape.impl.s
	ldr	w9, [x9, :lo12:__objc_ivar_offset_Shape.impl.s]
                                        // kill: def $x9 killed $w9
	add	x9, x8, x9
	mov	w8, #5                          // =0x5
	strh	w8, [x9]
	add	sp, sp, #16
	.cfi_def_cfa_offset 0
	ret
.Lfunc_end0:
	.size	_i_Shape__touch, .Lfunc_end0-_i_Shape__touch
	.cfi_endproc
                                        // -- End function
	.globl	t_read                          // -- Begin function t_read
	.p2align	2
	.type	t_read,@function
t_read:                                 // @t_read
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #16
	.cfi_def_cfa_offset 16
	str	x0, [sp, #8]
	ldr	x8, [sp, #8]
	adrp	x9, __objc_ivar_offset_Shape.pub.i
	ldr	w9, [x9, :lo12:__objc_ivar_offset_Shape.pub.i]
                                        // kill: def $x9 killed $w9
	ldr	w0, [x8, x9]
	add	sp, sp, #16
	.cfi_def_cfa_offset 0
	ret
.Lfunc_end1:
	.size	t_read, .Lfunc_end1-t_read
	.cfi_endproc
                                        // -- End function
	.globl	t_side                          // -- Begin function t_side
	.p2align	2
	.type	t_side,@function
t_side:                                 // @t_side
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #16
	.cfi_def_cfa_offset 16
	str	x0, [sp, #8]
	ldr	x8, [sp, #8]
	adrp	x9, __objc_ivar_offset_Square.side.i
	ldr	w9, [x9, :lo12:__objc_ivar_offset_Square.side.i]
                                        // kill: def $x9 killed $w9
	ldr	w8, [x8, x9]
	ldr	x9, [sp, #8]
	adrp	x10, __objc_ivar_offset_Shape.pub.i
	ldr	w10, [x10, :lo12:__objc_ivar_offset_Shape.pub.i]
                                        // kill: def $x10 killed $w10
	ldr	w9, [x9, x10]
	add	w0, w8, w9
	add	sp, sp, #16
	.cfi_def_cfa_offset 0
	ret
.Lfunc_end2:
	.size	t_side, .Lfunc_end2-t_side
	.cfi_endproc
                                        // -- End function
	.globl	t_remote                        // -- Begin function t_remote
	.p2align	2
	.type	t_remote,@function
t_remote:                               // @t_remote
	.cfi_startproc
// %bb.0:
	sub	sp, sp, #16
	.cfi_def_cfa_offset 16
	str	x0, [sp, #8]
	ldr	x8, [sp, #8]
	adrp	x9, :got:__objc_ivar_offset_Remote.remote.i
	ldr	x9, [x9, :got_lo12:__objc_ivar_offset_Remote.remote.i]
	ldr	w9, [x9]
                                        // kill: def $x9 killed $w9
	ldr	w0, [x8, x9]
	add	sp, sp, #16
	.cfi_def_cfa_offset 0
	ret
.Lfunc_end3:
	.size	t_remote, .Lfunc_end3-t_remote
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
	.type	__objc_ivar_offset_Shape.pub.i,@object // @__objc_ivar_offset_Shape.pub.i
	.bss
	.globl	__objc_ivar_offset_Shape.pub.i
	.p2align	2, 0x0
__objc_ivar_offset_Shape.pub.i:
	.word	0                               // 0x0
	.size	__objc_ivar_offset_Shape.pub.i, 4

	.type	__objc_ivar_offset_Shape.c.C,@object // @__objc_ivar_offset_Shape.c.C
	.data
	.globl	__objc_ivar_offset_Shape.c.C
	.p2align	2, 0x0
__objc_ivar_offset_Shape.c.C:
	.word	16                              // 0x10
	.size	__objc_ivar_offset_Shape.c.C, 4

	.type	"__objc_ivar_offset_Shape.origin.{?=dd}",@object // @"__objc_ivar_offset_Shape.origin.{?=dd}"
	.globl	"__objc_ivar_offset_Shape.origin.{?=dd}"
	.p2align	2, 0x0
"__objc_ivar_offset_Shape.origin.{?=dd}":
	.word	24                              // 0x18
	.size	"__objc_ivar_offset_Shape.origin.{?=dd}", 4

	.hidden	__objc_ivar_offset_Shape.flag.I // @__objc_ivar_offset_Shape.flag.I
	.type	__objc_ivar_offset_Shape.flag.I,@object
	.globl	__objc_ivar_offset_Shape.flag.I
	.p2align	2, 0x0
__objc_ivar_offset_Shape.flag.I:
	.word	40                              // 0x28
	.size	__objc_ivar_offset_Shape.flag.I, 4

	.hidden	__objc_ivar_offset_Shape.kind.I // @__objc_ivar_offset_Shape.kind.I
	.type	__objc_ivar_offset_Shape.kind.I,@object
	.globl	__objc_ivar_offset_Shape.kind.I
	.p2align	2, 0x0
__objc_ivar_offset_Shape.kind.I:
	.word	40                              // 0x28
	.size	__objc_ivar_offset_Shape.kind.I, 4

	.hidden	__objc_ivar_offset_Shape.weight.d // @__objc_ivar_offset_Shape.weight.d
	.type	__objc_ivar_offset_Shape.weight.d,@object
	.globl	__objc_ivar_offset_Shape.weight.d
	.p2align	2, 0x0
__objc_ivar_offset_Shape.weight.d:
	.word	48                              // 0x30
	.size	__objc_ivar_offset_Shape.weight.d, 4

	.hidden	__objc_ivar_offset_Shape.hidden.q // @__objc_ivar_offset_Shape.hidden.q
	.type	__objc_ivar_offset_Shape.hidden.q,@object
	.globl	__objc_ivar_offset_Shape.hidden.q
	.p2align	2, 0x0
__objc_ivar_offset_Shape.hidden.q:
	.word	56                              // 0x38
	.size	__objc_ivar_offset_Shape.hidden.q, 4

	.hidden	__objc_ivar_offset_Shape.impl.s // @__objc_ivar_offset_Shape.impl.s
	.type	__objc_ivar_offset_Shape.impl.s,@object
	.globl	__objc_ivar_offset_Shape.impl.s
	.p2align	2, 0x0
__objc_ivar_offset_Shape.impl.s:
	.word	64                              // 0x40
	.size	__objc_ivar_offset_Shape.impl.s, 4

	.type	.L__unnamed_1,@object           // @0
	.section	.rodata.str1.1,"aMS",@progbits,1
.L__unnamed_1:
	.asciz	"Shape"
	.size	.L__unnamed_1, 6

	.type	._OBJC_METACLASS_Shape,@object  // @._OBJC_METACLASS_Shape
	.data
	.p2align	3, 0x0
._OBJC_METACLASS_Shape:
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
	.size	._OBJC_METACLASS_Shape, 136

	.type	.L__unnamed_2,@object           // @1
	.section	.rodata.str1.1,"aMS",@progbits,1
.L__unnamed_2:
	.asciz	"pub"
	.size	.L__unnamed_2, 4

	.type	.L__unnamed_3,@object           // @2
.L__unnamed_3:
	.asciz	"i"
	.size	.L__unnamed_3, 2

	.type	.L__unnamed_4,@object           // @3
.L__unnamed_4:
	.asciz	"obj"
	.size	.L__unnamed_4, 4

	.type	.L__unnamed_5,@object           // @4
.L__unnamed_5:
	.asciz	"@"
	.size	.L__unnamed_5, 2

	.type	"__objc_ivar_offset_Shape.obj.",@object // @"__objc_ivar_offset_Shape.obj.\01"
	.data
	.globl	"__objc_ivar_offset_Shape.obj."
	.p2align	2, 0x0
"__objc_ivar_offset_Shape.obj.":
	.word	8                               // 0x8
	.size	"__objc_ivar_offset_Shape.obj.", 4

	.type	.L__unnamed_6,@object           // @5
	.section	.rodata.str1.1,"aMS",@progbits,1
.L__unnamed_6:
	.asciz	"c"
	.size	.L__unnamed_6, 2

	.type	.L__unnamed_7,@object           // @6
.L__unnamed_7:
	.asciz	"C"
	.size	.L__unnamed_7, 2

	.type	.L__unnamed_8,@object           // @7
.L__unnamed_8:
	.asciz	"origin"
	.size	.L__unnamed_8, 7

	.type	.L__unnamed_9,@object           // @8
.L__unnamed_9:
	.asciz	"{?=dd}"
	.size	.L__unnamed_9, 7

	.type	.L__unnamed_10,@object          // @9
.L__unnamed_10:
	.asciz	"flag"
	.size	.L__unnamed_10, 5

	.type	.L__unnamed_11,@object          // @10
.L__unnamed_11:
	.asciz	"I"
	.size	.L__unnamed_11, 2

	.type	.L__unnamed_12,@object          // @11
.L__unnamed_12:
	.asciz	"kind"
	.size	.L__unnamed_12, 5

	.type	.L__unnamed_13,@object          // @12
.L__unnamed_13:
	.asciz	"weight"
	.size	.L__unnamed_13, 7

	.type	.L__unnamed_14,@object          // @13
.L__unnamed_14:
	.asciz	"d"
	.size	.L__unnamed_14, 2

	.type	.L__unnamed_15,@object          // @14
.L__unnamed_15:
	.asciz	"hidden"
	.size	.L__unnamed_15, 7

	.type	.L__unnamed_16,@object          // @15
.L__unnamed_16:
	.asciz	"q"
	.size	.L__unnamed_16, 2

	.type	.L__unnamed_17,@object          // @16
.L__unnamed_17:
	.asciz	"impl"
	.size	.L__unnamed_17, 5

	.type	.L__unnamed_18,@object          // @17
.L__unnamed_18:
	.asciz	"s"
	.size	.L__unnamed_18, 2

	.type	.L.objc_ivar_list,@object       // @.objc_ivar_list
	.data
	.p2align	3, 0x0
.L.objc_ivar_list:
	.word	9                               // 0x9
	.zero	4
	.xword	32                              // 0x20
	.xword	.L__unnamed_2
	.xword	.L__unnamed_3
	.xword	__objc_ivar_offset_Shape.pub.i
	.word	4                               // 0x4
	.word	20                              // 0x14
	.xword	.L__unnamed_4
	.xword	.L__unnamed_5
	.xword	"__objc_ivar_offset_Shape.obj."
	.word	8                               // 0x8
	.word	28                              // 0x1c
	.xword	.L__unnamed_6
	.xword	.L__unnamed_7
	.xword	__objc_ivar_offset_Shape.c.C
	.word	1                               // 0x1
	.word	4                               // 0x4
	.xword	.L__unnamed_8
	.xword	.L__unnamed_9
	.xword	"__objc_ivar_offset_Shape.origin.{?=dd}"
	.word	16                              // 0x10
	.word	28                              // 0x1c
	.xword	.L__unnamed_10
	.xword	.L__unnamed_11
	.xword	__objc_ivar_offset_Shape.flag.I
	.word	4                               // 0x4
	.word	20                              // 0x14
	.xword	.L__unnamed_12
	.xword	.L__unnamed_11
	.xword	__objc_ivar_offset_Shape.kind.I
	.word	4                               // 0x4
	.word	20                              // 0x14
	.xword	.L__unnamed_13
	.xword	.L__unnamed_14
	.xword	__objc_ivar_offset_Shape.weight.d
	.word	8                               // 0x8
	.word	28                              // 0x1c
	.xword	.L__unnamed_15
	.xword	.L__unnamed_16
	.xword	__objc_ivar_offset_Shape.hidden.q
	.word	8                               // 0x8
	.word	28                              // 0x1c
	.xword	.L__unnamed_17
	.xword	.L__unnamed_18
	.xword	__objc_ivar_offset_Shape.impl.s
	.word	2                               // 0x2
	.word	12                              // 0xc
	.size	.L.objc_ivar_list, 304

	.hidden	.objc_sel_name_touch            // @.objc_sel_name_touch
	.type	.objc_sel_name_touch,@object
	.section	.rodata..objc_sel_name_touch,"aG",@progbits,.objc_sel_name_touch,comdat
	.weak	.objc_sel_name_touch
	.p2align	2, 0x0
.objc_sel_name_touch:
	.asciz	"touch"
	.size	.objc_sel_name_touch, 6

	.hidden	".objc_sel_types_v160:8"        // @".objc_sel_types_v16\010:8"
	.type	".objc_sel_types_v160:8",@object
	.section	".rodata..objc_sel_types_v160:8","aG",@progbits,".objc_sel_types_v160:8",comdat
	.weak	".objc_sel_types_v160:8"
	.p2align	2, 0x0
".objc_sel_types_v160:8":
	.asciz	"v16@0:8"
	.size	".objc_sel_types_v160:8", 8

	.hidden	".objc_selector_touch_v160:8"   // @".objc_selector_touch_v16\010:8"
	.type	".objc_selector_touch_v160:8",@object
	.section	__objc_selectors,"awG",@progbits,".objc_selector_touch_v160:8",comdat
	.weak	".objc_selector_touch_v160:8"
	.p2align	3, 0x0
".objc_selector_touch_v160:8":
	.xword	.objc_sel_name_touch
	.xword	".objc_sel_types_v160:8"
	.size	".objc_selector_touch_v160:8", 16

	.type	.L__unnamed_19,@object          // @18
	.section	.rodata.str1.1,"aMS",@progbits,1
.L__unnamed_19:
	.asciz	"v16@0:8"
	.size	.L__unnamed_19, 8

	.type	.objc_method_list,@object       // @.objc_method_list
	.data
	.p2align	3, 0x0
.objc_method_list:
	.xword	0
	.word	1                               // 0x1
	.zero	4
	.xword	24                              // 0x18
	.xword	_i_Shape__touch
	.xword	".objc_selector_touch_v160:8"
	.xword	.L__unnamed_19
	.size	.objc_method_list, 48

	.type	._OBJC_CLASS_Shape,@object      // @._OBJC_CLASS_Shape
	.globl	._OBJC_CLASS_Shape
	.p2align	3, 0x0
._OBJC_CLASS_Shape:
	.xword	._OBJC_METACLASS_Shape
	.xword	._OBJC_CLASS_Object
	.xword	.L__unnamed_1
	.xword	0                               // 0x0
	.xword	0                               // 0x0
	.xword	-72                             // 0xffffffffffffffb8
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
	.size	._OBJC_CLASS_Shape, 136

	.type	._OBJC_REF_CLASS_Shape,@object  // @._OBJC_REF_CLASS_Shape
	.section	__objc_class_refs,"aw",@progbits
	.globl	._OBJC_REF_CLASS_Shape
	.p2align	3, 0x0
._OBJC_REF_CLASS_Shape:
	.xword	._OBJC_CLASS_Shape
	.size	._OBJC_REF_CLASS_Shape, 8

	.type	._OBJC_INIT_CLASS_Shape,@object // @._OBJC_INIT_CLASS_Shape
	.section	__objc_classes,"awR",@progbits,unique,1
	.globl	._OBJC_INIT_CLASS_Shape
	.p2align	3, 0x0
._OBJC_INIT_CLASS_Shape:
	.xword	._OBJC_CLASS_Shape
	.size	._OBJC_INIT_CLASS_Shape, 8

	.type	.L__unnamed_20,@object          // @19
	.section	.rodata.str1.1,"aMS",@progbits,1
.L__unnamed_20:
	.asciz	"Square"
	.size	.L__unnamed_20, 7

	.type	._OBJC_METACLASS_Square,@object // @._OBJC_METACLASS_Square
	.data
	.p2align	3, 0x0
._OBJC_METACLASS_Square:
	.xword	0
	.xword	0
	.xword	.L__unnamed_20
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
	.size	._OBJC_METACLASS_Square, 136

	.type	.L__unnamed_21,@object          // @20
	.section	.rodata.str1.1,"aMS",@progbits,1
.L__unnamed_21:
	.asciz	"side"
	.size	.L__unnamed_21, 5

	.type	__objc_ivar_offset_Square.side.i,@object // @__objc_ivar_offset_Square.side.i
	.data
	.globl	__objc_ivar_offset_Square.side.i
	.p2align	2, 0x0
__objc_ivar_offset_Square.side.i:
	.word	4294967292                      // 0xfffffffc
	.size	__objc_ivar_offset_Square.side.i, 4

	.type	.L.objc_ivar_list.1,@object     // @.objc_ivar_list.1
	.p2align	3, 0x0
.L.objc_ivar_list.1:
	.word	1                               // 0x1
	.zero	4
	.xword	32                              // 0x20
	.xword	.L__unnamed_21
	.xword	.L__unnamed_3
	.xword	__objc_ivar_offset_Square.side.i
	.word	4                               // 0x4
	.word	20                              // 0x14
	.size	.L.objc_ivar_list.1, 48

	.type	._OBJC_CLASS_Square,@object     // @._OBJC_CLASS_Square
	.globl	._OBJC_CLASS_Square
	.p2align	3, 0x0
._OBJC_CLASS_Square:
	.xword	._OBJC_METACLASS_Square
	.xword	._OBJC_CLASS_Shape
	.xword	.L__unnamed_20
	.xword	0                               // 0x0
	.xword	0                               // 0x0
	.xword	0                               // 0x0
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
	.size	._OBJC_CLASS_Square, 136

	.type	._OBJC_REF_CLASS_Square,@object // @._OBJC_REF_CLASS_Square
	.section	__objc_class_refs,"aw",@progbits
	.globl	._OBJC_REF_CLASS_Square
	.p2align	3, 0x0
._OBJC_REF_CLASS_Square:
	.xword	._OBJC_CLASS_Square
	.size	._OBJC_REF_CLASS_Square, 8

	.type	._OBJC_INIT_CLASS_Square,@object // @._OBJC_INIT_CLASS_Square
	.section	__objc_classes,"awR",@progbits,unique,2
	.globl	._OBJC_INIT_CLASS_Square
	.p2align	3, 0x0
._OBJC_INIT_CLASS_Square:
	.xword	._OBJC_CLASS_Square
	.size	._OBJC_INIT_CLASS_Square, 8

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
	.addrsig_sym _i_Shape__touch
	.addrsig_sym .objcv2_load_function
	.addrsig_sym __objc_load
	.addrsig_sym __objc_ivar_offset_Shape.pub.i
	.addrsig_sym __objc_ivar_offset_Shape.c.C
	.addrsig_sym "__objc_ivar_offset_Shape.origin.{?=dd}"
	.addrsig_sym __objc_ivar_offset_Shape.flag.I
	.addrsig_sym __objc_ivar_offset_Shape.kind.I
	.addrsig_sym __objc_ivar_offset_Shape.weight.d
	.addrsig_sym __objc_ivar_offset_Shape.hidden.q
	.addrsig_sym __objc_ivar_offset_Shape.impl.s
	.addrsig_sym ._OBJC_METACLASS_Shape
	.addrsig_sym ._OBJC_CLASS_Object
	.addrsig_sym "__objc_ivar_offset_Shape.obj."
	.addrsig_sym .L.objc_ivar_list
	.addrsig_sym .objc_sel_name_touch
	.addrsig_sym ".objc_sel_types_v160:8"
	.addrsig_sym ".objc_selector_touch_v160:8"
	.addrsig_sym .objc_method_list
	.addrsig_sym ._OBJC_CLASS_Shape
	.addrsig_sym ._OBJC_INIT_CLASS_Shape
	.addrsig_sym ._OBJC_METACLASS_Square
	.addrsig_sym __objc_ivar_offset_Square.side.i
	.addrsig_sym .L.objc_ivar_list.1
	.addrsig_sym ._OBJC_CLASS_Square
	.addrsig_sym ._OBJC_INIT_CLASS_Square
	.addrsig_sym __objc_ivar_offset_Remote.remote.i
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
