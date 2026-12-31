// objc_direct methods: called as C functions, not sent as messages.
#include "objex.h"

@interface Direct : Object
- (int)direct __attribute__((objc_direct));
+ (int)classDirect __attribute__((objc_direct));
- (int)dynamic;
@property (direct, nonatomic) int prop;
@end

__attribute__((objc_direct_members))
@interface Direct ()
- (int)member;
@end

@implementation Direct
- (int)direct { return 1; }
+ (int)classDirect { return 2; }
- (int)dynamic { return 3; }
- (int)member { return 4; }
@end

int t_call(Direct *d)
{
    return [d direct] + [Direct classDirect] + [d member] + d.prop + [d dynamic];
}
