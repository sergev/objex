// Blocks: constant and stack blocks, copies, __block variables shared by
// a function and its blocks, and captured objects.
#include "test.h"

static int live;

typedef int (^IntBlock)(int);
typedef void (^Action)(void);

@interface Thing : Object
@property (nonatomic) int value;
@property (copy) IntBlock rule;   // the setter sends -copy
@end
@implementation Thing
- (instancetype)init
{
    live++;
    return self;
}
- (void)dealloc { live--; }
@end

static IntBlock adder(int n)
{
    return ^(int x) { return x + n; };   // copied to return it
}

static Action counter(int *calls)
{
    __block int count = 0;
    return ^{
        count++;
        *calls = count;
    };
}

static void twice(Action a)
{
    a();
    a();
}

int main(void)
{
    IntBlock constant = ^(int x) { return x * 2; };
    printf("constant %d\n", constant(21));

    int k = 10;
    IntBlock onStack = ^(int x) { return x + k; };
    printf("stack %d\n", onStack(1));

    IntBlock add5 = adder(5), add7 = adder(7);
    printf("copied %d %d\n", add5(1), add7(1));

    // A __block variable seen from the function and from a block.
    __block int total = 0;
    Action bump = ^{ total += 3; };
    twice(bump);
    total += 100;
    twice(bump);
    printf("byref %d\n", total);

    // A __block variable that outlives its function.
    int calls = 0;
    Action c = counter(&calls);
    c();
    c();
    c();
    printf("counter %d\n", calls);

    // A captured object lives as long as the block.
    Action show;
    {
        Thing *t = [Thing new];
        t.value = 42;
        show = ^{ printf("captured %d, live %d\n", t.value, live); };
    }
    show();
    show = nil;
    printf("released: live %d\n", live);

    // A __block object variable, and a block capturing a block.
    {
        __block Thing *slot = [Thing new];
        Action replace = ^{ slot = [Thing new]; slot.value = 9; };
        Action outer = ^{ replace(); };
        printf("before: live %d\n", live);
        outer();
        printf("replaced: value %d, live %d\n", slot.value, live);
    }
    printf("end: live %d\n", live);

    // A weak capture does not keep the object.
    {
        Thing *t = [Thing new];
        __weak Thing *weak = t;
        Action peek = ^{ printf("weak capture alive %d\n", weak != nil); };
        peek();
        t = nil;
        peek();
    }

    // Blocks answer messages: they are instances of Block.
    {
        int base = 100;
        IntBlock onStack = ^(int x) { return x + base; };
        IntBlock copied = [onStack copy];
        printf("copied block %d, a Block %d, responds to copy %d\n", copied(1),
               [copied isKindOf:[Block class]], [copied respondsTo:@selector(copy)]);
        Thing *t = [Thing new];
        t.rule = ^(int x) { return x * base; };
        printf("copy property %d\n", t.rule(3));
    }
    return 0;
}
