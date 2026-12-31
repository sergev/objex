// Message sends: every kind of return value, arguments, varargs, nil.
#include "objex.h"

typedef struct { int a, b; } Small;              // returned in registers
typedef struct { long a, b, c, d, e; } Big;      // returned in memory

@interface Foo : Object
- (void)v;
- (int)i;
- (long long)ll;
- (float)f;
- (double)d;
- (long double)ld;
- (id)o;
- (Small)small;
- (Big)big;
- (int)add:(int)a to:(int)b;
- (double)mix:(char)c short:(short)s float:(float)f ptr:(void *)p;
- (void)log:(id)fmt, ...;
+ (id)make;
@end

long double t_ld;

void t_send(Foo *o)
{
    [o v];
    t_use_int([o i]);
    t_use_int([o ll]);
    t_use_int((long)[o f]);
    t_use_int((long)[o d]);
    t_ld = [o ld];
    t_use([o o]);
    t_use_int([o small].a);
    t_use_int([o big].e);
    t_use_int([o add:1 to:2]);
    t_use_int((long)[o mix:'c' short:2 float:3.0f ptr:0]);
    [o log:o, 1, 2.0, o];
    t_use([Foo make]);
    t_use([(id)0 o]);
}

// A send to id, of a selector the compiler knows from Foo.
void t_send_id(id o)
{
    t_use([o o]);
}
