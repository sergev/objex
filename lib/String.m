#include "private.h"

// NSString itself is a string in malloc memory. Its two subclasses are
// the forms the compiler makes: objects it lays out (NSConstantString),
// and short ASCII strings packed into the pointer (NSSmallString). Both
// only say where their bytes are.
@implementation NSString {
    char *bytes;
    NSUInteger length;
}

static NSString *make(const char *a, size_t na, const char *b, size_t nb)
{
    NSString *s = objex_alloc([NSString class]);
    s->bytes = malloc(na + nb + 1);
    memcpy(s->bytes, a, na);
    memcpy(s->bytes + na, b, nb);
    s->bytes[na + nb] = 0;
    s->length = na + nb;
    return objc_autorelease(s);
}

+ (NSString *)stringWithUTF8String:(const char *)text
{
    return text ? make(text, strlen(text), "", 0) : nil;
}

- (void)dealloc
{
    free(bytes);
    [super dealloc];
}

- (NSUInteger)length { return length; }
- (const char *)UTF8String { return bytes; }

- (NSString *)with:(NSString *)other
{
    return make(self.UTF8String, self.length, other.UTF8String, other.length);
}

- (BOOL)isEqual:(id)other
{
    if (self == other)
        return YES;
    if (![other isKindOf:[NSString class]])
        return NO;
    NSString *s = other;
    NSUInteger n = self.length;
    return n == s.length && !memcmp(self.UTF8String, s.UTF8String, n);
}

- (NSUInteger)hash { return hash_bytes(self.UTF8String, self.length); }

@end

@implementation NSConstantString
- (NSUInteger)length { return strlen(objex_constant_text(self)); }
- (const char *)UTF8String { return objex_constant_text(self); }
@end

@interface NSSmallString : NSString
@end

@implementation NSSmallString
- (NSUInteger)length { return objex_small_length(self); }
- (const char *)UTF8String { return objex_small_text(self); }
@end
