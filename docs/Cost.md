# The Cost of a Message

*What a send costs, by what the runtime makes of it.*

`make bench` builds [tests/bench/send.m](../tests/bench/send.m) and runs it.
Each number is the time of one send in nanoseconds, the mean over a loop
of 50 thousand to 20 million rounds. These were taken on an Apple M2 Max,
in the qemu virtual machine the tests use, with hardware virtualization.
Two runs differ by a few percent.

The terms are those of [Semantics.md](Semantics.md).

## Where no meaning is added

| Send | ns |
|:--|--:|
| a C function call | 0.9 |
| a send to nil | 1.2 |
| a method of `Object`: `[c class]` | 8 |
| a question to a Value: `p.x` | 10 |
| a compiler-written getter: `c.value` | 11 |
| an atomic object getter: `c.next` | 16 |

Every send to an object pays about 8 ns: `objc_msgSend` saves the argument
registers, calls the lookup in C, and restores them. This is the plain
dispatch, with no fast path in assembly.

## Questions

| Send | ns |
|:--|--:|
| a remembered question whose answer is known: `c.twice` | 103 |
| the same with two arguments | 106 |
| one whose answer consulted ten objects | 102 |
| a question never asked before (new arguments each time) | 730 |

A known answer costs about 100 ns whatever it consulted, as long as
nothing has changed since it was last checked. That is ten times a plain
getter: remembering pays only for a method that takes longer than that.
On every ask the key is cleared, hashed and compared, and it is 184 bytes
whatever the arguments are. How much of the 100 ns that is has not been
measured apart.

A new question costs the method, plus about 700 ns to make its entry.

## Changes

| Send | alone | inside a moment |
|:--|--:|--:|
| a compiler-written setter: `c.value = i` | 54 | 11 |
| a method: `[c bump]` | 55 | 36 |
| a method that changes another object | 115 | 86 |

A change sent outside a moment is a moment of its own: about 45 ns go to
opening and ending it. Inside a moment a setter is a jump and a mark. A
method is called from a frame of the runtime and has the row of each
object it changes copied, so that it can be undone.

## A change and what it makes untrue

| What | ns |
|:--|--:|
| `c.value = i; c.twice` | 222 |
| `d.value = i; c.chain`: two questions asked again | 750 |
| the same, when the inner answer is as before every other time | 490 |
| `ring[5].value = i; sum10`: a question with ten dependencies | 965 |
| `c.value = i`, with a keeper that asks `c.twice` | 245 |
| `d.value = i`, which that keeper did not consult | 59 |

Asking again costs 150 to 400 ns for each question on top of its method.
A keeper that is not concerned costs nothing to speak of.

## Objects

| What | ns |
|:--|--:|
| `[Cell new]`, released | 65 |
| a new Value: `[[Point alloc] initWithX:i]` | 86 |
| a Value equal to an existing one | 102 |
| a number not seen before: `@(i)` | 229 |
| a number that exists: `@7` | 130 |

A number is an object, looked up by content each time it is made.

## Worlds

| What | ns |
|:--|--:|
| entering and leaving a world that differs in one object | 100 |
| the same, asking a question in it and outside | 370 |

The question's method does not run: the answers of both states are known.

## What the numbers say

- The floor of 8 ns is the dispatch, not the meaning. A lookup cache in
  assembly would bring it near the cost of a call.
- A known answer at 100 ns is too dear for small questions. A key of the
  size of the arguments would cut it; so would not remembering questions
  that run faster than the lookup.
- An entry takes about 700 bytes by the sizes of its fields: the key,
  the answer, and room for two answers before. A program that asks a
  million different questions holds some 700 MB. The benchmark at first asked
  200 thousand and stopped there, in a machine of 256 MB; it now asks 50
  thousand.
- Asking again is several times the cost of a first answer for small
  methods: the old answer is kept as a version, and the dependencies are
  put in order through a map.
- Making a number costs more than a remembered answer. Small whole
  numbers packed into the pointer, as short strings are, would cost
  nothing.

One defect was found by this measurement and is fixed: inside a moment,
each change that was called from a frame of the runtime left a record in
the moment's log, so a long moment used memory without bound. A change
that returns now drops the records that the change around it already
covers.
