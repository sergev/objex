#include "private.h"

@implementation NSNumber {
    long long whole;
    double real;
    BOOL isReal;
}

static NSNumber *make(long long whole, double real, BOOL isReal)
{
    NSNumber *n = objex_alloc([NSNumber class]);
    n->whole = whole;
    n->real = real;
    n->isReal = isReal;
    return objc_autorelease(n);
}

+ (NSNumber *)numberWithChar:(char)v { return make(v, v, NO); }
+ (NSNumber *)numberWithUnsignedChar:(unsigned char)v { return make(v, v, NO); }
+ (NSNumber *)numberWithShort:(short)v { return make(v, v, NO); }
+ (NSNumber *)numberWithUnsignedShort:(unsigned short)v { return make(v, v, NO); }
+ (NSNumber *)numberWithInt:(int)v { return make(v, v, NO); }
+ (NSNumber *)numberWithUnsignedInt:(unsigned)v { return make(v, v, NO); }
+ (NSNumber *)numberWithLong:(long)v { return make(v, v, NO); }
+ (NSNumber *)numberWithUnsignedLong:(unsigned long)v { return make(v, v, NO); }
+ (NSNumber *)numberWithLongLong:(long long)v { return make(v, v, NO); }
+ (NSNumber *)numberWithUnsignedLongLong:(unsigned long long)v { return make(v, v, NO); }
+ (NSNumber *)numberWithFloat:(float)v { return make(v, v, YES); }
+ (NSNumber *)numberWithDouble:(double)v { return make(v, v, YES); }
+ (NSNumber *)numberWithBool:(BOOL)v { return make(v != 0, v != 0, NO); }

- (long)longValue { return whole; }
- (int)intValue { return whole; }
- (double)doubleValue { return real; }
- (BOOL)boolValue { return isReal ? real != 0 : whole != 0; }
- (BOOL)isReal { return isReal; }

- (BOOL)isEqual:(id)other
{
    if (self == other)
        return YES;
    if (![other isKindOf:[NSNumber class]])
        return NO;
    NSNumber *n = other;
    if (isReal || n->isReal)
        return real == n->real;
    return whole == n->whole;
}

// Equal numbers have equal hashes, whole or real.
- (NSUInteger)hash
{
    double d = real;
    if (d == (long long)d)
        return (NSUInteger)(long long)d * 0x9E3779B97F4A7C15u;
    return hash_bytes(&d, sizeof d);
}

@end
