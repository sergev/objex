// Questions are remembered and worked out again only when what they
// consulted has changed (docs/Semantics.md §5-§8).
#include "test.h"

extern struct { long ran, reused, cutoff, kept; } objex_counters;

static int totals, prices, discounts, labels;   // how often each method ran

@interface Item : Object
@property long price, count;
@property (readonly) long cost;
@end
@implementation Item
- (long)cost
{
    prices++;
    return self.price * self.count;
}
@end

@interface Cart : Object
@property Array<Item *> *items;
@property long coupon;
@property (readonly) long total;
@property (readonly) BOOL large;
@property (readonly) const char *label;
- (void)add:(Item *)item;
- (long)totalWithDiscount:(long)percent;
- (double)share:(double)part;
@end

@implementation Cart
- (long)total
{
    totals++;
    long sum = 0;
    for (Item *i in self.items)
        sum += i.cost;
    return sum;
}
- (BOOL)large { return self.total > 100; }
- (const char *)label
{
    labels++;
    return self.large ? "large" : "small";
}
- (void)add:(Item *)item
{
    self.items = self.items ? [self.items with:item] : @[item];
}
- (long)totalWithDiscount:(long)percent
{
    discounts++;
    return self.total * (100 - percent) / 100 - self.coupon;
}
- (double)share:(double)part { return self.total * part; }
@end

static Item *item(long price, long count)
{
    Item *i = [Item new];
    i.price = price;
    i.count = count;
    return i;
}

static void show(const char *what, Cart *cart)
{
    printf("%-22s total %ld, %s; ran: total %d, cost %d, label %d\n", what, cart.total,
           cart.label, totals, prices, labels);
}

int main(void)
{
    Cart *cart = [Cart new];
    Item *a = item(10, 2), *b = item(5, 4);
    [cart add:a];
    [cart add:b];
    show("first", cart);
    show("again", cart);

    // One item changes: its cost and the total run again, b's cost does not.
    a.count = 3;
    show("a.count = 3", cart);

    // A change that leaves the cost as it was: the total is not run again.
    a.price = 15;
    a.count = 2;
    show("same cost", cart);

    // The total changes but 'large' does not, so the label stays.
    b.price = 6;
    show("b.price = 6", cart);
    a.price = 100;
    show("a.price = 100", cart);

    // One moment for two changes: one new total.
    @synchronized (World.moment) {
        [cart add:item(1, 1)];
        [cart add:item(2, 1)];
    }
    show("two more items", cart);

    // Arguments are part of the question.
    printf("discounts %ld %ld %ld, ran %d\n", [cart totalWithDiscount:10],
           [cart totalWithDiscount:50], [cart totalWithDiscount:10], discounts);
    cart.coupon = 7;
    printf("with a coupon %ld %ld, ran %d\n", [cart totalWithDiscount:10],
           [cart totalWithDiscount:50], discounts);
    printf("share %g %g %g\n", [cart share:0.5], [cart share:0.25], [cart share:0.5]);

    // Inside an open moment a question sees the changes made so far.
    @synchronized (World.moment) {
        a.price = 1;
        long during = cart.total;
        a.price = 2;
        printf("during a moment %ld then %ld\n", during, cart.total);
    }
    printf("after it %ld\n", cart.total);

    // Another cart does not share answers with the first.
    Cart *other = [Cart new];
    [other add:a];
    printf("other cart %ld, first %ld\n", other.total, cart.total);

    printf("counters: ran %ld, reused %ld, same answer %ld\n", objex_counters.ran,
           objex_counters.reused, objex_counters.cutoff);
    return 0;
}
