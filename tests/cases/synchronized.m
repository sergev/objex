// @synchronized: enter and exit, also when the body returns or throws.
#include "objex.h"

void t_sync(id lock)
{
    @synchronized (lock) {
        t_use(lock);
    }
}

int t_sync_return(id lock, int x)
{
    @synchronized (lock) {
        if (x)
            return 1;
        t_use(t_get());
    }
    return 0;
}
