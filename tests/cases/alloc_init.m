// Method families and ownership attributes under ARC: alloc, new, copy,
// mutableCopy, init, and explicit annotations.
#include "objex.h"

@interface Thing : Object
- (id)copy;
- (id)mutableCopy;
- (id)initWithValue:(int)v;
- (id)make __attribute__((ns_returns_retained));
- (id)peek __attribute__((ns_returns_not_retained));
- (void)take:(id) __attribute__((ns_consumed)) x;
- (void)eat __attribute__((ns_consumes_self));
+ (id)allocLike;   // alloc family by name
@end

id t_alloc_init(void) { return [[Thing alloc] init]; }
id t_new(void) { return [Thing new]; }
id t_copy(Thing *t) { return [t copy]; }
id t_mutable(Thing *t) { return [t mutableCopy]; }
id t_init_value(void) { return [[Thing alloc] initWithValue:1]; }
id t_make(Thing *t) { return [t make]; }
id t_peek(Thing *t) { return [t peek]; }
void t_take(Thing *t, id x) { [t take:x]; }
void t_eat(Thing *t) { [t eat]; }
id t_alloc_like(void) { return [Thing allocLike]; }

@implementation Thing
- (id)initWithValue:(int)v
{
    self = [super init];
    return self;
}
@end
