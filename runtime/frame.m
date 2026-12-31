// The calls after which the runtime needs control again, whether the
// method returns or throws. They are written in Objective-C so that the
// compiler makes the handler, and the runtime's own personality serves it.

struct image;
void objex_call(void (*imp)(void), struct image *image, const void *stack, unsigned long bytes);
id objc_retain(id obj);

// Calls a method. Returns nil, or the exception it threw, retained.
id objex_run(void (*imp)(void), struct image *image, const void *stack, unsigned long bytes)
{
    @try {
        objex_call(imp, image, stack, bytes);
    } @catch (id e) {
        return objc_retain(e);
    }
    return (id)0;
}

// The same for a block without arguments.
id objex_run_block(void (^block)(void))
{
    @try {
        block();
    } @catch (id e) {
        return objc_retain(e);
    }
    return (id)0;
}
