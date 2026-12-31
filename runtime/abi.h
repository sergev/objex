// The structures the compiler emits, as docs/ObjC_Runtime.md describes
// them (the section is given at each one). The runtime reads them in
// place; fields the compiler leaves null are the runtime's to use.
#pragma once

#include <stdint.h>

// §5.6: a selector is the address of one of these.
struct objc_selector {
    const char *name;
    const char *types; // null in the untyped form
};
typedef struct objc_selector *SEL;

typedef struct objc_class *Class;
typedef void *id;
typedef void (*IMP)(void);

// §5.1
struct objc_method {
    IMP imp;
    SEL sel;
    const char *types;
};

struct objc_method_list {
    struct objc_method_list *next;
    int32_t count;
    int64_t entry_size;
    struct objc_method methods[];
};

struct objc_class {
    Class isa;
    Class super_class;
    const char *name;
    int64_t version;
    int64_t info; // 1: metaclass
    int64_t instance_size;
    void *ivars;
    struct objc_method_list *methods;
    void *dtable;
    IMP cxx_construct, cxx_destruct;
    Class subclass_list, sibling_class;
    void *protocols;
    void *extra_data;
    int64_t abi_version;
    void *properties;
};

// §4: what a module passes to __objc_load.
struct objc_init {
    int64_t version;
    struct objc_selector *sel_begin, *sel_end;
    Class *cls_begin, *cls_end;
    Class *cls_ref_begin, *cls_ref_end;
    void *cat_begin, *cat_end;
    void *proto_begin, *proto_end;
    void *proto_ref_begin, *proto_ref_end;
    void *alias_begin, *alias_end;
    void *str_begin, *str_end;
};
