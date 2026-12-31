# objex

**Objective-C syntax as the surface language for a new computational model.**

objex reinterprets Objective-C by replacing only its runtime. The compiler and
the machine code it generates stay exactly as they are. What changes is what
that code *means* when it runs.

## The idea

An Objective-C compiler such as Clang does not implement message passing,
classes, or object lifetimes by itself. It lowers them to calls into a
runtime, using a well-defined ABI:

- `objc_msgSend` and its variants for message sends
- class, metaclass, protocol, category, and ivar metadata emitted into
  well-known sections
- selector and class references resolved at load time
- `objc_retain` / `objc_release` / `objc_autorelease` and related ARC entry
  points
- `@synchronized`, exceptions, blocks, property accessors, and so on

The usual runtime gives these hooks the classic Smalltalk-style meaning:
dynamically dispatched objects living in a shared heap. objex provides a
different runtime behind the same ABI, so the same compiled code runs under a
different computational model.

## The model

An objex program is not run, it is *kept true*.

- A message whose method returns a value is a **question**. It alters
  nothing, so the runtime remembers the answer, with the objects and the
  other answers it consulted.
- A message whose method returns `void` is a **change**. It alters its
  receiver. The runtime then works out again only the answers that
  consulted a changed object, and stops where an answer comes out as it
  was.
- A **keeper** is a block the runtime runs again whenever what it
  consulted has changed.
- `@synchronized (World.moment) { … }` is a **moment**: its changes take
  effect together, and an exception that leaves it undoes them. A change
  that throws is undone by itself.
- `@synchronized (w) { … }` enters a **world**: changes made inside are
  seen only there. A question may try changes in a world of its own, so
  a search is a question, and its answer is remembered.
- A class that adopts `Value` makes objects that cannot change, one for
  each content. Numbers, strings, arrays and dictionaries are Values.

```objc
@implementation Cart
- (long)total                 // a question
{
    long sum = 0;
    for (Item *i in self.items)
        sum += i.price * i.count;
    return sum;
}
- (void)add:(Item *)item      // a change
{
    self.items = [self.items with:item];
}
@end

[World keep:^{ printf("total %ld\n", cart.total); }];
@synchronized (World.moment) { [cart add:a]; [cart add:b]; }   // prints once
a.count = 3;                                                   // prints again

World *w = [World new];
@synchronized (w) { a.price = 7; t = cart.total; }   // outside, nothing happened
```

The intended use is incremental and speculative computation: compilers and
language servers, build graphs, spreadsheets, models behind user
interfaces, planners.

## Constraints

1. **The compiler is untouched.** We use a stock Objective-C compiler, with no
   patches, plugins, or custom frontends.
2. **The generated code is untouched.** No post-processing, binary rewriting,
   or custom code generation.
3. **Only the runtime is replaced.** Every new behavior has to come through
   the entry points and metadata the compiler already emits.

## Compatibility

| Aspect | Status |
|---|---|
| Compiler ABI (entry points, metadata layout, calling conventions) | **Preserved** |
| Objective-C source syntax | **Preserved** |
| Semantics of existing Objective-C libraries (Foundation, Cocoa, etc.) | **Not a goal** |
| Binary compatibility with existing frameworks | **Not a goal** |

Programs are written in ordinary Objective-C syntax and built with an ordinary
compiler. They link against the objex runtime and its own libraries, not
against Apple's or GNUstep's Foundation. Existing Objective-C libraries are not
expected to work, and their behavior is not reproduced.

## Why

Objective-C's runtime boundary is unusually wide and well-documented. The
compiler commits to very little: it emits metadata and calls functions. That
makes Objective-C a practical vehicle for trying out new execution models
without the cost of building and maintaining a new language toolchain.
Programmers get a mature language, editors, debuggers, and a production
compiler, and the runtime author gets full control over semantics.

## Status

The language of [docs/Semantics.md](docs/Semantics.md) is implemented, in
about 4500 lines of C and assembly and 700 of Objective-C, and tested:

- objects as headerless rows in per-class tables, with the class found
  from the address, and reference counts and revisions kept beside the
  rows;
- questions remembered with what they consulted, and asked again only
  when that has changed;
- changes, moments, keepers, deferred changes (`oneway void`);
- failed changes and failed moments undone; worlds, and undo of past
  moments;
- Values; a class as the set of its instances (`[Account all]`);
- faults, thrown as objects of class `Fault`, for a change inside a
  question, a question that asks itself, a change to a Value;
- under it, the usual machinery: categories, ARC, `__weak`, blocks,
  exceptions.

What a program should know:

- A method that must give a new object each time has to be a constructor
  (`new…`, `init…`). Any other method that returns a value is a question,
  and asked twice may answer with the same object.
- A moment is `@synchronized (World.moment)`. `@autoreleasepool` is only
  an autorelease pool: the compiler gives the runtime no sign when an
  exception passes one.
- Programs are compiled with ARC.

