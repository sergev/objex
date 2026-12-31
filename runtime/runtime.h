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
    uint64_t rev;   // the revision: names the object's present state
    uint64_t born;  // the stamp of its creation
    uint32_t logged; // while dirty: its last record in the moment's log, plus one
};
enum {
    SIDE_WEAK = 1,  // some __weak variable refers to the object
    SIDE_DYING = 2, // being deallocated
    SIDE_DIRTY = 4, // changed in the open moment: has no revision
    SIDE_ASKED = 8, // some remembered answer is about the object
    SIDE_SEEN = 16, // some answer consulted the object
    SIDE_FROZEN = 32, // a Value that is made: it cannot change
    SIDE_INIT = 64,   // a Value whose init is running
};

struct chunk {
    Class cls;
    char *base;
    uint32_t stride, nrows, used;
    struct side *side;
    struct chunk *next; // the chunk of the same class made before this one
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

struct method_info; // kept.h

struct cache_entry {
    const char *name;
    IMP imp;
    struct method_info *m;
    uint64_t fast; // FAST_*: whether objc_msgSend may jump to imp without asking the runtime
};

enum {
    FAST_NEVER,    // the runtime gives the message its meaning
    FAST_ALWAYS,   // a plain call
    FAST_NO_FRAME, // a plain call unless a question is being answered or a keeper runs
};

// The runtime's part of a class, in its extra_data. Metaclasses have one
// too, for the method cache.
struct class_info {
    Class cls;
    uint32_t size, stride, align; // of an instance
    uint8_t meta, realized, initialized, loaded, destruct_known;
    uint8_t value_known, value; // whether the class adopts Value
    uint32_t *strong, *weak;    // offsets of the strong and __weak ivars of an instance
    uint32_t nstrong, nweak;
    struct side state;    // of the class object, which can change too
    IMP destruct;         // the class's own .cxx_destruct
    void *free;           // free rows, linked through their first word
    struct chunk *chunk;  // the chunk being filled; the others follow by next
    uint8_t watched;      // some answer consulted the set of instances
    uint64_t members;     // the stamp of the last instance made or ended
    struct cache_entry *cache;
    uint32_t cache_mask, cache_count;
};

static inline struct class_info *info_of(Class cls) { return cls->extra_data; }

void objex_register_class(Class cls);
void objex_adopt_class(Class cls, Class super);
void objex_realize(Class cls);
Class objex_class_of(id obj);
Class objex_class_named(const char *name);
void objex_name_class(const char *name, Class cls);
IMP objex_class_lookup(Class cls, SEL op); // null if there is no method
const struct cache_entry *objex_lookup(id receiver, SEL op);
int objex_is_value(Class cls);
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

// ---- Questions and changes (kept.h has what only those parts share) ----

extern uint64_t objex_stamp; // the last stamp given: to a birth, a revision, an answer

struct method_info *objex_describe(Class owner, struct objc_method *method);
int objex_fast(Class cls, struct method_info *m);
void objex_forget(id obj);
void objex_members_changed(Class cls);
void objex_consult_members(Class cls);

// ---- Values (value.c) ----

id objex_value_intern(id obj);
void objex_value_register(id obj);
void objex_value_gone(id obj);
void objex_died(void);
void objex_consult(id obj);

// What an object's state is kept in: its side entry, or for a class its
// info. Null for objects that cannot change: constant strings, small
// strings, protocols, blocks.
static inline struct side *state_of(id obj)
{
    if (is_tagged(obj))
        return 0;
    if (in_heap(obj))
        return chunk_of(obj) ? side_of(obj) : 0;
    Class isa = *(Class *)obj;
    struct class_info *meta = isa ? isa->extra_data : 0;
    return meta && meta->meta ? &info_of((Class)obj)->state : 0;
}

// ---- Copies of state (state.c) ----

struct saved {
    uint64_t rev;
    uint32_t size;
    char bytes[]; // the row, then the births of the targets of its weak ivars
};

struct saved *objex_save(id obj);
void objex_swap(id obj, struct saved *s);
void objex_discard(id obj, struct saved *s);

// ---- Pools (arc.c) ----

void *objc_autoreleasePoolPush(void);
void objex_pool_cut(size_t depth);
void objex_pool_drain(void);
size_t objex_pool_depth(void);

// ---- Exceptions (exception.c) ----

extern int objex_flying; // exceptions thrown and not yet caught

void objex_throw(id object) __attribute__((noreturn));       // retains the object
void objex_throw_owned(id object) __attribute__((noreturn)); // takes the caller's reference
void objex_throw_fault(const char *fmt, ...) __attribute__((noreturn, format(printf, 1, 2)));

// ---- Lifetime (arc.c, weak.c, block.c) ----

id objc_retain(id obj);
void objc_release(id obj);
id objc_autorelease(id obj);
void objex_weak_clear(id obj);

int objex_is_block(id obj);
void objex_block_classes(void); // block.c
void objex_block_retain(id block);
id _Block_copy(id block);
void _Block_release(id block);
