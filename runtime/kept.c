// Questions and changes (docs/Semantics.md §5-§10).
//
// Every message comes through objex_dispatch. A question may be
// remembered: its answer is kept in an entry with what it consulted. A
// change makes its receiver dirty; when the moment ends, dirty objects get
// new revisions, and the keepers that consulted them run again.
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#include "runtime.h"

// The argument registers of a call, as objc_msgSend saves them, and the
// result registers after it (msgsend_aarch64.S).
struct image {
    uint64_t x[9]; // x0-x8
    uint64_t pad;
    unsigned __int128 q[8];
};

id objex_run(IMP imp, struct image *image, const void *stack, size_t bytes); // frame.m
id objex_run_block(id block);
void *objc_autoreleasePoolPush(void);
void objc_autoreleasePoolPop(void *token);

uint64_t objex_stamp;
static uint64_t epoch = 1; // goes up when an object changes or dies; an answer found
                           // true in the present epoch needs no further check

// Counted for the tests.
struct objex_counters {
    long ran;     // remembered questions whose method ran
    long reused;  // answers given without running the method
    long cutoff;  // methods that ran and gave the answer they gave before
    long kept;    // keeper runs
} objex_counters;

// ---- What a method is ----

enum { KIND_PLAIN, KIND_CONSTRUCTOR, KIND_CHANGE, KIND_QUESTION };
enum { ARG_INT, ARG_OBJ, ARG_FP, ARG_PTR };
enum { RET_OTHER, RET_VOID, RET_INT, RET_OBJ, RET_FP, RET_REGS, RET_MEM };
enum { MAX_ARGS = 14, MAX_INT = 6, MAX_FP = 8 };

struct arg {
    uint8_t cls, size;
};

struct method_info {
    const char *name;
    uint8_t kind;
    uint8_t callable;     // the runtime can call it: it knows where the arguments are
    uint8_t rememberable; // and can compare them, and keep the result
    uint8_t ret;
    uint32_t ret_size;
    uint8_t argc, nint, nfp, nstack;
    struct arg args[MAX_ARGS];
};

// The size of a type from its encoding (docs/ObjC_Runtime.md §5.8).
struct type {
    size_t size, align;
    int scalars;
    char fp; // 'f' or 'd' if every scalar in it is one; 'x' if mixed
};

static const char *skip_qualifiers(const char *t)
{
    while (*t && strchr("rnNoORV", *t))
        t++;
    return t;
}

static void scalar(struct type *out, size_t size, char fp)
{
    out->size = out->align = size;
    out->scalars = 1;
    out->fp = fp ? fp : 'x';
}

// Reads one type. Returns the text after it, or null if the type is one
// the runtime does not handle.
static const char *parse_type(const char *t, struct type *out)
{
    t = skip_qualifiers(t);
    memset(out, 0, sizeof *out);
    char c = *t++;
    switch (c) {
    case 'c': case 'C': case 'B': scalar(out, 1, 0); return t;
    case 's': case 'S': scalar(out, 2, 0); return t;
    case 'i': case 'I': scalar(out, 4, 0); return t;
    case 'l': case 'L': case 'q': case 'Q': scalar(out, 8, 0); return t;
    case 'f': scalar(out, 4, 'f'); return t;
    case 'd': scalar(out, 8, 'd'); return t;
    case '*': case '#': case ':': scalar(out, 8, 0); return t;
    case 'v': return t;
    case '@':
        scalar(out, 8, 0);
        if (*t == '"') {
            t = strchr(t + 1, '"');
            return t ? t + 1 : 0;
        }
        if (*t == '?') {
            t++;
            if (*t == '<') { // a block's signature
                int depth = 0;
                do {
                    if (*t == '<') depth++;
                    if (*t == '>') depth--;
                    if (!*t) return 0;
                    t++;
                } while (depth);
            }
        }
        return t;
    case '^': {
        // The pointee may be anything, an incomplete struct too.
        struct type pointee;
        scalar(out, 8, 0);
        if (*t == '?')
            return t + 1;
        if (*t == '{' || *t == '(') {
            char open = *t, close = open == '{' ? '}' : ')';
            int depth = 0;
            do {
                if (*t == open) depth++;
                if (*t == close) depth--;
                if (!*t) return 0;
                t++;
            } while (depth);
            return t;
        }
        return parse_type(t, &pointee);
    }
    case '[': {
        size_t n = strtoul(t, (char **)&t, 10);
        struct type elem;
        t = parse_type(t, &elem);
        if (!t || *t != ']')
            return 0;
        out->size = n * elem.size;
        out->align = elem.align;
        out->scalars = n * elem.scalars;
        out->fp = elem.fp;
        return t + 1;
    }
    case '{': case '(': {
        char close = c == '{' ? '}' : ')';
        while (*t && *t != '=' && *t != close)
            t++;
        if (*t != '=')
            return 0; // no fields given
        t++;
        size_t size = 0, align = 1;
        while (*t && *t != close) {
            if (*t == '"') { // a field name, in the extended form
                t = strchr(t + 1, '"');
                if (!t) return 0;
                t++;
            }
            struct type f;
            t = parse_type(t, &f);
            if (!t || !f.align)
                return 0;
            if (c == '{') {
                size = (size + f.align - 1) & ~(f.align - 1);
                size += f.size;
            } else if (f.size > size) {
                size = f.size;
            }
            if (f.align > align)
                align = f.align;
            out->scalars += f.scalars;
            if (!out->fp)
                out->fp = f.fp;
            else if (out->fp != f.fp)
                out->fp = 'x';
        }
        if (*t != close)
            return 0;
        if (c == '(')
            out->fp = 'x';
        out->size = (size + align - 1) & ~(align - 1);
        out->align = align;
        return t + 1;
    }
    default:
        return 0; // bitfields, complex, long double, 128-bit integers
    }
}

