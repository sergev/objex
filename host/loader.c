// objex-host ELF [ARG...]: runs an objex program, a static AArch64 ELF
// linked with guest.c, inside this macOS process.
//
// The program is linked at a fixed address, so loading it is a copy of
// each segment to the address it was linked for: there is nothing to
// relocate. Its C library (guest.c) calls this process's through a table
// (table.h). Its frames are described by .eh_frame, which is given to the
// system unwinder one FDE at a time.
#include <errno.h>
#include <stdarg.h>
#include <libkern/OSCacheControl.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/mman.h>
#include <time.h>
#include <unistd.h>
#include <unwind.h>

#include "table.h"

// ---- ELF, as much of it as is read here ----

struct elf_header {
    unsigned char ident[16];
    uint16_t type, machine;
    uint32_t version;
    uint64_t entry, phoff, shoff;
    uint32_t flags;
    uint16_t ehsize, phentsize, phnum, shentsize, shnum, shstrndx;
};

struct elf_segment {
    uint32_t type, flags;
    uint64_t offset, vaddr, paddr, filesz, memsz, align;
};

struct elf_section {
    uint32_t name, type;
    uint64_t flags, addr, offset, size;
    uint32_t link, info;
    uint64_t addralign, entsize;
};

enum {
    ET_EXEC = 2,
    EM_AARCH64 = 183,
    PT_LOAD = 1,
    PT_GNU_EH_FRAME = 0x6474e550,
    PF_X = 1,
    PF_W = 2,
    PF_R = 4,
};

static const char *program;

__attribute__((noreturn, format(printf, 1, 2))) static void fail(const char *fmt, ...)
{
    va_list ap;
    va_start(ap, fmt);
    fprintf(stderr, "objex-host: %s: ", program);
    vfprintf(stderr, fmt, ap);
    fprintf(stderr, "\n");
    va_end(ap);
    exit(125);
}

static unsigned char *read_file(const char *path, size_t *size)
{
    FILE *f = fopen(path, "rb");
    if (!f)
        fail("%s", strerror(errno));
    fseek(f, 0, SEEK_END);
    long n = ftell(f);
    fseek(f, 0, SEEK_SET);
    unsigned char *data = malloc(n > 0 ? n : 1);
    if (n < 0 || fread(data, 1, n, f) != (size_t)n)
        fail("cannot read it");
    fclose(f);
    *size = n;
    return data;
}

// ---- Loading ----

struct image {
    uint64_t entry;
    const unsigned char *eh_frame_hdr; // in the loaded image, or null
};

// The mark guest.c leaves: a program linked with musl instead would make
// Linux system calls here.
static void check_mark(const unsigned char *file, size_t size, const struct elf_header *h)
{
    if (h->shentsize != sizeof(struct elf_section) || h->shstrndx >= h->shnum ||
        h->shoff + (uint64_t)h->shnum * h->shentsize > size)
        fail("bad section headers");
    const struct elf_section *sh = (const void *)(file + h->shoff);
    const struct elf_section *names = &sh[h->shstrndx];
    for (int i = 0; i < h->shnum; i++) {
        if (sh[i].name >= names->size)
            continue;
        const char *name = (const char *)file + names->offset + sh[i].name;
        if (strcmp(name, OBJEX_GUEST_SECTION))
            continue;
        struct objex_guest_mark mark;
        if (sh[i].size != sizeof mark || sh[i].offset + sizeof mark > size)
            fail("bad %s section", OBJEX_GUEST_SECTION);
        memcpy(&mark, file + sh[i].offset, sizeof mark);
        if (memcmp(mark.magic, OBJEX_GUEST_MAGIC, sizeof mark.magic))
            fail("bad %s section", OBJEX_GUEST_SECTION);
        if (mark.version != OBJEX_HOST_VERSION)
            fail("linked with guest.c for table version %llu, this is version %d",
                 (unsigned long long)mark.version, OBJEX_HOST_VERSION);
        return;
    }
    fail("not linked with host/guest.c (a Linux program?)");
}

static uint64_t page_down(uint64_t a, uint64_t page) { return a & ~(page - 1); }
static uint64_t page_up(uint64_t a, uint64_t page) { return (a + page - 1) & ~(page - 1); }

static struct image load(const unsigned char *file, size_t size)
{
    const struct elf_header *h = (const void *)file;
    if (size < sizeof *h || memcmp(h->ident, "\177ELF", 4))
        fail("not an ELF file");
    if (h->ident[4] != 2 || h->ident[5] != 1 || h->machine != EM_AARCH64)
        fail("not a 64-bit little-endian AArch64 ELF file");
    if (h->type != ET_EXEC)
        fail("not linked at a fixed address (ELF type %u)", h->type);
    if (h->phentsize != sizeof(struct elf_segment) ||
        h->phoff + (uint64_t)h->phnum * h->phentsize > size)
        fail("bad program headers");
    check_mark(file, size, h);
    const struct elf_segment *ph = (const void *)(file + h->phoff);

