// Every message comes through objex_dispatch (msgsend_aarch64.S): it
// tells a question from a change, and gives each its meaning
// (docs/Semantics.md §5).
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#include "kept.h"

// A change: makes the receiver dirty and jumps to the method, or, when
// no moment is open, calls the method as a moment of its own.
static IMP change(struct image *img, void *sp, struct side *st, struct method_info *m, IMP imp)
{
    id receiver = (id)img->x[0];
    if (st->flags & SIDE_DYING)
        return imp;
    if (objex_top && objex_top->kind == FRAME_QUESTION && !objex_world_is_own(objex_world, objex_top->start)) {
        if (!in_heap(receiver) || st->born <= objex_top->start)
            objex_throw_fault("a change inside a question: %c[%s %s]", objex_sign_of(receiver),
                              objex_class_name_of(receiver), m->name);
        // The question's own object. If an answer already consulted it,
        // that answer is no longer true.
        if (st->flags & SIDE_SEEN) {
            st->flags &= ~SIDE_SEEN;
            st->rev = ++objex_stamp;
            objex_epoch++;
        }
        return imp;
    }
    // Otherwise a change like any other. In a world the question made,
    // changes are the question's own affair: they are gone when it leaves
    // the world.
    int outermost = objex_moment_depth == 0;
    if (m->deferred && m->callable && !outermost && !objex_sending_deferred) {
        objex_defer(img, sp, m);
        return 0;
    }
    objex_sending_deferred = 0;
    if (!m->callable) {
        // Entered by a jump: the runtime cannot undo it by itself.
        objex_make_dirty(receiver, st);
        if (outermost) {
            objex_lazy_sp = (uintptr_t)sp;
            objex_moment_begin();
        }
        return imp;
    }
    if (m->plain_setter && !outermost) {
        objex_make_dirty(receiver, st); // it cannot fail half way
        return imp;
    }
    // Called from here, so that the runtime can undo it if it throws,
    // and end its moment if it is one.
    size_t pools = objex_pool_depth();
    if (outermost) {
        objc_autoreleasePoolPush();
        objex_moment_begin();
    }
    size_t mark = objex_log_mark, here = objex_dirty_count, put_off = objex_deferred_count;
    uint64_t since = objex_log_since;
    objex_log_mark = here;
    objex_log_since = objex_stamp;
    objex_make_dirty(receiver, st);
    id thrown = objex_run(imp, img, sp, m->nstack * 8);
    objex_log_mark = mark;
    objex_log_since = since;
    if (thrown) {
        objex_undo_to(here);
        objex_drop_deferred(put_off);
    } else if (!outermost) {
        objex_log_settle(here);
    }
    if (outermost) {
        objex_moment_end(0);
        objex_pool_cut(pools);
        if (!objex_top && !objex_world)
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
        objex_throw_fault("a change to a Value: -[%s %s]", objex_class_name_of(receiver), m->name);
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
    if (objex_lazy_sp)
        objex_moment_poll(sp);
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
        objex_frame_consult(objex_top, receiver, st);
        return imp;
    }
    objex_ask(img, m, imp);
    return 0;
}
