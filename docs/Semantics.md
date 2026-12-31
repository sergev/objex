# The objex Semantics

*A program that is kept true.*

This document defines what an objex program means. The syntax is
Objective-C and the compiled code is what
[ObjC_Runtime.md](ObjC_Runtime.md) describes; the meaning given here is
new. References written R§6.1 point into that document; plain §6 is a
section of this one.

The runtime in [runtime/](../runtime/) and the library in
[lib/](../lib/) have this meaning; the tests in
[tests/run/](../tests/run/) show it. §14 lists the limits and what is
still open in the design.

## 1. The idea

An Objective-C program is run: it sends messages one after another, and
each message calls a method. An objex program is *kept true*. Objects hold
state. A message either asks something about that state or alters it. The
runtime remembers what was answered and what each answer was derived from,
and when the state is altered it works out again only the answers that are
no longer true.

The intended use is incremental and speculative computation: compilers and
language servers, build graphs, spreadsheets and financial models, view
models of user interfaces, CAD and EDA models, planners and what-if
search. In other languages this needs a framework and annotations on every
function that takes part. Here the runtime boundary already passes every
message, every scope and every object layout through the runtime, so the
language itself can have this meaning.

## 2. Words

| Term | Meaning |
|:----------|:-------------------------------------------------------------|
| question | a message whose method returns a value |
| change | a message whose method returns `void` |
| answer | the value a question returned, or the exception it threw |
| revision | a number that names one state of one object |
| dirty | altered in the open moment; has no revision yet |
| moment | a group of changes that take effect together |
| world | a set of object states that differs from its parent world |
| keeper | a block the runtime runs again when what it consulted changes |
| fresh | created inside the question now being answered |
| Value | an object that cannot change and is identified by its content |
| fault | an exception thrown by the runtime for a broken rule |

## 3. An example

```objc
@interface Item : Object
@property long price, count;
@end

@interface Cart : Object
@property Array *items;
@property (readonly) long total;
- (void)add:(Item *)i;
@end

@implementation Cart
- (long)total                 // a question
{
    long s = 0;
    for (Item *i in self.items)
        s += i.price * i.count;
    return s;
}
- (void)add:(Item *)i         // a change
{
    self.items = [self.items with:i];
}
@end
```

```objc
Cart *cart = [Cart new];
[World keep:^{ printf("total %ld\n", cart.total); }];   // prints: total 0

@synchronized (World.moment) {   // one moment
    [cart add:a];
    [cart add:b];
}                             // prints once, with both items

a.count = 3;                  // prints again; b is not asked for its price

World *w = [World new];
@synchronized (w) {           // what if a cost 7?
    a.price = 7;
    t = cart.total;
}                             // here a has its old price, and nothing was printed
```

![What one change makes untrue. `a.count = 3` gives `a` a new revision.
The answer of `cart.total` consulted `a`, so it is asked again; it asks
`a` again and takes the answers of `b` as they are. The keeper consulted
`cart.total` and runs again.](figures/kept_true.svg)

## 4. Objects

An object is a row of instance variables in a table that the runtime keeps
for its class. The compiled code finds every ivar by adding an offset
variable to the object's address (R§5.2), so the layout is the runtime's
choice. The runtime needs no header in the row: a root class may have no
ivars at all (R§5.1), and the class of an object follows from its address.
What the runtime keeps for each object (its revision, its reference count,
whether it is dirty, when it was created) is stored beside the rows, where
the compiled code never looks.

**State is private.** The ivars of an object are read and written only by
the methods of that object. `o->ivar` on another object, and `@public`
ivars, are outside the language. This rule is what lets the runtime treat
the object as the unit of change (§6).

**A class is the set of its instances.** `[Account all]` answers an
`Array` of the live instances of `Account` and its subclasses. A question
or a keeper that asks for it depends on which instances there are: when
one is made or ends, it is no longer true. Keepers run when a moment
ends (§8), so a keeper learns of a new instance at the end of the next
moment, which is commonly the one that fills the instance in.

Instances are not kept apart by world (§12): an object made in a world is
in the set everywhere.

Objects live by reference counting, as the compiler arranges it (R§7). The
set of instances does not keep an object alive, though the `Array` does
while it lives. Objects autoreleased while no pool is open are released
when a moment ends at the top of the program.

