// self, _cmd, isa, Class values, class methods via self, and class
// attributes that change the metadata.
#include "objex.h"

@interface Misc : Object
- (SEL)cmd;
- (Class)isaOf;
+ (id)viaSelf;
@end

@implementation Misc
- (SEL)cmd { return _cmd; }
- (Class)isaOf { return isa; }
+ (id)viaSelf { return [self alloc]; }
@end

__attribute__((objc_runtime_name("RenamedInRuntime")))
@interface Renamed : Object
@end
@implementation Renamed
@end

__attribute__((objc_subclassing_restricted))
@interface Final : Object
@end
@implementation Final
@end

__attribute__((objc_nonlazy_class))
@interface Eager : Object
@end
@implementation Eager
@end

__attribute__((visibility("hidden")))
@interface Hidden : Object
@end
@implementation Hidden
@end

Class t_class(id o) { return [o class]; }
int t_is(Class c) { return c == [Misc class]; }

// @available for an Apple platform, compiled for Linux.
int t_available(void)
{
    if (@available(macOS 10.12, *))
        return 1;
    return 0;
}
