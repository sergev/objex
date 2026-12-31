// Failed changes are undone (docs/Semantics.md §9), worlds hold states of
// their own (§12), and past moments can be undone.
#include "test.h"

extern struct { long ran, reused, cutoff, kept; } objex_counters;

static int totals;   // how often -[Shop total] ran

@interface Account : Object
@property long balance;
@property String *owner;
@property (weak) Account *partner;
- (void)withdraw:(long)amount;
- (void)pay:(long)amount to:(Account *)other;
@end

@interface Refused : Object
@property long amount;
@end
@implementation Refused
@end

@implementation Account
- (void)withdraw:(long)amount
{
    if (amount > self.balance) {
        Refused *r = [Refused new];
        r.amount = amount;
        @throw r;
    }
    self.balance = self.balance - amount;
}
// Gives first, then takes: if taking fails, the giving must be undone.
- (void)pay:(long)amount to:(Account *)other
{
    other.balance = other.balance + amount;
    other.owner = [other.owner with:@"+"];
    other.partner = self;
    [self withdraw:amount];
}
@end

@interface Item : Object
@property long price;
- (void)raise:(long)by;
@end
@implementation Item
// A change that reads its own state while it is under way.
- (void)raise:(long)by
{
    self.price = self.price + by;
}
@end

@interface Shop : Object
@property Item *a, *b;
@property (readonly) long total;
@property (readonly) long bestDiscount;
@property (readonly) long meddle;
- (long)totalIfPriceOfA:(long)price;
- (long)totalIfRaised:(long)by;
- (void)tryPrice:(long)price;
@end

@implementation Shop
- (long)total
{
    totals++;
    return self.a.price + self.b.price;
}
// A question that tries a change in a world of its own.
- (long)totalIfPriceOfA:(long)price
{
    World *w = [World new];
    long result;
    @synchronized (w) {
        self.a.price = price;
        result = self.total;
    }
    return result;
}
// The same with a change that is not a setter: while it runs, the item
// is dirty in the world, and the question depends on its state outside.
- (long)totalIfRaised:(long)by
{
    World *w = [World new];
    long result;
    @synchronized (w) {
        [self.a raise:by];
        result = self.total;
    }
    return result;
}
// A search: the cheapest total over some prices of a.
- (long)bestDiscount
{
    long best = self.total;
    World *w = [World new];
    for (long price = 1; price <= 3; price++) {
        @synchronized (w) {
            self.a.price = price;
            if (self.total < best)
                best = self.total;
        }
    }
    return best;
}
// A change that looks ahead in a world while it is itself half done.
- (void)tryPrice:(long)price
{
    self.b.price = self.b.price + 1;       // done before the world is entered
    World *w = [World new];
    long there;
    @synchronized (w) {
        self.a.price = price;
        self.b.price = self.b.price + 10;  // seen only there
        there = self.total;
    }
    printf("  tried %ld: there %ld, here %ld\n", price, there, self.total);
    if (there < 150)
        self.a.price = price;
}
// Changes an object outside any world of its own.
- (long)meddle
{
    self.a.price = 0;
    return 1;
}
@end

static void pay(Account *from, long amount, Account *to)
{
    @try {
        [from pay:amount to:to];
        printf("paid %ld\n", amount);
    } @catch (Refused *r) {
        printf("refused %ld\n", r.amount);
    }
}

static void show(const char *what, Account *x, Account *y)
{
    printf("%-10s %s %ld, %s %ld, partner %s\n", what, x.owner.UTF8String, x.balance,
           y.owner.UTF8String, y.balance, y.partner ? y.partner.owner.UTF8String : "none");
}

// The whole moment is in this function; the caller catches.
static void twoPayments(Account *from, Account *to)
{
    @synchronized (World.moment) {
        [from pay:10 to:to];
        [from pay:1000 to:to];
    }
}

// The exception is caught in a method called inside the moment: the
// moment goes on.
static void carefulPayments(Account *from, Account *to)
{
    @synchronized (World.moment) {
        pay(from, 10, to);
        pay(from, 1000, to);
        pay(from, 5, to);
    }
}

