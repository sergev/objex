// Blocks that capture nothing: global blocks, and calling a block.
#include "objex.h"

int (^t_square)(int) = ^(int x) { return x * x; };

int t_call(int (^b)(int)) { return b(3); }

int t_local(void)
{
    int (^b)(int) = ^(int x) { return x + 1; };   // also global
    return b(2);
}
