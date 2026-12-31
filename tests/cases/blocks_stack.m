// Blocks that capture: scalars, objects, other blocks, C structs with
// objects. Stack blocks and their copy/dispose helpers. Without ARC
// (blocks_stack) and with (blocks_stack_arc).
#include "objex.h"

typedef void (^Action)(void);

void t_take(Action a);

void t_scalar(int x, double d)
{
    t_take(^{ t_use_int(x + (int)d); });
}

void t_object(id o)
{
    t_take(^{ t_use(o); });
}

void t_block(Action inner)
{
    t_take(^{ inner(); });
}

void t_self_struct(void)
{
    struct { int a; char b; } s = { 1, 2 };
    t_take(^{ t_use_int(s.a + s.b); });
}

// Copy a block explicitly: the runtime's _Block_copy.
void *_Block_copy(const void *);
void _Block_release(const void *);

void t_copy(int x)
{
    Action a = ^{ t_use_int(x); };
    void *heap = _Block_copy((__bridge const void *)a);
    _Block_release(heap);
}
