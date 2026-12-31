// An incremental type checker and evaluator. The syntax tree holds state
// only. Two modules add questions to it with categories: -type and -eval
// (docs/Semantics.md §13). Neither knows about the other or about edits,
// yet after an edit each works out again only what the edit touched, and
// each stops where its answer comes out as it was (§6).
#include <objex.h>

int printf(const char *, ...);

// In objex two equal strings are one object, so == between them is exact
// (§11). The compiler does not know that.
#pragma clang diagnostic ignored "-Wobjc-string-compare"

// ---- The tree ----

@interface Node : Object
@property String *name;
@end
@implementation Node
@end

// A number, or a boolean if isBool.
@interface Lit : Node
@property long number;
@property BOOL isBool;
@end
@implementation Lit
@end

@interface Add : Node
@property Node *left, *right;
@end
@implementation Add
@end

@interface Less : Node
@property Node *left, *right;
@end
@implementation Less
@end

@interface If : Node
@property Node *cond, *then, *otherwise;
@end
@implementation If
@end

// ---- The checker: a module that adds -type to every node ----

// What a type error throws. Made inside a question, it is fresh there and
// may be filled in (§7). A thrown error is the answer of the question,
// and is thrown again to whoever asks until the tree changes (§9).
@interface TypeError : Object
@property String *where, *what;
@end
@implementation TypeError
@end

static TypeError *error(Node *n, String *what)
{
    TypeError *e = [TypeError new];
    e.where = n.name;
    e.what = what;
    return e;
}

@interface Node (Check)
// @"int" or @"bool". Throws a TypeError.
@property (readonly) String *type;
@end

@implementation Lit (Check)
- (String *)type
{
    printf("    checking %s\n", self.name.UTF8String);
    return self.isBool ? @"bool" : @"int";
}
@end

@implementation Add (Check)
- (String *)type
{
    printf("    checking %s\n", self.name.UTF8String);
    if (self.left.type != @"int" || self.right.type != @"int")
        @throw error(self, @"+ needs two ints");
    return @"int";
}
@end

@implementation Less (Check)
- (String *)type
{
    printf("    checking %s\n", self.name.UTF8String);
    if (self.left.type != @"int" || self.right.type != @"int")
        @throw error(self, @"< needs two ints");
    return @"bool";
}
@end

@implementation If (Check)
- (String *)type
{
    printf("    checking %s\n", self.name.UTF8String);
    if (self.cond.type != @"bool")
        @throw error(self, @"the condition is not a bool");
    if (self.then.type != self.otherwise.type)
        @throw error(self, @"the branches differ in type");
    return self.then.type;
}
@end

// ---- The evaluator: a second module ----

@interface Node (Eval)
@property (readonly) long eval;
@end

@implementation Lit (Eval)
- (long)eval
{
    printf("    evaluating %s\n", self.name.UTF8String);
    return self.number;
}
@end

@implementation Add (Eval)
- (long)eval
{
    printf("    evaluating %s\n", self.name.UTF8String);
    return self.left.eval + self.right.eval;
}
@end

@implementation Less (Eval)
- (long)eval
{
    printf("    evaluating %s\n", self.name.UTF8String);
    return self.left.eval < self.right.eval;
}
@end

// Only one branch is asked, so the answer depends on that branch only.
@implementation If (Eval)
- (long)eval
{
    printf("    evaluating %s\n", self.name.UTF8String);
    return self.cond.eval ? self.then.eval : self.otherwise.eval;
}
@end

// ---- Building a tree ----

static Lit *lit(const char *name, long number)
{
    Lit *n = [Lit new];
    n.name = @(name);
    n.number = number;
    return n;
}

static Add *add(const char *name, Node *left, Node *right)
{
    Add *n = [Add new];
    n.name = @(name);
    n.left = left;
    n.right = right;
    return n;
}

int main(void)
{
    // if (1 + 2 < 10) then (3 + 4) + 5 else 6 + (7 + 8)
    Lit *l1, *l2, *l10, *l3, *l4, *l5, *l6, *l7, *l8;
    Add *sum3, *sum7, *then, *sum15, *otherwise;
    Less *less;
    If *prog;
    @synchronized (World.moment) {
        l1 = lit("1", 1), l2 = lit("2", 2), l10 = lit("10", 10);
        sum3 = add("1+2", l1, l2);
        less = [Less new];
        less.name = @"1+2<10";
        less.left = sum3;
        less.right = l10;
        l3 = lit("3", 3), l4 = lit("4", 4), l5 = lit("5", 5);
        sum7 = add("3+4", l3, l4);
        then = add("(3+4)+5", sum7, l5);
        l6 = lit("6", 6), l7 = lit("7", 7), l8 = lit("8", 8);
        sum15 = add("7+8", l7, l8);
        otherwise = add("6+(7+8)", l6, sum15);
        prog = [If new];
        prog.name = @"if";
        prog.cond = less;
        prog.then = then;
        prog.otherwise = otherwise;
    }

    // The editor's diagnostics: a keeper that shows the type of the
    // program, or its error, and its value.
    printf("open the program\n");
    Keeper *diagnostics = [World keep:^{
        @try {
            String *type = prog.type;
            long value = prog.eval;
            printf("  diagnostics: %s, value %ld\n", type.UTF8String, value);
        } @catch (TypeError *e) {
            printf("  diagnostics: error at %s: %s\n", e.where.UTF8String, e.what.UTF8String);
        }
    }];

    printf("\nedit 4 to 40: its type is still int, so no other node is checked;\n"
           "the value is worked out up the spine\n");
    l4.number = 40;

    printf("\nedit 8 to 80: the value does not depend on the else branch\n");
    l8.number = 80;

    printf("\nmake 7 a bool: checking goes up the spine only, to the error\n");
    l7.isBool = YES;

    printf("\nask for the type again: the error is remembered, nothing is checked\n");
    @try {
        (void)prog.type;
    } @catch (TypeError *e) {
        printf("  thrown again: %s\n", e.what.UTF8String);
    }

    printf("\nmake 7 an int again\n");
    l7.isBool = NO;

    printf("\nmake 3 a bool and 4 a bool in one moment: one report\n");
    @synchronized (World.moment) {
        l3.isBool = YES;
        l4.isBool = YES;
    }

    [diagnostics stop];
    return 0;
}