## 5. Questions and changes

The type encoding of a method starts with its return type (R§5.6, R§5.8).
The return type decides what a message is:

| Return type | Encoding | The message is |
|:--|:--|:--|
| anything but `void` | `q…`, `@…`, `{…}…` | a question |
| `void` | `v…` | a change |
| `oneway void` | `Vv…` | a deferred change (§8) |

This holds for every form of a send: `o.total` is a question, `o.count = 2`
is the change `setCount:`, subscripts and literals are questions (R§6.5).

A **question** asks about the state of objects and alters nothing. A
**change** alters its receiver, and may send further changes to other
objects.

The methods of the families `alloc`, `new`, `copy`, `mutableCopy` and
`init` (R§7.2) are **constructors**. They return a value, but they are not
questions: each call makes or fills a new object, and the runtime never
remembers their results.

So a method that must give a new object each time has to be a
constructor. `+[Node named:]` is a question: asked twice with the same
name, it may answer with the same node. `+[Node newNamed:]` makes two.

`nil` answers every question with zero and ignores every change. A `super`
send is part of the message that makes it: the runtime treats the two as
one (R§6.3).

## 6. Remembering

The answer to a question is a function of the receiver, the selector, the
arguments, and the state of the objects consulted on the way. So the
runtime may keep the answer and give it again without running the method.
Whether it does so for a given question cannot be observed, except in
time. Which answers to keep is the runtime's policy, not part of the
language.

**Dependencies.** While a question is being answered, every message it
sends, to any depth, records the receiver and the receiver's revision. The
receiver of the question itself is recorded too, since the method may read
its own ivars. A read of a `__weak` variable records its target (R§7.3
makes every weak read a call), because the target's death changes what the
read gives.

**Revisions.** A change makes its receiver dirty. This covers every ivar
write of the method, which the runtime cannot see, because state is
private (§4). When the moment ends (§8), each dirty object gets a new
revision.

**Asking again.** A remembered answer is true while every object it
consulted still has the revision it had. Otherwise the question is asked
again when someone next needs it. If the new answer equals the old one,
the answers that were derived from it stay true and are not worked out
again.

**Equality of answers.** Numbers and structs are equal by their bytes.
Objects are equal when they are the same object. For Values (§11) that is
the same as equal content.

**Arguments.** Two questions are the same when the receiver, the selector
and the arguments are the same: numbers by value, objects by identity.
An object that has died is not the same as a later one at its address.

**Never remembered:**

- constructors (§5);
- a variadic method, and a method with an argument the runtime cannot
  compare: a C pointer, a C string, a struct, an array;
- a method with more than six integer or object arguments, or more than
  eight floating ones;
- a getter the compiler wrote for a property: it only reads an ivar;
- the methods of Values (§11) and of `Object`: a Value cannot change, and
  `Object` answers from the object's identity alone;
- an answer that consulted a dirty object. It is worked out each time
  until the moment ends.

Every other question is remembered. The runtime may come to remember
fewer; a program cannot tell.

## 7. A question changes nothing

A change sent while a remembered question is being answered is a fault.
One case is allowed: the receiver is *fresh*, created inside that same
question. So a question may build objects, fill them with `init` and with
setters, and answer with them.

The runtime checks this rule for messages only. Three things it cannot
see, and they remain the program's duty:

- C globals and static variables;
- input and output;
- an ivar written inside a question, such as a cache the method keeps
  for itself. It is not needed any more.

State from outside the program enters as an object. When the outside
changes (a file was edited, a second passed), something sends that object
a change, and every answer that consulted it becomes untrue in the usual
way.

A question that, while being answered, asks itself with the same receiver
and arguments is a fault. So is making a keeper (§10) inside a question.

A fault is an exception of class `Fault`, with the reason in its `text`.

## 8. Moments

A moment is a group of changes that take effect together.

```objc
@synchronized (World.moment) {
    [cart add:a];
    [cart add:b];
}
```

`@synchronized` on the object `World.moment` opens a moment, and leaving
the block ends it (R§10). A moment opened inside another belongs to the
outer one. A change sent when no moment is open is a moment by itself,
with every change it sends in turn.

