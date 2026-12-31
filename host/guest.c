// The guest side of host/loader.c: the C library of an ELF program that
// runs inside a macOS process. Each function calls the host's through the
// table (table.h), after translating what differs between Linux and
// Darwin: va_lists, mmap flags and clock ids.
//
// No C library headers are included: their declarations (such as musl's
// `FILE *const stdout`) would clash with the definitions here.
#include <stdarg.h>
#include <stddef.h>
#include <stdint.h>

#include "table.h"

static const struct objex_host *host;

// Tells objex-host that the program was linked with this file, and for
// which table.
__attribute__((section(OBJEX_GUEST_SECTION), used)) static const struct objex_guest_mark mark = {
    OBJEX_GUEST_MAGIC, OBJEX_HOST_VERSION};

void *stdout, *stderr, *stdin;

__attribute__((noreturn)) static void guest_fault(const char *what)
{
    host->fflush(host->stdout_);
    host->fputs("objex-host: ", host->stderr_);
    host->fputs(what, host->stderr_);
    host->fputc('\n', host->stderr_);
    host->abort();
    __builtin_unreachable();
}

// ---- Start ----

extern void (*__init_array_start[])(void) __attribute__((weak));
extern void (*__init_array_end[])(void) __attribute__((weak));
int main(int, char **);

int objex_guest_start(const struct objex_host *h, int argc, char **argv)
{
    if (h->version != OBJEX_HOST_VERSION || h->size != sizeof *h)
        return 126;
    host = h;
    stdout = h->stdout_;
    stderr = h->stderr_;
    // The constructors: each module's __objc_load is called from one.
    for (void (**f)(void) = __init_array_start; f < __init_array_end; f++)
        (*f)();
    return main(argc, argv);
}

// ---- Memory ----

void *malloc(size_t n) { return host->malloc(n); }
void *calloc(size_t n, size_t size) { return host->calloc(n, size); }
void *realloc(void *p, size_t n) { return host->realloc(p, n); }
void free(void *p) { host->free(p); }

enum {
    L_MAP_SHARED = 0x01,
    L_MAP_PRIVATE = 0x02,
    L_MAP_FIXED = 0x10,
    L_MAP_ANONYMOUS = 0x20,
    L_MAP_NORESERVE = 0x4000,
    D_MAP_ANON = 0x1000,
};

void *mmap(void *addr, size_t len, int prot, int flags, int fd, long off)
{
    int known = L_MAP_SHARED | L_MAP_PRIVATE | L_MAP_FIXED | L_MAP_ANONYMOUS | L_MAP_NORESERVE;
    if (flags & ~known)
        guest_fault("mmap: a flag that has no Darwin counterpart");
    // Darwin reserves no swap anyway, so MAP_NORESERVE has nothing to say.
    int d = flags & (L_MAP_SHARED | L_MAP_PRIVATE | L_MAP_FIXED);
    if (flags & L_MAP_ANONYMOUS)
        d |= D_MAP_ANON;
    return host->mmap(addr, len, prot, d, fd, off);
}

int munmap(void *addr, size_t len) { return host->munmap(addr, len); }

// ---- Strings ----

void *memcpy(void *d, const void *s, size_t n) { return host->memcpy(d, s, n); }
void *memmove(void *d, const void *s, size_t n) { return host->memmove(d, s, n); }
void *memset(void *d, int c, size_t n) { return host->memset(d, c, n); }
void *memchr(const void *s, int c, size_t n) { return host->memchr(s, c, n); }
int memcmp(const void *a, const void *b, size_t n) { return host->memcmp(a, b, n); }
int bcmp(const void *a, const void *b, size_t n) { return host->memcmp(a, b, n); }
size_t strlen(const char *s) { return host->strlen(s); }
int strcmp(const char *a, const char *b) { return host->strcmp(a, b); }
int strncmp(const char *a, const char *b, size_t n) { return host->strncmp(a, b, n); }
char *strchr(const char *s, int c) { return host->strchr(s, c); }
char *strstr(const char *s, const char *t) { return host->strstr(s, t); }
char *strdup(const char *s) { return host->strdup(s); }
unsigned long strtoul(const char *s, char **end, int base) { return host->strtoul(s, end, base); }

// ---- Formatted output ----

// A Darwin va_list is a pointer to the arguments, each in an 8-byte slot
// (a double too). A Linux one is a structure over the saved registers.
// So the arguments are taken out one by one, as the format says, and
// written into slots.
enum { MAX_SLOTS = 64 };

