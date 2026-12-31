#include "private.h"

@implementation NSArray {
    id *items;
    NSUInteger count;
}

// An array of the n objects at from, and of extra if it is not nil.
static NSArray *make(const id *from, NSUInteger n, id extra)
{
    NSArray *a = objex_alloc([NSArray class]);
    a->items = malloc((n + 1) * sizeof(id));
    for (NSUInteger i = 0; i < n; i++)
        a->items[i] = objc_retain(from[i]);
    if (extra)
        a->items[n++] = objc_retain(extra);
    a->count = n;
    return objc_autorelease(objex_value_intern(a));
}

+ (NSArray *)arrayWithObjects:(const id[])objects count:(NSUInteger)n
{
    for (NSUInteger i = 0; i < n; i++)
        if (!objects[i])
            objex_fault("an array cannot hold nil (at index %lu)", i);
    return make(objects, n, nil);
}

- (void)dealloc
{
    for (NSUInteger i = 0; i < count; i++)
        objc_release(items[i]);
    free(items);
    [super dealloc];
}

- (NSUInteger)count { return count; }

- (id)objectAtIndexedSubscript:(NSUInteger)index
{
    if (index >= count)
        objex_fault("index %lu is outside an array of %lu", index, count);
    return items[index];
}

- (NSArray *)with:(id)object
{
    if (!object)
        objex_fault("an array cannot hold nil");
    return make(items, count, object);
}

// The array cannot change, so the loop reads the items in place.
- (NSUInteger)countByEnumeratingWithState:(NSFastEnumerationState *)state
                                  objects:(id[])buffer
                                    count:(NSUInteger)len
{
    if (state->state)
        return 0;
    state->state = 1;
    state->itemsPtr = items;
    state->mutationsPtr = &state->extra[0];
    return count;
}

- (BOOL)isEqual:(id)other
{
    if (self == other)
        return YES;
    if (![other isKindOf:[NSArray class]])
        return NO;
    NSArray *a = other;
    if (count != a->count)
        return NO;
    for (NSUInteger i = 0; i < count; i++)
        if (![items[i] isEqual:a->items[i]])
            return NO;
    return YES;
}

- (NSUInteger)hash
{
    NSUInteger h = count;
    for (NSUInteger i = 0; i < count; i++)
        h = h * 31 + [items[i] hash];
    return h;
}

@end
