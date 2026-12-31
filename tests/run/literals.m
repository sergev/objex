// The literals and the syntax that becomes messages: numbers, strings in
// their three forms, arrays, dictionaries, subscripts, for...in, and
// protocols.
#include "test.h"

@protocol Named
- (const char *)title;
@end

@protocol Priced <Named>
@property (readonly) long price;
@end

@interface Item : Object <Priced>
@end
@implementation Item
- (const char *)title { return "item"; }
- (long)price { return 30; }
@end

@interface Money : Object <Value>
@end
@implementation Money
@end

// The compiler warns of comparing literals with ==. Here it is sound:
// equal Values are one object.
static int same(id a, id b) { return a == b; }

int main(void)
{
    @autoreleasepool {
        // Numbers.
        Number *n = @42, *d = @1.5, *b = @YES, *c = @'c', *big = @123456789012345LL;
        printf("numbers %d %g %d %d %ld\n", n.intValue, d.doubleValue, b.boolValue, c.intValue,
               big.longValue);
        printf("equal %d %d %d, real %d %d\n", [n isEqual:@42], [n isEqual:@42.0], [n isEqual:@43],
               n.isReal, d.isReal);
        printf("one object for one number %d\n", same(n, @(40 + 2)));
        // A whole number that fits is packed into the pointer; one that
        // does not, and a real one, are objects.
        Number *huge = @0x7fffffffffffffffLL, *negative = @(-5);
        printf("classes %s %s %s; huge %ld, negative %ld %g, same huge %d\n",
               [[n class] name], [[huge class] name], [[d class] name], huge.longValue,
               negative.longValue, negative.doubleValue, same(huge, @0x7fffffffffffffffLL));
        printf("a small number is a Number %d, equal to the same real %d\n",
               [n isKindOf:[Number class]], [n isEqual:@42.0]);
        int x = 6;
        Number *boxed = @(x * 7);
        printf("boxed %d\n", boxed.intValue);

        // Strings: packed into the pointer, laid out by the compiler,
        // UTF-16, and made at run time.
        String *tiny = @"hi", *longer = @"a longer constant string", *greek = @"αβγ";
        char text[] = "made at run time";
        String *made = @(text);
        printf("strings '%s' %lu, '%s' %lu, '%s' %lu, '%s'\n", tiny.UTF8String, tiny.length,
               longer.UTF8String, longer.length, greek.UTF8String, greek.length,
               made.UTF8String);
        printf("classes %s %s %s\n", [[tiny class] name], [[longer class] name],
               [[made class] name]);
        String *joined = [[tiny with:@" "] with:@"there"];
        printf("joined '%s', equal %d %d, hash %d\n", joined.UTF8String,
               [joined isEqual:@"hi there"], [@"hi" isEqual:tiny],
               joined.hash == (@"hi there").hash);
        printf("a string is a String %d, a Value %d, a number is not a String %d\n",
               [tiny isKindOf:[String class]], [tiny conformsTo:@protocol(Value)],
               [n isKindOf:[String class]]);

        // Arrays.
        Array<Number *> *a = @[@1, @2, @3];
        Array<Number *> *a4 = [a with:@4];
        long sum = 0;
        for (Number *e in a4)
            sum += e.longValue;
        printf("array %lu %lu, first %ld, last %ld, sum %ld\n", a.count, a4.count,
               a[0].longValue, a4[3].longValue, sum);
        printf("arrays equal %d %d\n", [a isEqual:@[@1, @2, @3]], [a isEqual:a4]);
        Array *empty = @[];
        int rounds = 0;
        for (id e in empty)
            rounds += e != nil;
        printf("empty %lu %d\n", empty.count, rounds);

        // An array longer than the loop's buffer of 16.
        Array *many = @[];
        for (int i = 0; i < 40; i++)
            many = [many with:@(i)];
        sum = 0;
        for (Number *e in many)
            sum += e.longValue;
        printf("many %lu sum %ld\n", many.count, sum);

        // Dictionaries.
        Dictionary<String *, Number *> *dict = @{@"one": @1, @"two": @2};
        Dictionary<String *, Number *> *more = [dict with:@3 forKey:@"three"];
        Dictionary<String *, Number *> *changed = [more with:@22 forKey:[@"t" with:@"wo"]];
        printf("dictionary %lu %lu %lu: %ld %ld %ld, missing %d\n", dict.count, more.count,
               changed.count, dict[@"one"].longValue, more[@"three"].longValue,
               changed[@"two"].longValue, dict[@"three"] == nil);
        for (String *key in changed)
            printf("  %s = %ld\n", key.UTF8String, changed[key].longValue);
        printf("dictionaries equal %d %d\n", [dict isEqual:@{@"two": @2, @"one": @1}],
               [dict isEqual:more]);
        Dictionary *mixed = @{@1: @"number", @[@1, @2]: @"array"};
        String *byArray = mixed[@[@1, @2]], *byNumber = mixed[@1];
        printf("keys by value: %s %s\n", byArray.UTF8String, byNumber.UTF8String);

        // Protocols.
        Item *item = [Item new];
        Protocol *p = @protocol(Priced);
        printf("protocol %s: %d %d %d\n", p.name, [item conformsTo:p],
               [item conformsTo:@protocol(Named)], [item conformsTo:@protocol(Value)]);
        id<Priced> priced = item;
        printf("through a protocol: %s %ld\n", [priced title], priced.price);

        // A Value is its own copy.
        Money *m = [Money new];
        printf("copy of a Value is itself %d\n", [m copy] == m);
    }
    return 0;
}
