// An exception that passes through @autoreleasepool, @synchronized and
// @try/@finally: which of them act on the unwind path. Compiled without
// ARC (pool_unwind), with ARC (pool_unwind_arc) and with
// -fobjc-arc-exceptions (pool_unwind_arc_exceptions).
#include "objex.h"

void t_may_throw(void);

void t_pool_unwind(void)
{
    @autoreleasepool {
        t_may_throw();
    }
}

void t_sync_unwind(id lock)
{
    @synchronized (lock) {
        t_may_throw();
    }
}

void t_pool_caught(void)
{
    @try {
        @autoreleasepool {
            t_may_throw();
        }
    } @catch (id e) {
        t_use(e);
    }
}