    uint64_t page = (uint64_t)getpagesize();
    uint64_t lo = UINT64_MAX, hi = 0;
    for (int i = 0; i < h->phnum; i++) {
        if (ph[i].type != PT_LOAD)
            continue;
        if (ph[i].offset + ph[i].filesz > size || ph[i].filesz > ph[i].memsz)
            fail("bad segment %d", i);
        if (ph[i].vaddr < lo)
            lo = ph[i].vaddr;
        if (ph[i].vaddr + ph[i].memsz > hi)
            hi = ph[i].vaddr + ph[i].memsz;
    }
    if (lo >= hi)
        fail("no segments to load");
    lo = page_down(lo, page);
    hi = page_up(hi, page);

    // Asked for, not forced: MAP_FIXED would replace whatever is there.
    void *want = (void *)lo;
    void *got = mmap(want, hi - lo, PROT_READ | PROT_WRITE, MAP_PRIVATE | MAP_ANON, -1, 0);
    if (got == MAP_FAILED)
        fail("cannot map %#llx bytes: %s", (unsigned long long)(hi - lo), strerror(errno));
    if (got != want)
        fail("the address %p it is linked for is taken", want);

    for (int i = 0; i < h->phnum; i++)
        if (ph[i].type == PT_LOAD)
            memcpy((void *)ph[i].vaddr, file + ph[i].offset, ph[i].filesz);

    // Protections, page by page. Two segments may not share a page with
    // different protections: the link puts each on its own pages.
    for (int i = 0; i < h->phnum; i++) {
        if (ph[i].type != PT_LOAD)
            continue;
        uint64_t a = page_down(ph[i].vaddr, page);
        uint64_t b = page_up(ph[i].vaddr + ph[i].memsz, page);
        for (int j = 0; j < i; j++) {
            if (ph[j].type != PT_LOAD || ph[j].flags == ph[i].flags)
                continue;
            uint64_t c = page_down(ph[j].vaddr, page);
            uint64_t d = page_up(ph[j].vaddr + ph[j].memsz, page);
            if (a < d && c < b)
                fail("segments %d and %d share a page", j, i);
        }
        int prot = (ph[i].flags & PF_R ? PROT_READ : 0) | (ph[i].flags & PF_W ? PROT_WRITE : 0) |
                   (ph[i].flags & PF_X ? PROT_EXEC : 0);
        if (ph[i].flags & PF_X)
            sys_icache_invalidate((void *)a, b - a);
        if (mprotect((void *)a, b - a, prot))
            fail("cannot protect segment %d: %s", i, strerror(errno));
    }

    struct image im = {h->entry, 0};
    for (int i = 0; i < h->phnum; i++)
        if (ph[i].type == PT_GNU_EH_FRAME)
            im.eh_frame_hdr = (const void *)ph[i].vaddr;
    return im;
}

// ---- Frames ----

// The system unwinder finds the frames of images that dyld loaded. Those
// of the program are given to it one FDE at a time.
extern void __register_frame(const void *fde);

enum {
    DW_EH_PE_udata4 = 0x03,
    DW_EH_PE_sdata4 = 0x0b,
    DW_EH_PE_pcrel = 0x10,
    DW_EH_PE_datarel = 0x30,
    DW_EH_PE_omit = 0xff,
};

// Reads a 4-byte value encoded as `enc`: relative to `pc` or to `data`.
static uintptr_t read_encoded(const unsigned char **p, int enc, const unsigned char *data)
{
    const unsigned char *at = *p;
    int32_t v;
    memcpy(&v, at, 4);
    *p += 4;
    uintptr_t x = (enc & 0x0f) == DW_EH_PE_sdata4 ? (uintptr_t)(intptr_t)v : (uint32_t)v;
    switch (enc & 0x70) {
    case 0:
        return x;
    case DW_EH_PE_pcrel:
        return (uintptr_t)at + x;
    case DW_EH_PE_datarel:
        return (uintptr_t)data + x;
    }
    fail("an .eh_frame_hdr encoding %#x that is not read here", enc);
}

