// Objects: rows in chunks, one class per chunk (docs/Semantics.md §4).
#include <stdlib.h>
#include <string.h>
#include <sys/mman.h>

#include "runtime.h"

uintptr_t objex_heap_base;
struct chunk **objex_chunks;
static size_t chunks_used;

void objex_init(void)
{
    if (objex_heap_base)
        return;
    // Address space only: pages get memory when they are first written.
    int flags = MAP_PRIVATE | MAP_ANONYMOUS | MAP_NORESERVE;
    void *heap = mmap(0, HEAP_SIZE, PROT_READ | PROT_WRITE, flags, -1, 0);
    void *table = mmap(0, (HEAP_SIZE >> CHUNK_BITS) * sizeof(struct chunk *),
                       PROT_READ | PROT_WRITE, flags, -1, 0);
    if (heap == MAP_FAILED || table == MAP_FAILED)
        objex_fault("cannot reserve the object heap");
    objex_heap_base = (uintptr_t)heap;
    objex_chunks = table;
}

static struct chunk *new_chunk(struct class_info *info)
{
    if (chunks_used == HEAP_SIZE >> CHUNK_BITS)
        objex_fault("the object heap is full");
    struct chunk *c = malloc(sizeof *c);
    c->cls = info->cls;
    c->base = (char *)objex_heap_base + chunks_used * CHUNK_SIZE;
    c->stride = info->stride;
    c->nrows = CHUNK_SIZE / info->stride;
    c->used = 0;
    c->side = calloc(c->nrows, sizeof *c->side);
    c->next = info->chunk;
    objex_chunks[chunks_used++] = c;
    info->chunk = c;
    return c;
}

id objex_alloc(Class cls)
{
    objex_init();
    struct class_info *info = info_of(cls);
    if (!info || info->meta)
        objex_fault("alloc: not a class");
    if (!info->realized)
        objex_realize(cls);
    if (info->stride > CHUNK_SIZE)
        objex_fault("alloc: instances of %s are too large (%u bytes)", cls->name, info->size);
    char *row = info->free;
    if (row) {
        info->free = *(void **)row;
    } else {
        struct chunk *c = info->chunk;
        if (!c || c->used == c->nrows)
            c = new_chunk(info);
        row = c->base + (size_t)c->used++ * c->stride;
    }
    memset(row, 0, info->stride);
    struct side *s = side_of(row);
    s->rc = 1;
    s->flags = 0;
    s->rev = s->born = ++objex_stamp;
    objex_members_changed(cls);
    return row;
}

void objex_free_row(id obj)
{
    struct class_info *info = info_of(chunk_of(obj)->cls);
    struct side *s = side_of(obj);
    objex_members_changed(info->cls);
    s->rc = 0;
    s->flags = 0;
    s->rev = s->born = 0;
    *(void **)obj = info->free;
    info->free = obj;
}
