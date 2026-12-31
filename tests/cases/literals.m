// Literals: @"..." strings, short and long, and boxed values and
// collections, which the compiler turns into messages.
#include "objex.h"

#define YES __objc_yes
#define NO __objc_no

@interface NSNumber : Object
+ (NSNumber *)numberWithChar:(char)v;
+ (NSNumber *)numberWithUnsignedChar:(unsigned char)v;   // char is unsigned on aarch64
+ (NSNumber *)numberWithInt:(int)v;
+ (NSNumber *)numberWithUnsignedInt:(unsigned)v;
+ (NSNumber *)numberWithLong:(long)v;
+ (NSNumber *)numberWithUnsignedLong:(unsigned long)v;
+ (NSNumber *)numberWithLongLong:(long long)v;
+ (NSNumber *)numberWithUnsignedLongLong:(unsigned long long)v;
+ (NSNumber *)numberWithFloat:(float)v;
+ (NSNumber *)numberWithDouble:(double)v;
+ (NSNumber *)numberWithBool:(_Bool)v;
@end

@interface NSString : Object
+ (id)stringWithUTF8String:(const char *)s;
@end

@interface NSArray : Object
+ (id)arrayWithObjects:(const id[])objects count:(NSUInteger)n;
@end

@interface NSDictionary : Object
+ (id)dictionaryWithObjects:(const id[])objects forKeys:(const id[])keys count:(NSUInteger)n;
@end

typedef struct { double x, y; } __attribute__((objc_boxable)) Point;
@interface NSValue : Object
+ (NSValue *)valueWithBytes:(const void *)p objCType:(const char *)type;
@end

id t_short(void) { return @"hi"; }                  // fits in a pointer
id t_eight(void) { return @"abcdefgh"; }              // 8 characters
id t_nine(void) { return @"abcdefghi"; }              // 9 characters
id t_long(void) { return @"a longer constant string"; }
id t_utf(void) { return @"π≈3.14"; }               // not ASCII
id t_same(void) { return @"a longer constant string"; }
id t_numbers(void)
{
    t_use(@'c');
    t_use(@42);
    t_use(@42U);
    t_use(@42L);
    t_use(@42UL);
    t_use(@42LL);
    t_use(@42ULL);
    t_use(@1.5f);
    t_use(@2.5);
    t_use(@YES);
    return @NO;
}
id t_boxed(int x, const char *s, Point p)
{
    t_use(@(x + 1));
    t_use(@(s));
    return @(p);
}
id t_array(id a, id b) { return @[ a, b, @"c" ]; }
id t_dict(id k, id v) { return @{ k : v, @"key" : @1 }; }
