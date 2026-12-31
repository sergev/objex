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
    uint8_t plain_setter; // written by the compiler: it only stores an ivar
    uint8_t deferred;     // oneway void: runs after the open moment
    uint8_t init;         // of the init family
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

// Whether the method is the getter, or the setter, that the compiler
// wrote for a property with an ivar: it only reads or stores the ivar.
static int is_plain_accessor(Class owner, const char *name, int setter)
{
    for (struct objc_property_list *l = owner->properties; l; l = l->next)
        for (int i = 0; i < l->count; i++) {
            SEL sel = setter ? l->list[i].setter : l->list[i].getter;
            if (sel && sel->name == name && strstr(l->list[i].attributes, ",V"))
                return 1;
        }
    return 0;
}

// The classes whose methods are the language's own machinery, not
// questions about a program's state.
static int is_machinery(Class owner)
{
    static const char *const names[] = {"Object",   "World", "Keeper", "Fault",
                                        "Protocol", "Moment", 0};
    for (int i = 0; names[i]; i++)
        if (!strcmp(owner->name, names[i]))
            return 1;
    return 0;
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

    // V before the return type is oneway (docs/ObjC_Runtime.md §5.8).
    const char *t = skip_qualifiers(method->types);
    m->deferred = memchr(method->types, 'V', t - method->types) != 0;
    m->init = in_family(m->name, "init");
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
        !is_plain_accessor(owner, m->name, 0)) {
        m->rememberable = 1;
        for (int i = 0; i < m->argc; i++)
            if (m->args[i].cls == ARG_PTR)
                m->rememberable = 0;
    }
    m->plain_setter = m->kind == KIND_CHANGE && is_plain_accessor(owner, m->name, 1);
    return m;
}

// ---- Answers ----

