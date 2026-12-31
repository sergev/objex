// Sends to super, from instance and class methods.
#include "objex.h"

@interface Base : Object
- (int)m:(int)a;
+ (id)make;
@end

@implementation Base
- (int)m:(int)a { return a; }
+ (id)make { return [[self alloc] init]; }
@end

@interface Derived : Base
@end

@implementation Derived
- (int)m:(int)a { return [super m:a] + 1; }
+ (id)make { return [super make]; }
@end
