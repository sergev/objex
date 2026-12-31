// Exceptions: @throw, @try with typed and catch-all handlers, @finally,
// rethrow from a handler, and a function that only passes exceptions on.
#include "objex.h"

@interface Error : Object
@end
@interface Other : Error
@end

void t_throw(id e)
{
    @throw e;
}

void t_try(void)
{
    @try {
        t_use(t_get());
    } @catch (Other *o) {
        t_use(o);
    } @catch (Error *e) {
        t_use(e);
    } @catch (id any) {
        t_use(any);
    } @finally {
        t_use(0);
    }
}

void t_rethrow(void)
{
    @try {
        t_use(t_get());
    } @catch (Error *e) {
        @throw;
    }
}

void t_catch_all(void)
{
    @try {
        t_use(t_get());
    } @catch (...) {
        t_use(0);
    }
}

void t_finally_only(void)
{
    @try {
        t_use(t_get());
    } @finally {
        t_use(0);
    }
}

// A send inside @try: unwinding crosses the runtime.
@interface Error (Raise)
- (void)raise;
@end
void t_send(Error *e)
{
    @try {
        [e raise];
    } @catch (id x) {
    }
}
