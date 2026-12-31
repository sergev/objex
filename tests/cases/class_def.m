// Class definitions: a root class, a subclass, a subclass of a class from
// elsewhere; instance and class methods. Shows the class, metaclass and
// method list structures and the module's load function.
#include "objex.h"

__attribute__((objc_root_class))
@interface Root {
    Class isa;
}
+ (id)alloc;
- (id)init;
@end

@implementation Root
+ (id)alloc { return 0; }
- (id)init { return self; }
@end

@interface Child : Root
- (int)value;
+ (int)count;
@end

@implementation Child
- (int)value { return 1; }
+ (int)count { return 2; }
@end

// Its superclass is not in this module.
@interface Local : Object
@end

@implementation Local
@end