static const char *skip_digits(const char *t)
{
    if (*t == '+' || *t == '-')
        t++;
    while (*t >= '0' && *t <= '9')
        t++;
    return t;
}

// The method families that make objects (docs/ObjC_Runtime.md §7.2).
static int in_family(const char *name, const char *family)
{
    while (*name == '_')
        name++;
    size_t n = strlen(family);
    if (strncmp(name, family, n))
        return 0;
    char c = name[n];
    return !(c >= 'a' && c <= 'z');
}

static int is_constructor(const char *name)
{
    return in_family(name, "alloc") || in_family(name, "new") || in_family(name, "copy") ||
           in_family(name, "mutableCopy") || in_family(name, "init");
}

struct objc_property {
    const char *name, *attributes, *type;
    SEL getter, setter;
};

struct objc_property_list {
    int32_t count, size;
    struct objc_property_list *next;
    struct objc_property list[];
};

// Whether the method is the getter the compiler wrote for a property with
// an ivar: it only reads the ivar.
static int is_plain_getter(Class owner, const char *name)
{
    for (struct objc_property_list *l = owner->properties; l; l = l->next)
        for (int i = 0; i < l->count; i++)
            if (l->list[i].getter && l->list[i].getter->name == name &&
                strstr(l->list[i].attributes, ",V"))
                return 1;
    return 0;
}

// The classes whose methods are the language's own machinery, not
// questions about a program's state.
static int is_machinery(Class owner)
{
    static const char *const names[] = {"Object", "World", "Keeper", "Fault", "Protocol", 0};
    for (int i = 0; names[i]; i++)
        if (!strcmp(owner->name, names[i]))
            return 1;
    Class cls = objex_class_named(owner->name); // the class, if owner is a metaclass
    return cls && objex_is_value(cls);
}

static struct map described; // struct objc_method * -> struct method_info *

struct method_info *objex_describe(Class owner, struct objc_method *method)
{
    struct method_info *m = (struct method_info *)map_get(&described, (uintptr_t)method);
    if (m)
        return m;
    m = calloc(1, sizeof *m);
    map_put(&described, (uintptr_t)method, (uintptr_t)m);
    m->name = method->sel->name;

    const char *t = skip_qualifiers(method->types);
    struct type ret;
    char first = *t;
    t = parse_type(t, &ret);
    if (!t)
        m->ret = RET_OTHER;
    else if (first == 'v')
        m->ret = RET_VOID;
    else if (first == '@' || first == '#')
        m->ret = RET_OBJ;
    else if (first == 'f' || first == 'd')
        m->ret = RET_FP;
    else if (first == '{' || first == '(') {
        // In registers: up to 16 bytes, or up to four floats or doubles.
        int hfa = (ret.fp == 'f' || ret.fp == 'd') && ret.scalars <= 4;
        m->ret = ret.size <= 16 || hfa ? RET_REGS : RET_MEM;
    } else if (first == '[')
        m->ret = RET_OTHER;
    else
        m->ret = RET_INT;
    m->ret_size = ret.size;

