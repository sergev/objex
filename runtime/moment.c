// Moments (docs/Semantics.md §8, §9): the log of what a moment has
// changed, undoing, the end of a moment, and what happens then: keepers
// (§10) and deferred changes. Also the history of past moments (§12).
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#include "kept.h"

static void run_keepers(void);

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
static size_t queue_cap;
size_t objex_deferred_count;
int objex_sending_deferred;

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

void objex_defer(struct image *img, void *sp, struct method_info *m)
{
    if (objex_deferred_count == queue_cap) {
        queue_cap = queue_cap ? queue_cap * 2 : 16;
        queue = realloc(queue, queue_cap * sizeof *queue);
    }
    struct deferred *d = &queue[objex_deferred_count++];
    d->img = *img;
    d->m = m;
    d->world = objex_world;
    memcpy(d->stack, sp, m->nstack * 8);
    hold_arguments(d, 1);
}

// The deferred changes put off since the mark are forgotten: the change
// that sent them failed.
void objex_drop_deferred(size_t mark)
{
    while (objex_deferred_count > mark)
        hold_arguments(&queue[--objex_deferred_count], 0);
}

id objc_msgSend(id self, SEL op, ...);

// Sends the deferred changes of this world, each a moment of its own, in
// the order they were sent. Returns what one of them threw; the rest stay
// for the next moment.
static id send_deferred(void)
{
    for (size_t i = 0; i < objex_deferred_count;) {
        if (queue[i].world != objex_world) {
            i++;
            continue;
        }
        struct deferred d = queue[i];
        memmove(&queue[i], &queue[i + 1], (--objex_deferred_count - i) * sizeof *queue);
        // The call leaves its result in the image: send a copy, and keep
        // the arguments to release them.
        struct image img = d.img;
        objex_sending_deferred = 1;
        id thrown = objex_run((IMP)objc_msgSend, &img, d.stack, d.m->nstack * 8);
        objex_sending_deferred = 0;
        hold_arguments(&d, 0);
        if (thrown)
            return thrown;
        i = 0; // the send may have put more off, or sent some
    }
    return 0;
}

// ---- The log ----

int objex_moment_depth;
uintptr_t objex_lazy_sp;
int objex_moment_flying[MAX_MOMENTS];
static int in_keeper_pass;

struct dirty *objex_dirty;
size_t objex_dirty_count, objex_dirty_cap;
size_t objex_log_mark;
uint64_t objex_log_since;

static void history_add(struct dirty *list, size_t n);

void objex_make_dirty(id obj, struct side *st)
{
    if (st->flags & SIDE_DYING)
        return;
    int was_dirty = st->flags & SIDE_DIRTY;
    if (was_dirty && st->logged > objex_log_mark)
        return;
    if (objex_world) {
        // The first change of the object in this world: the world keeps
        // the parent's state of it, and the object itself.
        objex_world->changed = 1;
        if (!map_get(&objex_world->states, (uintptr_t)obj)) {
            map_put(&objex_world->states, (uintptr_t)obj, (uintptr_t)objex_save(obj));
            objc_retain(obj);
        }
    }
    if (objex_dirty_count == objex_dirty_cap) {
        objex_dirty_cap = objex_dirty_cap ? objex_dirty_cap * 2 : 64;
        objex_dirty = realloc(objex_dirty, objex_dirty_cap * sizeof *objex_dirty);
    }
    struct dirty *d = &objex_dirty[objex_dirty_count];
    d->obj = objc_retain(obj); // alive until the moment ends
    // An object made since the change began has no state before it to go
    // back to: if the change fails, it stays as it is, for whoever still
    // has it. An exception object is the usual case.
    d->before = objex_born_of(obj) > objex_log_since ? 0 : objex_save(obj);
    d->prev = was_dirty ? st->logged : 0;
    st->logged = ++objex_dirty_count;
    if (!was_dirty) {
        st->flags |= SIDE_DIRTY;
        objex_epoch++; // answers that consulted it are to be checked again
    }
}

