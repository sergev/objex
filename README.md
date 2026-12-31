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
  nothing, so the runtime may remember the answer, and it records which
  objects the answer consulted.
- A message whose method returns `void` is a **change**. It alters its
  receiver. The runtime then works out again only the answers that
  consulted a changed object.
- `@synchronized (World.moment) { … }` is a **moment**: its changes take
  effect together, and an exception that leaves it undoes them. A change
  that throws is undone by itself.
- `@synchronized (w) { … }` enters a **world**: changes made inside are
  seen only there, for what-if questions and search.
- A **keeper** is a block the runtime runs again whenever what it
  consulted has changed.

```objc
[World keep:^{ printf("total %ld\n", cart.total); }];
@synchronized (World.moment) { [cart add:a]; [cart add:b]; }   // prints once
@synchronized (w) { a.price = 7; t = cart.total; }  // outside, nothing happened
```

The intended use is incremental and speculative computation: compilers and
language servers, build graphs, spreadsheets, models behind user
interfaces, planners. [docs/Semantics.md](docs/Semantics.md) defines the
language; [docs/ObjC_Runtime.md](docs/ObjC_Runtime.md) describes the
compiled code it has to work with.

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

The runtime in [runtime/](runtime/) and the library in [lib/](lib/) run
programs with the new meaning:

- objects as headerless rows in per-class tables, with the class found
  from the address, and reference counts and revisions kept beside the
  rows;
- questions remembered with what they consulted, and asked again only
  when that has changed; answers that come out the same stop the work;
- changes, moments, keepers, deferred changes, and faults for a change
  inside a question or a question that asks itself;
- failed changes and failed moments undone; worlds, searches written as
  questions, and undo of past moments;
- Values, one object for each content; a class as the set of its
  instances;
- under it, the usual machinery: categories, ARC, `__weak`, blocks,
  exceptions, and the literals' classes `Number`, `String`, `Array`,
  `Dictionary`.

Not supported: Objective-C++, threads, and targets other than aarch64
Linux. [docs/Semantics.md](docs/Semantics.md) lists the limits and what
is open in the design. [docs/Cost.md](docs/Cost.md) has what a message
costs; `make bench` measures it.

`make test` runs two kinds of tests:

- [tests/cases/](tests/cases/) are compiled only, and their output is
  compared with [tests/golden/](tests/golden/). They need `clang`.
- [tests/run/](tests/run/) are linked with the runtime and run. The
  GNUstep 2.0 ABI exists for ELF only, so they are static aarch64 Linux
  programs. They need `zig` (for the C library and the linker) and, on a
  host that is not aarch64 Linux, `qemu-system-aarch64`; the build
  downloads a Linux kernel for it. Without these tools the run tests are
  skipped.
