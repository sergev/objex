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
