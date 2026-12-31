#include "private.h"

void *objex_keep(id block);
void objex_keeper_stop(void *keeper);

@implementation Keeper {
@public
    void *handle; // the runtime's keeper; null once stopped
}

- (void)stop
{
    if (handle)
        objex_keeper_stop(handle);
    handle = 0;
}

@end

@implementation World

+ (Keeper *)keep:(void (^)(void))block
{
    Keeper *k = objex_alloc([Keeper class]);
    k->handle = objex_keep(block);
    return objc_autorelease(k);
}

@end

// The runtime makes a Fault and stores the text in its only ivar.
@implementation Fault {
    char *text;
}

- (const char *)text { return text; }

- (void)dealloc
{
    free(text);
    [super dealloc];
}

@end
