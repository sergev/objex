// Manual retain/release (no ARC): retain, release and autorelease are
// plain messages; nothing else is called for the programmer.
#include "objex.h"

id t_mrr(id x)
{
    [x retain];
    [x release];
    return [x autorelease];
}

@interface Owner : Object {
    id ivar;
}
@end

@implementation Owner
- (void)dealloc
{
    [ivar release];
    [super dealloc];
}
@end
