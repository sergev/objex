// Hooks with a fixed meaning.
#include "runtime.h"

// A collection changed while a for...in loop went over it (§12).
void objc_enumerationMutation(id collection)
{
    objex_fault("a collection of class %s was changed while it was enumerated",
                objex_class_of(collection)->name);
}
