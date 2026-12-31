// Payments, failure and a planner. A payment that fails half way never
// happened (docs/Semantics.md §9). A planner tries payments in worlds of
// its own (§12) and is still a question: it changes nothing outside, and
// its answer is remembered until a balance or a bill changes. A plan is
// carried out in a world, looked at, and committed as one moment.
#include <objex.h>

int printf(const char *, ...);

static int plans;   // how often -[Budget bestPlan] ran

@interface Refused : Object
@property String *who;
@property long amount;
@end
@implementation Refused
@end

@interface Account : Object
@property String *name;
@property long balance;
- (void)deposit:(long)amount;
- (void)withdraw:(long)amount;
- (void)pay:(long)amount to:(Account *)other;
@end

@implementation Account
- (void)deposit:(long)amount
{
    self.balance = self.balance + amount;
}
- (void)withdraw:(long)amount
{
    if (amount > self.balance) {
        Refused *r = [Refused new];
        r.who = self.name;
        r.amount = amount;
        @throw r;
    }
    self.balance = self.balance - amount;
}
// Gives first, then takes. If taking fails, the runtime undoes the
// giving: no code here puts it back.
- (void)pay:(long)amount to:(Account *)other
{
    [other deposit:amount];
    [self withdraw:amount];
}
@end

@interface Bill : Object
@property String *name;
@property long amount;
@property Account *payee;
@end
@implementation Bill
@end

@interface Budget : Object
@property Account *account;
@property Array<Bill *> *bills;
// The bills to pay now: of those that can be paid together, the set
// that pays the most.
@property (readonly) Array<Bill *> *bestPlan;
@end

@implementation Budget
- (Array<Bill *> *)bestPlan
{
    plans++;
    Array<Bill *> *bills = self.bills;
    Array<Bill *> *best = @[];
    long bestPaid = 0;
    for (unsigned long set = 1; set < 1ul << bills.count; set++) {
        // Each try in a world of its own: what it does is gone when the
        // block is left, and the next try starts from the real balances.
        World *w = [World new];
        Array<Bill *> *plan = @[];
        long paid = 0;
        @synchronized (w) {
            @try {
                for (unsigned long i = 0; i < bills.count; i++)
                    if (set & 1ul << i) {
                        Bill *b = bills[i];
                        [self.account pay:b.amount to:b.payee];
                        plan = [plan with:b];
                        paid += b.amount;
                    }
            } @catch (Refused *r) {
                paid = -1;
            }
        }
        if (paid > bestPaid) {
            best = plan;
            bestPaid = paid;
        }
    }
    return best;
}
@end

static void show(const char *what, Array<Account *> *accounts)
{
    printf("%-14s", what);
    for (Account *a in accounts)
        printf(" %s %ld", a.name.UTF8String, a.balance);
    printf("\n");
}

static void showPlan(Budget *budget)
{
    int before = plans;
    Array<Bill *> *plan = budget.bestPlan;
    long sum = 0;
    printf("  plan:");
    for (Bill *b in plan) {
        printf(" %s", b.name.UTF8String);
        sum += b.amount;
    }
    if (!plan.count)
        printf(" nothing");
    printf(" (%ld of %ld); planner ran %d time(s)\n", sum, budget.account.balance, plans - before);
}

static Account *account(String *name, long balance)
{
    Account *a = [Account new];
    a.name = name;
    a.balance = balance;
    return a;
}

static Bill *bill(String *name, long amount, Account *payee)
{
    Bill *b = [Bill new];
    b.name = name;
    b.amount = amount;
    b.payee = payee;
    return b;
}

int main(void)
{
    Account *alice = account(@"alice", 100), *bob = account(@"bob", 0);
    Array<Account *> *people = @[ alice, bob ];
    show("start", people);

    // ---- A failed change never happened ----
    printf("\nalice pays bob 30, then 500\n");
    [alice pay:30 to:bob];
    @try {
        [alice pay:500 to:bob];
    } @catch (Refused *r) {
        printf("  refused: %s cannot pay %ld\n", r.who.UTF8String, r.amount);
    }
    show("after", people);   // bob did not keep the 500 he was given

    printf("\nthree payments in one moment; the last is refused\n");
    @try {
        @synchronized (World.moment) {
            [alice pay:10 to:bob];
            [bob pay:5 to:alice];
            [bob pay:1000 to:alice];
        }
    } @catch (Refused *r) {
        printf("  refused: %s cannot pay %ld\n", r.who.UTF8String, r.amount);
    }
    show("after", people);   // none of the three happened

    // ---- A planner is a question ----
    Account *landlord = account(@"landlord", 0), *power = account(@"power", 0),
            *phone = account(@"phone", 0), *insurer = account(@"insurer", 0);
    Budget *budget = [Budget new];
    budget.account = alice;
    budget.bills = @[
        bill(@"rent", 60, landlord), bill(@"power", 25, power), bill(@"phone", 20, phone),
        bill(@"insurance", 30, insurer)
    ];

    printf("\nwhat should alice pay? (15 sets of bills are tried)\n");
    showPlan(budget);
    show("balances", @[ alice, landlord, power, phone, insurer ]);   // nothing was paid
    printf("ask again\n");
    showPlan(budget);

    printf("\nbob is given 50: the planner did not consult bob, so the plan holds\n");
    [bob deposit:50];
    showPlan(budget);

    printf("\nalice is given 30\n");
    [alice deposit:30];
    showPlan(budget);

    printf("\nthe phone bill becomes 10\n");
    budget.bills[2].amount = 10;
    showPlan(budget);

    // ---- Carry the plan out in a world, then commit ----
    Array<Account *> *all = @[ alice, landlord, power, phone, insurer ];
    Keeper *bank = [World keep:^{ show("  bank shows", all); }];

    printf("\npay the plan in a world\n");
    World *w = [World new];
    @synchronized (w) {
        for (Bill *b in budget.bestPlan)
            [alice pay:b.amount to:b.payee];
        show("  in the world", all);
    }
    show("  outside", all);

    printf("\ncommit: one moment, so the bank shows it once\n");
    [w commit];

    printf("\nwhat now?\n");
    showPlan(budget);

    [bank stop];
    return 0;
}