// A failed change never happened (docs/Semantics.md §9): every object
// recorded since the mark gets back the state it had then.
void objex_undo_to(size_t mark)
{
    if (objex_dirty_count <= mark)
        return;
    size_t n = objex_dirty_count - mark;
    id *gone = malloc(n * sizeof *gone);
    for (size_t i = 0; i < n; i++) {
        struct dirty d = objex_dirty[--objex_dirty_count];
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
    objex_epoch++;
    // A release may end an object, whose dealloc may change others.
    for (size_t i = 0; i < n; i++)
        objc_release(gone[i]);
    free(gone);
}

// A change that began at the mark `here` has returned. A record it made
// for an object that the change around it had already recorded is of no
// more use: undoing that change goes back further. Such records are
// dropped, so that the log grows with the objects changed, not with the
// changes made.
void objex_log_settle(size_t here)
{
    size_t kept = here;
    for (size_t i = here; i < objex_dirty_count; i++) {
        struct dirty d = objex_dirty[i];
        struct side *st = state_of(d.obj);
        if (d.prev > objex_log_mark && st->logged == i + 1) {
            st->logged = d.prev;
            if (d.before)
                objex_discard(d.obj, d.before);
            objc_release(d.obj);
            continue;
        }
        // The record moves down: whoever points at it must follow.
        if (st->logged == i + 1)
            st->logged = kept + 1;
        else
            for (size_t j = i + 1; j < objex_dirty_count; j++)
                if (objex_dirty[j].prev == i + 1) {
                    objex_dirty[j].prev = kept + 1;
                    break;
                }
        objex_dirty[kept++] = d;
    }
    objex_dirty_count = kept;
}

// Gives every dirty object a new revision.
static void commit(void)
{
    while (objex_dirty_count) {
        struct dirty *list = objex_dirty;
        size_t n = objex_dirty_count, kept = 0;
        objex_dirty = 0;
        objex_dirty_count = objex_dirty_cap = 0;
        objex_epoch++;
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

void objex_moment_begin(void)
{
    if (objex_moment_depth++ == 0) {
        objex_log_mark = 0;
        objex_log_since = objex_stamp;
    }
}

// Ends a moment. If it is the outermost, the dirty objects get their new
// revisions and the keepers run; or, if the moment failed, the objects get
// back the states they had before it.
void objex_moment_end(int failed)
{
    if (--objex_moment_depth > 0)
        return;
    objex_moment_depth = 0;
    if (failed) {
        objex_undo_to(0);
        for (size_t i = objex_deferred_count; i-- > 0;) {
            if (queue[i].world == objex_world) {
                hold_arguments(&queue[i], 0);
                memmove(&queue[i], &queue[i + 1], (--objex_deferred_count - i) * sizeof *queue);
            }
        }
    }
    commit();
    if (in_keeper_pass)
        return;
    run_keepers();
    static int sending;
    if (objex_deferred_count && !sending) {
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
void objex_moment_poll(void *sp)
{
    if (objex_lazy_sp && (uintptr_t)sp >= objex_lazy_sp) {
        objex_lazy_sp = 0;
        objex_moment_end(0);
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
    struct frame f = {.parent = objex_top, .kind = FRAME_KEEPER, .start = objex_stamp};
    objex_counters.kept++;
    k->running = 1;
    size_t pools = objex_pool_depth();
    objc_autoreleasePoolPush();
    objex_moment_begin();
    objex_top = &f;
    id thrown = objex_run_block(k->block);
    objex_top = f.parent;
    objex_drop_deps(&k->deps);
    objex_compact_deps(&f.deps);
    k->deps = f.deps;
    // A keeper that consulted a dirty object, one it changed itself
    // perhaps, has to run again.
    k->verified_at = f.tainted ? 0 : objex_epoch;
    k->running = 0;
    objex_moment_end(0);
    objex_pool_cut(pools);
    return thrown;
}

static void free_keeper(struct keeper *k)
{
    objex_drop_deps(&k->deps);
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
            if (k->stopped || k->running || k->world != objex_world)
                continue;
            if (k->verified_at == objex_epoch)
                continue;
            if (k->verified_at && objex_deps_current(&k->deps)) {
                k->verified_at = objex_epoch;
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
                if (k->world == objex_world && k->verified_at != objex_epoch)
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
    if (objex_top && objex_top->kind == FRAME_QUESTION)
        objex_throw_fault("a keeper made inside a question");
    struct keeper *k = calloc(1, sizeof *k);
    k->block = _Block_copy(block);
    k->world = objex_world;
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
    if (!history_limit || objex_world) {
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
    if (objex_world || objex_moment_depth > 0 || (objex_top && objex_top->kind == FRAME_QUESTION))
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
    objex_epoch++;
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
