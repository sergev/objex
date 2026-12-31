// Subscripts on objects: indexed and keyed, get and set.
#include "objex.h"

@interface List : Object
- (id)objectAtIndexedSubscript:(NSUInteger)i;
- (void)setObject:(id)o atIndexedSubscript:(NSUInteger)i;
@end

@interface Map : Object
- (id)objectForKeyedSubscript:(id)k;
- (void)setObject:(id)o forKeyedSubscript:(id)k;
@end

id t_get_index(List *l) { return l[2]; }
void t_set_index(List *l, id o) { l[3] = o; }
id t_get_key(Map *m, id k) { return m[k]; }
void t_set_key(Map *m, id k, id o) { m[k] = o; }
