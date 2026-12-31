// Instances: allocation, ivars of every kind, inheritance, super,
// categories, +load and +initialize, and the class of an object.
#include "test.h"

typedef struct { double x, y; } Point;

@interface Shape : Object {
@public
    int pub;
    id obj;
@protected
    char c;
    Point origin;
@private
    unsigned flag : 1;
    unsigned kind : 3;
    double weight;
}
- (void)fill;
- (void)show;
- (const char *)what;
@end

@implementation Shape {
    short impl;
}
+ (void)load { printf("load Shape\n"); }
+ (void)initialize { printf("initialize %s\n", [self name]); }
- (void)fill
{
    pub = 1;
    c = 'c';
    origin = (Point){2.5, 3.5};
    flag = 1;
    kind = 5;
    weight = 4.5;
    impl = -6;
}
- (void)show
{
    printf("%s: %d %c %g %g %u %u %g %d\n", [self what], pub, c ? c : 0x2d, origin.x, origin.y, flag, kind,
           weight, impl);
}
- (const char *)what { return "shape"; }
@end

@interface Square : Shape {
@public
    char tag;
    long side;
}
@end

@implementation Square
+ (void)load { printf("load Square\n"); }
- (void)fill
{
    [super fill];
    tag = 't';
    side = 7;
}
- (void)show
{
    [super show];
    printf("  square: %c %ld\n", tag, side);
}
- (const char *)what { return "square"; }
@end

@interface Shape (Area)
- (double)area;
+ (int)sides;
@end

@implementation Shape (Area)
- (double)area { return origin.x * origin.y; }
+ (int)sides { return 4; }
// A category's method replaces the class's. The compiler warns of it.
#pragma clang diagnostic ignored "-Wobjc-protocol-method-implementation"
- (const char *)what { return "shape (category)"; }
@end

// A class with no ivars at all, and a subclass with one byte.
@interface Empty : Object
@end
@implementation Empty
@end

@interface Byte : Empty {
@public
    char b;
}
@end
@implementation Byte
@end

int main(void)
{
    printf("main\n");
    Shape *s = [Shape new];
    [s show];
    [s fill];
    [s show];
    printf("pub from outside %d\n", s->pub);

    Square *q = [[Square alloc] init];
    [q fill];
    [q show];
    printf("area %g, sides %d\n", [q area], [Square sides]);
    printf("ivars keep apart: %d %ld\n", q->pub, q->side);

    printf("class %s, superclass %s, root's superclass %s\n", [[q class] name],
           [[Square superclass] name], [Object superclass] ? "some" : "none");
    printf("kind of: %d %d %d\n", [q isKindOf:[Shape class]], [q isKindOf:[Object class]],
           [s isKindOf:[Square class]]);
    printf("responds: %d %d\n", [q respondsTo:@selector(area)], [q respondsTo:@selector(volume)]);
    printf("class object: %d %s\n", [Square isEqual:[q class]], [[Square class] name]);

    // Rows are reused, and come back zeroed.
    Byte *first = [Byte new];
    first->b = 9;
    void *where = (__bridge void *)first;
    first = nil;
    Byte *again = [Byte new];
    printf("reused %d, zeroed %d\n", (__bridge void *)again == where, again->b == 0);

    // Many objects of one class, more than a chunk holds.
    enum { N = 20000 };
    static Square *all[N];
    for (int i = 0; i < N; i++) {
        all[i] = [Square new];
        all[i]->side = i;
    }
    long sum = 0;
    for (int i = 0; i < N; i++)
        sum += all[i]->side + ([all[i] class] == [Square class]);
    printf("sum %ld\n", sum);
    Empty *e = [Empty new], *e2 = [Empty new];
    printf("empty objects differ: %d\n", e != e2);
    return 0;
}
