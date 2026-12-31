// The functions synthesized accessors call (docs/ObjC_Runtime.md §8).
// There is one thread, so atomic and nonatomic differ only in that an
// atomic getter keeps its result alive for the caller.
#include <string.h>

#include "runtime.h"

id objc_autoreleaseReturnValue(id obj);

typedef signed char BOOL;

id objc_getProperty(id self, SEL _cmd, ptrdiff_t offset, BOOL atomic)
{
    id value = *(id *)((char *)self + offset);
    return atomic ? objc_autoreleaseReturnValue(objc_retain(value)) : value;
}

static void set(id self, ptrdiff_t offset, id value)
{
    id *slot = (id *)((char *)self + offset);
    id old = *slot;
    *slot = value;
    objc_release(old);
}

void objc_setProperty_atomic(id self, SEL _cmd, id value, ptrdiff_t offset)
{
    set(self, offset, objc_retain(value));
}

void objc_setProperty_nonatomic(id self, SEL _cmd, id value, ptrdiff_t offset)
{
    set(self, offset, objc_retain(value));
}

void objc_setProperty_atomic_copy(id self, SEL _cmd, id value, ptrdiff_t offset)
{
    set(self, offset, objex_send(value, "copy"));
}

void objc_setProperty_nonatomic_copy(id self, SEL _cmd, id value, ptrdiff_t offset)
{
    set(self, offset, objex_send(value, "copy"));
}

void objc_getPropertyStruct(void *dst, const void *ivar, ptrdiff_t size, BOOL atomic, BOOL strong)
{
    memcpy(dst, ivar, size);
}

void objc_setPropertyStruct(void *ivar, const void *src, ptrdiff_t size, BOOL atomic, BOOL strong)
{
    memcpy(ivar, src, size);
}
