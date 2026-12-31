// What the parts that give messages their meaning share: method.c,
// answer.c, moment.c, world.c and dispatch.c (docs/Semantics.md §5-§12).
#pragma once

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

// Counted for the tests.
extern struct objex_counters {
    long ran;     // remembered questions whose method ran
    long reused;  // answers given without running the method
    long cutoff;  // methods that ran and gave the answer they gave before
    long kept;    // keeper runs
} objex_counters;

// Goes up when an object changes or dies; an answer found true in the
// present epoch needs no further check.
extern uint64_t objex_epoch;

static inline uint64_t objex_born_of(id obj)
{
    return obj && !is_tagged(obj) && in_heap(obj) && chunk_of(obj) ? side_of(obj)->born : 0;
}

// ---- What a method is (method.c) ----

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

// ---- Answers and frames (answer.c) ----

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

extern struct frame *objex_top; // the innermost frame; null outside any

void objex_frame_consult(struct frame *f, id obj, struct side *st);
int objex_deps_current(struct deps *d);
void objex_drop_deps(struct deps *d);
void objex_compact_deps(struct deps *d);
void objex_ask(struct image *img, struct method_info *m, IMP imp);
char objex_sign_of(id receiver);
const char *objex_class_name_of(id receiver);

// ---- Moments (moment.c) ----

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

extern struct dirty *objex_dirty;
extern size_t objex_dirty_count, objex_dirty_cap;
extern size_t objex_log_mark;    // where the log was when the change now running began
extern uint64_t objex_log_since; // and the stamp then

extern int objex_moment_depth;   // open moments, one inside another
extern uintptr_t objex_lazy_sp;  // see change() in dispatch.c

// For each moment opened with @synchronized: the exceptions in flight
// when it was entered.
enum { MAX_MOMENTS = 64 };
extern int objex_moment_flying[MAX_MOMENTS];

void objex_make_dirty(id obj, struct side *st);
void objex_undo_to(size_t mark);
void objex_log_settle(size_t here);
void objex_moment_begin(void);
void objex_moment_end(int failed);
void objex_moment_poll(void *sp);

// Deferred changes.
extern size_t objex_deferred_count;
extern int objex_sending_deferred; // the next send is one of these: it is not put off again
void objex_defer(struct image *img, void *sp, struct method_info *m);
void objex_drop_deferred(size_t mark);

// ---- Worlds (world.c) ----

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

extern struct world *objex_world; // null in the main world

// Whether the world was made inside the frame: then what is changed in it
// is the frame's own affair.
static inline int objex_world_is_own(struct world *w, uint64_t start)
{
    return w && objex_born_of(w->object) > start;
}
