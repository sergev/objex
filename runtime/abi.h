// The structures the compiler emits, as docs/ObjC_Runtime.md describes
// them (the section is given at each one). The runtime reads them in
// place; fields the compiler leaves null are the runtime's to use.
#pragma once

#include <stdint.h>

// §5.6: a selector is the address of one of these.
struct objc_selector {
    const char *name;  // made unique at load: equal names, equal pointers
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

// §5.2
struct objc_ivar {
    const char *name;
    const char *type;
    int32_t *offset;
    int32_t size;
    int32_t flags; // bits 0-1 ownership, 3-8 log2 of the alignment
};

struct objc_ivar_list {
    int32_t count;
    int64_t entry_size;
    struct objc_ivar ivars[];
};

struct objc_protocol;

struct objc_protocol_list {
    struct objc_protocol_list *next;
    int64_t count;
    struct objc_protocol *list[];
};

// §5.3
struct objc_protocol {
    Class isa; // the compiler stores the number 4; the loader a class
    const char *name;
    struct objc_protocol_list *protocols;
    void *instance_methods, *class_methods;
    void *optional_instance_methods, *optional_class_methods;
    void *properties, *optional_properties;
    void *class_properties, *optional_class_properties;
};

struct objc_class {
    Class isa;
    Class super_class;
    const char *name;
    int64_t version;
    int64_t info; // 1: metaclass
    int64_t instance_size;
    struct objc_ivar_list *ivars;
    struct objc_method_list *methods;
    void *dtable;
    IMP cxx_construct, cxx_destruct;
    Class subclass_list, sibling_class;
    struct objc_protocol_list *protocols;
    void *extra_data; // the runtime's struct class_info
    int64_t abi_version;
    void *properties;
};

// §5.4
struct objc_category {
    const char *name;
    const char *class_name;
    struct objc_method_list *instance_methods, *class_methods;
    struct objc_protocol_list *protocols;
    void *properties, *class_properties;
};

// §5.5
struct objc_alias {
    const char *name;
    Class *ref;
};

// §5.7
struct objc_constant_string {
    Class isa;
    uint32_t flags; // 0 ASCII, 2 UTF-16
    uint32_t length;
    uint32_t size;
    uint32_t hash;
    const char *data;
};

// §6.3
struct objc_super {
    id receiver;
    Class cls;
};

// §4: what a module passes to __objc_load.
struct objc_init {
    int64_t version;
    struct objc_selector *sel_begin, *sel_end;
    Class *cls_begin, *cls_end;
    Class *cls_ref_begin, *cls_ref_end;
    struct objc_category *cat_begin, *cat_end;
    struct objc_protocol *proto_begin, *proto_end;
    struct objc_protocol **proto_ref_begin, **proto_ref_end;
    struct objc_alias *alias_begin, *alias_end;
    struct objc_constant_string *str_begin, *str_end;
};
