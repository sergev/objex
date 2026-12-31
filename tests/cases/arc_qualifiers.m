// Ownership qualifiers other than __strong and __weak: __unsafe_unretained,
// __autoreleasing, out-parameters, and strong pointers in C structs.
#include "objex.h"

@interface Thing : Object
- (int)tryWith:(id *)error;
@end

void t_unsafe(id x)
{
    __unsafe_unretained id u = x;
    t_use(u);
}

void t_autoreleasing(__autoreleasing id *out)
{
    *out = t_get();
}

int t_out_param(Thing *t)
{
    id error = 0;                 // strong: passed by writeback
    int r = [t tryWith:&error];
    t_use(error);
    return r;
}

typedef struct { id a; id b; } Pair;   // C struct with strong fields

void t_pair(id x)
{
    Pair p = { x, x };
    Pair q = p;
    t_use(q.a);
}
