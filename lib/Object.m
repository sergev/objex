#include "private.h"

@implementation Object

+ (instancetype)alloc { return objex_alloc(self); }
+ (instancetype)new { return [[self alloc] init]; }
- (instancetype)init { return self; }

// The runtime ends the ivars and frees the object after this returns.
- (void)dealloc {}

+ (NSArray *)all { return objex_all(self); }

+ (Class)class { return self; }
- (Class)class { return objex_class_of(self); }
+ (Class)superclass { return objex_superclass(self); }
+ (const char *)name { return objex_class_name(self); }

- (BOOL)isEqual:(id)other { return self == other; }
- (NSUInteger)hash { return (NSUInteger)self >> 3; }

- (BOOL)isKindOf:(Class)cls { return objex_class_kind_of(objex_class_of(self), cls); }
- (BOOL)respondsTo:(SEL)sel { return objex_class_lookup(objex_class_of(self), sel) != 0; }

- (BOOL)conformsTo:(Protocol *)protocol
{
    return objex_conforms(objex_class_of(self), protocol);
}

- (id)copy
{
    Class cls = objex_class_of(self);
    if (!objex_conforms(cls, @protocol(Value)))
        objex_fault("copy of an object of class %s, which is not a Value",
                    objex_class_name(cls));
    return objc_retain(self);
}

@end

@implementation Block
- (id)copy { return _Block_copy(self); }
@end

@implementation Protocol
- (const char *)name { return objex_protocol_name(self); }
@end
