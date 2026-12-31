// Minimal declarations the test cases compile against. There is no
// Foundation: only what the compiler needs to see to accept each feature.
// Helpers named t_* are defined elsewhere; the harness ignores them when
// it collects the runtime's symbols.
#pragma once

typedef __SIZE_TYPE__ size_t;
typedef unsigned long NSUInteger;
typedef long NSInteger;

// A root class: the only fixed requirement is the isa ivar first.
__attribute__((objc_root_class))
@interface Object {
    Class isa;
}
+ (id)alloc;
+ (id)new;
+ (Class)class;
- (id)init;
- (id)retain;
- (void)release;
- (id)autorelease;
- (void)dealloc;
- (id)self;
- (Class)class;
@end

// The class of @"..." literals (the GNUstep default name).
@interface NSConstantString : Object
@end

#ifdef __cplusplus
extern "C" {
#endif
void t_use(id);
void t_use_int(long);
void t_use_ptr(void *);
id t_get(void);
#ifdef __cplusplus
}
#endif