    // The arguments after self and _cmd, and where the call has them.
    m->callable = t != 0;
    for (int i = 0; t && *(t = skip_digits(t)); i++) {
        t = skip_qualifiers(t);
        char c = *t;
        struct type a;
        t = parse_type(t, &a);
        if (i < 2)
            continue;
        struct arg arg = {ARG_INT, a.size};
        if (!t || m->argc == MAX_ARGS || c == '{' || c == '(' || c == '[') {
            m->callable = 0;
            break;
        }
        if (c == '@' || c == '#')
            arg.cls = ARG_OBJ;
        else if (c == 'f' || c == 'd')
            arg.cls = ARG_FP;
        else if (c == '*' || c == '^')
            arg.cls = ARG_PTR;
        if (arg.cls == ARG_FP) {
            if (m->nfp < MAX_FP) m->nfp++; else m->nstack++;
        } else {
            if (m->nint < MAX_INT) m->nint++; else m->nstack++;
        }
        m->args[m->argc++] = arg;
    }
    if (!t)
        m->callable = 0;

    if (is_machinery(owner))
        m->kind = KIND_PLAIN;
    else if (is_constructor(m->name))
        m->kind = KIND_CONSTRUCTOR;
    else if (first == 'v')
        m->kind = KIND_CHANGE;
    else
        m->kind = KIND_QUESTION;

    if (m->kind == KIND_QUESTION && m->callable && !m->nstack && m->ret != RET_OTHER &&
        !is_plain_getter(owner, m->name)) {
        m->rememberable = 1;
        for (int i = 0; i < m->argc; i++)
            if (m->args[i].cls == ARG_PTR)
                m->rememberable = 0;
    }
    return m;
}

// ---- Answers ----

// What an answer consulted: an object in a revision, or another answer.
struct dep {
    uintptr_t target; // an object, or an entry with bit 0 set
    uint64_t stamp;   // the revision, or the entry's changed_at
};

struct deps {
    struct dep *list;
    uint32_t count, cap;
};

// What identifies a question. Unused words are zero, so that keys compare
// as memory.
struct key {
    id receiver;
    uint64_t receiver_born;
    const char *name;
    uint64_t ints[MAX_INT]; // integers and pointers, as the method gets them
    uint64_t born[MAX_INT]; // for an object: its birth, which tells it from a later
                            // object at the same address
    uint64_t fps[MAX_FP];
};

enum { STATE_NONE, STATE_DONE, STATE_FAILED, STATE_COMPUTING, STATE_DEAD };

struct entry {
    struct key key;
    struct entry *next;      // in the table's bucket
    struct entry *neighbour; // the next entry about the same receiver
    uint32_t refs;           // the table, and each dep that names the entry
    uint8_t state;
    struct method_info *m;
    IMP imp;
    SEL op;
    uint64_t x[2];             // the answer: the result registers,
    unsigned __int128 q[4];
    void *mem;                 // or the struct returned in memory,
    id exception;              // or what the method threw
    uint64_t changed_at;       // the stamp of the last different answer
    uint64_t verified_at;      // the epoch in which the answer was last found true
    struct deps deps;
};

static struct entry **table;
static size_t table_mask, table_count;
static struct map by_receiver; // receiver -> its first entry

static size_t hash_key(const struct key *k)
{
    const uint64_t *w = (const uint64_t *)k;
    size_t h = 1469598103934665603u;
    for (size_t i = 0; i < sizeof *k / sizeof *w; i++)
        h = (h ^ w[i]) * 1099511628211u;
    return h ^ h >> 29;
}

