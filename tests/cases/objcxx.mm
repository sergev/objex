// Objective-C++: C++ objects as ivars need construction and destruction
// (.cxx_construct, .cxx_destruct); C++ and Objective-C exceptions meet.
#include "objex.h"

struct Counter {
    int n;
    Counter() : n(1) {}
    ~Counter() { n = 0; }
};

@interface Holder : Object {
    Counter counter;
    int plain;
}
@end

@implementation Holder
@end

struct Guard {
    ~Guard() { t_use(0); }
};

void t_mixed(id o)
{
    Guard g;
    @try {
        throw 1;
    } @catch (Holder *h) {
        t_use(h);
    } @catch (id x) {
        t_use(x);
    }
}

void t_cxx_catch_objc(void)
{
    try {
        @throw (id)t_get();
    } catch (Holder *h) {
        t_use(h);
    } catch (...) {
    }
}
