// Loading: what a module registers with __objc_load (docs/ObjC_Runtime.md §4).
#include <stdlib.h>
#include <string.h>

#include "runtime.h"

// Categories whose class is not loaded yet.
static struct objc_category **waiting;
static size_t waiting_count, waiting_cap;

// All protocols, to give them a class when the library's Protocol loads.
static struct objc_protocol **protocols;
static size_t protocol_count, protocol_cap;

static void add_methods(Class cls, struct objc_method_list *l)
{
    if (!l || !l->count)
        return;
    // In front, so that a category's method is found before the class's.
    struct objc_method_list *last = l;
    while (last->next)
        last = last->next;
    last->next = cls->methods;
    cls->methods = l;
}

static int attach(struct objc_category *cat)
{
    Class cls = objex_class_named(cat->class_name);
    if (!cls)
        return 0;
    add_methods(cls, cat->instance_methods);
    add_methods(cls->isa, cat->class_methods);
    if (cat->protocols && cat->protocols->count) {
        struct objc_protocol_list *last = cat->protocols;
        while (last->next)
            last = last->next;
        last->next = cls->protocols;
        cls->protocols = cat->protocols;
    }
    return 1;
}

void __objc_load(struct objc_init *init)
{
    objex_init();

    // Selectors: equal names become equal pointers. The section holds a
    // zeroed entry too.
    for (struct objc_selector *s = init->sel_begin; s < init->sel_end; s++)
        if (s->name)
            s->name = objex_intern(s->name);

    for (Class *p = init->cls_begin; p < init->cls_end; p++)
        if (*p)
            objex_register_class(*p);

    for (struct objc_alias *a = init->alias_begin; a < init->alias_end; a++)
        if (a->name && a->ref && *a->ref)
            objex_name_class(a->name, *a->ref);

    objex_block_classes();

    // Categories: those of this module, and those that waited for a class.
    int attached = 0;
    for (struct objc_category *c = init->cat_begin; c < init->cat_end; c++) {
        if (!c->class_name)
            continue;
        if (waiting_count == waiting_cap) {
            waiting_cap = waiting_cap ? waiting_cap * 2 : 16;
            waiting = realloc(waiting, waiting_cap * sizeof *waiting);
        }
        waiting[waiting_count++] = c;
    }
    size_t left = 0;
    for (size_t i = 0; i < waiting_count; i++) {
        if (attach(waiting[i]))
            attached = 1;
        else
            waiting[left++] = waiting[i];
    }
    waiting_count = left;
    if (attached)
        objex_flush_caches();

    // Protocols: the compiler stores 4 where an object has its class.
    for (struct objc_protocol *p = init->proto_begin; p < init->proto_end; p++) {
        if (!p->name)
            continue;
        if (protocol_count == protocol_cap) {
            protocol_cap = protocol_cap ? protocol_cap * 2 : 16;
            protocols = realloc(protocols, protocol_cap * sizeof *protocols);
        }
        protocols[protocol_count++] = p;
    }
    Class protocol_class = objex_class_named("Protocol");
    if (protocol_class)
        for (size_t i = 0; i < protocol_count; i++)
            protocols[i]->isa = protocol_class;

    // Layouts, for every class whose superclasses are all loaded, so that
    // the ivar offsets are final before any code reads them.
    for (Class *p = init->cls_begin; p < init->cls_end; p++) {
        if (!*p)
            continue;
        Class c = *p;
        while (c && c->extra_data)
            c = c->super_class;
        if (!c)
            objex_realize(*p);
    }

    // The strings the compiler laid out are Values: each is the string
    // of its content, for those made later.
    for (struct objc_constant_string *s = init->str_begin; s < init->str_end; s++)
        if (s->isa && s->isa->extra_data)
            objex_value_register(s);

    for (Class *p = init->cls_begin; p < init->cls_end; p++)
        if (*p)
            objex_call_load(*p);
}
