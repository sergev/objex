// Blocks (docs/ObjC_Runtime.md §11). A block literal starts on the stack
// or is a constant; _Block_copy moves a stack block to malloc memory and
// counts references to it in its flags, as __block variables do.
#include <stdlib.h>
#include <string.h>

#include "runtime.h"

enum {
    REFCOUNT_MASK = 0xfffe, // the count, in steps of 2
    NEEDS_FREE = 1 << 24,
    HAS_HELPERS = 1 << 25,
    IS_GLOBAL = 1 << 28,
};

// The flags of _Block_object_assign and _Block_object_dispose.
enum {
    FIELD_OBJECT = 3,
    FIELD_BLOCK = 7,
    FIELD_BYREF = 8,
    FIELD_WEAK = 16,
    FIELD_CALLER = 128, // called from the helpers of a __block variable
};

struct descriptor {
    uint64_t reserved, size;
    void (*copy)(void *dst, void *src); // present with HAS_HELPERS
    void (*dispose)(void *src);
};

struct block {
    Class isa;
    int32_t flags, reserved;
    IMP invoke;
    struct descriptor *descriptor;
};

struct byref {
    Class isa;
    struct byref *forwarding;
    int32_t flags;
    uint32_t size;
    void (*keep)(struct byref *dst, struct byref *src); // present with HAS_HELPERS
    void (*destroy)(struct byref *);
};

// The classes of blocks. When the library's class Block is loaded, they
// become its subclasses, and answer its messages and those of Object.
struct objc_class _NSConcreteStackBlock = {.name = "Block"};
struct objc_class _NSConcreteGlobalBlock = {.name = "Block"};
struct objc_class _NSConcreteMallocBlock = {.name = "Block"};

void objex_block_classes(void)
{
    Class block = objex_class_named("Block");
    if (!block)
        return;
    objex_adopt_class(&_NSConcreteStackBlock, block);
    objex_adopt_class(&_NSConcreteGlobalBlock, block);
    objex_adopt_class(&_NSConcreteMallocBlock, block);
}

int objex_is_block(id obj)
{
    Class isa = *(Class *)obj;
    return isa == &_NSConcreteStackBlock || isa == &_NSConcreteMallocBlock ||
           isa == &_NSConcreteGlobalBlock;
}

void objex_block_retain(id arg)
{
    struct block *b = arg;
    if (b->flags & NEEDS_FREE)
        b->flags += 2;
}

id _Block_copy(id arg)
{
    struct block *b = arg;
    if (!b)
        return 0;
    if (b->flags & IS_GLOBAL)
        return b;
    if (b->flags & NEEDS_FREE) {
        b->flags += 2;
        return b;
    }
    struct block *copy = malloc(b->descriptor->size);
    memcpy(copy, b, b->descriptor->size);
    copy->isa = &_NSConcreteMallocBlock;
    copy->flags = (copy->flags & ~REFCOUNT_MASK) | NEEDS_FREE | 2;
    if (b->flags & HAS_HELPERS)
        b->descriptor->copy(copy, b);
    return copy;
}

void _Block_release(id arg)
{
    struct block *b = arg;
    if (!b || !(b->flags & NEEDS_FREE))
        return;
    b->flags -= 2;
    if (b->flags & REFCOUNT_MASK)
        return;
    if (b->flags & HAS_HELPERS)
        b->descriptor->dispose(b);
    free(b);
}

// Moves a __block variable to malloc memory the first time a block that
// captures it is copied. The stack copy forwards to the new one, so both
// the function and the blocks see one variable.
static struct byref *byref_copy(struct byref *src)
{
    struct byref *shared = src->forwarding;
    if (shared->flags & NEEDS_FREE) {
        shared->flags += 2;
        return shared;
    }
    struct byref *copy = malloc(src->size);
    memcpy(copy, src, src->size);
    copy->forwarding = copy;
    // One reference for the stack frame, one for the block.
    copy->flags = (src->flags & ~REFCOUNT_MASK) | NEEDS_FREE | 4;
    src->forwarding = copy;
    if (src->flags & HAS_HELPERS)
        src->keep(copy, src);
    return copy;
}

static void byref_release(struct byref *b)
{
    b = b->forwarding;
    if (!(b->flags & NEEDS_FREE))
        return;
    b->flags -= 2;
    if (b->flags & REFCOUNT_MASK)
        return;
    if (b->flags & HAS_HELPERS)
        b->destroy(b);
    free(b);
}

void _Block_object_assign(void *dst, const void *src, int flags)
{
    if (flags & FIELD_CALLER) {
        // The variable is moving with its byref structure: the reference
        // it holds moves with it.
        *(const void **)dst = src;
    } else if (flags & FIELD_BYREF) {
        *(struct byref **)dst = byref_copy((struct byref *)src);
    } else if ((flags & FIELD_BLOCK) == FIELD_BLOCK) {
        *(id *)dst = _Block_copy((id)src);
    } else {
        *(id *)dst = objc_retain((id)src);
    }
}

void _Block_object_dispose(const void *obj, int flags)
{
    if (flags & FIELD_CALLER)
        return;
    if (flags & FIELD_BYREF)
        byref_release((struct byref *)obj);
    else if ((flags & FIELD_BLOCK) == FIELD_BLOCK)
        _Block_release((id)obj);
    else
        objc_release((id)obj);
}
