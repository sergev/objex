// Object lifetime under ARC: strong and weak ivars, -dealloc, and the
// .cxx_destruct method the compiler writes.
#include "objex.h"

@interface Owner : Object {
    id strongIvar;
    __weak id weakIvar;
    __unsafe_unretained id unsafeIvar;
    int plain;
}
@property (strong) id prop;
@end

@implementation Owner
- (void)dealloc
{
    t_use(strongIvar);
}
@end

// Without ivars to release, there is no .cxx_destruct.
@interface Plain : Object {
    int x;
}
@end

@implementation Plain
@end
