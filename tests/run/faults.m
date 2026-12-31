// What the runtime does with a program it cannot go on with. Each case
// ends the program, so the test runs one case, chosen at build time.
#include "test.h"

@interface Thing : Object
- (void)known;
- (void)unknown;   // declared, never implemented
@end
#pragma clang diagnostic ignored "-Wincomplete-implementation"
@implementation Thing
- (void)known {}
@end

int main(void)
{
    printf("start\n");
#if CASE == 1
    [[Thing new] unknown];
#elif CASE == 2
    @throw [Thing new];
#elif CASE == 3
    __unsafe_unretained Thing *dead;
    @autoreleasepool {
        Thing *t = [Thing new];
        dead = t;
    }
    [dead known];
#elif CASE == 4
    [[Thing new] copy];
#elif CASE == 5
    @synchronized ([Thing new]) {
    }
#endif
    printf("not reached\n");
    return 0;
}
