// objc_msgSend for aarch64 (docs/ObjC_Runtime.md §6.1), and the call the
// runtime makes when it must get control back after a method.
//
// The caller has set up the call as if it called the method itself. For
// most sends the method is found in the class's cache and entered by a
// jump at once. For the rest the argument registers are saved as a struct
// image (kept.h) and given to objex_dispatch, which either names the
// method to jump to, with the arguments as they were, or has put a result
// in the image.
//
// A nil receiver returns zero in every return register. A struct returned
// in memory is not zeroed here: the compiler does that before the send.

    .text
    .globl  objc_msgSend
    .globl  objc_msgSend_stret
    .type   objc_msgSend, %function
    .type   objc_msgSend_stret, %function
    .p2align 2
objc_msgSend:
objc_msgSend_stret:
    .cfi_startproc
    cbz     x0, 2f

    // The fast path: find the method in the cache of the receiver's class,
    // and jump to it if the cache says that the send needs nothing more
    // (objex_fast in method.c). Anything out of the ordinary goes to the
    // slow path, which decides again from the start. Only x9-x17 are used:
    // the arguments stay as they are.
    adrp    x9, objex_lazy_sp
    ldr     x9, [x9, :lo12:objex_lazy_sp]
    cbnz    x9, 9f                  // a moment waits to be ended
    ands    x10, x0, #7
    b.ne    8f                      // packed into the pointer
    adrp    x9, objex_heap_base
    ldr     x9, [x9, :lo12:objex_heap_base]
    sub     x10, x0, x9
    lsr     x11, x10, #36
    cbnz    x11, 3f
    // An object in the heap: its chunk gives the class, and its side
    // entry says whether it is alive.
    adrp    x9, objex_chunks
    ldr     x9, [x9, :lo12:objex_chunks]
    lsr     x11, x10, #16
    ldr     x11, [x9, x11, lsl #3]
    cbz     x11, 9f
    ldr     x12, [x11, #8]          // chunk->base
    ldr     w13, [x11, #16]         // chunk->stride
    sub     x12, x0, x12
    udiv    x12, x12, x13
    ldr     x13, [x11, #32]         // chunk->side
    lsl     x12, x12, #5
    ldr     w12, [x13, x12]         // side->rc
    cbz     w12, 9f                 // dead: the slow path says so
    ldr     x14, [x11]              // chunk->cls
    ldr     x15, [x14, #112]        // its class_info
    cbz     x15, 9f
    b       4f
3:
    // An object the compiler laid out starts with its class.
    ldr     x14, [x0]
    cbz     x14, 9f
    ldr     x15, [x14, #112]
    cbz     x15, 9f
    ldrb    w12, [x15, #20]         // meta: the receiver is a class
    cbz     w12, 4f
    ldr     x12, [x0, #112]
    cbz     x12, 9f
    ldrb    w13, [x12, #22]         // initialized
    cbz     w13, 9f
4:
    ldr     x16, [x15, #128]        // cache
    cbz     x16, 9f
    ldr     w17, [x15, #136]        // cache_mask
    ldr     x9, [x1]                // the selector's name
    lsr     x10, x9, #3
    ldr     x11, =0x9E3779B97F4A7C15
    mul     x10, x10, x11
    lsr     x10, x10, #24
5:
    and     x10, x10, x17
    add     x12, x16, x10, lsl #5
    ldr     x13, [x12]
    cmp     x13, x9
    b.eq    6f
    cbz     x13, 9f                 // not in the cache yet
    add     x10, x10, #1
    b       5b
6:
    ldr     x13, [x12, #24]         // fast
    cbz     x13, 9f
    cmp     x13, #1
    b.eq    7f
    adrp    x13, objex_top
    ldr     x13, [x13, :lo12:objex_top]
    cbnz    x13, 9f                 // a frame records what is consulted
7:
    ldr     x16, [x12, #8]          // imp
    br      x16
8:
    // A small string or a small number: its class is in a table, by the
    // low three bits, once a first send has found it.
    adrp    x9, objex_tag_class
    add     x9, x9, :lo12:objex_tag_class
    ldr     x14, [x9, x10, lsl #3]
    cbz     x14, 9f
    ldr     x15, [x14, #112]
    cbz     x15, 9f
    b       4b
    .ltorg

9:
    // The slow path.
    stp     x29, x30, [sp, #-224]!
    .cfi_def_cfa_offset 224
    .cfi_offset 29, -224
    .cfi_offset 30, -216
    mov     x29, sp
    // The image: x0-x8 at 16, q0-q7 at 96.
    stp     x0, x1, [sp, #16]
    stp     x2, x3, [sp, #32]
    stp     x4, x5, [sp, #48]
    stp     x6, x7, [sp, #64]
    str     x8, [sp, #80]
    stp     q0, q1, [sp, #96]
    stp     q2, q3, [sp, #128]
    stp     q4, q5, [sp, #160]
    stp     q6, q7, [sp, #192]
    add     x0, sp, #16
    add     x1, sp, #224            // the caller's stack: arguments beyond the registers
    bl      objex_dispatch
    cbz     x0, 1f
    mov     x16, x0
    ldp     x0, x1, [sp, #16]
    ldp     x2, x3, [sp, #32]
    ldp     x4, x5, [sp, #48]
    ldp     x6, x7, [sp, #64]
    ldr     x8, [sp, #80]
    ldp     q0, q1, [sp, #96]
    ldp     q2, q3, [sp, #128]
    ldp     q4, q5, [sp, #160]
    ldp     q6, q7, [sp, #192]
    ldp     x29, x30, [sp], #224
    .cfi_remember_state
    .cfi_def_cfa_offset 0
    .cfi_restore 29
    .cfi_restore 30
    br      x16
1:
    // The result is in the image.
    .cfi_restore_state
    ldp     x0, x1, [sp, #16]
    ldp     q0, q1, [sp, #96]
    ldp     q2, q3, [sp, #128]
    ldp     x29, x30, [sp], #224
    .cfi_def_cfa_offset 0
    .cfi_restore 29
    .cfi_restore 30
    ret
2:
    mov     x1, #0
    movi    v0.2d, #0
    movi    v1.2d, #0
    movi    v2.2d, #0
    movi    v3.2d, #0
    ret
    .cfi_endproc
    .size   objc_msgSend, . - objc_msgSend

// void objex_call(IMP imp, struct image *image, const void *stack, size_t bytes)
//
// Calls the method with the arguments of the image, and with the given
// bytes of stack arguments, and puts the result registers in the image.
    .globl  objex_call
    .type   objex_call, %function
    .p2align 2
objex_call:
    .cfi_startproc
    stp     x29, x30, [sp, #-32]!
    .cfi_def_cfa_offset 32
    .cfi_offset 29, -32
    .cfi_offset 30, -24
    mov     x29, sp
    .cfi_def_cfa_register 29
    str     x19, [sp, #16]
    .cfi_offset 19, -16
    mov     x19, x1
    mov     x16, x0
    // Room for the stack arguments, kept aligned to 16, and a copy.
    add     x9, x3, #15
    and     x9, x9, #~15
    sub     sp, sp, x9
    mov     x10, #0
3:
    cmp     x10, x3
    b.hs    4f
    ldr     x11, [x2, x10]
    str     x11, [sp, x10]
    add     x10, x10, #8
    b       3b
4:
    ldp     x0, x1, [x19, #0]
    ldp     x2, x3, [x19, #16]
    ldp     x4, x5, [x19, #32]
    ldp     x6, x7, [x19, #48]
    ldr     x8, [x19, #64]
    ldp     q0, q1, [x19, #80]
    ldp     q2, q3, [x19, #112]
    ldp     q4, q5, [x19, #144]
    ldp     q6, q7, [x19, #176]
    blr     x16
    stp     x0, x1, [x19, #0]
    stp     q0, q1, [x19, #80]
    stp     q2, q3, [x19, #112]
    mov     sp, x29
    ldr     x19, [sp, #16]
    ldp     x29, x30, [sp], #32
    .cfi_def_cfa 31, 0
    .cfi_restore 19
    .cfi_restore 29
    .cfi_restore 30
    ret
    .cfi_endproc
    .size   objex_call, . - objex_call

    .section .note.GNU-stack, "", %progbits
