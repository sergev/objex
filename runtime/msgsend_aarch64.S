// objc_msgSend for aarch64 (docs/ObjC_Runtime.md §6.1), and the call the
// runtime makes when it must get control back after a method.
//
// The caller has set up the call as if it called the method itself. The
// argument registers are saved as a struct image (kept.c) and given to
// objex_dispatch, which either names the method to jump to, with the
// arguments as they were, or has put a result in the image.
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
