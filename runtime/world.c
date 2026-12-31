// Worlds (docs/Semantics.md §12), and @synchronized, which opens a
// moment or enters a world (docs/ObjC_Runtime.md §10).
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#include "kept.h"

struct world *objex_world;

void *objex_world_new(id object)
{
    struct world *w = calloc(1, sizeof *w);
    w->parent = objex_world;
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
    objex_epoch++;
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
    objex_moment_poll(__builtin_frame_address(0));
    if (is_moment(lock)) {
        if (objex_moment_depth >= MAX_MOMENTS)
            objex_fault("moments nested too deep");
        objex_moment_flying[objex_moment_depth] = objex_flying;
        objex_moment_begin();
        return 0;
    }
    struct world *w = world_of(lock);
    if (w->entered) {
        if (objex_world != w)
            objex_fault("a world entered again from inside another");
        w->entered++;
        return 0;
    }
    if (w->parent != objex_world)
        objex_fault("a world entered from a world that is not its parent");
    if (objex_top) {
        // A world that was there before the question is part of what the
        // question consults.
        struct side *st = state_of(lock);
        if (st->born <= objex_top->start)
            objex_frame_consult(objex_top, lock, st);
    }
    // The moment that is open outside waits. The objects it has changed
    // are, for the world, objects in a state like any other.
    for (size_t i = 0; i < objex_dirty_count; i++) {
        struct side *st = state_of(objex_dirty[i].obj);
        if (st->flags & SIDE_DIRTY) {
            st->flags &= ~SIDE_DIRTY;
            st->rev = ++objex_stamp;
        }
        st->logged = 0;
    }
    w->outer_log = objex_dirty;
    w->outer_count = objex_dirty_count;
    w->outer_cap = objex_dirty_cap;
    w->outer_mark = objex_log_mark;
    w->outer_since = objex_log_since;
    w->outer_lazy = objex_lazy_sp;
    w->outer_depth = objex_moment_depth;
    objex_dirty = 0;
    objex_dirty_count = objex_dirty_cap = 0;
    objex_lazy_sp = 0;
    objex_moment_depth = 0;
    w->entered = 1;
    w->changed = 0;
    exchange(w);
    objex_world = w;
    return 0;
}

// Called at every exit from the block, by an exception too.
int objc_sync_exit(id lock)
{
    if (!lock)
        return 0;
    if (is_moment(lock)) {
        if (objex_moment_depth > 0) {
            // A moment that an exception leaves never happened
            // (docs/Semantics.md §9).
            int failed = objex_flying > objex_moment_flying[objex_moment_depth - 1];
            objex_moment_end(failed);
        }
        return 0;
    }
    struct world *w = world_of(lock);
    if (objex_world != w || --w->entered > 0)
        return 0;
    // The moments opened inside have ended, by their own exits. A change
    // that was entered by a jump may be left: it ends here.
    if (objex_lazy_sp) {
        objex_lazy_sp = 0;
        objex_moment_end(0);
    }
    exchange(w);
    objex_world = w->parent;
    free(objex_dirty);
    objex_dirty = w->outer_log;
    objex_dirty_count = w->outer_count;
    objex_dirty_cap = w->outer_cap;
    objex_log_mark = w->outer_mark;
    objex_log_since = w->outer_since;
    objex_lazy_sp = w->outer_lazy;
    objex_moment_depth = w->outer_depth;
    for (size_t i = 0; i < objex_dirty_count; i++) {
        struct side *st = state_of(objex_dirty[i].obj);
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
    if (w->entered || w->parent != objex_world)
        objex_throw_fault("commit of a world from outside its parent");
    if (objex_top && objex_top->kind == FRAME_QUESTION && !objex_world_is_own(objex_world, objex_top->start))
        objex_throw_fault("commit of a world inside a question");
    size_t pools = objex_pool_depth();
    objc_autoreleasePoolPush();
    objex_moment_begin();
    struct map states = w->states;
    memset(&w->states, 0, sizeof w->states);
    for (size_t i = 0; states.keys && i <= states.mask; i++) {
        id obj = (id)states.keys[i];
        if (!obj)
            continue;
        struct saved *s = (struct saved *)states.vals[i];
        struct side *st = state_of(obj);
        uint64_t rev = st->rev;
        objex_make_dirty(obj, st);
        objex_swap(obj, s); // the world's state into the row
        st->rev = rev;      // the moment gives the new revision
        objex_discard(obj, s);
        objc_release(obj);
    }
    free(states.keys);
    free(states.vals);
    objex_moment_end(0);
    objex_pool_cut(pools);
}