When a moment ends:

1. each dirty object gets a new revision;
2. the keepers that consulted a changed object run again (§10);
3. the deferred changes run, as the next moment.

Inside an open moment a question sees the changes made so far, and its
answer is not remembered.

A **deferred change** is a `oneway void` message (R§5.8). Sent inside a
moment, it is put in a queue with its arguments, and sent when the moment
has ended and the keepers have run, as a moment of its own. If the change
that sent it fails, it is not sent. Sent outside any moment, it runs at
once.

`@autoreleasepool` is not a moment. It only ends the life of autoreleased
objects, as it always did. The compiler emits nothing for an exception
that passes through it (R§7.4), so the runtime cannot know when such a
block has been left. `@synchronized` is told of every exit.

## 9. Failure

**A failed change never happened.** When the method of a change throws,
every object changed since the method was entered gets back the ivars it
had then, the receiver and the objects it changed in turn. This holds for
a change inside another and inside a moment, wherever the exception is
caught.

```objc
- (void)pay:(long)amount to:(Account *)other
{
    other.balance = other.balance + amount;
    [self withdraw:amount];      // throws if there is not enough
}
```

If `withdraw:` throws, `other` has its old balance again when the
exception leaves `pay:to:`.

**A failed moment never happened.** When an exception leaves the block of
a moment, every object changed in the moment gets back the ivars and the
revision it had before it, and no keeper runs. An exception that is
caught inside the block leaves the moment open, and what was done before
and after stays.

Three things are outside this:

- An object made since the change began is not put back: it has no
  earlier state, and the exception itself is often such an object.
- Memory that an ivar refers to by a C pointer is not copied, so it is
  not put back. Only the ivars are.
- A change with an argument the runtime cannot place (a struct by value,
  a variadic list) is not undone by itself, only with its moment.

**A failed question keeps failing.** An exception thrown from a question
is its answer. It is remembered with the dependencies recorded up to the
throw, and thrown again to everyone who asks, until an object it consulted
changes.

## 10. Keepers

```objc
[World keep:^{ label.text = [String from:cart.total]; }];
```

A keeper is a block that the runtime runs once at once, and again after
every moment that changed an object the block consulted. Dependencies are
recorded as for a question. A keeper is not a question: it may send
changes. They form the next moment, which may wake other keepers.

`keep:` answers a `Keeper`. The block is kept until the keeper is sent
`stop`; releasing the `Keeper` does not end it. If keepers go on waking
each other past a limit of 100 rounds, the runtime stops those that are
still not true, and faults.

A keeper runs again when an object it consulted has a new revision, even
if the change left the object as it was. A keeper that asks a question is
woken by a new answer only: in §3 the keeper asks `cart.total`, and a
change of an item that leaves the total alone does not run it.

## 11. Values

```objc
@interface Money : Object <Value>
@property (readonly) long cents;
@property (readonly) String *currency;
- (instancetype)initWithCents:(long)cents currency:(String *)currency;
@end
```

A class that adopts the protocol `Value` makes objects that cannot change,
and of which there is one for each content. The protocol list of the
class (R§5.3) tells the runtime.

**Making.** A Value is being made until its `init` returns: the outermost
one, if one `init` calls another. Until then it may be changed, by its
own methods. When the `init` returns, the runtime looks for an equal
Value. If there is one, `init` returns that one and the new object is
released; if not, the new object is the Value of its content from now on.
A change sent to it after that is a fault.

**Equal.** A class that defines `-isEqual:` and `-hash` is compared by
them. Any other is compared by its ivars, from the ivar list (R§5.2):
numbers by their bytes, the objects it names by identity. Since those
objects are commonly Values themselves, identity is enough.

So two Values with equal content are one object, and comparing by `==`
is exact for them. Three things follow:

- A question whose new answer is a Value equal to the old one has not
  changed its answer (§6).
- A Value as an argument makes the same question each time (§6). The
  remembered answer keeps that Value alive, so that an equal one made
  later is the same object.
- A change that stores an equal Value changes the object, but the
  questions about it come out the same, and the work stops there.

A Value lives while something refers to it. One that has ended and is
made again is a new object.

