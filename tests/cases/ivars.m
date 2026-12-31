// Instance variables: visibility, kinds, bitfields, ivars declared in a
// class extension and in @implementation, access from outside the class.
#include "objex.h"

typedef struct { double x, y; } Point;

@interface Shape : Object {
@public
    int pub;
    id obj;
@protected
    char c;
    Point origin;
@private
    unsigned flag : 1;
    unsigned kind : 3;
@package
    double weight;
}
- (void)touch;
@end

@interface Shape () {
    long hidden;
}
@end

@implementation Shape {
    short impl;
}
- (void)touch
{
    pub = 1;
    c = 'c';
    origin.y = 2.0;
    flag = 1;
    kind = 5;
    weight = 3.0;
    hidden = 4;
    impl = 5;
}
@end

// Access from outside.
int t_read(Shape *s) { return s->pub; }

// A subclass whose superclass is in this module, and one whose superclass
// is not: their ivar offsets.
@interface Square : Shape {
@public
    int side;
}
@end
@implementation Square
@end

int t_side(Square *s) { return s->side + s->pub; }

// A subclass of a class from elsewhere, touching an inherited ivar: the
// offset variable is then an undefined symbol.
@interface Remote : Object {
@public
    int remote;
}
@end

int t_remote(Remote *r) { return r->remote; }
