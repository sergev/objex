// Exceptions: handlers by class, @finally, rethrow, unwinding through
// frames that release objects, @synchronized, and @autoreleasepool.
#include "test.h"

static int live;

void *objc_autoreleasePoolPush(void);
void objc_autoreleasePoolPop(void *);

@interface Error : Object
@property (nonatomic) int code;
+ (instancetype)newWithCode:(int)code;
- (void)raise;
@end
@implementation Error
+ (instancetype)newWithCode:(int)code
{
    Error *e = [self new];
    e.code = code;
    live++;
    return e;
}
- (void)dealloc { live--; }
- (void)raise { @throw self; }
@end

@interface Special : Error
@end
@implementation Special
@end

@interface Guard : Object
@end
@implementation Guard
- (void)dealloc { printf("  guard released\n"); }
@end

static void thrower(int kind)
{
    Guard *g = [Guard new];   // released while unwinding
    (void)g;
    if (kind == 1)
        @throw [Error newWithCode:1];
    if (kind == 2)
        @throw [Special newWithCode:2];
    if (kind == 3)
        @throw @"a string";
    if (kind == 4)
        [[Error newWithCode:4] raise];   // thrown from inside a method
}

static void try(int kind)
{
    @try {
        thrower(kind);
        printf("%d: no exception\n", kind);
    } @catch (Special *s) {
        printf("%d: Special %d\n", kind, s.code);
    } @catch (Error *e) {
        printf("%d: Error %d\n", kind, e.code);
    } @catch (id other) {
        printf("%d: other, a string: %d\n", kind, [other isKindOf:[String class]]);
    } @finally {
        printf("%d: finally\n", kind);
    }
}

static void rethrow(void)
{
    @try {
        thrower(2);
    } @catch (Error *e) {
        printf("rethrow: caught %d\n", e.code);
        @throw;
    }
}

static void finally_only(id lock)
{
    @try {
        @synchronized (lock) {
            thrower(1);
        }
    } @finally {
        printf("finally_only: finally\n");
    }
}

int main(void)
{
    // A thrown object is autoreleased: the pool ends its life.
    @autoreleasepool {
        for (int kind = 0; kind <= 4; kind++)
            try(kind);
    }
    printf("live %d\n", live);
    void *pool = objc_autoreleasePoolPush();

    @try {
        rethrow();
    } @catch (Special *s) {
        printf("main: Special %d again\n", s.code);
    }

    @try {
        finally_only([Guard new]);
    } @catch (...) {
        printf("main: caught all\n");
    }

    // A handler that throws another exception, caught further out.
    @try {
        @try {
            thrower(1);
        } @catch (Error *e) {
            @throw [Special newWithCode:e.code + 10];
        }
    } @catch (Error *e) {
        printf("replaced: %d\n", e.code);
    }

    // Nested handlers, both active at once.
    @try {
        thrower(1);
    } @catch (Error *outer) {
        @try {
            thrower(2);
        } @catch (Error *inner) {
            printf("nested: %d inside %d\n", inner.code, outer.code);
        }
        printf("nested: outer still %d\n", outer.code);
    }

    // An exception through a pool.
    @try {
        @autoreleasepool {
            thrower(2);
        }
    } @catch (id e) {
        printf("through a pool\n");
    }
    objc_autoreleasePoolPop(pool);
    printf("live %d\n", live);
    return 0;
}
