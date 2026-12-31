// no_footprint.m without its annotations: the code must match.
#include "objex.h"

@interface Box : Object
- (id)get;
- (void)put:(id)x;
+ (id)box;
- (id)any;
@end

id t_generic(Box *b)
{
    [b put:[b get]];
    t_use([Box box]);
    return [b any];
}
