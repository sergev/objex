// A spreadsheet. A cell holds a number or a formula, and its value is a
// question (docs/Semantics.md §5). The runtime remembers each value with
// the cells it consulted, so an edit makes it work out again only the
// cells that depend on the edited one, and it stops where a value comes
// out as it was (§6). There is no dependency graph in the program: the
// formulas are plain blocks that ask other cells.
#include <objex.h>

int printf(const char *, ...);

@interface Cell : Object
@property String *name;
@property long input;
@property (nonatomic) long (^formula)(void);
@property (readonly) long value;
@end

@implementation Cell
// The setter the compiler writes for a block property sends -copy, which
// the runtime's blocks do not answer. Storing to the ivar under ARC
// copies the block (objc_retainBlock).
- (void)setFormula:(long (^)(void))f
{
    _formula = f;
}
- (long)value
{
    // Output inside a question is the program's own business (§7). Here
    // it shows which cells are worked out; a remembered value prints
    // nothing.
    printf("    computing %s\n", self.name.UTF8String);
    return self.formula ? self.formula() : self.input;
}
@end

static Cell *number(const char *name, long input)
{
    Cell *c = [Cell new];
    c.name = @(name);
    c.input = input;
    return c;
}

static Cell *formula(const char *name, long (^f)(void))
{
    Cell *c = [Cell new];
    c.name = @(name);
    c.formula = f;
    return c;
}

int main(void)
{
    // Undo needs the states before each moment; keep the last few.
    [World keepHistory:10];

    //        A (price)  B (count)  C (line = A*B)
    // row 1      10         2
    // row 2      25         1
    // row 3       4         5
    // C4 = C1+C2+C3, C5 = max(C1..C3), B6 = tax %, C6 = C4*B6/100,
    // C7 = C4+C6
    Cell *a1, *a2, *a3, *b1, *b2, *b3, *c1, *c2, *c3, *sub, *top, *rate, *tax, *total;
    @synchronized (World.moment) {
        a1 = number("A1", 10), b1 = number("B1", 2);
        a2 = number("A2", 25), b2 = number("B2", 1);
        a3 = number("A3", 4), b3 = number("B3", 5);
        c1 = formula("C1", ^{ return a1.value * b1.value; });
        c2 = formula("C2", ^{ return a2.value * b2.value; });
        c3 = formula("C3", ^{ return a3.value * b3.value; });
        sub = formula("C4", ^{ return c1.value + c2.value + c3.value; });
        top = formula("C5", ^{
            long m = c1.value;
            if (c2.value > m)
                m = c2.value;
            if (c3.value > m)
                m = c3.value;
            return m;
        });
        rate = number("B6", 10);
        tax = formula("C6", ^{ return sub.value * rate.value / 100; });
        total = formula("C7", ^{ return sub.value + tax.value; });
    }

    // The screen is a keeper (§10): it runs now, and again whenever a
    // value it shows has changed.
    printf("open the sheet\n");
    Keeper *screen = [World keep:^{
        printf("  screen: subtotal %ld, largest line %ld, tax %ld, total %ld\n", sub.value,
               top.value, tax.value, total.value);
    }];

    printf("\nB2 = 3: only row 2 and what sums it are worked out\n");
    b2.input = 3;

    printf("\nA1 = 5 and B1 = 4 in one moment: C1 is still 20, so nothing above it is\n"
           "asked again, and the screen does not run\n");
    @synchronized (World.moment) {
        a1.input = 5;
        b1.input = 4;
    }

    printf("\nthree edits in one moment: the screen runs once\n");
    @synchronized (World.moment) {
        a3.input = 6;
        b3.input = 6;
        rate.input = 8;
    }

    // A what-if in a world (§12): the edit is seen only inside, and the
    // screen, which belongs to the main world, does not move.
    printf("\nwhat if the tax were 20%%?\n");
    World *what = [World new];
    long there;
    @synchronized (what) {
        rate.input = 20;
        there = total.value;
    }
    printf("  with 20%%: total %ld; here the tax is still %ld%%, total %ld\n", there, rate.value,
           total.value);

    // Undo puts back the states before the last moment, with their
    // revisions, so the values remembered for them are true again: the
    // screen runs, and almost no cell is worked out. C5 is 75 in both
    // states, so it has one answer, which is checked again.
    printf("\nundo the three edits: the old values come back as they were\n");
    [World undo];
    printf("redo them\n");
    [World redo];

    printf("\ncommit the what-if: the screen catches up\n");
    [what commit];

    [screen stop];
    return 0;
}
