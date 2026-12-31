// Values (docs/Semantics.md §11): objects that cannot change, of which
// there is one for each content. Making a Value ends here: if an equal
// one exists, that one is given in its place.
//
// A class that defines -hash and -isEqual: is compared by them. Any other
// is compared by the bytes of its row: scalars by value, the objects it
// names by identity.
#include <stdlib.h>
#include <string.h>

#include "runtime.h"

struct node {
    uint64_t hash;
    id obj;
    struct node *next;
};

static struct node **buckets;
static size_t bucket_mask, node_count;
static struct map node_of; // a frozen heap object -> its node

static uint64_t hash_bytes(const void *p, size_t n)
{
    const unsigned char *s = p;
    uint64_t h = 1469598103934665603u;
    for (size_t i = 0; i < n; i++)
        h = (h ^ s[i]) * 1099511628211u;
    return h;
}

// The class's own way of comparing, or null if it has only Object's.
static IMP own(Class cls, const char *name)
{
    static Class root;
    if (!root)
        root = objex_class_named("Object");
    SEL sel = objex_sel(name);
    IMP imp = objex_class_lookup(cls, sel);
    return root && imp == objex_class_lookup(root, sel) ? 0 : imp;
}

static uint64_t hash_of(id obj, Class cls)
{
    IMP imp = own(cls, "hash");
    if (imp)
        return ((uint64_t (*)(id, SEL))imp)(obj, objex_sel("hash"));
    return hash_bytes(obj, info_of(cls)->size) ^ (uintptr_t)cls;
}

static int equal(id a, id b)
{
    Class cls = objex_class_of(a);
    IMP imp = own(cls, "isEqual:");
    if (imp)
        return ((signed char (*)(id, SEL, id))imp)(a, objex_sel("isEqual:"), b) != 0;
    return in_heap(b) && chunk_of(b)->cls == cls && !memcmp(a, b, info_of(cls)->size);
}

static void insert(struct node *n)
{
    if (node_count >= bucket_mask) {
        size_t size = buckets ? (bucket_mask + 1) * 2 : 256;
        struct node **bigger = calloc(size, sizeof *bigger);
        for (size_t i = 0; buckets && i <= bucket_mask; i++) {
            for (struct node *p = buckets[i], *next; p; p = next) {
                next = p->next;
                p->next = bigger[p->hash & (size - 1)];
                bigger[p->hash & (size - 1)] = p;
            }
        }
        free(buckets);
        buckets = bigger;
        bucket_mask = size - 1;
    }
    n->next = buckets[n->hash & bucket_mask];
    buckets[n->hash & bucket_mask] = n;
    node_count++;
}

static id find(id obj, uint64_t hash)
{
    if (!buckets)
        return 0;
    for (struct node *n = buckets[hash & bucket_mask]; n; n = n->next) {
        if (n->hash != hash || n->obj == obj)
            continue;
        if (in_heap(n->obj) && (side_of(n->obj)->flags & SIDE_DYING))
            continue;
        if (equal(n->obj, obj))
            return n->obj;
    }
    return 0;
}

// Takes a new Value the caller owns, and returns the Value of that
// content, owned: the object itself, now frozen, or an equal one that
// was there before, in which case the new one is released.
id objex_value_intern(id obj)
{
    if (!obj || is_tagged(obj) || !in_heap(obj))
        return obj;
    struct side *st = side_of(obj);
    if (st->flags & SIDE_FROZEN)
        return obj;
    Class cls = chunk_of(obj)->cls;
    uint64_t hash = hash_of(obj, cls);
    id found = find(obj, hash);
    if (found) {
        objc_retain(found);
        objc_release(obj);
        return found;
    }
    struct node *n = malloc(sizeof *n);
    n->hash = hash;
    n->obj = obj;
    insert(n);
    map_put(&node_of, (uintptr_t)obj, (uintptr_t)n);
    st->flags |= SIDE_FROZEN;
    return obj;
}

// A Value the compiler laid out: it is the one of its content.
void objex_value_register(id obj)
{
    Class cls = objex_class_of(obj);
    struct node *n = malloc(sizeof *n);
    n->hash = hash_of(obj, cls);
    n->obj = obj;
    insert(n);
}

// A frozen Value is being deallocated.
void objex_value_gone(id obj)
{
    struct node *n = (struct node *)map_get(&node_of, (uintptr_t)obj);
    if (!n)
        return;
    map_remove(&node_of, (uintptr_t)obj);
    struct node **p = &buckets[n->hash & bucket_mask];
    while (*p != n)
        p = &(*p)->next;
    *p = n->next;
    node_count--;
    free(n);
}
