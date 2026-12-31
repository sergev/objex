// Selectors as values: @selector of known and unknown methods, compared.
#include "objex.h"

@interface Foo : Object
- (int)known:(int)a;
@end

SEL t_known(void) { return @selector(known:); }
SEL t_unknown(void) { return @selector(neverDeclared:with:); }
SEL t_same(void) { return @selector(known:); }
int t_equal(SEL a) { return a == @selector(known:); }