**The library's Values.** Numbers, strings, arrays and dictionaries are
Values, as are their literals `@42`, `@"…"`, `@[…]`, `@{…}` (R§5.7,
R§6.5). The compiler fixes the class names of literals; the library gives
them the names `Number`, `String`, `Array` and `Dictionary` with
`@compatibility_alias` (R§5.5). A collection is altered by answering a
new one: `[items with:i]`.

- A string made at run time is the same object as the literal with that
  text. Up to 8 ASCII characters are packed into the pointer, as the
  compiler packs them; a longer one is found among the strings the
  compiler laid out, which the runtime enters at load.
- `@1` and `@1.0` are two numbers: one is whole and one is not.
- A whole number that fits in 61 bits is packed into the pointer, like a
  short string: it is no object in memory, and making it costs nothing.
- The compiler warns of `==` between literals
  (`-Wobjc-literal-compare`, `-Wobjc-string-compare`). In objex the
  comparison is sound.

## 12. Worlds

![Moments and a world. Each moment gives new revisions to the objects it
changed. A world holds states that differ from its parent; inside
`@synchronized (w)` they are in place, outside they are
not.](figures/worlds.svg)

A world is an object of class `World` that holds states of objects which
differ from those in its parent, the world in which it was created.

```objc
World *w = [World new];
@synchronized (w) {
    a.price = 7;
    t = cart.total;
}
```

`@synchronized (w)` enters `w` (R§10): the states `w` holds are put in
place, and changes made in the block are made in `w`. On every exit from
the block, by an exception too, the parent's states are put back, and `w`
keeps what was changed. Nothing in the parent has happened: no object has
a new revision and no keeper has run.

- A world can be entered again later, and holds what it held.
- `[w commit]` makes the differences of `w` in its parent, as one moment
  there, and leaves `w` without differences.
- A world that is released is dropped with its states.
- Worlds nest: a world created inside `w` has `w` as its parent, and is
  entered from `w`.
- Keepers belong to the world in which they were made and run only there.
- `@synchronized (nil)` does nothing. Any other object that is neither a
  `World` nor `World.moment` ends the program: the compiler takes
  `objc_sync_enter` for a call that cannot throw, so a fault thrown there
  could not be caught.

**Several changes or none.** A moment is undone when an exception leaves
it. To decide for oneself, make the changes in a world and commit it:

```objc
World *w = [World new];
@synchronized (w) {
    [a withdraw:5];
    [b deposit:5];
}
if (ok)
    [w commit];
```

**The same answer in two worlds.** A state keeps its revision when it is
put in place and when it is put back. So an answer remembered in one
world is true in another as long as the objects it consulted have the
same revisions there. Entering a world that differs in three objects
makes the runtime ask again only what depended on those three. The
runtime also keeps the last answers a question had before, with what they
consulted: on coming back to a world, the answer that held there holds
again without being worked out.

**A world inside a question.** A question may make a world, enter it, and
change objects there. This does not break §7: the changes are gone when
the question leaves the world. The question then depends on the states
the objects had outside, not on those it gave them. So a search is a
question like any other, and its answer is remembered:

```objc
- (long)bestTotal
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
```

A world that was there before the question may be entered by it, but not
changed; the question then depends on that world.

**A world inside a change.** A change may enter a world while it is half
done. The moment that is open outside waits; in the world, the objects it
has changed are in the state the change has brought them to.

**Undo.** `[World keepHistory:n]` makes the main world keep the states
before each of its last `n` moments. `[World undo]` puts the states
before the last moment back, with their revisions, so that what was
remembered of them is true again; the keepers run. `[World redo]` does
the moment again. A new moment ends what can be done again.

## 13. What each hook becomes

