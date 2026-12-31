// @compatibility_alias: a second name for a class, registered at load.
#include "objex.h"

@interface Box : Object
+ (id)box;
@end

@compatibility_alias Crate Box;

id t_alias(void) { return [Crate box]; }
