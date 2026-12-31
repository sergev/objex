// Values are one object for each content and cannot change
// (docs/Semantics.md §11); a class is the set of its instances (§4); a
// oneway message is a deferred change (§8).
#include "test.h"

extern struct { long ran, reused, cutoff, kept; } objex_counters;

// Compared by its ivars: the class defines no -isEqual:.
@interface Money : Object <Value>
@property (readonly) long cents;
@property (readonly) String *currency;
+ (Money *)cents:(long)cents in:(String *)currency;
- (instancetype)initWithCents:(long)cents currency:(String *)currency;
- (void)spoil;
@end

@implementation Money {
    long _cents;
    String *_currency;
}
- (instancetype)initWithCents:(long)cents currency:(String *)currency
{
    _cents = cents;
    self.label = currency;   // a change, allowed while the Value is being made
    return self;
}
// A convenience init that goes through the other one.
- (instancetype)init { return [self initWithCents:0 currency:@"EUR"]; }
+ (Money *)cents:(long)cents in:(String *)currency
{
    return [[Money alloc] initWithCents:cents currency:currency];
}
- (long)cents { return _cents; }
- (String *)currency { return _currency; }
- (void)setLabel:(String *)label { _currency = label; }
- (void)spoil { _cents = -1; }
@end

@interface Wallet : Object
@property Money *money;
@property (readonly) long doubled;
- (long)worth:(Money *)price;
- (oneway void)note:(const char *)what amount:(long)amount;
- (void)spend:(long)cents;
@end

static int worths;

@implementation Wallet
- (long)doubled { return self.money.cents * 2; }
- (long)worth:(Money *)price
{
    worths++;
    return self.money.cents / price.cents;
}
- (oneway void)note:(const char *)what amount:(long)amount
{
    printf("  note: %s %ld (the wallet has %ld)\n", what, amount, self.money.cents);
}
- (void)spend:(long)cents
{
    [self note:"spending" amount:cents];
    if (cents > self.money.cents)
        @throw @"not enough";
    self.money = [Money cents:self.money.cents - cents in:self.money.currency];
    printf("  spent\n");
}
@end

@interface Animal : Object
@property long legs;
@end
@implementation Animal
@end
@interface Bird : Animal
@end
@implementation Bird
@end

@interface Zoo : Object
@property (readonly) long legs;
@end
@implementation Zoo
- (long)legs
{
    long sum = 0;
    for (Animal *a in [Animal all])
        sum += a.legs;
    return sum;
}
@end

// The compiler warns of comparing literals with ==. Here it is sound:
// equal Values are one object.
static int same(id a, id b) { return a == b; }

int main(void)
{
    // ---- One object for one content ----
    Money *a = [Money cents:500 in:@"EUR"], *b = [Money cents:500 in:@"EUR"];
    Money *c = [Money cents:500 in:@"USD"], *zero = [Money new];
    printf("money: same %d, other currency %d, zero %ld %s, equal %d\n", a == b, a == c,
           zero.cents, zero.currency.UTF8String, [a isEqual:b]);
    @try {
        [a spoil];
    } @catch (Fault *f) {
        printf("fault: %s; still %ld\n", f.text, a.cents);
    }

    // Strings made at run time are the strings the compiler made.
    String *shortOne = [@"h" with:@"i"], *longOne = [@"a longer " with:@"constant string"];
    printf("strings: packed %d, constant %d, made twice %d\n", same(shortOne, @"hi"),
           same(longOne, @"a longer constant string"),
           same([@"some text " with:@"made twice"], [@"some " with:@"text made twice"]));
    printf("numbers %d %d, arrays %d %d, dictionaries %d\n", same(@(20 + 22), @42),
           same(@1, @1.0), same(@[@1, @"x"], [@[@1] with:@"x"]), same(@[@1], @[@2]),
           same(@{@"k": @1}, [@{} with:@1 forKey:@"k"]));

    // A Value as an argument: equal Values are the same question.
    Wallet *w = [Wallet new];
    w.money = [Money cents:1000 in:@"EUR"];
    long first = [w worth:[Money cents:250 in:@"EUR"]];
    long second = [w worth:[Money cents:250 in:@"EUR"]];
    printf("worth %ld %ld, ran %d\n", first, second, worths);

    // A change that puts an equal Value in place: the answer is as it was.
    long before = objex_counters.cutoff;
    printf("doubled %ld\n", w.doubled);
    w.money = [Money cents:1000 in:@"EUR"];
    printf("doubled %ld, came out the same %ld\n", w.doubled, objex_counters.cutoff - before);

    // ---- A deferred change ----
    printf("spend 300\n");
    [w spend:300];
    printf("spend 5000\n");
    @try {
        [w spend:5000];
    } @catch (String *s) {
        printf("  refused: %s (and its note is not sent)\n", s.UTF8String);
    }
    printf("a note outside a moment is sent at once\n");
    [w note:"direct" amount:1];
    printf("two notes in one moment\n");
    @synchronized (World.moment) {
        [w note:"first" amount:1];
        [w note:"second" amount:2];
        printf("  (the moment is still open)\n");
    }

    // ---- The instances of a class ----
    Zoo *zoo = [Zoo new];
    Animal *dog = [Animal new];
    dog.legs = 4;
    Keeper *k = [World keep:^{ printf("  legs in the zoo: %ld\n", zoo.legs); }];
    printf("a bird\n");
    Bird *bird = [Bird new];
    printf("with legs\n");
    bird.legs = 2;
    printf("animals %lu, birds %lu, zoos %lu\n", [Animal all].count, [Bird all].count,
           [Zoo all].count);
    // Keepers run when a moment ends: the next one finds the dog gone.
    printf("the dog leaves\n");
    dog = nil;
    printf("a moment that has nothing to do with animals\n");
    w.money = [Money new];
    printf("another: the zoo is as it was\n");
    w.money = [Money cents:1 in:@"EUR"];
    [k stop];
    return 0;
}