static struct entry *find_entry(const struct key *k, int create)
{
    size_t h = hash_key(k);
    if (table)
        for (struct entry *e = table[h & table_mask]; e; e = e->next)
            if (!memcmp(&e->key, k, sizeof *k))
                return e;
    if (!create)
        return 0;
    if (table_count >= table_mask) {
        size_t n = table ? (table_mask + 1) * 2 : 1024;
        struct entry **bigger = calloc(n, sizeof *bigger);
        for (size_t i = 0; table && i <= table_mask; i++) {
            for (struct entry *e = table[i], *next; e; e = next) {
                next = e->next;
                size_t slot = hash_key(&e->key) & (n - 1);
                e->next = bigger[slot];
                bigger[slot] = e;
            }
        }
        free(table);
        table = bigger;
        table_mask = n - 1;
    }
    struct entry *e = calloc(1, sizeof *e);
    e->key = *k;
    e->refs = 1;
    e->next = table[h & table_mask];
    table[h & table_mask] = e;
    table_count++;
    struct side *st = state_of(k->receiver);
    if (in_heap(k->receiver)) {
        e->neighbour = (struct entry *)map_get(&by_receiver, (uintptr_t)k->receiver);
        map_put(&by_receiver, (uintptr_t)k->receiver, (uintptr_t)e);
        st->flags |= SIDE_ASKED;
    }
    return e;
}

static void entry_unref(struct entry *e)
{
    if (--e->refs == 0)
        free(e);
}

static void drop_deps(struct deps *d)
{
    for (uint32_t i = 0; i < d->count; i++)
        if (d->list[i].target & 1)
            entry_unref((struct entry *)(d->list[i].target & ~(uintptr_t)1));
    free(d->list);
    memset(d, 0, sizeof *d);
}

static void drop_answer(struct entry *e)
{
    if (e->state == STATE_DONE && e->m->ret == RET_OBJ)
        objc_release((id)e->x[0]);
    if (e->state == STATE_FAILED)
        objc_release(e->exception);
    e->exception = 0;
}

// An object that answers consulted is being deallocated: they are to be
// checked again.
void objex_died(void) { epoch++; }

// The receiver is being deallocated: its answers go with it. An entry
// that other answers still name stays in memory, marked dead.
void objex_forget(id obj)
{
    struct entry *e = (struct entry *)map_get(&by_receiver, (uintptr_t)obj);
    map_remove(&by_receiver, (uintptr_t)obj);
    while (e) {
        struct entry *next = e->neighbour;
        struct entry **p = &table[hash_key(&e->key) & table_mask];
        while (*p != e)
            p = &(*p)->next;
        *p = e->next;
        table_count--;
        if (e->state != STATE_COMPUTING) {
            drop_answer(e);
            e->state = STATE_DEAD;
        }
        e->changed_at = ++objex_stamp;
        free(e->mem);
        e->mem = 0;
        drop_deps(&e->deps);
        entry_unref(e);
        e = next;
    }
}

// ---- Frames ----

// A question being answered, or a keeper running: what records
// dependencies.
enum { FRAME_QUESTION, FRAME_KEEPER };

struct frame {
    struct frame *parent;
    int kind;
    uint64_t start; // objects born after this are the frame's own
    int tainted;    // consulted an object that has no revision
    struct deps deps;
};

static struct frame *top;

static void add_dep(struct frame *f, uintptr_t target, uint64_t stamp)
{
    struct deps *d = &f->deps;
    if (d->count && d->list[d->count - 1].target == target) {
        d->list[d->count - 1].stamp = stamp;
        return;
    }
    if (d->count == d->cap) {
        d->cap = d->cap ? d->cap * 2 : 8;
        d->list = realloc(d->list, d->cap * sizeof *d->list);
    }
    d->list[d->count].target = target;
    d->list[d->count++].stamp = stamp;
}

// The frame consulted an object.
static void consult(struct frame *f, id obj, struct side *st)
{
    if (!f)
        return;
    if (st->flags & SIDE_DIRTY) {
        f->tainted = 1;
        return;
    }
    if (in_heap(obj) && st->born > f->start)
        return; // made by the frame itself: its state follows from the rest
    st->flags |= SIDE_SEEN;
    add_dep(f, (uintptr_t)obj, st->rev);
}

// A read of a __weak variable inside a question or a keeper: what it gives
// depends on the object being alive (docs/Semantics.md §6).
void objex_consult(id obj)
{
    struct side *st = top && obj ? state_of(obj) : 0;
    if (st)
        consult(top, obj, st);
}

// The frame used an answer.
static void consult_entry(struct frame *f, struct entry *e)
{
    if (!f)
        return;
    struct deps *d = &f->deps;
    if (d->count && d->list[d->count - 1].target == ((uintptr_t)e | 1)) {
        d->list[d->count - 1].stamp = e->changed_at;
        return;
    }
    e->refs++;
    add_dep(f, (uintptr_t)e | 1, e->changed_at);
}

