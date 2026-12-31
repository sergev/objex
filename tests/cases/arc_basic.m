// ARC with strong references: locals, arguments, assignment, returns of
// retained and autoreleased values. Compiled at -O0 (arc_basic) and -O2
// (arc_basic_O2), where the optimizer pairs the calls.
#include "objex.h"

@interface Thing : Object
+ (Thing *)thing;           // returns +0 (autoreleased)
- (Thing *)copy;            // copy family: returns +1
- (Thing *)peer;
@end

id t_global;

Thing *t_make(void)
{
    return [Thing thing];
}

Thing *t_copy(Thing *t)
{
    return [t copy];
}

void t_assign(Thing *a, Thing *b)
{
    Thing *local = a;
    local = b;
    t_global = local;
    t_use(local);
}

void t_call(void)
{
    Thing *t = [Thing thing];
    t_use([t peer]);
}

id t_return_arg(id x)
{
    return x;
}

// Bridged casts and a retained cast.
void *t_bridge(id x) { return (__bridge void *)x; }
void *t_retained(id x) { return (__bridge_retained void *)x; }
id t_transfer(void *p) { return (__bridge_transfer id)p; }
