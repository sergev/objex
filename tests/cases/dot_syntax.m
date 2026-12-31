// Property dot syntax: get, set, compound assignment, chains, class
// properties, implicit properties.
#include "objex.h"

@interface Node : Object
@property int value;
@property (strong) Node *next;
@property (class) int count;
- (int)implicit;
- (void)setImplicit:(int)v;
@end

int t_dot(Node *n)
{
    n.value = 1;
    n.value += 2;
    n.value++;
    n.next.next.value = n.value;
    Node.count = 3;
    n.implicit = Node.count;
    return n.implicit;
}