// Leaves one dep for each target, in the order of first use, with the
// stamp of the last use: the frame's own objects may have changed between.
static void compact(struct deps *d)
{
    if (d->count < 2)
        return;
    struct map seen = {0};
    uint32_t n = 0;
    for (uint32_t i = 0; i < d->count; i++) {
        uintptr_t at = map_get(&seen, d->list[i].target);
        if (at) {
            d->list[at - 1].stamp = d->list[i].stamp;
            if (d->list[i].target & 1)
                entry_unref((struct entry *)(d->list[i].target & ~(uintptr_t)1));
        } else {
            d->list[n] = d->list[i];
            map_put(&seen, d->list[i].target, ++n);
        }
    }
    d->count = n;
    free(seen.keys);
    free(seen.vals);
}

// ---- Asking ----

static int valid(struct entry *e);
static int replay(struct entry *e);

static int deps_current(struct deps *d)
{
    for (uint32_t i = 0; i < d->count; i++) {
        struct dep *dep = &d->list[i];
        if (dep->target & 1) {
            struct entry *e = (struct entry *)(dep->target & ~(uintptr_t)1);
            // An answer that is no longer true is worked out again: it may
            // come out the same, and then nothing above it has changed.
            if (!valid(e) && !replay(e))
                return 0;
            if (e->changed_at != dep->stamp)
                return 0;
        } else {
            struct side *st = state_of((id)dep->target);
            if (!st || (st->flags & SIDE_DIRTY) || st->rev != dep->stamp)
                return 0;
        }
    }
    return 1;
}

static int valid(struct entry *e)
{
    if (e->state != STATE_DONE && e->state != STATE_FAILED)
        return 0;
    if (e->verified_at == epoch)
        return 1;
    if (!deps_current(&e->deps))
        return 0;
    e->verified_at = epoch;
    return 1;
}

static uint64_t mask(uint64_t v, unsigned size)
{
    return size >= 8 ? v : v & (((uint64_t)1 << size * 8) - 1);
}

static uint64_t born_of(id obj)
{
    return obj && !is_tagged(obj) && in_heap(obj) && chunk_of(obj) ? side_of(obj)->born : 0;
}

static void make_key(struct key *k, struct method_info *m, const struct image *img)
{
    memset(k, 0, sizeof *k);
    k->receiver = (id)img->x[0];
    k->receiver_born = born_of(k->receiver);
    k->name = m->name;
    int ni = 0, nf = 0;
    for (int i = 0; i < m->argc; i++) {
        struct arg a = m->args[i];
        if (a.cls == ARG_FP) {
            k->fps[nf] = mask((uint64_t)img->q[nf], a.size);
            nf++;
        } else {
            k->ints[ni] = mask(img->x[2 + ni], a.size);
            if (a.cls == ARG_OBJ)
                k->born[ni] = born_of((id)k->ints[ni]);
            ni++;
        }
    }
}

static int same_answer(struct entry *e, const struct image *img, void *mem)
{
    struct method_info *m = e->m;
    switch (m->ret) {
    case RET_INT:
        return mask(e->x[0], m->ret_size) == mask(img->x[0], m->ret_size);
    case RET_FP:
        return mask((uint64_t)e->q[0], m->ret_size) == mask((uint64_t)img->q[0], m->ret_size);
    case RET_OBJ: {
        id a = (id)e->x[0], b = (id)img->x[0];
        if (a == b)
            return 1;
        if (!a || !b)
            return 0;
        // Values are equal by content (docs/Semantics.md §11).
        Class ca = objex_class_of(a);
        if (!objex_is_value(ca) || !objex_is_value(objex_class_of(b)))
            return 0;
        SEL sel = objex_sel("isEqual:");
        IMP imp = objex_class_lookup(ca, sel);
        return imp && ((signed char (*)(id, SEL, id))imp)(a, sel, b);
    }
    case RET_REGS:
        return e->x[0] == img->x[0] && e->x[1] == img->x[1] &&
               !memcmp(e->q, img->q, sizeof e->q);
    case RET_MEM:
        return !memcmp(e->mem, mem, m->ret_size);
    default:
        return 0;
    }
}

