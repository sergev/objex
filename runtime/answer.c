// Remembered answers (docs/Semantics.md §6). The answer to a question is
// kept in an entry with what it consulted: objects in their revisions,
// other answers, the sets of instances of classes. A frame records these
// while a question is answered or a keeper runs.
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#include "kept.h"

uint64_t objex_stamp;
uint64_t objex_epoch = 1;
struct objex_counters objex_counters;

// ---- Entries ----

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

void objex_drop_deps(struct deps *d)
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
    objex_drop_deps(&v->deps);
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
void objex_died(void) { objex_epoch++; }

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
        objex_drop_deps(&e->deps);
        for (int i = 0; i < MAX_INT; i++)
            if (e->held & 1 << i)
                objc_release((id)e->key.ints[i]);
        e->held = 0;
        entry_unref(e);
        e = next;
    }
}

// ---- Frames ----

struct frame *objex_top;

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
void objex_frame_consult(struct frame *f, id obj, struct side *st)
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
    for (struct world *w = objex_world; objex_world_is_own(w, f->start); w = w->parent) {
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
    struct side *st = objex_top && obj ? state_of(obj) : 0;
    if (st)
        objex_frame_consult(objex_top, obj, st);
}

// The frame went over the instances of a class ([Account all]): it
// depends on which there are.
void objex_consult_members(Class cls)
{
    struct class_info *info = info_of(cls);
    info->watched = 1;
    if (objex_top)
        add_dep(objex_top, (uintptr_t)cls | 2, info->members);
}

// An instance was made or ended.
void objex_members_changed(Class cls)
{
    for (; cls; cls = cls->super_class) {
        struct class_info *info = info_of(cls);
        if (info->watched) {
            info->members = ++objex_stamp;
            objex_epoch++;
        }
    }
}

// The frame used an answer.
static void consult_entry(struct frame *f, struct entry *e)
{
    if (!f)
        return;
    if (objex_world_is_own(objex_world, f->start)) {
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
                    objex_frame_consult(f, (id)dep->target, st);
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
void objex_compact_deps(struct deps *d)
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

int objex_deps_current(struct deps *d)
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
    if (e->verified_at == objex_epoch)
        return 1;
    if (objex_deps_current(&e->deps)) {
        e->verified_at = objex_epoch;
        return 1;
    }
    // Perhaps an answer from before holds again.
    for (int i = 0; i < e->nold; i++) {
        if (e->state != STATE_DONE && e->state != STATE_FAILED)
            return 0; // the check itself asked the question
        if (objex_deps_current(&e->old[i].deps)) {
            struct version now = take_version(e);
            put_version(e, &e->old[i]);
            e->old[i] = now;
            e->verified_at = objex_epoch;
            return 1;
        }
    }
    return 0;
}

static uint64_t mask(uint64_t v, unsigned size)
{
    return size >= 8 ? v : v & (((uint64_t)1 << size * 8) - 1);
}

static void make_key(struct key *k, struct method_info *m, const struct image *img)
{
    memset(k, 0, sizeof *k);
    k->receiver = (id)img->x[0];
    k->receiver_born = objex_born_of(k->receiver);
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
                k->born[ni] = objex_born_of((id)k->ints[ni]);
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
    struct frame f = {.parent = objex_top, .kind = FRAME_QUESTION, .start = objex_stamp};
    uint8_t before = e->state;
    void *mem = (void *)img->x[8];
    objex_frame_consult(&f, e->key.receiver, state_of(e->key.receiver));
    e->state = STATE_COMPUTING;
    objex_top = &f;
    objex_counters.ran++;
    id thrown = objex_run(e->imp, img, 0, 0);
    objex_top = f.parent;

    if (e->state == STATE_DEAD || f.tainted || e->state != STATE_COMPUTING) {
        // The receiver died on the way, or the answer consulted an object
        // in the middle of a change: it is given, not kept.
        if (e->state == STATE_COMPUTING)
            e->state = before;
        objex_drop_deps(&f.deps);
        if (objex_top && f.tainted)
            objex_top->tainted = 1;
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
        objex_drop_deps(&e->deps);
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
    objex_compact_deps(&f.deps);
    e->deps = f.deps;
    e->verified_at = objex_epoch;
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
    if (objex_born_of(k->receiver) != k->receiver_born || !st || (st->flags & (SIDE_DIRTY | SIDE_DYING)))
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
            if (a.cls == ARG_OBJ && objex_born_of((id)k->ints[ni]) != k->born[ni])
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

char objex_sign_of(id receiver)
{
    struct class_info *info = info_of(objex_class_of(receiver));
    return info && info->meta ? '+' : '-';
}

const char *objex_class_name_of(id receiver)
{
    struct class_info *info = info_of(objex_class_of(receiver));
    return info && info->meta ? ((Class)receiver)->name : objex_class_of(receiver)->name;
}

// A remembered question: gives the answer in the image.
void objex_ask(struct image *img, struct method_info *m, IMP imp)
{
    struct key k;
    make_key(&k, m, img);
    struct entry *e = find_entry(&k, 1);
    e->m = m;
    e->imp = imp;
    e->op = (SEL)img->x[1];
    if (e->state == STATE_COMPUTING)
        objex_throw_fault("a question asks itself: %c[%s %s]", objex_sign_of(k.receiver),
                          objex_class_name_of(k.receiver), m->name);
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
        consult_entry(objex_top, e);
    if (thrown) {
        if (kept)
            objex_throw(thrown);
        objex_throw_owned(thrown);
    }
}
