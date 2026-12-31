// for (x in collection): the NSFastEnumeration protocol and the mutation
// check. With ARC (fast_enum_arc) and without (fast_enum).
#include "objex.h"

typedef struct {
    unsigned long state;
    __unsafe_unretained id *itemsPtr;
    unsigned long *mutationsPtr;
    unsigned long extra[5];
} NSFastEnumerationState;

@protocol NSFastEnumeration
- (NSUInteger)countByEnumeratingWithState:(NSFastEnumerationState *)state
                                  objects:(__unsafe_unretained id[])buffer
                                    count:(NSUInteger)len;
@end

@interface Bag : Object <NSFastEnumeration>
@end

void t_each(Bag *b)
{
    for (id x in b)
        t_use(x);
}

void t_each_existing(id<NSFastEnumeration> b)
{
    id x;
    for (x in b) {
        if (!x)
            break;
    }
    t_use(x);
}
