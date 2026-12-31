// What a call site tells about a message: the typed selector's encoding
// starts with the return type, so void sends, value sends, setters, oneway
// sends and sends through id can be told apart.
#include "objex.h"

@interface Cart : Object
@property long count;
@property (readonly) long total;
- (void)add:(long)n;
- (oneway void)post:(long)n;
- (long)priceOf:(long)item times:(double)k;
@end

void t_change(Cart *c) { [c add:1]; }
void t_setter(Cart *c) { c.count = 2; }
void t_oneway(Cart *c) { [c post:3]; }
long t_getter(Cart *c) { return c.total; }
long t_question(Cart *c) { return [c priceOf:4 times:1.5]; }
// Through id: the compiler takes the types from any visible declaration.
long t_untyped(id c) { return [c total]; }
