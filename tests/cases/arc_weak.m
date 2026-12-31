// __weak references under ARC: init, store, load, copy, move, destroy.
#include "objex.h"

id t_load_weak(id x)
{
    __weak id w = x;      // init
    w = t_get();          // store
    return w;             // load
}

void t_copy_weak(id x)
{
    __weak id a = x;
    __weak id b = a;      // copy
    t_use(b);
}

typedef struct { __weak id w; } Holder;

void t_struct(Holder *h, id x)
{
    h->w = x;
}

void t_use_weak(__weak id *p)
{
    t_use(*p);
}

// A block captures a weak variable: copy and move in its helpers.
void t_block(id x)
{
    __weak id w = x;
    void (^b)(void) = ^{ t_use(w); };
    b();
}

// A __block weak variable: the byref helpers move and destroy it.
void t_block_byref(id x)
{
    __block __weak id w = x;
    void (^b)(void) = ^{ w = 0; };
    b();
}
