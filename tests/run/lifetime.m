// The life of objects under ARC: release at the end of scope, strong
// ivars, -dealloc, autorelease pools, __weak, and properties.
#include "test.h"

static int live;

@interface Node : Object
@property (nonatomic) Node *next;       // strong, stored directly
@property Node *other;                  // strong, through the runtime
@property (weak) Node *back;
@property (copy) String *label;
@property (nonatomic) int number;
@property (readonly) const char *name;
+ (instancetype)named:(const char *)name;
@end

@implementation Node {
    const char *_name;
}
+ (instancetype)named:(const char *)name
{
    Node *n = [self new];
    n->_name = name;
    live++;
    return n;
}
- (const char *)name { return _name; }
- (void)dealloc
{
    live--;
    printf("dealloc %s\n", _name);
}
@end

typedef struct { long a, b, c; } Triple;

@interface Holder : Object
@property Triple triple;                // a struct, through the runtime
@property (nonatomic) Triple plain;
@end
@implementation Holder
@end

static Node *make(const char *name) { return [Node named:name]; }

int main(void)
{
    {
        Node *a = make("a");
        printf("scope has %s, live %d\n", a.name, live);
    }
    printf("after scope: live %d\n", live);

    // A chain held by strong ivars dies from its head.
    {
        Node *head = make("head");
        head.next = make("middle");
        head.next.next = make("tail");
        head.other = make("other");
        printf("chain: live %d\n", live);
        head.other = nil;
        printf("other cleared: live %d\n", live);
    }
    printf("after chain: live %d\n", live);

    // Autoreleased objects live to the end of the pool.
    @autoreleasepool {
        Node *p = make("pooled");
        __autoreleasing Node *q = p;
        p = nil;
        printf("in pool: live %d, %s\n", live, q.name);
    }
    printf("after pool: live %d\n", live);

    // __weak reads nil when the object is gone.
    __weak Node *w;
    {
        Node *target = make("target");
        Node *owner = make("owner");
        owner.back = target;
        w = target;
        printf("weak set: %s %s\n", w.name, owner.back.name);
        target = nil;
        printf("weak after: %d %d\n", w == nil, owner.back == nil);
    }
    __weak Node *w2 = w;
    printf("copied weak: %d, live %d\n", w2 == nil, live);

    // A weak reference to an object that never dies.
    __weak id cls = [Node class];
    __weak String *text = @"a constant string, too long to be packed";
    printf("immortal: %d %d\n", cls != nil, text != nil);

    // copy keeps a Value as it is.
    Node *n = make("n");
    String *s = [@"lab" with:@"el"];
    n.label = s;
    printf("label %s, same object %d\n", n.label.UTF8String, n.label == s);
    n.number = 5;
    n.number += 2;
    printf("number %d\n", n.number);
    n = nil;

    Holder *h = [Holder new];
    h.triple = (Triple){1, 2, 3};
    h.plain = (Triple){4, 5, 6};
    Triple t = h.triple, u = h.plain;
    printf("structs %ld %ld %ld %ld %ld %ld\n", t.a, t.b, t.c, u.a, u.b, u.c);
    printf("end: live %d\n", live);
    return 0;
}
