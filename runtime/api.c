// What the library (lib/) asks of the runtime, besides the functions the
// compiler calls.
#include <stdlib.h>
#include <string.h>

#include "runtime.h"

const char *objex_class_name(Class cls) { return cls->name; }

// The superclass as the program sees it: a root class has none, though
// its class object inherits the root's instance methods.
Class objex_superclass(Class cls)
{
    struct class_info *info = info_of(cls);
    if (info && info->meta && cls->super_class && !info_of(cls->super_class)->meta)
        return 0;
    return cls->super_class;
}

static int protocol_has(struct objc_protocol *p, struct objc_protocol *want)
{
    if (p == want || !strcmp(p->name, want->name))
        return 1;
    for (struct objc_protocol_list *l = p->protocols; l; l = l->next)
        for (int64_t i = 0; i < l->count; i++)
            if (protocol_has(l->list[i], want))
                return 1;
    return 0;
}

int objex_conforms(Class cls, struct objc_protocol *want)
{
    for (; cls; cls = cls->super_class)
        for (struct objc_protocol_list *l = cls->protocols; l; l = l->next)
            for (int64_t i = 0; i < l->count; i++)
                if (protocol_has(l->list[i], want))
                    return 1;
    return 0;
}

const char *objex_protocol_name(struct objc_protocol *p) { return p->name; }

// The library's +[Object all]: the live instances of a class and of its
// subclasses (docs/Semantics.md §4), as an Array.
id objex_all(Class cls)
{
    struct class_info *want = info_of(cls);
    if (!want || want->meta)
        objex_fault("all: not a class");
    id *list = 0;
    size_t count = 0, cap = 0;
    for (uintptr_t i = 0;; i++) {
        struct chunk *c = objex_chunks[i];
        if (!c)
            break;
        if (!objex_class_kind_of(c->cls, cls))
            continue;
        for (uint32_t row = 0; row < c->used; row++) {
            struct side *s = &c->side[row];
            if (s->rc == 0 || (s->flags & SIDE_DYING))
                continue;
            if (count == cap) {
                cap = cap ? cap * 2 : 64;
                list = realloc(list, cap * sizeof *list);
            }
            list[count++] = c->base + (size_t)row * c->stride;
        }
    }
    objex_consult_members(cls);
    Class array = objex_class_named("NSArray");
    SEL sel = objex_sel("arrayWithObjects:count:");
    IMP imp = array ? objex_class_lookup(array->isa, sel) : 0;
    if (!imp)
        objex_fault("all: the library has no Array");
    id result = ((id (*)(id, SEL, id *, size_t))imp)(array, sel, list, count);
    free(list);
    return result;
}

// ---- The text of the strings the compiler makes (§5.7) ----

static struct map texts; // constant or small string -> UTF-8 text

// A small string: bits 0-2 are 4, bits 3-6 the length, then the
// characters, 7 bits each, from bit 57 down.
size_t objex_small_length(id s) { return ((uintptr_t)s >> 3) & 15; }

const char *objex_small_text(id s)
{
    char *text = (char *)map_get(&texts, (uintptr_t)s);
    if (!text) {
        size_t n = objex_small_length(s);
        text = malloc(n + 1);
        for (size_t i = 0; i < n; i++)
            text[i] = ((uintptr_t)s >> (57 - 7 * i)) & 0x7f;
        text[n] = 0;
        map_put(&texts, (uintptr_t)s, (uintptr_t)text);
    }
    return text;
}

// A constant string is ASCII, or UTF-16 that is converted once.
const char *objex_constant_text(struct objc_constant_string *s)
{
    if (!(s->flags & 2))
        return s->data;
    char *text = (char *)map_get(&texts, (uintptr_t)s);
    if (text)
        return text;
    const uint16_t *u = (const uint16_t *)s->data;
    text = malloc(s->length * 3 + 1);
    char *q = text;
    for (uint32_t i = 0; i < s->length; i++) {
        uint32_t c = u[i];
        if (c >= 0xd800 && c < 0xdc00 && i + 1 < s->length) {
            uint32_t low = u[i + 1];
            if (low >= 0xdc00 && low < 0xe000) {
                c = 0x10000 + ((c - 0xd800) << 10) + (low - 0xdc00);
                i++;
            }
        }
        if (c < 0x80) {
            *q++ = c;
        } else if (c < 0x800) {
            *q++ = 0xc0 | c >> 6;
            *q++ = 0x80 | (c & 0x3f);
        } else if (c < 0x10000) {
            *q++ = 0xe0 | c >> 12;
            *q++ = 0x80 | (c >> 6 & 0x3f);
            *q++ = 0x80 | (c & 0x3f);
        } else {
            *q++ = 0xf0 | c >> 18;
            *q++ = 0x80 | (c >> 12 & 0x3f);
            *q++ = 0x80 | (c >> 6 & 0x3f);
            *q++ = 0x80 | (c & 0x3f);
        }
    }
    *q = 0;
    map_put(&texts, (uintptr_t)s, (uintptr_t)text);
    return text;
}

// For tests and debugging: the reference count of a heap object.
long objex_retain_count(id obj)
{
    return obj && !is_tagged(obj) && in_heap(obj) ? (long)side_of(obj)->rc : -1;
}
