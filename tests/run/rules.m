// The rules of questions (docs/Semantics.md §5-§7, §9): a question
// changes nothing but its own new objects, cannot ask itself, and keeps
// failing until something it consulted changes.
#include "test.h"

extern struct { long ran, reused, cutoff, kept; } objex_counters;

typedef struct { long sum, count; double mean; } Stats;
typedef struct { float x, y; } Pair;

static int runs;
static int live;

@interface Part : Object
@property long weight;
@end
@implementation Part
- (instancetype)init
{
    live++;
    return self;
}
- (void)dealloc { live--; }
@end

@interface Error : Object
@property long code;
@end
@implementation Error
@end

@interface Model : Object
@property long seed;
@property Model *next;
@property Part *part;
@property (weak) Part *watched;
@property (readonly) BOOL watching;
@property (readonly) long sneaky;
@property (readonly) Part *built;
@property (readonly) long loop;
@property (readonly) long risky;
@property (readonly) Stats stats;
@property (readonly) Pair pair;
@property (readonly) Number *boxed;
@property (readonly) Array *list;
@property (readonly) long viaList;
@property (readonly) long nextBoxed;
@property (readonly) long partWeight;
- (long)weigh:(Part *)part;
@end

@implementation Model
// Changes its receiver: a fault.
- (long)sneaky
{
    self.seed = 5;
    return 1;
}
// Makes an object and changes it: allowed, it is the question's own.
- (Part *)built
{
    runs++;
    Part *p = [Part new];
    p.weight = self.seed;
    p.weight = p.weight * 2;
    return p;
}
- (long)loop { return self.next.loop + 1; }
- (long)risky
{
    runs++;
    if (self.seed < 0) {
        Error *e = [Error new];
        e.code = self.seed;
        @throw e;
    }
    return self.seed * 10;
}
- (Stats)stats
{
    runs++;
    return (Stats){self.seed, 2, self.seed / 2.0};
}
- (Pair)pair { return (Pair){self.seed, self.seed + 0.5f}; }
- (Number *)boxed
{
    runs++;
    return @(self.seed / 10);
}
- (Array *)list { return @[@(self.seed / 10), @"x"]; }
- (long)viaList
{
    runs++;
    return self.list.count + self.boxed.longValue;
}
- (long)nextBoxed
{
    runs++;
    return self.next.boxed.longValue;
}
- (long)partWeight { return self.part.weight; }
- (BOOL)watching { return self.watched != nil; }
- (long)weigh:(Part *)part
{
    runs++;
    return part.weight + self.seed;
}
@end

int main(void)
{
    Model *m = [Model new];
    m.seed = 21;

    @try {
        printf("sneaky %ld\n", m.sneaky);
    } @catch (Fault *f) {
        printf("fault: %s; seed still %ld\n", f.text, m.seed);
    }

    // The answer is one object, however often it is asked for.
    Part *p = m.built;
    printf("built %ld, same object %d, ran %d\n", p.weight, m.built == p, runs);
    m.seed = 30;
    printf("built again %ld, a new object %d, ran %d\n", m.built.weight, m.built != p, runs);

    // A question that asks itself.
    Model *ring = [Model new];
    ring.next = ring;
    @try {
        printf("loop %ld\n", ring.loop);
    } @catch (Fault *f) {
        printf("fault: %s\n", f.text);
    }
    ring.next = nil;
    printf("loop without the ring %ld\n", ring.loop);

    // A failed question keeps failing, with the same exception, and
    // without running, until its receiver changes.
    runs = 0;
    m.seed = -3;
    id first = nil;
    for (int i = 0; i < 3; i++) {
        @try {
            printf("risky %ld\n", m.risky);
        } @catch (Error *e) {
            printf("failed with %ld, same exception %d, ran %d\n", e.code,
                   first == nil || first == e, runs);
            first = e;
        }
    }
    m.seed = 4;
    printf("risky %ld, ran %d\n", m.risky, runs);

    // Structs, in memory and in registers.
    runs = 0;
    Stats s = m.stats, s2 = m.stats;
    Pair pr = m.pair, pr2 = m.pair;
    printf("stats %ld %ld %g / %ld %ld %g, ran %d; pair %g %g / %g %g\n", s.sum, s.count, s.mean,
           s2.sum, s2.count, s2.mean, runs, pr.x, pr.y, pr2.x, pr2.y);

    // A question is asked again when its receiver has changed, even if
    // what it asks comes out the same.
    runs = 0;
    m.seed = 41;
    printf("viaList %ld, ran %d\n", m.viaList, runs);
    m.seed = 49;
    printf("viaList %ld, ran %d\n", m.viaList, runs);

    // But an answer that is a Value equal to the one before stops the
    // work there: seeds 41..49 all box to 4, and the other model's
    // question is not run again.
    Model *other = [Model new];
    other.next = m;
    runs = 0;
    printf("nextBoxed %ld, ran %d\n", other.nextBoxed, runs);
    m.seed = 42;
    printf("nextBoxed %ld, ran %d (only boxed)\n", other.nextBoxed, runs);
    m.seed = 50;
    printf("nextBoxed %ld, ran %d (both)\n", other.nextBoxed, runs);

    // A question about another object is asked again when that object
    // changes, and when it is replaced.
    Part *part = [Part new];
    part.weight = 3;
    m.part = part;
    printf("part weight %ld\n", m.partWeight);
    part.weight = 4;
    printf("part weight %ld\n", m.partWeight);
    m.part = nil;
    part = nil;
    printf("part weight %ld, live parts %d\n", m.partWeight, live);

    // A __weak read depends on the life of its target.
    {
        Part *seen = [Part new];
        m.watched = seen;
        printf("watching %d\n", m.watching);
    }
    printf("watching %d\n", m.watching);

    // An argument that dies: a later object at the same address is
    // another question.
    runs = 0;
    void *where;
    {
        Part *x = [Part new];
        x.weight = 1;
        where = (__bridge void *)x;
        printf("weigh %ld %ld, ran %d\n", [m weigh:x], [m weigh:x], runs);
    }
    {
        Part *y = [Part new];
        y.weight = 2;
        printf("weigh %ld, ran %d, same address %d\n", [m weigh:y], runs,
               (__bridge void *)y == where);
    }

    // The receiver dies with its answers; a new object starts afresh.
    runs = 0;
    for (int i = 0; i < 3; i++) {
        Model *t = [Model new];
        t.seed = i;
        printf("stats of a new model %ld, ran %d\n", t.stats.sum, runs);
    }
    printf("live parts %d\n", live);
    return 0;
}
