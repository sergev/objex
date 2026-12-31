// Classes: layout of instances, method lookup, +initialize.
#include <stdlib.h>
#include <string.h>

#include "runtime.h"

static struct map class_names; // unique name -> Class
static Class *all_classes;     // classes and metaclasses, for cache flushes
static size_t all_count, all_cap;
Class objex_tag_class[8]; // by the low three bits of a packed object; read by objc_msgSend

static void remember(Class cls)
{
    if (all_count == all_cap) {
        all_cap = all_cap ? all_cap * 2 : 64;
        all_classes = realloc(all_classes, all_cap * sizeof *all_classes);
    }
    all_classes[all_count++] = cls;
}

static struct class_info *new_info(Class cls, int meta)
{
    struct class_info *info = calloc(1, sizeof *info);
    info->cls = cls;
    info->meta = meta;
    cls->extra_data = info;
    remember(cls);
    return info;
}

void objex_name_class(const char *name, Class cls)
{
    map_put(&class_names, (uintptr_t)objex_intern(name), (uintptr_t)cls);
}

Class objex_class_named(const char *name)
{
    const char *unique = objex_intern_find(name);
    return unique ? (Class)map_get(&class_names, (uintptr_t)unique) : 0;
}

void objex_register_class(Class cls)
{
    if (cls->extra_data)
        return;
    new_info(cls, 0)->state.rev = ++objex_stamp;
    new_info(cls->isa, 1);
    objex_name_class(cls->name, cls);
    // The compiler leaves the metaclass's links null (§5.1). Class methods
    // are inherited along the superclass chain, and a root's class object
    // also answers the root's instance methods.
    cls->isa->super_class = cls->super_class ? cls->super_class->isa : cls;
}

// Makes a class the runtime defines itself, with no metaclass, a subclass
// of one the compiler laid out: the classes of blocks become subclasses of
// the library's Block.
void objex_adopt_class(Class cls, Class super)
{
    if (cls->extra_data)
        return;
    new_info(cls, 0);
    cls->super_class = super;
}

// Gives the ivars of cls their places after those of the superclass. The
// initial values of the offset variables are not used, except to see which
// bitfields share a unit (§5.2).
void objex_realize(Class cls)
{
    struct class_info *info = info_of(cls);
    if (!info)
        objex_fault("class %s is used before its module is loaded", cls->name);
    if (info->realized)
        return;
    uint32_t cursor = 0, align = 8;
    Class root = cls;
    if (cls->super_class) {
        objex_realize(cls->super_class);
        struct class_info *super = info_of(cls->super_class);
        cursor = super->size;
        align = super->align;
        while (root->super_class)
            root = root->super_class;
    }
    cls->isa->isa = root->isa;

    // The ivars that own or weakly name objects: those of the superclass,
    // then the class's own.
    struct objc_ivar_list *list = cls->ivars;
    struct class_info *sup = cls->super_class ? info_of(cls->super_class) : 0;
    uint32_t own = list ? list->count : 0;
    info->strong = malloc(((sup ? sup->nstrong : 0) + own + 1) * sizeof(uint32_t));
    info->weak = malloc(((sup ? sup->nweak : 0) + own + 1) * sizeof(uint32_t));
    if (sup) {
        memcpy(info->strong, sup->strong, sup->nstrong * sizeof(uint32_t));
        memcpy(info->weak, sup->weak, sup->nweak * sizeof(uint32_t));
        info->nstrong = sup->nstrong;
        info->nweak = sup->nweak;
    }
    int32_t prev_initial = 0;
    uint32_t prev_offset = 0;
    for (int i = 0; list && i < list->count; i++) {
        struct objc_ivar *iv = &list->ivars[i];
        uint32_t a = 1u << ((iv->flags >> 3) & 63);
        int32_t initial = *iv->offset;
        uint32_t offset;
        if (i > 0 && initial == prev_initial) {
            offset = prev_offset; // a bitfield in the unit of the previous one
        } else {
            offset = (cursor + a - 1) & ~(a - 1);
        }
        if (offset + iv->size > cursor)
            cursor = offset + iv->size;
        if (a > align)
            align = a;
        *iv->offset = offset;
        if ((iv->flags & 3) == 1)
            info->strong[info->nstrong++] = offset;
        else if ((iv->flags & 3) == 2)
            info->weak[info->nweak++] = offset;
        prev_initial = initial;
        prev_offset = offset;
    }
    info->size = cursor;
    info->align = align;
    // A row is at least a pointer, which links it when it is free.
    uint32_t size = cursor < 8 ? 8 : cursor;
    info->stride = (size + align - 1) & ~(align - 1);
    cls->instance_size = cursor;
    info->realized = 1;
}

