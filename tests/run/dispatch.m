// Sends to classes through the seed runtime: inherited and overridden
// class methods, arguments in registers and on the stack, results in
// integer and float registers and in memory, and a nil receiver.
int printf(const char *, ...);

typedef struct { long a, b, c, d, e; } Big;

__attribute__((objc_root_class))
@interface Base
+ (int)answer;
+ (const char *)name;
+ (double)scale:(double)x by:(int)k;
+ (long)sum:(long)a :(long)b :(long)c :(long)d :(long)e :(long)f :(long)g :(long)h;
+ (Big)big:(long)n;
@end

@implementation Base
+ (int)answer { return 42; }
+ (const char *)name { return "Base"; }
+ (double)scale:(double)x by:(int)k { return x * k; }
+ (long)sum:(long)a :(long)b :(long)c :(long)d :(long)e :(long)f :(long)g :(long)h
{
    return a + 10 * b + 100 * c + 1000 * d + 10000 * e + 100000 * f + 1000000 * g +
           10000000 * h;
}
+ (Big)big:(long)n { return (Big){n, n + 1, n + 2, n + 3, n + 4}; }
@end

@interface Derived : Base
@end

@implementation Derived
+ (const char *)name { return "Derived"; }
@end

int main(void)
{
    printf("answer %d\n", [Base answer]);
    printf("inherited %d\n", [Derived answer]);
    printf("names %s %s\n", [Base name], [Derived name]);
    printf("scale %g\n", [Derived scale:1.5 by:4]);
    // Six of the eight arguments are in registers, two on the stack.
    printf("sum %ld\n", [Base sum:1 :2 :3 :4 :5 :6 :7 :8]);
    Big b = [Derived big:10];
    printf("big %ld %ld %ld %ld %ld\n", b.a, b.b, b.c, b.d, b.e);
    Class none = 0;
    printf("nil %d %g\n", [none answer], [none scale:2.0 by:3]);
    return 0;
}
