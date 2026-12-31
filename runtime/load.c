// The seed of the runtime: enough to load classes and send messages to
// them, so that the run tests have something to link with. Instances,
// questions and changes (docs/Semantics.md) are not here yet.
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#include "abi.h"

enum { MAX_CLASSES = 1024 };
static Class classes[MAX_CLASSES];
static int nclasses;

static void fault(const char *what, const char *a, const char *b)
{
    fprintf(stderr, "objex: %s %s %s\n", what, a, b);
    abort();
}

void __objc_load(struct objc_init *init)
{
    for (Class *p = init->cls_begin; p < init->cls_end; p++) {
        Class cls = *p;
        if (!cls) // the compiler's filler entry (§4)
            continue;
        if (nclasses == MAX_CLASSES)
            fault("too many classes at", cls->name, "");
        classes[nclasses++] = cls;
        // The compiler leaves the metaclass's superclass null (§5.1).
        // Class methods are inherited along the superclass chain.
        if (cls->super_class)
            cls->isa->super_class = cls->super_class->isa;
    }
}

// The class whose methods answer for a receiver. Only class objects can
// receive messages so far.
static Class class_of(id receiver)
{
    for (int i = 0; i < nclasses; i++)
        if (classes[i] == receiver)
            return classes[i]->isa;
    fault("message to an instance:", "not implemented", "");
    return 0;
}

// Called by objc_msgSend with a non-nil receiver: the method to jump to.
IMP objex_lookup(id receiver, SEL op)
{
    Class start = class_of(receiver);
    for (Class cls = start; cls; cls = cls->super_class)
        for (struct objc_method_list *l = cls->methods; l; l = l->next)
            for (int i = 0; i < l->count; i++)
                if (!strcmp(l->methods[i].sel->name, op->name))
                    return l->methods[i].imp;
    fault("no method", start->name, op->name);
    return 0;
}