// What an answer consulted: an object in a revision, another answer, or
// the set of a class's instances.
struct dep {
    uintptr_t target; // an object; an entry, with bit 0 set; a class, with bit 1 set
    uint64_t stamp;   // the revision; the entry's changed_at; the class's members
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

// An answer the entry had before, with what it consulted. When the world
// comes back to a state in which it holds (after an undo, or on entering
// or leaving a world), it is the answer again, with the stamp it had.
struct version {
    uint8_t state;
    uint64_t x[2];
    unsigned __int128 q[4];
    void *mem;
    id exception;
    uint64_t changed_at;
    struct deps deps;
};
enum { MAX_OLD = 2 };

struct entry {
    struct key key;
    struct entry *next;      // in the table's bucket
    struct entry *neighbour; // the next entry about the same receiver
    uint32_t refs;           // the table, and each dep that names the entry
    uint8_t held;            // bit i: the entry holds a reference to ints[i], a Value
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
    struct version old[MAX_OLD]; // the answers before, the last one first
    uint8_t nold;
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
    // A Value among the arguments is kept alive with the entry, so that
    // an equal Value made later is this one, and the same question.
    for (int i = 0; i < MAX_INT; i++) {
        id arg = (id)k->ints[i];
        if (k->born[i] && (side_of(arg)->flags & SIDE_FROZEN)) {
            objc_retain(arg);
            e->held |= 1 << i;
        }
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

static void drop_version(struct entry *e, struct version *v)
{
    if (v->state == STATE_DONE && e->m->ret == RET_OBJ)
        objc_release((id)v->x[0]);
    if (v->state == STATE_FAILED)
        objc_release(v->exception);
    free(v->mem);
    drop_deps(&v->deps);
}

static struct version take_version(struct entry *e)
{
    struct version v = {e->state, {e->x[0], e->x[1]}, {0}, e->mem, e->exception, e->changed_at,
                        e->deps};
    memcpy(v.q, e->q, sizeof v.q);
    return v;
}

static void put_version(struct entry *e, const struct version *v)
{
    e->state = v->state;
    e->x[0] = v->x[0];
    e->x[1] = v->x[1];
    memcpy(e->q, v->q, sizeof e->q);
    e->mem = v->mem;
    e->exception = v->exception;
    e->changed_at = v->changed_at;
    e->deps = v->deps;
}

// The entry's answer becomes one of its answers before, and the entry has
// none. The oldest of those is dropped if there is no room.
static void retire(struct entry *e)
{
    if (e->nold == MAX_OLD)
        drop_version(e, &e->old[--e->nold]);
    memmove(e->old + 1, e->old, e->nold * sizeof e->old[0]);
    e->old[0] = take_version(e);
    e->nold++;
    e->mem = 0;
    e->exception = 0;
    memset(&e->deps, 0, sizeof e->deps);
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
        while (e->nold)
            drop_version(e, &e->old[--e->nold]);
        e->changed_at = ++objex_stamp;
        free(e->mem);
        e->mem = 0;
        drop_deps(&e->deps);
        for (int i = 0; i < MAX_INT; i++)
            if (e->held & 1 << i)
                objc_release((id)e->key.ints[i]);
        e->held = 0;
        entry_unref(e);
        e = next;
    }
}

// ---- Worlds (declared here; the rest is below) ----

// A world holds the states of the objects that differ in it from its
// parent (docs/Semantics.md §12). While the world is entered those states
// are in the rows, and the world holds the parent's instead.
struct world {
    struct world *parent; // null: the main world
    id object;            // the library's World object
    struct map states;    // object -> struct saved *
    int entered;
    int changed;          // since it was entered
    // What was going on around the world when it was entered.
    struct dirty *outer_log;
    size_t outer_count, outer_cap, outer_mark;
    uint64_t outer_since;
    uintptr_t outer_lazy;
    int outer_depth;
    int flying;           // exceptions in flight then
};

static struct world *current; // null in the main world

static uint64_t born_of(id obj);

// Whether the world was made inside the frame: then what is changed in it
// is the frame's own affair.
static int world_is_own(struct world *w, uint64_t start)
{
    return w && born_of(w->object) > start;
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
    // In a world the frame made, an object the frame changed there is
    // what it was outside, plus the frame's own doing: the frame depends
    // on the state outside.
    uint64_t rev = st->rev;
    for (struct world *w = current; world_is_own(w, f->start); w = w->parent) {
        struct saved *outside = (struct saved *)map_get(&w->states, (uintptr_t)obj);
        if (outside)
            rev = outside->rev;
    }
    add_dep(f, (uintptr_t)obj, rev);
}

// A read of a __weak variable inside a question or a keeper: what it gives
// depends on the object being alive (docs/Semantics.md §6).
void objex_consult(id obj)
{
    struct side *st = top && obj ? state_of(obj) : 0;
    if (st)
        consult(top, obj, st);
}

// The frame went over the instances of a class ([Account all]): it
// depends on which there are.
void objex_consult_members(Class cls)
{
    struct class_info *info = info_of(cls);
    info->watched = 1;
    if (top)
        add_dep(top, (uintptr_t)cls | 2, info->members);
}

// An instance was made or ended.
void objex_members_changed(Class cls)
{
    for (; cls; cls = cls->super_class) {
        struct class_info *info = info_of(cls);
        if (info->watched) {
            info->members = ++objex_stamp;
            epoch++;
        }
    }
}

// The frame used an answer.
static void consult_entry(struct frame *f, struct entry *e)
{
    if (!f)
        return;
    if (world_is_own(current, f->start)) {
        // The answer holds in a world of the frame's making, and will not
        // hold outside it. The frame depends on what the answer consulted.
        for (uint32_t i = 0; i < e->deps.count; i++) {
            struct dep *dep = &e->deps.list[i];
            if (dep->target & 1) {
                consult_entry(f, (struct entry *)(dep->target & ~(uintptr_t)1));
            } else if (dep->target & 2) {
                add_dep(f, dep->target, dep->stamp);
            } else {
                struct side *st = state_of((id)dep->target);
                if (st)
                    consult(f, (id)dep->target, st);
            }
        }
        return;
    }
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
        } else if (dep->target & 2) {
            Class cls = (Class)(dep->target & ~(uintptr_t)3);
            if (info_of(cls)->members != dep->stamp)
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
    if (deps_current(&e->deps)) {
        e->verified_at = epoch;
        return 1;
    }
    // Perhaps an answer from before holds again.
    for (int i = 0; i < e->nold; i++) {
        if (e->state != STATE_DONE && e->state != STATE_FAILED)
            return 0; // the check itself asked the question
        if (deps_current(&e->old[i].deps)) {
            struct version now = take_version(e);
            put_version(e, &e->old[i]);
            e->old[i] = now;
            e->verified_at = epoch;
            return 1;
        }
    }
    return 0;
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
        drop_deps(&e->deps);
    } else {
        e->state = before;
        if (had)
            retire(e);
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

// ---- Deferred changes ----

// A oneway void message sent inside a moment (docs/Semantics.md §8): it
// is kept with its arguments, and sent when the moment has ended.
struct deferred {
    struct image img;
    struct method_info *m;
    struct world *world;
    uint64_t stack[MAX_ARGS];
};

static struct deferred *queue;
static size_t queue_count, queue_cap;
static int sending_deferred; // the next send is one of these: it is not put off again

static void hold_arguments(struct deferred *d, int hold)
{
    id receiver = (id)d->img.x[0];
    hold ? (void)objc_retain(receiver) : objc_release(receiver);
    int ni = 0, ns = 0;
    for (int i = 0; i < d->m->argc; i++) {
        struct arg a = d->m->args[i];
        if (a.cls == ARG_FP)
            continue;
        uint64_t v = ni < MAX_INT ? d->img.x[2 + ni++] : d->stack[ns++];
        if (a.cls == ARG_OBJ)
            hold ? (void)objc_retain((id)v) : objc_release((id)v);
    }
}

static void defer(struct image *img, void *sp, struct method_info *m)
{
    if (queue_count == queue_cap) {
        queue_cap = queue_cap ? queue_cap * 2 : 16;
        queue = realloc(queue, queue_cap * sizeof *queue);
    }
    struct deferred *d = &queue[queue_count++];
    d->img = *img;
    d->m = m;
    d->world = current;
    memcpy(d->stack, sp, m->nstack * 8);
    hold_arguments(d, 1);
}

// The deferred changes put off since the mark are forgotten: the change
// that sent them failed.
static void drop_deferred(size_t mark)
{
    while (queue_count > mark)
        hold_arguments(&queue[--queue_count], 0);
}

id objc_msgSend(id self, SEL op, ...);

// Sends the deferred changes of this world, each a moment of its own, in
// the order they were sent. Returns what one of them threw; the rest stay
// for the next moment.
static id send_deferred(void)
{
    for (size_t i = 0; i < queue_count;) {
        if (queue[i].world != current) {
            i++;
            continue;
        }
        struct deferred d = queue[i];
        memmove(&queue[i], &queue[i + 1], (--queue_count - i) * sizeof *queue);
        // The call leaves its result in the image: send a copy, and keep
        // the arguments to release them.
        struct image img = d.img;
        sending_deferred = 1;
        id thrown = objex_run((IMP)objc_msgSend, &img, d.stack, d.m->nstack * 8);
        sending_deferred = 0;
        hold_arguments(&d, 0);
        if (thrown)
            return thrown;
        i = 0; // the send may have put more off, or sent some
    }
    return 0;
}

// ---- Moments ----

static int moment_depth;   // open moments, one inside another
static uintptr_t lazy_sp;  // see change()
static int in_keeper_pass;

// For each moment opened with @synchronized: the exceptions in flight
// when it was entered.
enum { MAX_MOMENTS = 64 };
static int moment_flying[MAX_MOMENTS];

// The log of the open moment: each record is an object and the state it
// had when the record was made. An object is recorded at its first change
// in the moment, and again at its first change inside each change that is
// called from a frame of the runtime, so that such a change can be undone
// by itself.
struct dirty {
    id obj;
    struct saved *before; // null for an object made since the change began
    uint32_t prev;        // the object's record before this one, plus one; 0 if none
};

static struct dirty *dirty;
static size_t dirty_count, dirty_cap;
static size_t log_mark;     // where the log was when the change now running began
static uint64_t log_since;  // and the stamp then

static void history_add(struct dirty *list, size_t n);

static void make_dirty(id obj, struct side *st)
{
    if (st->flags & SIDE_DYING)
        return;
    int was_dirty = st->flags & SIDE_DIRTY;
    if (was_dirty && st->logged > log_mark)
        return;
    if (current) {
        // The first change of the object in this world: the world keeps
        // the parent's state of it, and the object itself.
        current->changed = 1;
        if (!map_get(&current->states, (uintptr_t)obj)) {
            map_put(&current->states, (uintptr_t)obj, (uintptr_t)objex_save(obj));
            objc_retain(obj);
        }
    }
    if (dirty_count == dirty_cap) {
        dirty_cap = dirty_cap ? dirty_cap * 2 : 64;
        dirty = realloc(dirty, dirty_cap * sizeof *dirty);
    }
    struct dirty *d = &dirty[dirty_count];
    d->obj = objc_retain(obj); // alive until the moment ends
    // An object made since the change began has no state before it to go
    // back to: if the change fails, it stays as it is, for whoever still
    // has it. An exception object is the usual case.
    d->before = born_of(obj) > log_since ? 0 : objex_save(obj);
    d->prev = was_dirty ? st->logged : 0;
    st->logged = ++dirty_count;
    if (!was_dirty) {
        st->flags |= SIDE_DIRTY;
        epoch++; // answers that consulted it are to be checked again
    }
}

// A failed change never happened (docs/Semantics.md §9): every object
// recorded since the mark gets back the state it had then.
static void undo_to(size_t mark)
{
    if (dirty_count <= mark)
        return;
    size_t n = dirty_count - mark;
    id *gone = malloc(n * sizeof *gone);
    for (size_t i = 0; i < n; i++) {
        struct dirty d = dirty[--dirty_count];
        struct side *st = state_of(d.obj);
        if (d.before) {
            objex_swap(d.obj, d.before);
            objex_discard(d.obj, d.before);
        }
        st->logged = d.prev;
        if (!d.prev) {
            st->flags &= ~SIDE_DIRTY;
            if (!d.before)
                st->rev = ++objex_stamp;
        }
        gone[i] = d.obj;
    }
    epoch++;
    // A release may end an object, whose dealloc may change others.
    for (size_t i = 0; i < n; i++)
        objc_release(gone[i]);
    free(gone);
}

// Gives every dirty object a new revision.
static void commit(void)
{
    while (dirty_count) {
        struct dirty *list = dirty;
        size_t n = dirty_count, kept = 0;
        dirty = 0;
        dirty_count = dirty_cap = 0;
        epoch++;
        for (size_t i = 0; i < n; i++) {
            struct side *st = state_of(list[i].obj);
            if (st->flags & SIDE_DIRTY) {
                st->flags &= ~SIDE_DIRTY;
                st->rev = ++objex_stamp;
            }
            st->logged = 0;
        }
        // The first record of each object has its state before the
        // moment: those go to the history, or are dropped. A release may
        // end an object, whose dealloc may change others.
        id *gone = malloc(n * sizeof *gone);
        size_t ngone = 0;
        for (size_t i = 0; i < n; i++) {
            if (!list[i].prev) {
                list[kept++] = list[i];
            } else {
                if (list[i].before)
                    objex_discard(list[i].obj, list[i].before);
                gone[ngone++] = list[i].obj;
            }
        }
        history_add(list, kept);
        for (size_t i = 0; i < ngone; i++)
            objc_release(gone[i]);
        free(gone);
    }
}

static void run_keepers(void);

static void moment_begin(void)
{
    if (moment_depth++ == 0) {
        log_mark = 0;
        log_since = objex_stamp;
    }
}

// Ends a moment. If it is the outermost, the dirty objects get their new
// revisions and the keepers run; or, if the moment failed, the objects get
// back the states they had before it.
static void moment_end(int failed)
{
    if (--moment_depth > 0)
        return;
    moment_depth = 0;
    if (failed) {
        undo_to(0);
        for (size_t i = queue_count; i-- > 0;) {
            if (queue[i].world == current) {
                hold_arguments(&queue[i], 0);
                memmove(&queue[i], &queue[i + 1], (--queue_count - i) * sizeof *queue);
            }
        }
    }
    commit();
    if (in_keeper_pass)
        return;
    run_keepers();
    static int sending;
    if (queue_count && !sending) {
        sending = 1;
        id thrown = send_deferred();
        sending = 0;
        if (thrown)
            objex_throw_owned(thrown);
    }
}

// A change whose arguments the runtime cannot copy is not called from a
// frame of the runtime: its moment ends when the stack is seen to be back
// above the send.
static void moment_poll(void *sp)
{
    if (lazy_sp && (uintptr_t)sp >= lazy_sp) {
        lazy_sp = 0;
        moment_end(0);
    }
}

// ---- Keepers ----

struct keeper {
    id block;
    struct world *world; // where it was made, and runs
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
    size_t pools = objex_pool_depth();
    objc_autoreleasePoolPush();
    moment_begin();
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
    moment_end(0);
    objex_pool_cut(pools);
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
            if (k->stopped || k->running || k->world != current)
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
                if (k->world == current && k->verified_at != epoch)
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
    k->world = current;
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

// ---- History ----

// The moments of the main world that can be undone: for each, the objects
// it changed with the states they had before. Undoing exchanges those with
// the present states, so the same record then serves to do the moment
// again.
struct moment {
    struct dirty *list;
    size_t count;
};

static struct moment *undo_list, *redo_list;
static size_t undo_count, redo_count, history_limit;

static void free_moment(struct moment *m)
{
    for (size_t i = 0; i < m->count; i++) {
        if (m->list[i].before)
            objex_discard(m->list[i].obj, m->list[i].before);
        objc_release(m->list[i].obj);
    }
    free(m->list);
}

static void history_add(struct dirty *list, size_t n)
{
    struct moment m = {list, n};
    if (!history_limit || current) {
        free_moment(&m);
        return;
    }
    // A new moment: what was undone can no longer be done again.
    while (redo_count)
        free_moment(&redo_list[--redo_count]);
    if (undo_count == history_limit) {
        free_moment(&undo_list[0]);
        memmove(undo_list, undo_list + 1, --undo_count * sizeof *undo_list);
    }
    undo_list[undo_count++] = m;
}

void objex_history(long moments)
{
    while (redo_count)
        free_moment(&redo_list[--redo_count]);
    while (undo_count)
        free_moment(&undo_list[--undo_count]);
    history_limit = moments > 0 ? moments : 0;
    undo_list = realloc(undo_list, (history_limit + 1) * sizeof *undo_list);
    redo_list = realloc(redo_list, (history_limit + 1) * sizeof *redo_list);
}

static void no_time_travel(const char *what)
{
    if (current || moment_depth > 0 || (top && top->kind == FRAME_QUESTION))
        objex_throw_fault("%s inside a world, a moment or a question", what);
}

// Takes the last record from one list, exchanges its states with the
// present ones, and puts it on the other. The objects get back the
// revisions they had, so what was remembered of those states is true
// again.
static int travel(struct moment *from, size_t *from_count, struct moment *to, size_t *to_count)
{
    if (!*from_count)
        return 0;
    struct moment m = from[--*from_count];
    // An object made in the moment has no other state: it stays.
    for (size_t i = m.count; i-- > 0;)
        if (m.list[i].before)
            objex_swap(m.list[i].obj, m.list[i].before);
    to[(*to_count)++] = m;
    epoch++;
    run_keepers();
    return 1;
}

int objex_undo(void)
{
    no_time_travel("undo");
    return travel(undo_list, &undo_count, redo_list, &redo_count);
}

int objex_redo(void)
{
    no_time_travel("redo");
    return travel(redo_list, &redo_count, undo_list, &undo_count);
}

// ---- Worlds ----

void *objex_world_new(id object)
{
    struct world *w = calloc(1, sizeof *w);
    w->parent = current;
    w->object = object;
    if (w->parent)
        objc_retain(w->parent->object);
    return w;
}

// The world is dropped with the states it holds.
void objex_world_free(void *world)
{
    struct world *w = world;
    for (size_t i = 0; w->states.keys && i <= w->states.mask; i++) {
        id obj = (id)w->states.keys[i];
        if (obj) {
            objex_discard(obj, (struct saved *)w->states.vals[i]);
            objc_release(obj);
        }
    }
    free(w->states.keys);
    free(w->states.vals);
    if (w->parent)
        objc_release(w->parent->object);
    free(w);
}

// Exchanges the rows with the states the world holds: entering puts the
// world's states in place, leaving puts the parent's back.
static void exchange(struct world *w)
{
    for (size_t i = 0; w->states.keys && i <= w->states.mask; i++)
        if (w->states.keys[i])
            objex_swap((id)w->states.keys[i], (struct saved *)w->states.vals[i]);
    epoch++;
}

// @synchronized (docs/ObjC_Runtime.md §10) takes the library's moment
// object, for a moment, or a World, to enter it. The compiler takes the
// calls for ones that cannot throw, so what is wrong here ends the
// program.
static struct world *world_of(id lock)
{
    Class cls = objex_class_named("World");
    if (!cls || !objex_class_kind_of(objex_class_of(lock), cls))
        objex_fault("@synchronized on an object of class %s, which is neither a World nor "
                    "World.moment", objex_class_of(lock)->name);
    return *(struct world **)lock; // the World's only ivar
}

static int is_moment(id lock)
{
    static Class cls;
    if (!cls)
        cls = objex_class_named("Moment");
    return cls && objex_class_of(lock) == cls;
}

int objc_sync_enter(id lock)
{
    if (!lock)
        return 0;
    moment_poll(__builtin_frame_address(0));
    if (is_moment(lock)) {
        if (moment_depth >= MAX_MOMENTS)
            objex_fault("moments nested too deep");
        moment_flying[moment_depth] = objex_flying;
        moment_begin();
        return 0;
    }
    struct world *w = world_of(lock);
    if (w->entered) {
        if (current != w)
            objex_fault("a world entered again from inside another");
        w->entered++;
        return 0;
    }
    if (w->parent != current)
        objex_fault("a world entered from a world that is not its parent");
    if (top) {
        // A world that was there before the question is part of what the
        // question consults.
        struct side *st = state_of(lock);
        if (st->born <= top->start)
            consult(top, lock, st);
    }
    // The moment that is open outside waits. The objects it has changed
    // are, for the world, objects in a state like any other.
    for (size_t i = 0; i < dirty_count; i++) {
        struct side *st = state_of(dirty[i].obj);
        if (st->flags & SIDE_DIRTY) {
            st->flags &= ~SIDE_DIRTY;
            st->rev = ++objex_stamp;
        }
        st->logged = 0;
    }
    w->outer_log = dirty;
    w->outer_count = dirty_count;
    w->outer_cap = dirty_cap;
    w->outer_mark = log_mark;
    w->outer_since = log_since;
    w->outer_lazy = lazy_sp;
    w->outer_depth = moment_depth;
    dirty = 0;
    dirty_count = dirty_cap = 0;
    lazy_sp = 0;
    moment_depth = 0;
    w->entered = 1;
    w->changed = 0;
    exchange(w);
    current = w;
    return 0;
}

// Called at every exit from the block, by an exception too.
int objc_sync_exit(id lock)
{
    if (!lock)
        return 0;
    if (is_moment(lock)) {
        if (moment_depth > 0) {
            // A moment that an exception leaves never happened
            // (docs/Semantics.md §9).
            int failed = objex_flying > moment_flying[moment_depth - 1];
            moment_end(failed);
        }
        return 0;
    }
    struct world *w = world_of(lock);
    if (current != w || --w->entered > 0)
        return 0;
    // The moments opened inside have ended, by their own exits. A change
    // that was entered by a jump may be left: it ends here.
    if (lazy_sp) {
        lazy_sp = 0;
        moment_end(0);
    }
    exchange(w);
    current = w->parent;
    free(dirty);
    dirty = w->outer_log;
    dirty_count = w->outer_count;
    dirty_cap = w->outer_cap;
    log_mark = w->outer_mark;
    log_since = w->outer_since;
    lazy_sp = w->outer_lazy;
    moment_depth = w->outer_depth;
    for (size_t i = 0; i < dirty_count; i++) {
        struct side *st = state_of(dirty[i].obj);
        st->flags |= SIDE_DIRTY;
        st->logged = i + 1;
    }
    if (w->changed) {
        struct side *st = state_of(lock);
        st->rev = ++objex_stamp;
    }
    return 0;
}

// The library's [w commit]: makes the differences of the world in its
// parent, as one moment there.
void objex_world_commit(void *world)
{
    struct world *w = world;
    if (w->entered || w->parent != current)
        objex_throw_fault("commit of a world from outside its parent");
    if (top && top->kind == FRAME_QUESTION && !world_is_own(current, top->start))
        objex_throw_fault("commit of a world inside a question");
    size_t pools = objex_pool_depth();
    objc_autoreleasePoolPush();
    moment_begin();
    struct map states = w->states;
    memset(&w->states, 0, sizeof w->states);
    for (size_t i = 0; states.keys && i <= states.mask; i++) {
        id obj = (id)states.keys[i];
        if (!obj)
            continue;
        struct saved *s = (struct saved *)states.vals[i];
        struct side *st = state_of(obj);
        uint64_t rev = st->rev;
        make_dirty(obj, st);
        objex_swap(obj, s); // the world's state into the row
        st->rev = rev;      // the moment gives the new revision
        objex_discard(obj, s);
        objc_release(obj);
    }
    free(states.keys);
    free(states.vals);
    moment_end(0);
    objex_pool_cut(pools);
}

// ---- Dispatch ----

// A change: makes the receiver dirty and jumps to the method, or, when
// no moment is open, calls the method as a moment of its own.
static IMP change(struct image *img, void *sp, struct side *st, struct method_info *m, IMP imp)
{
    id receiver = (id)img->x[0];
    if (st->flags & SIDE_DYING)
        return imp;
    if (top && top->kind == FRAME_QUESTION && !world_is_own(current, top->start)) {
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
    // Otherwise a change like any other. In a world the question made,
    // changes are the question's own affair: they are gone when it leaves
    // the world.
    int outermost = moment_depth == 0;
    if (m->deferred && m->callable && !outermost && !sending_deferred) {
        defer(img, sp, m);
        return 0;
    }
    sending_deferred = 0;
    if (!m->callable) {
        // Entered by a jump: the runtime cannot undo it by itself.
        make_dirty(receiver, st);
        if (outermost) {
            lazy_sp = (uintptr_t)sp;
            moment_begin();
        }
        return imp;
    }
    if (m->plain_setter && !outermost) {
        make_dirty(receiver, st); // it cannot fail half way
        return imp;
    }
    // Called from here, so that the runtime can undo it if it throws,
    // and end its moment if it is one.
    size_t pools = objex_pool_depth();
    if (outermost) {
        objc_autoreleasePoolPush();
        moment_begin();
    }
    size_t mark = log_mark, here = dirty_count, put_off = queue_count;
    uint64_t since = log_since;
    log_mark = here;
    log_since = objex_stamp;
    make_dirty(receiver, st);
    id thrown = objex_run(imp, img, sp, m->nstack * 8);
    log_mark = mark;
    log_since = since;
    if (thrown) {
        undo_to(here);
        drop_deferred(put_off);
    }
    if (outermost) {
        moment_end(0);
        objex_pool_cut(pools);
        if (!top && !current)
            objex_pool_drain();
    }
    if (thrown)
        objex_throw_owned(thrown);
    return 0;
}

// A message to an instance of a Value class (docs/Semantics.md §11).
// The object is made when its outermost init returns: it is frozen then,
// and if an equal Value exists, init returns that one. Until then it may
// be changed; after, a change is a fault. Its questions are plain calls.
static IMP value_send(struct image *img, void *sp, struct side *st, struct method_info *m,
                      IMP imp)
{
    id receiver = (id)img->x[0];
    if (m->kind == KIND_CHANGE && (st->flags & SIDE_FROZEN) && !(st->flags & SIDE_DYING))
        objex_throw_fault("a change to a Value: -[%s %s]", class_name_of(receiver), m->name);
    if (!m->init || !m->callable || (st->flags & (SIDE_FROZEN | SIDE_INIT)))
        return imp;
    st->flags |= SIDE_INIT;
    id thrown = objex_run(imp, img, sp, m->nstack * 8);
    // The receiver may be gone: an init may release it and return another.
    if (in_heap(receiver) && side_of(receiver)->rc)
        side_of(receiver)->flags &= ~SIDE_INIT;
    if (thrown)
        objex_throw_owned(thrown);
    img->x[0] = (uint64_t)objex_value_intern((id)img->x[0]);
    return 0;
}

// Called by objc_msgSend with a non-nil receiver. Returns the method to
// jump to, or null when the result is already in the image.
IMP objex_dispatch(struct image *img, void *sp)
{
    id receiver = (id)img->x[0];
    if (lazy_sp)
        moment_poll(sp);
    const struct cache_entry *found = objex_lookup(receiver, (SEL)img->x[1]);
    IMP imp = found->imp;
    struct method_info *m = found->m;
    if (m->kind == KIND_PLAIN)
        return imp;
    struct side *st = state_of(receiver);
    if (!st)
        return imp; // an object that cannot change
    if (in_heap(receiver)) {
        if (objex_is_value(chunk_of(receiver)->cls))
            return value_send(img, sp, st, m, imp);
    } else if (objex_is_value((Class)receiver)) {
        return imp; // a Value class: what it makes is one object for each content anyway
    }
    if (m->kind == KIND_CONSTRUCTOR)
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
