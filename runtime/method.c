// What a method is: a question, a change or a constructor, and where a
// call has its arguments and its result. All of it is read from the
// method's type encoding (docs/ObjC_Runtime.md §5.8) and its name.
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#include "kept.h"

// The size of a type from its encoding (docs/ObjC_Runtime.md §5.8).
struct type {
    size_t size, align;
    int scalars;
    char fp; // 'f' or 'd' if every scalar in it is one; 'x' if mixed
};

static const char *skip_qualifiers(const char *t)
{
    while (*t && strchr("rnNoORV", *t))
        t++;
    return t;
}

static void scalar(struct type *out, size_t size, char fp)
{
    out->size = out->align = size;
    out->scalars = 1;
    out->fp = fp ? fp : 'x';
}

// Reads one type. Returns the text after it, or null if the type is one
// the runtime does not handle.
static const char *parse_type(const char *t, struct type *out)
{
    t = skip_qualifiers(t);
    memset(out, 0, sizeof *out);
    char c = *t++;
    switch (c) {
    case 'c': case 'C': case 'B': scalar(out, 1, 0); return t;
    case 's': case 'S': scalar(out, 2, 0); return t;
    case 'i': case 'I': scalar(out, 4, 0); return t;
    case 'l': case 'L': case 'q': case 'Q': scalar(out, 8, 0); return t;
    case 'f': scalar(out, 4, 'f'); return t;
    case 'd': scalar(out, 8, 'd'); return t;
    case '*': case '#': case ':': scalar(out, 8, 0); return t;
    case 'v': return t;
    case '@':
        scalar(out, 8, 0);
        if (*t == '"') {
            t = strchr(t + 1, '"');
            return t ? t + 1 : 0;
        }
        if (*t == '?') {
            t++;
            if (*t == '<') { // a block's signature
                int depth = 0;
                do {
                    if (*t == '<') depth++;
                    if (*t == '>') depth--;
                    if (!*t) return 0;
                    t++;
                } while (depth);
            }
        }
        return t;
    case '^': {
        // The pointee may be anything, an incomplete struct too.
        struct type pointee;
        scalar(out, 8, 0);
        if (*t == '?')
            return t + 1;
        if (*t == '{' || *t == '(') {
            char open = *t, close = open == '{' ? '}' : ')';
            int depth = 0;
            do {
                if (*t == open) depth++;
                if (*t == close) depth--;
                if (!*t) return 0;
                t++;
            } while (depth);
            return t;
        }
        return parse_type(t, &pointee);
    }
    case '[': {
        size_t n = strtoul(t, (char **)&t, 10);
        struct type elem;
        t = parse_type(t, &elem);
        if (!t || *t != ']')
            return 0;
        out->size = n * elem.size;
        out->align = elem.align;
        out->scalars = n * elem.scalars;
        out->fp = elem.fp;
        return t + 1;
    }
    case '{': case '(': {
        char close = c == '{' ? '}' : ')';
        while (*t && *t != '=' && *t != close)
            t++;
        if (*t != '=')
            return 0; // no fields given
        t++;
        size_t size = 0, align = 1;
        while (*t && *t != close) {
            if (*t == '"') { // a field name, in the extended form
                t = strchr(t + 1, '"');
                if (!t) return 0;
                t++;
            }
            struct type f;
            t = parse_type(t, &f);
            if (!t || !f.align)
                return 0;
            if (c == '{') {
                size = (size + f.align - 1) & ~(f.align - 1);
                size += f.size;
            } else if (f.size > size) {
                size = f.size;
            }
            if (f.align > align)
                align = f.align;
            out->scalars += f.scalars;
            if (!out->fp)
                out->fp = f.fp;
            else if (out->fp != f.fp)
                out->fp = 'x';
        }
        if (*t != close)
            return 0;
        if (c == '(')
            out->fp = 'x';
        out->size = (size + align - 1) & ~(align - 1);
        out->align = align;
        return t + 1;
    }
    default:
        return 0; // bitfields, complex, long double, 128-bit integers
    }
}

static const char *skip_digits(const char *t)
{
    if (*t == '+' || *t == '-')
        t++;
    while (*t >= '0' && *t <= '9')
        t++;
    return t;
}

// The method families that make objects (docs/ObjC_Runtime.md §7.2).
static int in_family(const char *name, const char *family)
{
    while (*name == '_')
        name++;
    size_t n = strlen(family);
    if (strncmp(name, family, n))
        return 0;
    char c = name[n];
    return !(c >= 'a' && c <= 'z');
}

static int is_constructor(const char *name)
{
    return in_family(name, "alloc") || in_family(name, "new") || in_family(name, "copy") ||
           in_family(name, "mutableCopy") || in_family(name, "init");
}

struct objc_property {
    const char *name, *attributes, *type;
    SEL getter, setter;
};

struct objc_property_list {
    int32_t count, size;
    struct objc_property_list *next;
    struct objc_property list[];
};

