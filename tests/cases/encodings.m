// Type encodings: @encode of each kind of type, and the encodings the
// compiler stores in method, ivar and property metadata.
#include "objex.h"

typedef struct Point { double x, y; } Point;
union U { int i; float f; };
struct Bits { unsigned a : 3; unsigned b : 5; };

@interface Enc : Object {
    char c; unsigned char uc; short s; unsigned short us;
    int i; unsigned ui; long l; unsigned long ul;
    long long ll; unsigned long long ull;
    float f; double d; long double ld; _Bool b;
    char *str; void *ptr; int *ip; id o; Class cls; SEL sel;
    Point pt; union U u; struct Bits bits; int arr[4];
    void (^blk)(void); Enc *typed; _Complex double cd;
    __int128 i128;
}
- (Point)m:(int)a b:(id)b c:(SEL)c d:(char *)d e:(Point *)e f:(void (^)(void))f;
- (oneway void)async;
- (void)inout:(inout int *)a in:(in int *)b out:(out int *)c bycopy:(bycopy id)d byref:(byref id)e;
@property (nonatomic, copy, readonly, getter=g) id prop;
@end

@implementation Enc
- (Point)m:(int)a b:(id)b c:(SEL)c d:(char *)d e:(Point *)e f:(void (^)(void))f { return *e; }
- (oneway void)async {}
- (void)inout:(inout int *)a in:(in int *)b out:(out int *)c bycopy:(bycopy id)d byref:(byref id)e {}
- (id)g { return 0; }
@end

const char *t_encodings[] = {
    @encode(char), @encode(unsigned char), @encode(short), @encode(int),
    @encode(long), @encode(long long), @encode(unsigned long long),
    @encode(float), @encode(double), @encode(long double), @encode(_Bool),
    @encode(void), @encode(char *), @encode(void *), @encode(id),
    @encode(Class), @encode(SEL), @encode(Enc *), @encode(Point),
    @encode(union U), @encode(struct Bits), @encode(int[4]),
    @encode(void (^)(void)), @encode(const int *), @encode(_Complex double),
    @encode(Point *), @encode(__int128),
};