// Runs the method of an entry with the arguments of the image, records
// what it consults, and keeps the answer. If the method threw, returns the
// exception: the entry's own if the failure was kept, else one the caller
// must release (kept is then 0).
static id compute(struct entry *e, struct image *img, int *kept)
{
    struct frame f = {.parent = top, .kind = FRAME_QUESTION, .start = objex_stamp};
    uint8_t before = e->state;
    void *mem = (void *)img->x[8];
    consult(&f, e->key.receiver, state_of(e->key.receiver));
    e->state = STATE_COMPUTING;
    top = &f;
    objex_counters.ran++;
    id thrown = objex_run(e->imp, img, 0, 0);
    top = f.parent;

    if (e->state == STATE_DEAD || f.tainted || e->state != STATE_COMPUTING) {
        // The receiver died on the way, or the answer consulted an object
        // in the middle of a change: it is given, not kept.
        if (e->state == STATE_COMPUTING)
            e->state = before;
        drop_deps(&f.deps);
        if (top && f.tainted)
            top->tainted = 1;
        *kept = 0;
        return thrown;
    }

    int had = before == STATE_DONE || before == STATE_FAILED;
    int same = had && !thrown && before == STATE_DONE && same_answer(e, img, mem);
    if (same) {
        objex_counters.cutoff++;
        if (e->m->ret == RET_OBJ) {
            // Keep the answer given before: those who have it stay right.
            img->x[0] = e->x[0];
        }
    } else {
        e->state = before;
        drop_answer(e);
        e->changed_at = ++objex_stamp;
        if (thrown) {
            e->exception = thrown;
        } else {
            e->x[0] = img->x[0];
            e->x[1] = img->x[1];
            memcpy(e->q, img->q, sizeof e->q);
            if (e->m->ret == RET_OBJ)
                objc_retain((id)e->x[0]);
            if (e->m->ret == RET_MEM) {
                if (!e->mem)
                    e->mem = malloc(e->m->ret_size);
                memcpy(e->mem, mem, e->m->ret_size);
            }
        }
    }
    e->state = thrown ? STATE_FAILED : STATE_DONE;
    drop_deps(&e->deps);
    compact(&f.deps);
    e->deps = f.deps;
    e->verified_at = epoch;
    *kept = 1;
    return thrown;
}

static void load_answer(struct entry *e, struct image *img)
{
    img->x[0] = e->x[0];
    img->x[1] = e->x[1];
    memcpy(img->q, e->q, sizeof e->q);
    if (e->m->ret == RET_MEM)
        memcpy((void *)img->x[8], e->mem, e->m->ret_size);
}

// Works an answer out again with the arguments it was first asked with.
// Returns 0 if that cannot be done: the receiver or an argument is gone.
static int replay(struct entry *e)
{
    if (e->state != STATE_DONE && e->state != STATE_FAILED)
        return 0;
    struct key *k = &e->key;
    struct side *st = state_of(k->receiver);
    if (born_of(k->receiver) != k->receiver_born || !st || (st->flags & (SIDE_DIRTY | SIDE_DYING)))
        return 0;
    struct image img = {0};
    img.x[0] = (uint64_t)k->receiver;
    img.x[1] = (uint64_t)e->op;
    int ni = 0, nf = 0;
    for (int i = 0; i < e->m->argc; i++) {
        struct arg a = e->m->args[i];
        if (a.cls == ARG_FP) {
            img.q[nf] = k->fps[nf];
            nf++;
        } else {
            if (a.cls == ARG_OBJ && born_of((id)k->ints[ni]) != k->born[ni])
                return 0;
            img.x[2 + ni] = k->ints[ni];
            ni++;
        }
    }
    void *mem = e->m->ret == RET_MEM ? malloc(e->m->ret_size) : 0;
    img.x[8] = (uint64_t)mem;
    int kept;
    id thrown = compute(e, &img, &kept);
    free(mem);
    if (thrown && !kept)
        objc_release(thrown);
    return kept;
}

static char sign_of(id receiver)
{
    struct class_info *info = info_of(objex_class_of(receiver));
    return info && info->meta ? '+' : '-';
}

static const char *class_name_of(id receiver)
{
    struct class_info *info = info_of(objex_class_of(receiver));
    return info && info->meta ? ((Class)receiver)->name : objex_class_of(receiver)->name;
}

