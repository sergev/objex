// Hooks that have no meaning yet, or a fixed one.
#include "runtime.h"

// @synchronized (docs/ObjC_Runtime.md §10). It will enter a world
// (docs/Semantics.md §12); with one thread and no worlds it does nothing.
int objc_sync_enter(id obj) { return 0; }
int objc_sync_exit(id obj) { return 0; }

// A collection changed while a for...in loop went over it (§12).
void objc_enumerationMutation(id collection)
{
    objex_fault("a collection of class %s was changed while it was enumerated",
                objex_class_of(collection)->name);
}
