// Keepers: blocks the runtime runs again when what they consulted has
// changed (docs/Semantics.md §10), and moments (§8).
#include "test.h"

@interface Counter : Object
@property long value;
@property (readonly) BOOL even;
- (void)bump;
@end
@implementation Counter
- (BOOL)even { return self.value % 2 == 0; }
- (void)bump { self.value = self.value + 1; }
@end

@interface Label : Object
@property long shown;
@end
@implementation Label
@end

int main(void)
{
    Counter *a = [Counter new], *b = [Counter new];

    Keeper *sum = [World keep:^{ printf("  sum %ld\n", a.value + b.value); }];
    Keeper *parity = [World keep:^{ printf("  a is %s\n", a.even ? "even" : "odd"); }];

    printf("a.value = 1\n");
    a.value = 1;
    printf("a.value = 3 (still odd)\n");
    a.value = 3;
    printf("b.value = 10\n");
    b.value = 10;
    printf("the same value again (sum read b itself, so it runs)\n");
    b.value = 10;

    printf("one moment, three changes\n");
    @synchronized (World.moment) {
        [a bump];
        [b bump];
        [b bump];
        printf("  (the moment is still open)\n");
    }

    printf("a moment that leaves no difference\n");
    @synchronized (World.moment) {
        a.value = 100;
        a.value = 4;
    }

    // A keeper that makes changes: they are the next moment, which wakes
    // another keeper.
    Label *label = [Label new];
    Keeper *mirror = [World keep:^{ label.shown = a.value * 2; }];
    Keeper *echo = [World keep:^{ printf("  label shows %ld\n", label.shown); }];
    printf("a.value = 7\n");
    a.value = 7;

    printf("stop the sum\n");
    [sum stop];
    b.value = 0;
    printf("b changed, a.value = 8\n");
    a.value = 8;

    // A keeper that wakes itself for ever is a fault.
    [parity stop];
    [mirror stop];
    [echo stop];
    Counter *loop = [Counter new];
    @try {
        [World keep:^{ loop.value = loop.value + 1; }];
        printf("not reached\n");
    } @catch (Fault *f) {
        printf("fault: %s (after %ld rounds)\n", f.text, loop.value);
    }
    // The keeper was stopped: a later moment ends quietly.
    loop.value = 0;
    printf("then %ld\n", loop.value);
    return 0;
}
