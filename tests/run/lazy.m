// A change with an argument the runtime cannot place (a struct by value)
// is entered by a jump. Its moment ends at the next message sent from
// above it, and if it throws it is not undone by itself.
#include "test.h"

typedef struct { long dx, dy, dz; } Step;

@interface Dot : Object
@property long x, y;
- (void)move:(Step)step;
@end

@implementation Dot
- (void)move:(Step)step
{
    self.x = self.x + step.dx;
    self.y = self.y + step.dy;
    if (step.dz)
        @throw @"no third dimension";
}
@end

int main(void)
{
    Dot *d = [Dot new];
    Keeper *k = [World keep:^{ printf("  keeper: %ld %ld\n", d.x, d.y); }];
    printf("move\n");
    [d move:(Step){1, 2, 0}];
    printf("moved (the keeper has not run yet)\n");
    printf("x is %ld\n", d.x);
    @try {
        [d move:(Step){10, 20, 30}];
    } @catch (String *s) {
        printf("caught: %s\n", s.UTF8String);
    }
    printf("still %ld %ld\n", d.x, d.y);
    [k stop];
    return 0;
}
