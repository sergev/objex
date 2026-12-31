// The cost of a message, by what the runtime makes of it. Each line is the
// time of one send, in nanoseconds, as the mean over a loop; the cost of
// the loop itself is measured first and taken off.
#include <objex.h>

int printf(const char *, ...);
struct timespec { long tv_sec, tv_nsec; };
int clock_gettime(int clock, struct timespec *ts);

static double now(void)
{
    struct timespec ts;
    clock_gettime(1, &ts); // CLOCK_MONOTONIC
    return ts.tv_sec * 1e9 + ts.tv_nsec;
}

@interface Point : Object <Value>
@property (readonly) long x;
- (instancetype)initWithX:(long)x;
@end
@implementation Point {
    long _x;
}
- (instancetype)initWithX:(long)x
{
    _x = x;
    return self;
}
- (long)x { return _x; }
@end

@interface Cell : Object
@property (nonatomic) long value;       // plain accessors
@property Cell *next;                   // atomic object accessors
@property (readonly) long twice;        // remembered questions
@property (readonly) long chain;
@property (readonly) long sum10;
- (long)plus:(long)a times:(long)b;
- (void)bump;
- (void)bumpNext;
- (oneway void)later;
@end

@implementation Cell
- (long)twice { return self.value * 2; }
- (long)chain { return self.next.twice + 1; }
// Reads ten cells: ten dependencies.
- (long)sum10
{
    long sum = 0;
    Cell *c = self;
    for (int i = 0; i < 10; i++, c = c.next)
        sum += c.value;
    return sum;
}
- (long)plus:(long)a times:(long)b { return (self.value + a) * b; }
- (void)bump { _value++; }
- (void)bumpNext { [self.next bump]; }
- (oneway void)later { _value++; }
@end

__attribute__((noinline)) static long function(long x) { return x + 1; }

static long sink;
static double base; // the loop alone, per round

#define MEASURE(what, n, body)                                               \
    do {                                                                     \
        double t0 = now();                                                   \
        for (long i = 0; i < (n); i++) {                                     \
            body;                                                            \
        }                                                                    \
        double each = (now() - t0) / (n);                                    \
        printf("%-58s %8.1f ns\n", what, each - base);                       \
    } while (0)

int main(void)
{
    enum { N = 2000000 };
    Cell *c = [Cell new], *d = [Cell new];
    c.value = 3;
    c.next = d;
    d.value = 4;
    // A ring of ten for sum10.
    Cell *ring[10];
    for (int i = 0; i < 10; i++)
        ring[i] = [Cell new];
    for (int i = 0; i < 10; i++)
        ring[i].next = ring[(i + 1) % 10];
    Point *p = [[Point alloc] initWithX:5];
    Number *n = @7;
    String *s = @"a string that is not packed into the pointer";

    double t0 = now();
    for (long i = 0; i < N * 10; i++)
        sink += i;
    base = (now() - t0) / (N * 10);
    printf("%-58s %8.1f ns\n\n", "(the loop alone)", base);

    printf("-- no meaning added\n");
    MEASURE("a C function call", N * 10, sink += function(i));
    MEASURE("a send to nil", N * 10, sink += [(Cell *)nil value]);
    MEASURE("a method of Object: [c class]", N, sink += (long)[c class]);
    MEASURE("a question to a Value: p.x", N, sink += p.x);
    MEASURE("a question to a library Value: n.longValue", N, sink += n.longValue);
    MEASURE("a question to a constant string: s.length", N, sink += s.length);

    printf("\n-- questions\n");
    MEASURE("a compiler-written getter: c.value", N, sink += c.value);
    MEASURE("an atomic object getter: c.next", N, sink += (long)c.next);
    MEASURE("a remembered question, known: c.twice", N, sink += c.twice);
    MEASURE("the same with two arguments: [c plus:1 times:2]", N, sink += [c plus:1 times:2]);
    MEASURE("with new arguments each time: [c plus:i times:2]", N / 40, sink += [c plus:i times:2]);
    MEASURE("one that asks another: c.chain", N, sink += c.chain);
    MEASURE("one with ten dependencies, known: sum10", N, sink += ring[0].sum10);

    printf("\n-- changes, each a moment of its own\n");
    MEASURE("a compiler-written setter: c.value = i", N / 4, c.value = i);
    MEASURE("a method: [c bump]", N / 4, [c bump]);
    MEASURE("a method that changes another object: [c bumpNext]", N / 4, [c bumpNext]);
    MEASURE("a oneway method, sent at once: [c later]", N / 4, [c later]);

    printf("\n-- changes inside one moment\n");
    @synchronized (World.moment) {
        MEASURE("a compiler-written setter: c.value = i", N, c.value = i);
        MEASURE("a method: [c bump]", N / 4, [c bump]);
        MEASURE("a method that changes another object: [c bumpNext]", N / 4, [c bumpNext]);
    }

    printf("\n-- a change, then the questions it makes untrue\n");
    MEASURE("c.value = i; c.twice", N / 4, c.value = i; sink += c.twice);
    MEASURE("d.value = i; c.chain (two questions)", N / 4, d.value = i; sink += c.chain);
    MEASURE("d.value = i / 2; c.chain (twice is as before every other time)", N / 4,
            d.value = i >> 1; sink += c.chain);
    MEASURE("ring[5].value = i; sum10 (ten dependencies)", N / 4,
            ring[5].value = i; sink += ring[0].sum10);

    printf("\n-- with a keeper that asks c.twice\n");
    __block long woken = 0;
    Keeper *k = [World keep:^{ woken += c.twice; }];
    MEASURE("c.value = i (wakes the keeper)", N / 4, c.value = i);
    MEASURE("d.value = i (does not)", N / 4, d.value = i);
    [k stop];
    sink += woken;

    printf("\n-- making objects\n");
    MEASURE("[Cell new], released", N / 2, sink += (long)[Cell new]);
    MEASURE("a new Value each time: [[Point alloc] initWithX:i]", N / 4,
            sink += (long)[[Point alloc] initWithX:i]);
    MEASURE("an equal Value each time: [[Point alloc] initWithX:5]", N / 4,
            sink += (long)[[Point alloc] initWithX:5]);
    MEASURE("a number: @(i)", N / 4, sink += (long)@(i));
    MEASURE("the same number: @7", N / 4, sink += (long)@7);

    printf("\n-- worlds\n");
    World *w = [World new];
    @synchronized (w) {
        d.value = 1000;
    }
    MEASURE("entering and leaving a world that differs in one object", N / 4,
            @synchronized (w) { sink += 1; });
    MEASURE("the same, asking c.chain in it and outside", N / 4,
            @synchronized (w) { sink += c.chain; } sink += c.chain);
    return sink == 12345;
}
