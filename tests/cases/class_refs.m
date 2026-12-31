// References to classes: as receivers, as values, forward declared,
// weakly imported.
#include "objex.h"

@interface Here : Object
@end
@implementation Here
@end

@interface Elsewhere : Object
@end

@class Forward;

__attribute__((weak_import))
@interface Weak : Object
@end

void t_refs(void)
{
    t_use([Here alloc]);
    t_use([Elsewhere alloc]);
    t_use([Here class]);
    t_use([Elsewhere class]);
    t_use([Weak alloc]);
}

// A forward-declared class can only be used as a type.
void t_forward(Forward *f) { t_use((id)f); }
