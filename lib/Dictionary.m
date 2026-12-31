#include "private.h"

// Keys and objects side by side, in the order they were given. Lookup
// goes over the keys: enough until dictionaries grow large.
@implementation NSDictionary {
    id *keys;
    id *objects;
    NSUInteger count;
}

static NSUInteger find(NSDictionary *d, id key)
{
    for (NSUInteger i = 0; i < d->count; i++)
        if (d->keys[i] == key || [d->keys[i] isEqual:key])
            return i;
    return d->count;
}

// A dictionary with room for n pairs, and none yet. The caller owns it,
// fills it, and gives it out with made().
static NSDictionary *empty(NSUInteger n)
{
    NSDictionary *d = objex_alloc([NSDictionary class]);
    d->keys = malloc((n + 1) * sizeof(id));
    d->objects = malloc((n + 1) * sizeof(id));
    return d;
}

static NSDictionary *made(NSDictionary *d) { return objc_autorelease(objex_value_intern(d)); }

// A later pair with a key that is already there replaces the object.
static void put(NSDictionary *d, id key, id object)
{
    if (!key || !object)
        objex_fault("a dictionary cannot hold nil");
    NSUInteger i = find(d, key);
    if (i < d->count) {
        objc_retain(object);
        objc_release(d->objects[i]);
        d->objects[i] = object;
    } else {
        d->keys[i] = [key copy];
        d->objects[i] = objc_retain(object);
        d->count++;
    }
}

+ (NSDictionary *)dictionaryWithObjects:(const id[])objs
                                forKeys:(const id[])ks
                                  count:(NSUInteger)n
{
    NSDictionary *d = empty(n);
    for (NSUInteger i = 0; i < n; i++)
        put(d, ks[i], objs[i]);
    return made(d);
}

- (void)dealloc
{
    for (NSUInteger i = 0; i < count; i++) {
        objc_release(keys[i]);
        objc_release(objects[i]);
    }
    free(keys);
    free(objects);
    [super dealloc];
}

- (NSUInteger)count { return count; }

- (id)objectForKeyedSubscript:(id)key
{
    NSUInteger i = find(self, key);
    return i < count ? objects[i] : nil;
}

- (NSDictionary *)with:(id)object forKey:(id)key
{
    NSDictionary *d = empty(count + 1);
    for (NSUInteger i = 0; i < count; i++)
        put(d, keys[i], objects[i]);
    put(d, key, object);
    return made(d);
}

- (NSUInteger)countByEnumeratingWithState:(NSFastEnumerationState *)state
                                  objects:(id[])buffer
                                    count:(NSUInteger)len
{
    if (state->state)
        return 0;
    state->state = 1;
    state->itemsPtr = keys;
    state->mutationsPtr = &state->extra[0];
    return count;
}

- (BOOL)isEqual:(id)other
{
    if (self == other)
        return YES;
    if (![other isKindOf:[NSDictionary class]])
        return NO;
    NSDictionary *d = other;
    if (count != d->count)
        return NO;
    for (NSUInteger i = 0; i < count; i++) {
        NSUInteger j = find(d, keys[i]);
        if (j == d->count || ![objects[i] isEqual:d->objects[j]])
            return NO;
    }
    return YES;
}

// The same for any order of the pairs.
- (NSUInteger)hash
{
    NSUInteger h = count;
    for (NSUInteger i = 0; i < count; i++)
        h += [keys[i] hash] ^ ([objects[i] hash] * 31);
    return h;
}

@end