// Whether the method is the getter, or the setter, that the compiler
// wrote for a property with an ivar: it only reads or stores the ivar.
static int is_plain_accessor(Class owner, const char *name, int setter)
{
    for (struct objc_property_list *l = owner->properties; l; l = l->next)
        for (int i = 0; i < l->count; i++) {
            SEL sel = setter ? l->list[i].setter : l->list[i].getter;
            if (sel && sel->name == name && strstr(l->list[i].attributes, ",V"))
                return 1;
        }
    return 0;
}

// The classes whose methods are the language's own machinery, not
// questions about a program's state.
static int is_machinery(Class owner)
{
    static const char *const names[] = {"Object",   "World", "Keeper", "Fault",
                                        "Protocol", "Moment", 0};
    for (int i = 0; names[i]; i++)
        if (!strcmp(owner->name, names[i]))
            return 1;
    return 0;
}

// Whether a send of this method to an object of class cls needs the
// runtime at all (dispatch.c): if not, objc_msgSend jumps to the method.
int objex_fast(Class cls, struct method_info *m)
{
    if (m->kind == KIND_PLAIN)
        return FAST_ALWAYS;
    if (info_of(cls)->meta) {
        // The receiver is a class. A Value class's own methods make
        // Values, which are one object for each content anyway.
        Class instance = objex_class_named(cls->name);
        if (instance && objex_is_value(instance))
            return FAST_ALWAYS;
    } else if (objex_is_value(cls)) {
        // A Value's questions are plain calls. Its init, which ends its
        // making, and a change, which may be a fault, are not.
        if (m->kind == KIND_QUESTION || (m->kind == KIND_CONSTRUCTOR && !m->init))
            return FAST_ALWAYS;
        return FAST_NEVER;
    }
    if (m->kind == KIND_CONSTRUCTOR)
        return FAST_ALWAYS;
    // A question that is not remembered only records what it consults.
    if (m->kind == KIND_QUESTION && !m->rememberable)
        return FAST_NO_FRAME;
    return FAST_NEVER;
}

static struct map described; // struct objc_method * -> struct method_info *

struct method_info *objex_describe(Class owner, struct objc_method *method)
{
    struct method_info *m = (struct method_info *)map_get(&described, (uintptr_t)method);
    if (m)
        return m;
    m = calloc(1, sizeof *m);
    map_put(&described, (uintptr_t)method, (uintptr_t)m);
    m->name = method->sel->name;

    // V before the return type is oneway (docs/ObjC_Runtime.md §5.8).
    const char *t = skip_qualifiers(method->types);
    m->deferred = memchr(method->types, 'V', t - method->types) != 0;
    m->init = in_family(m->name, "init");
    struct type ret;
    char first = *t;
    t = parse_type(t, &ret);
    if (!t)
        m->ret = RET_OTHER;
    else if (first == 'v')
        m->ret = RET_VOID;
    else if (first == '@' || first == '#')
        m->ret = RET_OBJ;
    else if (first == 'f' || first == 'd')
        m->ret = RET_FP;
    else if (first == '{' || first == '(') {
        // In registers: up to 16 bytes, or up to four floats or doubles.
        int hfa = (ret.fp == 'f' || ret.fp == 'd') && ret.scalars <= 4;
        m->ret = ret.size <= 16 || hfa ? RET_REGS : RET_MEM;
    } else if (first == '[')
        m->ret = RET_OTHER;
    else
        m->ret = RET_INT;
    m->ret_size = ret.size;

    // The arguments after self and _cmd, and where the call has them.
    m->callable = t != 0;
    for (int i = 0; t && *(t = skip_digits(t)); i++) {
        t = skip_qualifiers(t);
        char c = *t;
        struct type a;
        t = parse_type(t, &a);
        if (i < 2)
            continue;
        struct arg arg = {ARG_INT, a.size};
        if (!t || m->argc == MAX_ARGS || c == '{' || c == '(' || c == '[') {
            m->callable = 0;
            break;
        }
        if (c == '@' || c == '#')
            arg.cls = ARG_OBJ;
        else if (c == 'f' || c == 'd')
            arg.cls = ARG_FP;
        else if (c == '*' || c == '^')
            arg.cls = ARG_PTR;
        if (arg.cls == ARG_FP) {
            if (m->nfp < MAX_FP) m->nfp++; else m->nstack++;
        } else {
            if (m->nint < MAX_INT) m->nint++; else m->nstack++;
        }
        m->args[m->argc++] = arg;
    }
    if (!t)
        m->callable = 0;

    if (is_machinery(owner))
        m->kind = KIND_PLAIN;
    else if (is_constructor(m->name))
        m->kind = KIND_CONSTRUCTOR;
    else if (first == 'v')
        m->kind = KIND_CHANGE;
    else
        m->kind = KIND_QUESTION;

    if (m->kind == KIND_QUESTION && m->callable && !m->nstack && m->ret != RET_OTHER &&
        !is_plain_accessor(owner, m->name, 0)) {
        m->rememberable = 1;
        for (int i = 0; i < m->argc; i++)
            if (m->args[i].cls == ARG_PTR)
                m->rememberable = 0;
    }
    m->plain_setter = m->kind == KIND_CHANGE && is_plain_accessor(owner, m->name, 1);
    return m;
}
