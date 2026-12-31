// What the parts of the runtime share.
#pragma once

#include <stddef.h>
#include <stdint.h>

#include "abi.h"

// ---- Objects (heap.c) ----
//
// An object is a row in a chunk of its class. All chunks lie in one
// reserved range of addresses, so the chunk, and with it the class, follows
// from the address. What the runtime keeps for an object is in the chunk's
// side array, not in the row.

#define HEAP_BITS 36
#define HEAP_SIZE ((uintptr_t)1 << HEAP_BITS)
#define CHUNK_BITS 16
#define CHUNK_SIZE ((uintptr_t)1 << CHUNK_BITS)

struct side {
    uint32_t rc;    // reference count; 0: the row is free
    uint32_t flags; // SIDE_*
};
enum {
    SIDE_WEAK = 1,  // some __weak variable refers to the object
    SIDE_DYING = 2, // being deallocated
};

struct chunk {
    Class cls;
    char *base;
    uint32_t stride, nrows, used;
    struct side *side;
};

extern uintptr_t objex_heap_base;
extern struct chunk **objex_chunks;

static inline int in_heap(id p) { return (uintptr_t)p - objex_heap_base < HEAP_SIZE; }
static inline int is_tagged(id p) { return ((uintptr_t)p & 7) != 0; }

static inline struct chunk *chunk_of(id p)
{
    return objex_chunks[((uintptr_t)p - objex_heap_base) >> CHUNK_BITS];
}

static inline struct side *side_of(id p)
{
    struct chunk *c = chunk_of(p);
    return &c->side[((char *)p - c->base) / c->stride];
}

void objex_init(void);
id objex_alloc(Class cls);
void objex_free_row(id obj);

// ---- Classes (class.c) ----

struct cache_entry {
    const char *name;
    IMP imp;
};

// The runtime's part of a class, in its extra_data. Metaclasses have one
// too, for the method cache.
struct class_info {
    Class cls;
    uint32_t size, stride, align; // of an instance
    uint8_t meta, realized, initialized, loaded, destruct_known;
    IMP destruct;         // the class's own .cxx_destruct
    void *free;           // free rows, linked through their first word
    struct chunk *chunk;  // the chunk being filled
    struct cache_entry *cache;
    uint32_t cache_mask, cache_count;
};

static inline struct class_info *info_of(Class cls) { return cls->extra_data; }

void objex_register_class(Class cls);
void objex_realize(Class cls);
Class objex_class_of(id obj);
Class objex_class_named(const char *name);
void objex_name_class(const char *name, Class cls);
IMP objex_class_lookup(Class cls, SEL op); // null if there is no method
IMP objex_lookup(id receiver, SEL op);
IMP objex_own_method(Class cls, const char *name);
void objex_flush_caches(void);
void objex_call_load(Class cls);
int objex_class_kind_of(Class cls, Class ancestor);

// A selector made by the runtime, and a send with no arguments.
SEL objex_sel(const char *name);
id objex_send(id receiver, const char *name);

// ---- Names (util.c) ----

const char *objex_intern(const char *s);      // the unique copy of s
const char *objex_intern_find(const char *s); // or null if s was never seen

// A map from non-zero keys to values.
struct map {
    uintptr_t *keys, *vals;
    size_t mask, count;
};
uintptr_t map_get(struct map *m, uintptr_t key);
void map_put(struct map *m, uintptr_t key, uintptr_t val);
void map_remove(struct map *m, uintptr_t key);

void objex_fault(const char *fmt, ...) __attribute__((noreturn, format(printf, 1, 2)));

// ---- Lifetime (arc.c, weak.c, block.c) ----

id objc_retain(id obj);
void objc_release(id obj);
id objc_autorelease(id obj);
void objex_weak_clear(id obj);

int objex_is_block(id obj);
void objex_block_retain(id block);
id _Block_copy(id block);
void _Block_release(id block);
