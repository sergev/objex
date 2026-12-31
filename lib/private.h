// What the library's implementation uses of the runtime and of C. The
// library is compiled without ARC and counts references itself.
#include "objex.h"

id objex_alloc(Class cls);
Class objex_class_of(id obj);
Class objex_superclass(Class cls);
const char *objex_class_name(Class cls);
int objex_class_kind_of(Class cls, Class ancestor);
void *objex_class_lookup(Class cls, SEL sel);
int objex_conforms(Class cls, Protocol *protocol);
const char *objex_protocol_name(Protocol *protocol);
size_t objex_small_length(id string);
const char *objex_small_text(id string);
const char *objex_constant_text(id string);
void objex_fault(const char *fmt, ...) __attribute__((noreturn));

// Takes a new Value the caller owns and returns the Value of that content,
// owned: the same object, or an equal one made before (then the new one is
// released).
id objex_value_intern(id value);
id objex_all(Class cls);

id _Block_copy(id block);
id objc_retain(id obj);
void objc_release(id obj);
id objc_autorelease(id obj);

void *malloc(size_t size);
void free(void *p);
void *memcpy(void *dst, const void *src, size_t n);
int memcmp(const void *a, const void *b, size_t n);
size_t strlen(const char *s);

static inline NSUInteger hash_bytes(const void *p, size_t n)
{
    const unsigned char *s = p;
    NSUInteger h = 1469598103934665603u;
    for (size_t i = 0; i < n; i++)
        h = (h ^ s[i]) * 1099511628211u;
    return h;
}