// A remembered question: gives the answer in the image.
static void ask(struct image *img, struct method_info *m, IMP imp)
{
    struct key k;
    make_key(&k, m, img);
    struct entry *e = find_entry(&k, 1);
    e->m = m;
    e->imp = imp;
    e->op = (SEL)img->x[1];
    if (e->state == STATE_COMPUTING)
        objex_throw_fault("a question asks itself: %c[%s %s]", sign_of(k.receiver),
                          class_name_of(k.receiver), m->name);
    int kept = 1;
    id thrown;
    if (valid(e)) {
        objex_counters.reused++;
        thrown = e->state == STATE_FAILED ? e->exception : 0;
        if (!thrown)
            load_answer(e, img);
    } else {
        e->refs++; // the receiver may die while its method runs
        thrown = compute(e, img, &kept);
        int dead = e->state == STATE_DEAD;
        entry_unref(e);
        if (dead)
            e = 0;
    }
    if (kept && e)
        consult_entry(top, e);
    if (thrown) {
        if (kept)
            objex_throw(thrown);
        objex_throw_owned(thrown);
    }
}

// ---- Moments ----

static int moment_depth;   // open moments, one inside another
static uintptr_t lazy_sp;  // see change()
static int in_keeper_pass;

static id *dirty;
static size_t dirty_count, dirty_cap;

static void make_dirty(id obj, struct side *st)
{
    if (st->flags & (SIDE_DIRTY | SIDE_DYING))
        return;
    st->flags |= SIDE_DIRTY;
    epoch++; // answers that consulted it are to be checked again
    if (dirty_count == dirty_cap) {
        dirty_cap = dirty_cap ? dirty_cap * 2 : 64;
        dirty = realloc(dirty, dirty_cap * sizeof *dirty);
    }
    // Kept alive until the moment ends, when it gets its revision.
    dirty[dirty_count++] = objc_retain(obj);
}

// Gives every dirty object a new revision.
static void commit(void)
{
    while (dirty_count) {
        id *list = dirty;
        size_t n = dirty_count;
        dirty = 0;
        dirty_count = dirty_cap = 0;
        epoch++;
        for (size_t i = 0; i < n; i++) {
            struct side *st = state_of(list[i]);
            st->flags &= ~SIDE_DIRTY;
            st->rev = ++objex_stamp;
        }
        // A release may end an object, whose dealloc may change others.
        for (size_t i = 0; i < n; i++)
            objc_release(list[i]);
        free(list);
    }
}

static void run_keepers(void);

void objex_moment_begin(void) { moment_depth++; }

void objex_moment_end(void)
{
    if (--moment_depth > 0)
        return;
    commit();
    if (!in_keeper_pass)
        run_keepers();
}

// A change whose arguments the runtime cannot copy is not called from a
// frame of the runtime: its moment ends when the stack is seen to be back
// above the send.
void objex_moment_poll(void *sp)
{
    if (lazy_sp && (uintptr_t)sp >= lazy_sp) {
        lazy_sp = 0;
        objex_moment_end();
    }
}

// ---- Keepers ----

struct keeper {
    id block;
    struct deps deps;
    uint64_t verified_at;
    int stopped, running;
    struct keeper *next;
};

static struct keeper *keepers;

// Runs a keeper's block as a moment of its own. Returns what it threw.
static id run_keeper(struct keeper *k)
{
    struct frame f = {.parent = top, .kind = FRAME_KEEPER, .start = objex_stamp};
    objex_counters.kept++;
    k->running = 1;
    void *pool = objc_autoreleasePoolPush();
    top = &f;
    id thrown = objex_run_block(k->block);
    top = f.parent;
    drop_deps(&k->deps);
    compact(&f.deps);
    k->deps = f.deps;
    // A keeper that consulted a dirty object, one it changed itself
    // perhaps, has to run again.
    k->verified_at = f.tainted ? 0 : epoch;
    k->running = 0;
    objc_autoreleasePoolPop(pool);
    return thrown;
}

static void free_keeper(struct keeper *k)
{
    drop_deps(&k->deps);
    _Block_release(k->block);
    free(k);
}

