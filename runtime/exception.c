// Exceptions (docs/ObjC_Runtime.md §9): @throw, the handlers' entry and
// exit, and the personality that finds a function's handler from its
// LSDA. Unwinding itself is the C++ ABI unwinder's (libunwind).
#include <stdarg.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <unwind.h>

#include "runtime.h"

// "OBJEXOBJ": tells our exceptions from those of other languages.
static const uint64_t exception_class = 0x4f424a45584f424aull;

struct exception {
    struct _Unwind_Exception unwind;
    id object;              // retained while the exception exists
    int handlers;           // handlers it is caught by now
    int in_flight;          // thrown or rethrown, not yet caught again
    struct exception *next; // the exception caught before this one
};

static struct exception *caught; // the innermost caught exception

// A block that is left while this is higher than when it was entered is
// left by an exception.
int objex_flying;

static void cleanup(_Unwind_Reason_Code reason, struct _Unwind_Exception *e)
{
    // Called if another language's runtime disposes of the exception.
    struct exception *ex = (struct exception *)e;
    objc_release(ex->object);
    free(ex);
}

__attribute__((noreturn)) static void not_caught(struct exception *ex, _Unwind_Reason_Code code)
{
    Class cls = ex->object ? objex_class_of(ex->object) : 0;
    if (cls && cls == objex_class_named("Fault"))
        objex_fault("fault: %s", *(char **)ex->object);
    objex_fault("uncaught exception of class %s (unwinder code %d)", cls ? cls->name : "nil",
                (int)code);
}

void objex_throw_owned(id object)
{
    struct exception *ex = calloc(1, sizeof *ex);
    ex->unwind.exception_class = exception_class;
    ex->unwind.exception_cleanup = cleanup;
    ex->object = object;
    ex->in_flight = 1;
    objex_flying++;
    not_caught(ex, _Unwind_RaiseException(&ex->unwind));
}

void objex_throw(id object) { objex_throw_owned(objc_retain(object)); }
void objc_exception_throw(id object) { objex_throw_owned(objc_retain(object)); }

// A fault: an exception the runtime throws for a broken rule of the
// language (docs/Semantics.md). The library's class Fault has one ivar,
// the text.
void objex_throw_fault(const char *fmt, ...)
{
    char text[256];
    va_list ap;
    va_start(ap, fmt);
    vsnprintf(text, sizeof text, fmt, ap);
    va_end(ap);
    Class cls = objex_class_named("Fault");
    if (!cls)
        objex_fault("%s", text);
    id fault = objex_alloc(cls);
    *(char **)fault = strdup(text);
    objex_throw_owned(fault);
}

// The end of a @finally reached by an exception: the exception goes on.
// It is still caught at this point; the objc_end_catch that the unwinding
// runs next must leave it alone.
void objc_exception_rethrow(void *e)
{
    struct exception *ex = e;
    ex->in_flight = 1;
    objex_flying++;
    not_caught(ex, _Unwind_Resume_or_Rethrow(&ex->unwind));
}

id objc_begin_catch(void *e)
{
    struct _Unwind_Exception *u = e;
    if (u->exception_class != exception_class)
        objex_fault("an exception of another language reached an Objective-C handler");
    struct exception *ex = e;
    if (ex->handlers++ == 0) {
        ex->next = caught;
        caught = ex;
    }
    if (ex->in_flight)
        objex_flying--;
    ex->in_flight = 0;
    return ex->object;
}

void objc_end_catch(void)
{
    struct exception *ex = caught;
    if (!ex)
        objex_fault("objc_end_catch without a caught exception");
    if (--ex->handlers > 0)
        return;
    caught = ex->next;
    if (!ex->in_flight) {
        objc_release(ex->object);
        free(ex);
    }
}

// ---- The personality ----

enum {
    DW_EH_PE_absptr = 0x00,
    DW_EH_PE_uleb128 = 0x01,
    DW_EH_PE_udata2 = 0x02,
    DW_EH_PE_udata4 = 0x03,
    DW_EH_PE_udata8 = 0x04,
    DW_EH_PE_sleb128 = 0x09,
    DW_EH_PE_sdata2 = 0x0a,
    DW_EH_PE_sdata4 = 0x0b,
    DW_EH_PE_sdata8 = 0x0c,
    DW_EH_PE_pcrel = 0x10,
    DW_EH_PE_indirect = 0x80,
    DW_EH_PE_omit = 0xff,
};

static uint64_t uleb(const uint8_t **p)
{
    uint64_t v = 0;
    int shift = 0;
    uint8_t b;
    do {
        b = *(*p)++;
        v |= (uint64_t)(b & 0x7f) << shift;
        shift += 7;
    } while (b & 0x80);
    return v;
}

static int64_t sleb(const uint8_t **p)
{
    int64_t v = 0;
    int shift = 0;
    uint8_t b;
    do {
        b = *(*p)++;
        v |= (int64_t)(b & 0x7f) << shift;
        shift += 7;
    } while (b & 0x80);
    if (shift < 64 && (b & 0x40))
        v |= -((int64_t)1 << shift);
    return v;
}

