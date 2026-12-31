#include "private.h"

// A whole number that fits in 61 bits is not an object in memory: it is
// packed into the pointer, with 1 in the low three bits, and its class is
// NSSmallNumber. Other numbers are objects of NSNumber.
// The compiler warns of reading bits of an object pointer; here the bits
// are the object.
#pragma clang diagnostic ignored "-Wdeprecated-objc-pointer-introspection"
static int is_small(id n) { return ((NSUInteger)(void *)n & 7) == 1; }
static long long small_value(id n) { return (long long)(void *)n >> 3; }

@implementation NSNumber {
@public
    long long whole;
    double real;
    BOOL isReal;
}

static long long whole_of(NSNumber *n) { return is_small(n) ? small_value(n) : n->whole; }
static double real_of(NSNumber *n) { return is_small(n) ? (double)small_value(n) : n->real; }
static BOOL is_real(NSNumber *n) { return !is_small(n) && n->isReal; }

static NSNumber *make(long long whole, double real, BOOL isReal)
{
    if (!isReal && whole << 3 >> 3 == whole)
        return (NSNumber *)(whole << 3 | 1);
    NSNumber *n = objex_alloc([NSNumber class]);
    n->whole = whole;
    n->real = real;
    n->isReal = isReal;
    return objc_autorelease(objex_value_intern(n));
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
    if (isReal != is_real(other))
        return NO;
    return isReal ? real == real_of(other) : whole == whole_of(other);
}

- (NSUInteger)hash
{
    if (!isReal)
        return (NSUInteger)whole * 0x9E3779B97F4A7C15u;
    double d = real == 0 ? 0 : real; // -0.0 equals 0.0
    return hash_bytes(&d, sizeof d) + 1;
}

@end

@interface NSSmallNumber : NSNumber
@end

// The receiver is the number itself, not an address: no ivar is read.
@implementation NSSmallNumber
- (long)longValue { return small_value(self); }
- (int)intValue { return small_value(self); }
- (double)doubleValue { return small_value(self); }
- (BOOL)boolValue { return small_value(self) != 0; }
- (BOOL)isReal { return NO; }
// A number that is equal and is not this pointer is not small, so it is
// not whole or does not fit: it is another number.
- (BOOL)isEqual:(id)other { return self == other; }
- (NSUInteger)hash { return (NSUInteger)small_value(self) * 0x9E3779B97F4A7C15u; }
@end
