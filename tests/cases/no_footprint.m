// Features that change nothing at the runtime boundary: lightweight
// generics, nullability, __kindof, instancetype. The IR must equal that
// of plain_footprint.m.
#include "objex.h"

@interface Box<__covariant T> : Object
- (nullable T)get;
- (void)put:(nonnull T)x;
+ (instancetype)box;
- (__kindof Object *)any;
@end

id t_generic(Box<Object *> *b)
{
    [b put:[b get]];
    t_use([Box box]);
    return [b any];
}