static uintptr_t encoded(const uint8_t **p, uint8_t enc)
{
    const uint8_t *start = *p;
    uintptr_t v;
    switch (enc & 0x0f) {
    case DW_EH_PE_absptr: { uintptr_t x; memcpy(&x, *p, sizeof x); *p += sizeof x; v = x; break; }
    case DW_EH_PE_uleb128: v = uleb(p); break;
    case DW_EH_PE_sleb128: v = sleb(p); break;
    case DW_EH_PE_udata2: { uint16_t x; memcpy(&x, *p, 2); *p += 2; v = x; break; }
    case DW_EH_PE_udata4: { uint32_t x; memcpy(&x, *p, 4); *p += 4; v = x; break; }
    case DW_EH_PE_udata8: { uint64_t x; memcpy(&x, *p, 8); *p += 8; v = x; break; }
    case DW_EH_PE_sdata2: { int16_t x; memcpy(&x, *p, 2); *p += 2; v = (intptr_t)x; break; }
    case DW_EH_PE_sdata4: { int32_t x; memcpy(&x, *p, 4); *p += 4; v = (intptr_t)x; break; }
    case DW_EH_PE_sdata8: { int64_t x; memcpy(&x, *p, 8); *p += 8; v = (intptr_t)x; break; }
    default: objex_fault("exception table: encoding 0x%x is not supported", enc);
    }
    switch (enc & 0x70) {
    case 0: break;
    case DW_EH_PE_pcrel: if (v) v += (uintptr_t)start; break;
    default: objex_fault("exception table: encoding 0x%x is not supported", enc);
    }
    if ((enc & DW_EH_PE_indirect) && v)
        v = *(uintptr_t *)v;
    return v;
}

static size_t encoded_size(uint8_t enc)
{
    switch (enc & 0x0f) {
    case DW_EH_PE_absptr: return sizeof(uintptr_t);
    case DW_EH_PE_udata2: case DW_EH_PE_sdata2: return 2;
    case DW_EH_PE_udata4: case DW_EH_PE_sdata4: return 4;
    case DW_EH_PE_udata8: case DW_EH_PE_sdata8: return 8;
    default: objex_fault("exception table: type encoding 0x%x is not supported", enc);
    }
}

// Whether a handler for the type named by info takes the object: null
// takes everything, "@id" every object, a class name its instances and
// those of its subclasses (§9).
static int handler_takes(const char *info, struct exception *ex)
{
    if (!info)
        return 1;
    if (!ex)
        return 0; // an exception of another language
    if (!strcmp(info, "@id"))
        return 1;
    Class want = objex_class_named(info);
    if (!want || !ex->object)
        return 0;
    return objex_class_kind_of(objex_class_of(ex->object), want);
}

_Unwind_Reason_Code __gnustep_objc_personality_v0(int version, _Unwind_Action actions,
                                                  uint64_t cls, struct _Unwind_Exception *ue,
                                                  struct _Unwind_Context *ctx)
{
    const uint8_t *p = (const uint8_t *)_Unwind_GetLanguageSpecificData(ctx);
    if (!p)
        return _URC_CONTINUE_UNWIND;
    struct exception *ex = cls == exception_class ? (struct exception *)ue : 0;
    if (actions & _UA_FORCE_UNWIND)
        ex = 0; // only cleanups run

    uintptr_t func = _Unwind_GetRegionStart(ctx);
    // The address of the call, not of the instruction after it.
    uintptr_t ip = _Unwind_GetIP(ctx) - 1;

    uint8_t enc = *p++;
    uintptr_t lp_base = enc == DW_EH_PE_omit ? func : encoded(&p, enc);
    uint8_t type_enc = *p++;
    const uint8_t *types = 0;
    if (type_enc != DW_EH_PE_omit) {
        uint64_t off = uleb(&p);
        types = p + off;
    }
    uint8_t site_enc = *p++;
    uint64_t sites_len = uleb(&p);
    const uint8_t *actions_table = p + sites_len;

    uintptr_t pad = 0;
    uint64_t action = 0;
    int found = 0;
    while (p < actions_table) {
        uintptr_t start = encoded(&p, site_enc);
        uintptr_t len = encoded(&p, site_enc);
        uintptr_t lp = encoded(&p, site_enc);
        uint64_t act = uleb(&p);
        if (ip >= func + start && ip < func + start + len) {
            pad = lp ? lp_base + lp : 0;
            action = act;
            found = 1;
            break;
        }
    }
    if (!found || !pad)
        return _URC_CONTINUE_UNWIND;

    // The actions of the call site: handlers by type, and cleanups.
    int64_t selector = 0;
    int has_cleanup = action == 0;
    const uint8_t *a = action ? actions_table + action - 1 : 0;
    while (a) {
        int64_t filter = sleb(&a);
        const uint8_t *here = a;
        int64_t next = sleb(&a);
        if (filter > 0) {
            const uint8_t *t = types - filter * encoded_size(type_enc);
            const char *info = (const char *)encoded(&t, type_enc);
            if (handler_takes(info, ex)) {
                selector = filter;
                break;
            }
        } else if (filter == 0) {
            has_cleanup = 1;
        }
        a = next ? here + next : 0;
    }

    if (actions & _UA_FORCE_UNWIND)
        selector = 0;
    if (actions & _UA_SEARCH_PHASE)
        return selector ? _URC_HANDLER_FOUND : _URC_CONTINUE_UNWIND;
    if (!selector && !has_cleanup)
        return _URC_CONTINUE_UNWIND;
    if (selector && !(actions & _UA_HANDLER_FRAME) && !has_cleanup)
        return _URC_CONTINUE_UNWIND;
    _Unwind_SetGR(ctx, __builtin_eh_return_data_regno(0), (uintptr_t)ue);
    _Unwind_SetGR(ctx, __builtin_eh_return_data_regno(1),
                  (actions & _UA_HANDLER_FRAME) ? (uintptr_t)selector : 0);
    _Unwind_SetIP(ctx, pad);
    return _URC_INSTALL_CONTEXT;
}
