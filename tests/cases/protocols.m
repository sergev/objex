// Protocols: required and optional methods, properties, inheritance,
// adoption by classes, @protocol(P) as a value.
#include "objex.h"

@protocol Base
- (void)base;
@end

@protocol Shape <Base>
- (double)area;
+ (id)unit;
@optional
- (void)draw;
+ (void)reset;
@property (nonatomic) int sides;
@end

@protocol Unused
- (void)never;
@end

@interface Circle : Object <Shape>
@end

@implementation Circle
@synthesize sides;
- (void)base {}
- (double)area { return 3.14; }
+ (id)unit { return 0; }
@end

// A protocol used only as a value, defined elsewhere.
@protocol Remote;

Protocol *t_proto(void) { return @protocol(Shape); }
Protocol *t_base(void) { return @protocol(Base); }

double t_call(id<Shape> s) { return [s area]; }

// @protocol() of a forward declaration: the compiler warns and still
// refers to it.
Protocol *t_remote(void) { return @protocol(Remote); }
