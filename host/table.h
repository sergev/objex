// What the host (loader.c, a macOS program) gives the guest (guest.c, part
// of an ELF program): a table of the host's functions. Both sides are
// AArch64, and a call with eight or fewer integer and pointer arguments
// passes them the same way under Linux and Darwin, so the guest can call
// these through plain pointers. Variadic functions are absent: the guest
// calls the va_list forms with an argument area laid out for Darwin.
#ifndef OBJEX_HOST_TABLE_H
#define OBJEX_HOST_TABLE_H

#include <stddef.h>
#include <stdint.h>

#define OBJEX_HOST_VERSION 1

// guest.c puts this in a section of its own; the loader looks for it.
#define OBJEX_GUEST_SECTION ".objex_guest"
#define OBJEX_GUEST_MAGIC "objexgst"
struct objex_guest_mark {
    char magic[8];
    uint64_t version;
};

struct objex_host {
    uint64_t version;
    size_t size; // sizeof (struct objex_host)

    // Memory.
    void *(*malloc)(size_t);
    void *(*calloc)(size_t, size_t);
    void *(*realloc)(void *, size_t);
    void (*free)(void *);
    void *(*mmap)(void *, size_t, int, int, int, int64_t); // Darwin flags
    int (*munmap)(void *, size_t);

    // Strings and numbers.
    void *(*memcpy)(void *, const void *, size_t);
    void *(*memmove)(void *, const void *, size_t);
    void *(*memset)(void *, int, size_t);
    void *(*memchr)(const void *, int, size_t);
    int (*memcmp)(const void *, const void *, size_t);
    size_t (*strlen)(const char *);
    int (*strcmp)(const char *, const char *);
    int (*strncmp)(const char *, const char *, size_t);
    char *(*strchr)(const char *, int);
    char *(*strstr)(const char *, const char *);
    char *(*strdup)(const char *);
    unsigned long (*strtoul)(const char *, char **, int);

    // Streams. A stream is the host's FILE *.
    void *stdout_;
    void *stderr_;
    int (*fflush)(void *);
    int (*fputc)(int, void *);
    size_t (*fwrite)(const void *, size_t, size_t, void *);
    int (*fputs)(const char *, void *);
    // The last argument is a Darwin va_list: a pointer to 8-byte slots.
    int (*vfprintf)(void *, const char *, void *);
    int (*vsnprintf)(char *, size_t, const char *, void *);

    // The process.
    void (*abort)(void);
    void (*exit)(int);
    int (*clock_gettime)(int, void *); // Darwin clock ids

    // Unwinding (the host's libunwind).
    int (*Unwind_RaiseException)(void *);
    void (*Unwind_Resume)(void *);
    int (*Unwind_Resume_or_Rethrow)(void *);
    uintptr_t (*Unwind_GetIP)(void *);
    void (*Unwind_SetIP)(void *, uintptr_t);
    void (*Unwind_SetGR)(void *, int, uintptr_t);
    uintptr_t (*Unwind_GetRegionStart)(void *);
    uintptr_t (*Unwind_GetLanguageSpecificData)(void *);
};

#endif