static void slots_from(const char *fmt, va_list ap, uint64_t *slots)
{
    int n = 0;
#define PUT(v)                                                                                     \
    do {                                                                                           \
        if (n == MAX_SLOTS)                                                                        \
            guest_fault("printf: too many arguments");                                             \
        slots[n++] = (v);                                                                          \
    } while (0)
    for (const char *p = fmt; *p; p++) {
        if (*p != '%')
            continue;
        p++;
        if (*p == '%')
            continue;
        while (*p && __builtin_strchr("-+ #0'", *p))
            p++;
        if (*p == '*') {
            PUT((uint64_t)(int64_t)va_arg(ap, int));
            p++;
        } else {
            while (*p >= '0' && *p <= '9')
                p++;
        }
        if (*p == '.') {
            p++;
            if (*p == '*') {
                PUT((uint64_t)(int64_t)va_arg(ap, int));
                p++;
            } else {
                while (*p >= '0' && *p <= '9')
                    p++;
            }
        }
        int wide = 0; // a 64-bit integer
        for (;; p++) {
            if (*p == 'h')
                continue;
            if (*p == 'l' || *p == 'q' || *p == 'z' || *p == 'j' || *p == 't') {
                wide = 1;
                continue;
            }
            if (*p == 'L')
                guest_fault("printf: long double differs between Linux and Darwin");
            break;
        }
        switch (*p) {
        case 'd': case 'i': case 'o': case 'u': case 'x': case 'X': case 'c': case 'C':
            if (wide)
                PUT((uint64_t)va_arg(ap, long long));
            else
                PUT((uint64_t)(int64_t)va_arg(ap, int));
            break;
        case 's': case 'S': case 'p': case 'n':
            PUT((uint64_t)(uintptr_t)va_arg(ap, void *));
            break;
        case 'f': case 'F': case 'e': case 'E': case 'g': case 'G': case 'a': case 'A': {
            double d = va_arg(ap, double);
            uint64_t bits;
            __builtin_memcpy(&bits, &d, sizeof bits);
            PUT(bits);
            break;
        }
        case 0:
            return;
        default:
            guest_fault("printf: a conversion the guest does not know");
        }
    }
#undef PUT
}

int vfprintf(void *f, const char *fmt, va_list ap)
{
    uint64_t slots[MAX_SLOTS];
    slots_from(fmt, ap, slots);
    return host->vfprintf(f, fmt, slots);
}

int vsnprintf(char *s, size_t n, const char *fmt, va_list ap)
{
    uint64_t slots[MAX_SLOTS];
    slots_from(fmt, ap, slots);
    return host->vsnprintf(s, n, fmt, slots);
}

int vprintf(const char *fmt, va_list ap) { return vfprintf(stdout, fmt, ap); }

int fprintf(void *f, const char *fmt, ...)
{
    va_list ap;
    va_start(ap, fmt);
    int r = vfprintf(f, fmt, ap);
    va_end(ap);
    return r;
}

int printf(const char *fmt, ...)
{
    va_list ap;
    va_start(ap, fmt);
    int r = vfprintf(stdout, fmt, ap);
    va_end(ap);
    return r;
}

int snprintf(char *s, size_t n, const char *fmt, ...)
{
    va_list ap;
    va_start(ap, fmt);
    int r = vsnprintf(s, n, fmt, ap);
    va_end(ap);
    return r;
}

int fflush(void *f) { return host->fflush(f); }
int fputc(int c, void *f) { return host->fputc(c, f); }
int putchar(int c) { return host->fputc(c, stdout); }
int fputs(const char *s, void *f) { return host->fputs(s, f); }
size_t fwrite(const void *p, size_t size, size_t n, void *f) { return host->fwrite(p, size, n, f); }

int puts(const char *s)
{
    if (host->fputs(s, stdout) < 0)
        return -1;
    return host->fputc('\n', stdout);
}

// ---- The process ----

void abort(void)
{
    host->abort();
    __builtin_unreachable();
}

void exit(int status)
{
    host->exit(status);
    __builtin_unreachable();
}

void _exit(int status) { exit(status); }

struct timespec;

int clock_gettime(int clock, struct timespec *ts)
{
    // Linux ids, in order: realtime, monotonic, process time, thread time,
    // raw monotonic. Darwin's: 0, 6, 12, 16, 4.
    static const int darwin[] = {0, 6, 12, 16, 4};
    if (clock < 0 || clock >= (int)(sizeof darwin / sizeof *darwin))
        guest_fault("clock_gettime: a clock that has no Darwin counterpart");
    return host->clock_gettime(darwin[clock], ts);
}

// ---- Unwinding ----

// The exception record and the context are the host unwinder's; the
// guest only passes them on. The personality routine (runtime/exception.c)
// stays in the guest and is found through each CIE.

int _Unwind_RaiseException(void *e) { return host->Unwind_RaiseException(e); }

void _Unwind_Resume(void *e)
{
    host->Unwind_Resume(e);
    __builtin_unreachable();
}

int _Unwind_Resume_or_Rethrow(void *e) { return host->Unwind_Resume_or_Rethrow(e); }
uintptr_t _Unwind_GetIP(void *c) { return host->Unwind_GetIP(c); }
void _Unwind_SetIP(void *c, uintptr_t ip) { host->Unwind_SetIP(c, ip); }
void _Unwind_SetGR(void *c, int reg, uintptr_t v) { host->Unwind_SetGR(c, reg, v); }
uintptr_t _Unwind_GetRegionStart(void *c) { return host->Unwind_GetRegionStart(c); }
uintptr_t _Unwind_GetLanguageSpecificData(void *c) { return host->Unwind_GetLanguageSpecificData(c); }
