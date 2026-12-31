// Blocks under ARC: stored to strong variables, returned, passed as
// arguments, captured by other blocks.
#include "objex.h"

typedef int (^Fn)(int);

Fn t_global_fn;

Fn t_make(int k)
{
    return ^(int x) { return x + k; };       // copied: objc_retainBlock
}

void t_store(int k)
{
    t_global_fn = ^(int x) { return x * k; };
}

void t_pass(int k, void (^sink)(Fn))
{
    sink(^(int x) { return x - k; });
}

Fn t_nest(Fn f)
{
    return ^(int x) { return f(f(x)); };
}