static void run_keepers(void)
{
    in_keeper_pass = 1;
    id thrown = 0;
    for (int round = 0; !thrown; round++) {
        int ran = 0;
        for (struct keeper *k = keepers; k && !thrown; k = k->next) {
            if (k->stopped || k->running)
                continue;
            if (k->verified_at == epoch)
                continue;
            if (k->verified_at && deps_current(&k->deps)) {
                k->verified_at = epoch;
                continue;
            }
            thrown = run_keeper(k);
            ran = 1;
        }
        if (!ran)
            break;
        if (round == 100 && !thrown) {
            // The keepers that are still not true are stopped, or every
            // later moment would end the same way.
            for (struct keeper *k = keepers; k; k = k->next)
                if (k->verified_at != epoch)
                    k->stopped = 1;
            in_keeper_pass = 0;
            objex_throw_fault("keepers go on waking each other");
        }
    }
    // Stopped keepers leave the list here, where nothing walks it.
    for (struct keeper **p = &keepers; *p;) {
        struct keeper *k = *p;
        if (k->stopped && !k->running) {
            *p = k->next;
            free_keeper(k);
        } else {
            p = &k->next;
        }
    }
    in_keeper_pass = 0;
    if (thrown)
        objex_throw_owned(thrown);
}

// The library's [World keep:]: runs the block now, and again after every
// moment that changed what it consulted.
void *objex_keep(id block)
{
    if (top && top->kind == FRAME_QUESTION)
        objex_throw_fault("a keeper made inside a question");
    struct keeper *k = calloc(1, sizeof *k);
    k->block = _Block_copy(block);
    // At the end, so that keepers run in the order they were made.
    struct keeper **p = &keepers;
    while (*p)
        p = &(*p)->next;
    *p = k;
    id thrown = run_keeper(k);
    if (thrown)
        objex_throw_owned(thrown);
    return k;
}

void objex_keeper_stop(void *keeper)
{
    struct keeper *k = keeper;
    k->stopped = 1;
    if (in_keeper_pass || k->running)
        return;
    for (struct keeper **p = &keepers; *p; p = &(*p)->next) {
        if (*p == k) {
            *p = k->next;
            free_keeper(k);
            return;
        }
    }
}

// ---- Dispatch ----

// A change: makes the receiver dirty and jumps to the method, or, when
// no moment is open, calls the method as a moment of its own.
static IMP change(struct image *img, void *sp, struct side *st, struct method_info *m, IMP imp)
{
    id receiver = (id)img->x[0];
    if (st->flags & SIDE_DYING)
        return imp;
    if (top && top->kind == FRAME_QUESTION) {
        if (!in_heap(receiver) || st->born <= top->start)
            objex_throw_fault("a change inside a question: %c[%s %s]", sign_of(receiver),
                              class_name_of(receiver), m->name);
        // The question's own object. If an answer already consulted it,
        // that answer is no longer true.
        if (st->flags & SIDE_SEEN) {
            st->flags &= ~SIDE_SEEN;
            st->rev = ++objex_stamp;
            epoch++;
        }
        return imp;
    }
    make_dirty(receiver, st);
    if (moment_depth > 0)
        return imp;
    if (!m->callable) {
        lazy_sp = (uintptr_t)sp;
        objex_moment_begin();
        return imp;
    }
    void *pool = objc_autoreleasePoolPush();
    id thrown = objex_run(imp, img, sp, m->nstack * 8);
    objc_autoreleasePoolPop(pool);
    if (thrown)
        objex_throw_owned(thrown);
    return 0;
}

// Called by objc_msgSend with a non-nil receiver. Returns the method to
// jump to, or null when the result is already in the image.
IMP objex_dispatch(struct image *img, void *sp)
{
    id receiver = (id)img->x[0];
    if (lazy_sp)
        objex_moment_poll(sp);
    const struct cache_entry *found = objex_lookup(receiver, (SEL)img->x[1]);
    IMP imp = found->imp;
    struct method_info *m = found->m;
    if (m->kind == KIND_PLAIN || m->kind == KIND_CONSTRUCTOR)
        return imp;
    struct side *st = state_of(receiver);
    if (!st)
        return imp; // an object that cannot change
    if (in_heap(receiver) && objex_is_value(chunk_of(receiver)->cls))
        return imp;
    if (m->kind == KIND_CHANGE)
        return change(img, sp, st, m, imp);

    // A question.
    if (!m->rememberable || (st->flags & (SIDE_DIRTY | SIDE_DYING))) {
        consult(top, receiver, st);
        return imp;
    }
    ask(img, m, imp);
    return 0;
}
