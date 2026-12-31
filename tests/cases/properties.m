// Synthesized properties: every attribute that changes the accessors.
// Compiled with and without ARC (properties, properties_mrr).
#include "objex.h"

typedef struct { double x, y; } Point;
typedef struct { char c[3]; } Tiny;

@interface Props : Object
@property int atomicInt;
@property (nonatomic) int nonatomicInt;
@property (strong) id atomicStrong;
@property (nonatomic, strong) id nonatomicStrong;
@property (copy) id atomicCopy;
@property (nonatomic, copy) id nonatomicCopy;
#if __has_feature(objc_arc)
@property (weak) id atomicWeak;
@property (nonatomic, weak) id nonatomicWeak;
#endif
@property (retain) id atomicRetain;
@property (assign) id assignObj;
@property (unsafe_unretained) id unsafeObj;
@property (readonly) id readOnly;
@property Point atomicPoint;
@property (nonatomic) Point nonatomicPoint;
@property Tiny atomicTiny;
@property double atomicDouble;
@property (getter=isOn, setter=turn:) _Bool on;
@property (class) int classProp;
@property id dynamicProp;
@end

@implementation Props
@synthesize atomicInt = _renamed;
@dynamic dynamicProp;
+ (int)classProp { return 0; }
+ (void)setClassProp:(int)v {}
@end