int main(void)
{
    Account *x = [Account new], *y = [Account new];
    x.owner = @"x";
    y.owner = @"y";
    x.balance = 100;
    show("start", x, y);

    // ---- A failed change never happened ----
    pay(x, 30, y);
    show("after 30", x, y);
    pay(x, 500, y);
    show("after 500", x, y);

    @try {
        twoPayments(x, y);
    } @catch (Refused *r) {
        // The exception was made in the moment: it keeps its state.
        printf("moment refused %ld\n", r.amount);
    }
    show("moment", x, y);
    carefulPayments(x, y);
    // What the refused payment did before it failed stays: only a moment
    // that is left by an exception is undone.
    show("careful", x, y);

    // ---- Worlds ----
    Shop *shop = [Shop new];
    Item *a = [Item new], *b = [Item new];
    a.price = 10;
    b.price = 20;
    shop.a = a;
    shop.b = b;
    Keeper *watch = [World keep:^{ printf("  keeper: total %ld\n", shop.total); }];

    World *w = [World new];
    long inside;
    printf("enter w\n");
    @synchronized (w) {
        a.price = 7;
        inside = shop.total;
    }
    printf("in w %ld, outside %ld, a.price %ld\n", inside, shop.total, a.price);
    @synchronized (w) {
        printf("w again: %ld, a.price %ld\n", shop.total, a.price);
        b.price = 1;
    }
    printf("outside still %ld\n", shop.total);

    // A world inside a world.
    World *deeper;
    @synchronized (w) {
        deeper = [World new];
        @synchronized (deeper) {
            a.price = 1000;
            printf("deeper: %ld\n", shop.total);
        }
        printf("w: %ld\n", shop.total);
    }

    // Leaving and entering does not make answers untrue: each state's
    // total is already known.
    totals = 0;
    for (int i = 0; i < 3; i++) {
        @synchronized (w) {
            (void)shop.total;
        }
        (void)shop.total;
    }
    printf("six totals asked, ran %d\n", totals);

    // An exception leaves the world, with the change it was in undone.
    Account *z = [Account new];
    z.balance = 5;
    @try {
        @synchronized (w) {
            z.balance = 50;
            [z pay:60 to:x];
        }
    } @catch (Refused *r) {
        printf("refused in w; z outside %ld\n", z.balance);
    }
    @synchronized (w) {
        printf("z in w %ld, x in w %ld\n", z.balance, x.balance);
    }

    printf("commit w\n");
    [w commit];
    printf("after commit: total %ld, z %ld\n", shop.total, z.balance);
    deeper = nil;
    w = nil;

    // ---- A question with a world of its own ----
    totals = 0;
    printf("if a cost 3: %ld; a costs %ld\n", [shop totalIfPriceOfA:3], a.price);
    printf("best %ld, again %ld; a costs %ld\n", shop.bestDiscount, shop.bestDiscount, a.price);
    long ran = objex_counters.ran;
    printf("asked again: %ld %ld, methods run %ld\n", [shop totalIfPriceOfA:3], shop.bestDiscount,
           objex_counters.ran - ran);
    printf("if a cost 5 more: %ld", [shop totalIfRaised:5]);
    ran = objex_counters.ran;
    printf(", again %ld, methods run %ld\n", [shop totalIfRaised:5], objex_counters.ran - ran);
    b.price = 100;
    printf("b costs 100: if a cost 3: %ld, best %ld\n", [shop totalIfPriceOfA:3],
           shop.bestDiscount);
    @try {
        printf("%ld\n", shop.meddle);
    } @catch (Fault *f) {
        printf("fault: %s\n", f.text);
    }

    // ---- A world inside a change ----
    printf("tryPrice\n");
    [shop tryPrice:30];
    printf("a %ld, b %ld\n", a.price, b.price);

    // ---- Undo ----
    [World keepHistory:10];
    a.price = 1;
    @synchronized (World.moment) {
        a.price = 2;
        b.price = 3;
    }
    printf("undo\n");
    [World undo];
    printf("a %ld, b %ld\n", a.price, b.price);
    printf("undo\n");
    [World undo];
    printf("a %ld, b %ld; more to undo %d\n", a.price, b.price, [World undo]);
    printf("redo\n");
    [World redo];
    printf("redo\n");
    [World redo];
    printf("a %ld, b %ld; more to redo %d\n", a.price, b.price, [World redo]);
    [watch stop];

    return 0;
}
