// +load and +initialize are ordinary class methods to the compiler.
// A C constructor in the same module, for comparison.
#include "objex.h"

@interface Loaded : Object
@end

@implementation Loaded
+ (void)load { t_use(0); }
+ (void)initialize { t_use(0); }
@end

@interface Loaded (Cat)
@end
@implementation Loaded (Cat)
+ (void)load { t_use(0); }
@end

__attribute__((constructor))
static void t_ctor(void) { t_use(0); }
