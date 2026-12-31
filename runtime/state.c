// Copies of an object's state: its row and its revision. A failed change
// is undone from one (docs/Semantics.md §9), and a world holds one for
// each object that differs in it (§12).
//
// A copy has its own references to the objects its strong ivars name. For
// a __weak ivar it holds the target and the target's birth, and it is the
// row's variable that the runtime knows of (weak.c). Memory that an ivar
// refers to by a C pointer is not copied.
#include <stdlib.h>
#include <string.h>

#include "runtime.h"

id objc_initWeak(id *slot, id obj);
void objc_destroyWeak(id *slot);

static uint64_t born_of(id obj)
{
    return obj && !is_tagged(obj) && in_heap(obj) && chunk_of(obj) ? side_of(obj)->born : 0;
}

// A class object has a revision but no row.
static struct class_info *layout_of(id obj)
{
    return in_heap(obj) ? info_of(chunk_of(obj)->cls) : 0;
}

struct saved *objex_save(id obj)
{
    struct class_info *info = layout_of(obj);
    uint32_t size = info ? info->size : 0, nweak = info ? info->nweak : 0;
    struct saved *s = malloc(sizeof *s + size + nweak * sizeof(uint64_t));
    s->rev = state_of(obj)->rev;
    s->size = size;
    if (!info)
        return s;
    memcpy(s->bytes, obj, size);
    for (uint32_t i = 0; i < info->nstrong; i++)
        objc_retain(*(id *)(s->bytes + info->strong[i]));
    uint64_t *born = (uint64_t *)(s->bytes + size);
    for (uint32_t i = 0; i < nweak; i++)
        born[i] = born_of(*(id *)(s->bytes + info->weak[i]));
    return s;
}

// Exchanges the object's state with the copy.
void objex_swap(id obj, struct saved *s)
{
    struct side *st = state_of(obj);
    uint64_t rev = st->rev;
    st->rev = s->rev;
    s->rev = rev;
    struct class_info *info = layout_of(obj);
    if (!info)
        return;
    char *row = obj;
    uint64_t *born = (uint64_t *)(s->bytes + s->size);
    // The row's weak variables are taken out of the runtime's books, and
    // entered again with their new targets if those still live.
    id was[info->nweak ? info->nweak : 1];
    for (uint32_t i = 0; i < info->nweak; i++) {
        id *slot = (id *)(row + info->weak[i]);
        was[i] = *slot;
        objc_destroyWeak(slot);
    }
    for (uint32_t i = 0; i < s->size; i++) {
        char c = row[i];
        row[i] = s->bytes[i];
        s->bytes[i] = c;
    }
    for (uint32_t i = 0; i < info->nweak; i++) {
        id *slot = (id *)(row + info->weak[i]);
        id target = *slot;
        *slot = 0;
        if (target && born_of(target) == born[i])
            objc_initWeak(slot, target);
        *(id *)(s->bytes + info->weak[i]) = was[i];
        born[i] = born_of(was[i]);
    }
}

void objex_discard(id obj, struct saved *s)
{
    struct class_info *info = layout_of(obj);
    if (info)
        for (uint32_t i = 0; i < info->nstrong; i++)
            objc_release(*(id *)(s->bytes + info->strong[i]));
    free(s);
}
