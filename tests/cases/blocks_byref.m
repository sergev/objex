// __block variables: scalar, object and block, and their byref structs.
#include "objex.h"

void t_take(void (^)(void));

void t_byref_scalar(void)
{
    __block int n = 0;
    t_take(^{ n++; });
    t_use_int(n);
}

void t_byref_object(void)
{
    __block id o = 0;
    t_take(^{ o = t_get(); });
    t_use(o);
}

void t_byref_block(void)
{
    __block void (^b)(void) = 0;
    t_take(^{ b = 0; });
}