// ---- Selectors made by the runtime ----

static struct map made_selectors; // unique name -> SEL

SEL objex_sel(const char *name)
{
    name = objex_intern(name);
    SEL sel = (SEL)map_get(&made_selectors, (uintptr_t)name);
    if (!sel) {
        sel = malloc(sizeof *sel);
        sel->name = name;
        sel->types = 0;
        map_put(&made_selectors, (uintptr_t)name, (uintptr_t)sel);
    }
    return sel;
}

// ---- Lookup ----

// The method cls itself defines under this unique name, categories
// included; null if none.
static struct objc_method *own_method(Class cls, const char *name)
{
    for (struct objc_method_list *l = cls->methods; l; l = l->next)
        for (int i = 0; i < l->count; i++)
            if (l->methods[i].sel->name == name)
                return &l->methods[i];
    return 0;
}

IMP objex_own_method(Class cls, const char *name)
{
    struct objc_method *m = own_method(cls, name);
    return m ? m->imp : 0;
}

static size_t cache_slot(const char *name) { return ((uintptr_t)name >> 3) * 0x9E3779B97F4A7C15u >> 24; }

// objc_msgSend reads these structures itself (msgsend_aarch64.S): the
// offsets it uses are those checked here.
_Static_assert(offsetof(struct objc_class, extra_data) == 112, "msgsend_aarch64.S");
_Static_assert(offsetof(struct class_info, meta) == 20, "msgsend_aarch64.S");
_Static_assert(offsetof(struct class_info, initialized) == 22, "msgsend_aarch64.S");
_Static_assert(offsetof(struct class_info, cache) == 128, "msgsend_aarch64.S");
_Static_assert(offsetof(struct class_info, cache_mask) == 136, "msgsend_aarch64.S");
_Static_assert(offsetof(struct chunk, cls) == 0 && offsetof(struct chunk, base) == 8 &&
               offsetof(struct chunk, stride) == 16 && offsetof(struct chunk, side) == 32,
               "msgsend_aarch64.S");
_Static_assert(sizeof(struct side) == 32 && offsetof(struct side, rc) == 0, "msgsend_aarch64.S");
_Static_assert(sizeof(struct cache_entry) == 32 && offsetof(struct cache_entry, imp) == 8 &&
               offsetof(struct cache_entry, fast) == 24, "msgsend_aarch64.S");
_Static_assert(HEAP_BITS == 36 && CHUNK_BITS == 16, "msgsend_aarch64.S");

static struct cache_entry *cache_add(struct class_info *info, const char *name, IMP imp,
                                     struct method_info *m)
{
    if (!info->cache || (info->cache_count + 1) * 2 > info->cache_mask + 1) {
        struct cache_entry *old = info->cache;
        size_t n = old ? info->cache_mask + 1 : 0;
        info->cache_mask = n ? n * 2 - 1 : 15;
        info->cache = calloc(info->cache_mask + 1, sizeof *info->cache);
        info->cache_count = 0;
        for (size_t i = 0; i < n; i++)
            if (old[i].name)
                cache_add(info, old[i].name, old[i].imp, old[i].m);
        free(old);
    }
    size_t i = cache_slot(name) & info->cache_mask;
    while (info->cache[i].name)
        i = (i + 1) & info->cache_mask;
    info->cache[i].name = name;
    info->cache[i].imp = imp;
    info->cache[i].m = m;
    info->cache[i].fast = objex_fast(info->cls, m);
    info->cache_count++;
    return &info->cache[i];
}

// The method a class answers a selector with, and what the runtime knows
// of it; null if there is none. The result holds until the next lookup.
static const struct cache_entry *find_method(Class cls, SEL op)
{
    struct class_info *info = info_of(cls);
    const char *name = op->name;
    if (!info)
        return 0;
    if (info->cache) {
        for (size_t i = cache_slot(name) & info->cache_mask;; i = (i + 1) & info->cache_mask) {
            if (info->cache[i].name == name)
                return &info->cache[i];
            if (!info->cache[i].name)
                break;
        }
    }
    for (Class c = cls; c; c = c->super_class) {
        struct objc_method *m = own_method(c, name);
        if (m)
            return cache_add(info, name, m->imp, objex_describe(c, m));
    }
    return 0;
}

IMP objex_class_lookup(Class cls, SEL op)
{
    const struct cache_entry *e = find_method(cls, op);
    return e ? e->imp : 0;
}

