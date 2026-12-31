// Reference counts, autorelease pools and deallocation
// (docs/ObjC_Runtime.md §7). Counts are kept beside the rows. Objects
// outside the heap (classes, constant strings, protocols, small strings)
// live for ever; blocks count for themselves (block.c).
#include <stdlib.h>

#include "runtime.h"

static void dealloc(id obj);

id objc_retain(id obj)
{
    if (!obj || is_tagged(obj))
        return obj;
    if (in_heap(obj)) {
        struct side *s = side_of(obj);
        if (s->rc == 0)
            objex_fault("retain of a dead object of class %s", chunk_of(obj)->cls->name);
        s->rc++;
    } else if (objex_is_block(obj)) {
        // Counts a block that was copied; a block on the stack stays
        // where it is, as the caller may ignore the result.
        objex_block_retain(obj);
    }
    return obj;
}

void objc_release(id obj)
{
    if (!obj || is_tagged(obj))
        return;
    if (in_heap(obj)) {
        struct side *s = side_of(obj);
        if (s->rc == 0)
            objex_fault("release of a dead object of class %s", chunk_of(obj)->cls->name);
        if (--s->rc == 0 && !(s->flags & SIDE_DYING))
            dealloc(obj);
    } else if (objex_is_block(obj)) {
        _Block_release(obj);
    }
}

// The class's own .cxx_destruct, which the compiler writes to end the
// strong and weak ivars (§7.5).
static IMP destruct_of(Class cls)
{
    struct class_info *info = info_of(cls);
    if (!info->destruct_known) {
        info->destruct = objex_own_method(cls, objex_sel(".cxx_destruct")->name);
        info->destruct_known = 1;
    }
    return info->destruct;
}

static void dealloc(id obj)
{
    struct side *s = side_of(obj);
    Class cls = chunk_of(obj)->cls;
    // The object stays usable while its methods run, but nothing can make
    // it live again, and __weak variables already read nil.
    s->flags |= SIDE_DYING;
    s->rc = 1;
    objex_weak_clear(obj);
    if (s->flags & SIDE_ASKED)
        objex_forget(obj);
    if (s->flags & SIDE_SEEN)
        objex_died();
    if (s->flags & SIDE_FROZEN)
        objex_value_gone(obj);

    SEL sel = objex_sel("dealloc");
    IMP imp = objex_class_lookup(cls, sel);
    if (imp)
        ((void (*)(id, SEL))imp)(obj, sel);
    sel = objex_sel(".cxx_destruct");
    for (Class c = cls; c; c = c->super_class) {
        imp = destruct_of(c);
        if (imp)
            ((void (*)(id, SEL))imp)(obj, sel);
    }
    objex_free_row(obj);
}

void objc_storeStrong(id *slot, id value)
{
    id old = *slot;
    objc_retain(value);
    *slot = value;
    objc_release(old);
}

// ---- Autorelease pools ----

static id *pool;
static size_t pool_count, pool_cap;

// The object a method has just returned without the caller owning it
// (§7.2). If the caller takes ownership at once, as ARC code does, it gets
// this reference and the object never enters a pool. Otherwise the object
// goes to the pool when the next thing happens.
static id returned;

static void to_pool(id obj)
{
    if (pool_count == pool_cap) {
        pool_cap = pool_cap ? pool_cap * 2 : 256;
        pool = realloc(pool, pool_cap * sizeof *pool);
    }
    pool[pool_count++] = obj;
}

static void settle(void)
{
    if (returned) {
        to_pool(returned);
        returned = 0;
    }
}

static int counted(id obj) { return obj && !is_tagged(obj) && (in_heap(obj) || objex_is_block(obj)); }

id objc_autorelease(id obj)
{
    if (counted(obj)) {
        settle();
        to_pool(obj);
    }
    return obj;
}

// @autoreleasepool (§7.4). Each open pool has a mark: the number of
// autoreleased objects below it. The token is the pool's depth, plus one
// so that it is never null.
static size_t *marks;
static size_t mark_count, mark_cap;

void *objc_autoreleasePoolPush(void)
{
    settle();
    if (mark_count == mark_cap) {
        mark_cap = mark_cap ? mark_cap * 2 : 16;
        marks = realloc(marks, mark_cap * sizeof *marks);
    }
    marks[mark_count++] = pool_count;
    return (void *)mark_count;
}

size_t objex_pool_depth(void) { return mark_count; }

// Ends the pools from the given depth on. An exception does not pop the
// pools it passes (§7.4): they end with the next pool around them.
void objex_pool_cut(size_t depth)
{
    if (depth >= mark_count)
        return;
    size_t mark = marks[depth];
    mark_count = depth;
    settle();
    // A release may autorelease more: go on until the mark is reached.
    while (pool_count > mark) {
        objc_release(pool[--pool_count]);
        settle();
    }
}

void objc_autoreleasePoolPop(void *token) { objex_pool_cut((size_t)token - 1); }

// Objects autoreleased while no pool is open would live for ever. They
// are released when a moment ends at the top of the program: code
// compiled with ARC owns what it still uses.
void objex_pool_drain(void)
{
    if (mark_count)
        return;
    settle();
    while (pool_count) {
        objc_release(pool[--pool_count]);
        settle();
    }
}

id objc_autoreleaseReturnValue(id obj)
{
    if (counted(obj)) {
        settle();
        returned = obj;
    }
    return obj;
}

id objc_retainAutoreleasedReturnValue(id obj)
{
    if (obj && obj == returned) {
        returned = 0;
        return obj;
    }
    return objc_retain(obj);
}

id objc_retainAutorelease(id obj) { return objc_autorelease(objc_retain(obj)); }
id objc_retainAutoreleaseReturnValue(id obj) { return objc_autoreleaseReturnValue(objc_retain(obj)); }
id objc_retainBlock(id block) { return _Block_copy(block); }
