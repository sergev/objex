// __weak variables (docs/ObjC_Runtime.md §7.3). For each object that has
// any, the runtime keeps the addresses of the variables, and stores nil in
// them when the object dies.
#include <stdlib.h>

#include "runtime.h"

struct slots {
    id **at;
    size_t count, cap;
};

static struct map weak; // object -> struct slots *

static int mortal(id obj) { return obj && !is_tagged(obj) && in_heap(obj); }

static void forget(id *slot)
{
    id obj = *slot;
    if (!mortal(obj))
        return;
    struct slots *s = (struct slots *)map_get(&weak, (uintptr_t)obj);
    if (!s)
        return;
    for (size_t i = 0; i < s->count; i++) {
        if (s->at[i] == slot) {
            s->at[i] = s->at[--s->count];
            return;
        }
    }
}

id objc_storeWeak(id *slot, id obj)
{
    forget(slot);
    if (mortal(obj)) {
        struct side *side = side_of(obj);
        if (side->rc == 0 || (side->flags & SIDE_DYING)) {
            obj = 0;
        } else {
            struct slots *s = (struct slots *)map_get(&weak, (uintptr_t)obj);
            if (!s) {
                s = calloc(1, sizeof *s);
                map_put(&weak, (uintptr_t)obj, (uintptr_t)s);
                side->flags |= SIDE_WEAK;
            }
            if (s->count == s->cap) {
                s->cap = s->cap ? s->cap * 2 : 4;
                s->at = realloc(s->at, s->cap * sizeof *s->at);
            }
            s->at[s->count++] = slot;
        }
    }
    *slot = obj;
    return obj;
}

id objc_initWeak(id *slot, id obj)
{
    *slot = 0;
    return objc_storeWeak(slot, obj);
}

void objc_destroyWeak(id *slot)
{
    forget(slot);
    *slot = 0;
}

id objc_loadWeakRetained(id *slot)
{
    objex_consult(*slot);
    return objc_retain(*slot);
}

id objc_loadWeak(id *slot)
{
    objex_consult(*slot);
    return objc_autorelease(objc_retain(*slot));
}
void objc_copyWeak(id *dst, id *src) { objc_initWeak(dst, *src); }

void objc_moveWeak(id *dst, id *src)
{
    objc_initWeak(dst, *src);
    objc_destroyWeak(src);
}

void objex_weak_clear(id obj)
{
    struct side *side = side_of(obj);
    if (!(side->flags & SIDE_WEAK))
        return;
    struct slots *s = (struct slots *)map_get(&weak, (uintptr_t)obj);
    for (size_t i = 0; i < s->count; i++)
        *s->at[i] = 0;
    map_remove(&weak, (uintptr_t)obj);
    free(s->at);
    free(s);
    side->flags &= ~SIDE_WEAK;
}