Not supported: Objective-C++, threads, and targets other than aarch64
ELF (run on Linux, or on a Mac through `objex-host`). `objc_msgSend`
exists for aarch64 only. The limits of the language
itself, and what is open in its design, are in §14 of the semantics.

## What a message costs

Measured by `make bench`; [docs/Cost.md](docs/Cost.md) has the tables.

| Send | ns |
|:--|--:|
| a C function call | 0.9 |
| a method of `Object`, a getter, a question to a Value | about 3 |
| a remembered question whose answer is known | 27 |
| a change that is a moment of its own | 56 |
| a setter inside a moment | 13 |
| a change and one question it made untrue | 138 |

## The repository

| Path | What |
|:--|:--|
| [docs/Semantics.md](docs/Semantics.md) | the language |
| [docs/ObjC_Runtime.md](docs/ObjC_Runtime.md) | what Clang emits for the GNUstep 2.0 ABI: the boundary the runtime stands behind |
| [docs/Cost.md](docs/Cost.md) | measurements |
| [runtime/](runtime/) | the runtime, in C, with `objc_msgSend` in assembly |
| [lib/](lib/) | the library: `Object`, `World`, `Keeper`, `Fault`, `Block`, and the literals' classes `Number`, `String`, `Array`, `Dictionary`; [lib/objex.h](lib/objex.h) is the one header a program includes |
| [tests/cases/](tests/cases/), [tests/golden/](tests/golden/) | sources that are compiled only, and their expected IR and assembly: the facts of `ObjC_Runtime.md` |
| [host/](host/) | `objex-host`, which runs a program inside a macOS process, and the program's C library for it |
| [tests/run/](tests/run/) | programs that are linked with the runtime and run, with their expected output |
| [tests/bench/](tests/bench/) | the benchmark |
| [examples/](examples/) | small programs from the intended domains: a spreadsheet, a type checker, a budget planner |

## Building and testing

```
make test     # builds everything and runs both kinds of tests
make bench    # times of message sends
make docs     # the documents as PDF (needs pandoc and typst)
make golden   # rewrites tests/golden after a compiler change
```

The compile-only tests need `clang`. The run tests and the benchmark
also need `zig`, for the linker and, for a Linux program, the C library
(musl). The GNUstep 2.0 ABI exists for ELF only, so the programs are
static aarch64 ELF programs whatever the host is. How they run depends on
the host:

- **aarch64 Linux**: directly.
- **arm64 Mac**: inside a macOS process. `build/host/objex-host` copies
  the program to the address it was linked for and starts it. The program
  is linked with [host/guest.c](host/guest.c) instead of musl, and that
  passes its calls of the C library and the unwinder on to macOS. A run
  takes a few milliseconds. `cmake -DOBJEX_RUN_VM=ON` runs Linux programs
  in the virtual machine below instead.
- **Anything else**: in a virtual machine. This needs `qemu-system-aarch64`,
  and the build downloads a Linux kernel for it (Alpine's, checked by its
  hash). A run takes about a quarter of a second.

Without these tools the run tests are skipped.

A program of your own is built the same way, after `make all`:

```
clang -x objective-c -target aarch64-unknown-linux-gnu \
    -fobjc-runtime=gnustep-2.0 -fobjc-exceptions -fblocks -fobjc-arc \
    -ffixed-x18 -nostdinc -Ilib -c prog.m -o prog.o
```

On an arm64 Mac, link it for `objex-host` and run it:

```
zig cc -target aarch64-linux-musl -static -nostdlib \
    -Wl,--image-base=0x200000000000 -Wl,-e,objex_guest_start -Wl,--eh-frame-hdr \
    prog.o -Wl,--whole-archive build/libobjex.a -Wl,--no-whole-archive \
    build/tests/run/guest.o -o prog
build/host/objex-host prog
```

To debug it, give lldb the program's symbols when `objex-host` has loaded
it (Apple's `/usr/bin/lldb`):

```
lldb -o 'command script import host/objex_lldb.py' -- build/host/objex-host prog
```

Elsewhere, link it with musl and run it in the virtual machine (or
directly, on aarch64 Linux):

```
zig cc -target aarch64-linux-musl -static prog.o \
    -Wl,--whole-archive build/libobjex.a -Wl,--no-whole-archive -lunwind -o prog
tests/run/vm/run.sh build/tests/run/vmlinuz-virt build/tests/run/init \
    tests/run/vm/mkcpio.py prog
```

Code of an objex program may not use the register x18, which Darwin
reserves. So every part of it is compiled with `-ffixed-x18` (by zig:
`-mcpu=baseline+reserve_x18`), on Linux too.

`build/libobjex.a` is the runtime and the library. It is linked whole,
because the runtime finds some classes by name. The program includes
`<objex.h>` and declares what it uses of C itself,
such as `int printf(const char *, ...);`. The programs in
[examples/](examples/) are built this way, and so are the tests in
[tests/run/](tests/run/).
