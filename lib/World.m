#include "private.h"

void *objex_keep(id block);
void objex_keeper_stop(void *keeper);
void *objex_world_new(id object);
void objex_world_free(void *world);
void objex_world_commit(void *world);
void objex_history(long moments);
int objex_undo(void);
int objex_redo(void);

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

@implementation World {
    void *handle; // the runtime's world: it must be the first ivar
}

- (instancetype)init
{
    handle = objex_world_new(self);
    return self;
}

- (void)dealloc
{
    objex_world_free(handle);
    [super dealloc];
}

- (void)commit { objex_world_commit(handle); }

+ (Keeper *)keep:(void (^)(void))block
{
    Keeper *k = objex_alloc([Keeper class]);
    k->handle = objex_keep(block);
    return objc_autorelease(k);
}

+ (Moment *)moment
{
    static Moment *moment;
    if (!moment)
        moment = objex_alloc([Moment class]);
    return moment;
}

+ (void)keepHistory:(long)moments { objex_history(moments); }
+ (BOOL)undo { return objex_undo(); }
+ (BOOL)redo { return objex_redo(); }

@end

// The runtime knows the object of [World moment] by its class.
@implementation Moment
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
