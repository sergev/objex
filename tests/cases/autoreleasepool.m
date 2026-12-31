// @autoreleasepool blocks, nested and with an early return. Compiled with
// ARC (autoreleasepool) and without (autoreleasepool_mrr).
#include "objex.h"

void t_pool(void)
{
    @autoreleasepool {
        t_use(t_get());
        @autoreleasepool {
            t_use(t_get());
        }
    }
}

int t_early(int x)
{
    @autoreleasepool {
        if (x)
            return 1;
        t_use(t_get());
    }
    return 0;
}
