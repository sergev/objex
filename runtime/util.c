// Names made unique, a map of pointers, and faults.
#include <stdarg.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#include "runtime.h"

void objex_fault(const char *fmt, ...)
{
    va_list ap;
    va_start(ap, fmt);
    fflush(stdout);
    fprintf(stderr, "objex: ");
    vfprintf(stderr, fmt, ap);
    fprintf(stderr, "\n");
    va_end(ap);
    abort();
}

// ---- Names ----

static const char **names;
static size_t names_mask, names_count;

static size_t hash_string(const char *s)
{
    size_t h = 1469598103934665603u;
    for (; *s; s++)
        h = (h ^ (unsigned char)*s) * 1099511628211u;
    return h;
}

const char *objex_intern_find(const char *s)
{
    if (!names)
        return 0;
    for (size_t i = hash_string(s) & names_mask;; i = (i + 1) & names_mask) {
        if (!names[i])
            return 0;
        if (names[i] == s || !strcmp(names[i], s))
            return names[i];
    }
}

static void names_insert(const char *s)
{
    size_t i = hash_string(s) & names_mask;
    while (names[i])
        i = (i + 1) & names_mask;
    names[i] = s;
}

// The strings given here live as long as the program: they are the
// compiler's constants.
const char *objex_intern(const char *s)
{
    const char *found = objex_intern_find(s);
    if (found)
        return found;
    if ((names_count + 1) * 2 > names_mask + 1) {
        const char **old = names;
        size_t n = names ? names_mask + 1 : 0;
        names_mask = n ? n * 2 - 1 : 255;
        names = calloc(names_mask + 1, sizeof *names);
        for (size_t i = 0; i < n; i++)
            if (old[i])
                names_insert(old[i]);
        free(old);
    }
    names_insert(s);
    names_count++;
    return s;
}

// ---- Map ----

static size_t hash_key(uintptr_t k) { return (size_t)((k >> 3) * 0x9E3779B97F4A7C15u >> 20); }

uintptr_t map_get(struct map *m, uintptr_t key)
{
    if (!m->keys)
        return 0;
    for (size_t i = hash_key(key) & m->mask;; i = (i + 1) & m->mask) {
        if (m->keys[i] == key)
            return m->vals[i];
        if (!m->keys[i])
            return 0;
    }
}

static void map_insert(struct map *m, uintptr_t key, uintptr_t val)
{
    size_t i = hash_key(key) & m->mask;
    while (m->keys[i] && m->keys[i] != key)
        i = (i + 1) & m->mask;
    if (!m->keys[i])
        m->count++;
    m->keys[i] = key;
    m->vals[i] = val;
}

void map_put(struct map *m, uintptr_t key, uintptr_t val)
{
    if (!m->keys || (m->count + 1) * 2 > m->mask + 1) {
        uintptr_t *keys = m->keys, *vals = m->vals;
        size_t n = keys ? m->mask + 1 : 0;
        m->mask = n ? n * 2 - 1 : 63;
        m->keys = calloc(m->mask + 1, sizeof *m->keys);
        m->vals = calloc(m->mask + 1, sizeof *m->vals);
        m->count = 0;
        for (size_t i = 0; i < n; i++)
            if (keys[i])
                map_insert(m, keys[i], vals[i]);
        free(keys);
        free(vals);
    }
    map_insert(m, key, val);
}

// Removes key and moves the entries after it back, so that every entry
// stays reachable from its own slot.
void map_remove(struct map *m, uintptr_t key)
{
    if (!m->keys)
        return;
    size_t i = hash_key(key) & m->mask;
    while (m->keys[i] != key) {
        if (!m->keys[i])
            return;
        i = (i + 1) & m->mask;
    }
    m->count--;
    for (size_t j = i;;) {
        j = (j + 1) & m->mask;
        if (!m->keys[j])
            break;
        size_t home = hash_key(m->keys[j]) & m->mask;
        // Leave the entry if its home lies in the cyclic range (i, j].
        if (i <= j ? (home > i && home <= j) : (home > i || home <= j))
            continue;
        m->keys[i] = m->keys[j];
        m->vals[i] = m->vals[j];
        i = j;
    }
    m->keys[i] = 0;
    m->vals[i] = 0;
}
