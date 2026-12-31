// A root class with no instance variables at all, not even isa, and a
// subclass that adds one. Nothing in the output needs an isa.
typedef __SIZE_TYPE__ size_t;

__attribute__((objc_root_class))
@interface Bare
+ (id)make;
- (int)answer;
@end

@implementation Bare
+ (id)make { return (id)0; }
- (int)answer { return 42; }
@end

@interface Leaf : Bare {
    int n;
}
- (int)count;
@end

@implementation Leaf
- (int)count { return n; }
@end

int t_bare(void)
{
    Leaf *l = [Leaf make];
    return [l answer] + [l count];
}