| Hook | Meaning |
|:--|:--|
| `objc_msgSend`, `_stret`, `_fpret` (R§6.1) | question, change or constructor by the method's types; records the dependency; gives a remembered answer or runs the method; makes the receiver dirty; faults on a change inside a question |
| `objc_msg_lookup_super` (R§6.3) | a lookup only |
| `__objc_load`, class structures (R§4, R§5.1) | builds the class tables, method tables and row layouts |
| ivar offset variables (R§5.2) | set at load to the runtime's layout |
| ivar lists (R§5.2) | the row's layout, and which ivars own objects: for copies of a state, and for comparing Values |
| protocol lists (R§5.3) | `Value` |
| `objc_sync_enter`, `objc_sync_exit` (R§10) | open and end a moment; enter and leave a world |
| `objc_exception_throw`, `objc_begin_catch` (R§9) | count the exceptions in flight, which tells an exit by exception from another |
| `objc_autoreleasePoolPush`, `Pop` (R§7.4) | as before: the life of autoreleased objects |
| `objc_loadWeak`, `objc_loadWeakRetained` (R§7.3) | a read that records a dependency |
| `objc_retain`, `objc_release`, `objc_storeStrong`, … (R§7.2) | reference counts, kept beside the rows |
| `countByEnumeratingWithState:objects:count:` (R§12) | going over an `Array` or the keys of a `Dictionary` |
| constant strings (R§5.7) | entered at load as the Values of their text |
| `@compatibility_alias` (R§5.5) | the library's names for the literal classes |
| `oneway` (R§5.8) | a deferred change (§8) |
| `in`, `out`, `inout`, `bycopy`, `byref` (R§5.8) | reserved |

Categories keep their meaning, and gain a use: a module can add questions
to a class it does not own, such as a type checker that adds `type` to the
nodes of a syntax tree. Blocks are closures as before; a block called
inside a question is part of that question.

How the runtime does this:

- **Rows and copies.** A change copies the row of each object it changes,
  once for the moment and once more for each change that is called from
  a frame of the runtime. Undoing copies them back. A world keeps a copy
  for each object that differs in it, and exchanges it with the row on
  entry and exit. A copy holds its own references to the objects its
  strong ivars name.
- **Sends that need nothing.** Each entry of a class's method cache says
  whether a send of that method needs the runtime: a method of `Object`,
  a question to a Value, a constructor, and outside any question a
  compiler-written getter, do not. `objc_msgSend` finds the entry and
  jumps to the method.
- **Calls that return to the runtime.** To remember an answer, to undo a
  failed change, and to end a moment made of one change, `objc_msgSend`
  must get control when the method returns or throws. For those sends it
  calls the method from a frame of its own, with the arguments placed as
  the method's types say. Other sends jump to the method as usual; among
  them are the setters the compiler writes, which cannot fail half way.
  A change with arguments the runtime cannot place is entered by a jump
  too; if it is a moment by itself, the moment ends at the next message
  sent from above it.
- **Checking an answer.** An answer is stored with the list of objects
  and revisions it consulted, and with the answers it was derived from. A
  counter of moments lets the runtime skip the check when nothing has
  changed since the last one.

## 14. Open

- **Cost.** [Cost.md](Cost.md) has the measurements. A send costs about
  3 ns before any meaning is added, a known answer about 27 ns, a change
  that is a moment of its own about 55 ns. The runtime remembers every
  question it can (§6), which makes the fault of §7 certain but does not
  pay for small questions.
- **Memory.** A remembered answer lives as long as its receiver, and an
  answer that is an object keeps that object alive.
- **Grain.** A change makes the whole receiver dirty, so questions about
  its other properties are asked again. They give the same answers, and
  the work stops there (§6); whether that is cheap enough is to be
  measured.
- **Targets.** The call that returns to the runtime needs
  `objc_msgSend`, which Clang uses on aarch64 and x86_64. On targets
  with `objc_msg_lookup_sender` (R§6.2) the compiled code calls the method
  itself.
- **Threads.** Questions alter nothing, so several can be answered at
  once while no change runs. The first runtime has one thread.
- **Commit after the parent has changed.** `commit` puts the world's
  states in place of the parent's, whatever the parent has done to those
  objects since the world was made. A rule for telling, or merging, is
  missing.
- **Exceptions and optimization.** Undoing rests on `@synchronized` and
  on the runtime's own frames, and so does not depend on what the
  compiler inlines. An earlier design ended moments with
  `@autoreleasepool` and failed exactly there.
- **Lasting worlds.** The runtime knows every row and its layout, so a
  world could be kept in a file and outlive the process.
- **Layout.** The offset variables also allow a class's ivars to be kept
  in columns, one array per ivar, for programs that sweep over all
  instances.
