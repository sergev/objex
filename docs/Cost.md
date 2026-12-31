# The Cost of a Message

*What a send costs, by what the runtime makes of it.*

`make bench` builds [tests/bench/send.m](../tests/bench/send.m) and runs it.
Each number is the time of one send in nanoseconds, the mean over a loop
of 50 thousand to 20 million rounds. These were taken on an Apple M2 Max,
in the qemu virtual machine the tests use, with hardware virtualization.
Two runs differ by a few percent. The last section gives the numbers
that differ when the program runs natively on the Mac, in `objex-host`.

The terms are those of [Semantics.md](Semantics.md).

## Where no meaning is added

| Send | ns |
|:--|--:|
| a C function call | 0.9 |
| a send to nil | 1.2 |
| a method of `Object`: `[c class]` | 3.6 |
| a question to a Value: `p.x` | 2.7 |
| a question to a small number: `n.longValue` | 2.5 |
| a compiler-written getter: `c.value` | 2.7 |
| an atomic object getter: `c.next` | 8 |

These sends take the fast path of `objc_msgSend`: it finds the receiver's
class, looks the selector up in the class's cache, and jumps to the
method. It costs about 2 ns over a call. The atomic getter spends the
rest keeping its result alive for the caller.

Inside a question or a keeper, a getter takes the slow path, about 10 ns,
so that what it consults is recorded.

## Questions

| Send | ns |
|:--|--:|
| a remembered question whose answer is known: `c.twice` | 27 |
| the same with two arguments | 42 |
| one whose answer consulted ten objects | 29 |
| a question never asked before (new arguments each time) | 450 |

A known answer costs about 27 ns whatever it consulted, as long as
nothing has changed since it was last checked, and 7 ns more for each
argument. That is ten times a plain getter: remembering pays only for a
method that takes longer than that.

A new question costs the method, plus about 450 ns to make its entry.

## Changes

| Send | alone | inside a moment |
|:--|--:|--:|
| a compiler-written setter: `c.value = i` | 56 | 13 |
| a method: `[c bump]` | 60 | 40 |
| a method that changes another object | 117 | 85 |

A change sent outside a moment is a moment of its own: about 45 ns go to
opening and ending it. Inside a moment a setter is a jump and a mark. A
method is called from a frame of the runtime and has the row of each
object it changes copied, so that it can be undone.

## A change and what it makes untrue

| What | ns |
|:--|--:|
| `c.value = i; c.twice` | 138 |
| `d.value = i; c.chain`: two questions asked again | 625 |
| the same, when the inner answer is as before every other time | 380 |
| `ring[5].value = i; sum10`: a question with ten dependencies | 960 |
| `c.value = i`, with a keeper that asks `c.twice` | 172 |
| `d.value = i`, which that keeper did not consult | 62 |

Asking again costs 80 to 300 ns for each question on top of its method.
A keeper that is not concerned costs nothing to speak of.

## Objects

| What | ns |
|:--|--:|
| `[Cell new]`, released | 53 |
| a new Value: `[[Point alloc] initWithX:i]` | 84 |
| a Value equal to an existing one | 98 |
| a whole number: `@(i)` | 5 |

A whole number that fits in 61 bits is packed into the pointer, as short
strings are: making one is arithmetic.

## Worlds

| What | ns |
|:--|--:|
| entering and leaving a world that differs in one object | 103 |
| the same, asking a question in it and outside | 207 |

The question's method does not run: the answers of both states are known.

## What was improved

The first measurement led to three changes. Before and after:

| Send | before | after |
|:--|--:|--:|
| a method of `Object` | 8 | 3.6 |
| a compiler-written getter | 11 | 2.7 |
| a remembered question whose answer is known | 103 | 27 |
| a question never asked before | 730 | 450 |
| a whole number that exists: `@7` | 130 | 5 |
| a whole number not seen before: `@(i)` | 229 | 5 |

- **A fast path in `objc_msgSend`.** The lookup was a call into C with all
  argument registers saved. Each cache entry now says whether the send
  needs the runtime at all, and the assembly jumps to the method if it
  does not.
- **A key as long as the question.** The key was 184 bytes for every
  question, cleared, hashed and compared on each ask. It now has three
  words and what the arguments need. An entry also took room for two
  earlier answers; it takes it when it first has one.
- **Small numbers in the pointer.** A number was an object, looked up by
  content each time it was made.

## What the numbers say now

- A known answer at 27 ns is still ten times a getter. Not remembering
  questions that run faster than the lookup remains to be done.
- An entry takes about 230 bytes by the sizes of its fields, down from
  about 700. A program that asks a million different questions holds some
  230 MB.
- Asking again is the dearest thing left: several hundred nanoseconds for
  a small method. The old answer is kept as a version, and the
  dependencies are put in order through a map.
- A change that is a moment of its own costs 45 ns to open and end the
  moment, for a setter as for anything else.

One defect was found by the first measurement and is fixed: inside a
moment, each change that was called from a frame of the runtime left a
record in the moment's log, so a long moment used memory without bound. A
change that returns now drops the records that the change around it
already covers.

## Natively, in objex-host

On an arm64 Mac, `make bench` runs the program inside a macOS process
(`host/`): the same objects, but the C library is macOS's instead of
musl's. The sends that do not call the C library cost the same. These
rows differ:

| Send | VM | native |
|:--|--:|--:|
| a question to a constant string: `s.length` | 17 | 6 |
| a remembered question whose answer is known: `c.twice` | 27 | 20 |
| the same with two arguments | 42 | 25 |
| a question never asked before | 499 | 149 |
| a setter, a moment of its own | 55 | 102 |
| a method, a moment of its own | 59 | 104 |
| a method, inside a moment | 40 | 52 |
| `c.value = i; c.twice` | 140 | 189 |
| `d.value = i; c.chain`: two questions asked again | 619 | 339 |
| `ring[5].value = i; sum10` | 955 | 638 |
| `c.value = i`, with a keeper that asks `c.twice` | 172 | 237 |

Making an entry and asking again are faster natively. A change is
slower. A moment allocates and frees memory as it opens and ends, and a
profile of a loop of changes (`sample`) puts most of its time in macOS's
`free`, which reads the clock (`mach_absolute_time`) each time. A malloc
and a free cost about 20 ns there, in a zone of their own as in the
default one. So the rule of thumb under objex-host is about 100 ns for a
change that is a moment of its own.