// Whether instances of the class are Values (docs/Semantics.md §11).
int objex_is_value(Class cls)
{
    struct class_info *info = info_of(cls);
    if (!info)
        return 0;
    if (!info->value_known) {
        for (Class c = cls; c && !info->value; c = c->super_class)
            for (struct objc_protocol_list *l = c->protocols; l && !info->value; l = l->next)
                for (int64_t i = 0; i < l->count; i++)
                    if (!strcmp(l->list[i]->name, "Value"))
                        info->value = 1;
        info->value_known = 1;
    }
    return info->value;
}

// Categories loaded later change what a class answers.
void objex_flush_caches(void)
{
    for (size_t i = 0; i < all_count; i++) {
        struct class_info *info = info_of(all_classes[i]);
        free(info->cache);
        info->cache = 0;
        info->cache_mask = info->cache_count = 0;
    }
}

int objex_class_kind_of(Class cls, Class ancestor)
{
    for (; cls; cls = cls->super_class)
        if (cls == ancestor)
            return 1;
    return 0;
}

// Sends +initialize to a class before its first message, superclass
// first. A class without its own +initialize runs the inherited one.
static void initialize(Class cls)
{
    struct class_info *info = info_of(cls);
    if (info->initialized)
        return;
    if (cls->super_class)
        initialize(cls->super_class);
    objex_realize(cls);
    info->initialized = 1;
    SEL sel = objex_sel("initialize");
    IMP imp = objex_class_lookup(cls->isa, sel);
    if (imp)
        ((void (*)(id, SEL))imp)(cls, sel);
}

// The classes of the objects that are packed into the pointer: small
// strings, which the compiler makes (§5.7), with tag 4, and the library's
// small whole numbers, with tag 1. The library defines the classes.
static Class tagged_class(id obj)
{
    unsigned tag = (uintptr_t)obj & 7;
    if (!objex_tag_class[tag] && tag == 4)
        objex_tag_class[tag] = objex_class_named("NSSmallString");
    if (!objex_tag_class[tag] && tag == 1)
        objex_tag_class[tag] = objex_class_named("NSSmallNumber");
    if (!objex_tag_class[tag])
        objex_fault("message to a tagged object of unknown kind %u", tag);
    return objex_tag_class[tag];
}

// An object in the heap has the class of its chunk. Any other object is
// one the compiler laid out, and starts with its class: a class, a
// constant string, a protocol, a block.
Class objex_class_of(id obj)
{
    if (is_tagged(obj))
        return tagged_class(obj);
    if (in_heap(obj)) {
        struct chunk *c = chunk_of(obj);
        if (!c)
            objex_fault("message to %p, which is not an object", obj);
        if (side_of(obj)->rc == 0)
            objex_fault("message to a dead object of class %s", c->cls->name);
        return c->cls;
    }
    return *(Class *)obj;
}

// The method a non-nil receiver answers a selector with.
const struct cache_entry *objex_lookup(id receiver, SEL op)
{
    Class cls = objex_class_of(receiver);
    struct class_info *info = info_of(cls);
    if (info && info->meta) {
        // The receiver is a class.
        struct class_info *self = info_of((Class)receiver);
        if (!self->meta && !self->initialized)
            initialize((Class)receiver);
    }
    const struct cache_entry *e = find_method(cls, op);
    if (!e)
        objex_fault("no method %c[%s %s]", info && info->meta ? '+' : '-', cls->name, op->name);
    return e;
}

static id nil_method(void) { return 0; }

IMP objc_msg_lookup_super(struct objc_super *super, SEL op)
{
    if (!super->receiver)
        return (IMP)nil_method;
    IMP imp = objex_class_lookup(super->cls, op);
    if (!imp)
        objex_fault("no method [super %s] above %s", op->name, super->cls->name);
    return imp;
}

id objex_send(id receiver, const char *name)
{
    if (!receiver)
        return 0;
    SEL sel = objex_sel(name);
    return ((id (*)(id, SEL))objex_lookup(receiver, sel)->imp)(receiver, sel);
}

// +load of a class and of its categories, superclass first.
void objex_call_load(Class cls)
{
    struct class_info *info = info_of(cls);
    if (!info || info->loaded)
        return;
    info->loaded = 1;
    if (cls->super_class)
        objex_call_load(cls->super_class);
    SEL sel = objex_sel("load");
    for (struct objc_method_list *l = cls->isa->methods; l; l = l->next)
        for (int i = 0; i < l->count; i++)
            if (l->methods[i].sel->name == sel->name)
                ((void (*)(id, SEL))l->methods[i].imp)(cls, sel);
}
