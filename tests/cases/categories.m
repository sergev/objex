// Categories and class extensions: on a class of this module, on a class
// from elsewhere, with class methods, protocols and properties.
#include "objex.h"

@protocol Printable
- (void)print;
@end

@interface Mine : Object
@end
@implementation Mine
@end

@interface Mine (Extra) <Printable>
- (int)extra;
+ (int)classExtra;
@property (readonly) int computed;
@end

@implementation Mine (Extra)
- (int)extra { return 1; }
+ (int)classExtra { return 2; }
- (void)print {}
- (int)computed { return 3; }
@end

// A category on a class that is not in this module.
@implementation Object (Helpers)
- (int)helper { return 4; }
@end

// A class extension adds methods to the main @implementation.
@interface Ext : Object
@end
@interface Ext ()
- (int)secret;
@end
@implementation Ext
- (int)secret { return 5; }
@end