static void register_frames(const unsigned char *hdr)
{
    if (!hdr)
        fail("no PT_GNU_EH_FRAME: link with --eh-frame-hdr");
    // version, eh_frame_ptr encoding, fde_count encoding, table encoding
    if (hdr[0] != 1)
        fail("an .eh_frame_hdr of version %d", hdr[0]);
    int ptr_enc = hdr[1], count_enc = hdr[2], table_enc = hdr[3];
    const unsigned char *p = hdr + 4;
    if ((ptr_enc & 0x0f) != DW_EH_PE_sdata4 && (ptr_enc & 0x0f) != DW_EH_PE_udata4)
        fail("an .eh_frame_hdr encoding %#x that is not read here", ptr_enc);
    read_encoded(&p, ptr_enc, hdr);
    if (count_enc == DW_EH_PE_omit || table_enc != (DW_EH_PE_datarel | DW_EH_PE_sdata4))
        fail("an .eh_frame_hdr without the usual search table");
    size_t count = read_encoded(&p, count_enc, hdr);
    // The table: pairs of (initial location, address of the FDE).
    for (size_t i = 0; i < count; i++) {
        read_encoded(&p, table_enc, hdr);
        __register_frame((const void *)read_encoded(&p, table_enc, hdr));
    }
}

// ---- The table ----

static void host_abort(void)
{
    // As the C library would: nothing is flushed.
    abort();
}

static void *host_mmap(void *a, size_t n, int prot, int flags, int fd, int64_t off)
{
    return mmap(a, n, prot, flags, fd, off);
}

static int host_fflush(void *f) { return fflush(f); }
static int host_fputc(int c, void *f) { return fputc(c, f); }
static size_t host_fwrite(const void *p, size_t s, size_t n, void *f) { return fwrite(p, s, n, f); }
static int host_fputs(const char *s, void *f) { return fputs(s, f); }
static int host_vfprintf(void *f, const char *fmt, void *ap) { return vfprintf(f, fmt, ap); }
static int host_vsnprintf(char *s, size_t n, const char *fmt, void *ap)
{
    return vsnprintf(s, n, fmt, ap);
}
static int host_clock_gettime(int c, void *ts) { return clock_gettime(c, ts); }

static const struct objex_host table = {
    .version = OBJEX_HOST_VERSION,
    .size = sizeof table,
    .malloc = malloc,
    .calloc = calloc,
    .realloc = realloc,
    .free = free,
    .mmap = host_mmap,
    .munmap = munmap,
    .memcpy = memcpy,
    .memmove = memmove,
    .memset = memset,
    .memchr = memchr,
    .memcmp = memcmp,
    .strlen = strlen,
    .strcmp = strcmp,
    .strncmp = strncmp,
    .strchr = strchr,
    .strstr = strstr,
    .strdup = strdup,
    .strtoul = strtoul,
    .fflush = host_fflush,
    .fputc = host_fputc,
    .fwrite = host_fwrite,
    .fputs = host_fputs,
    .vfprintf = host_vfprintf,
    .vsnprintf = host_vsnprintf,
    .abort = host_abort,
    .exit = exit,
    .clock_gettime = host_clock_gettime,
    .Unwind_RaiseException = (int (*)(void *))_Unwind_RaiseException,
    .Unwind_Resume = (void (*)(void *))_Unwind_Resume,
    .Unwind_Resume_or_Rethrow = (int (*)(void *))_Unwind_Resume_or_Rethrow,
    .Unwind_GetIP = (uintptr_t(*)(void *))_Unwind_GetIP,
    .Unwind_SetIP = (void (*)(void *, uintptr_t))_Unwind_SetIP,
    .Unwind_SetGR = (void (*)(void *, int, uintptr_t))_Unwind_SetGR,
    .Unwind_GetRegionStart = (uintptr_t(*)(void *))_Unwind_GetRegionStart,
    .Unwind_GetLanguageSpecificData = (uintptr_t(*)(void *))_Unwind_GetLanguageSpecificData,
};

// Called when the program is in memory and about to start. A debugger
// stops here to add the program's symbols (host/lldb.py).
__attribute__((noinline)) void objex_host_loaded(const char *path, uint64_t entry)
{
    __asm__ volatile("" ::"r"(path), "r"(entry) : "memory");
}

int main(int argc, char **argv)
{
    if (argc < 2) {
        fprintf(stderr, "usage: objex-host PROGRAM [ARG...]\n");
        return 125;
    }
    program = argv[1];
    size_t size;
    unsigned char *file = read_file(program, &size);
    struct image im = load(file, size);
    free(file);
    register_frames(im.eh_frame_hdr);

    struct objex_host t = table;
    t.stdout_ = stdout;
    t.stderr_ = stderr;
    objex_host_loaded(program, im.entry);
    int (*entry)(const struct objex_host *, int, char **) = (void *)im.entry;
    int status = entry(&t, argc - 1, argv + 1);
    exit(status);
}
