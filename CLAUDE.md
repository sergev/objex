# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## What this is

objex gives Objective-C syntax a new meaning by replacing only the runtime.
The compiler is a stock clang with `-fobjc-runtime=gnustep-2.0`; it is never
patched and its output is never rewritten. Everything new must come through
the functions and metadata the compiler already emits.

Three documents carry the design. Read the relevant one before changing
behaviour, and keep it true when you do:

- `docs/ObjC_Runtime.md`: what the compiler emits (the boundary). Every fact
  in it comes from a test in `tests/cases/`.
- `docs/Semantics.md`: the language (questions, changes, moments, worlds,
  keepers, Values), with its limits in §14.
- `docs/Cost.md`: measurements from `make bench`.

## Commands

```
make test      # build everything, run both kinds of tests (ctest)
make all       # build only
make bench     # tests/bench/send.m: nanoseconds per send
make golden    # rewrite tests/golden/ from the current compiler's output
make docs      # PDFs and figures (pandoc, typst)
```

One test:

```
ctest --test-dir build -R 'Run.kept$' --output-on-failure
build/tests/objc_abi_tests --gtest_filter='Cases/Abi.Compile/ivars'
```

The programs in `examples/` are built by `make all` (rules in
`examples/build.cmake`, included from `tests/run/CMakeLists.txt`) but not
run: `build/host/objex-host build/examples/NAME`.

Run a built program by hand, or regenerate a run test's expected output
(review the output first, then redirect it to `tests/run/NAME.out`):

```
build/host/objex-host build/tests/run/NAME          # on an arm64 Mac
tests/run/vm/run.sh build/tests/run/vmlinuz-virt build/tests/run/init \
    tests/run/vm/mkcpio.py build/tests/run/NAME     # with OBJEX_RUN_VM=ON
```

Debug one with Apple's lldb (`/usr/bin/lldb`; Homebrew's lldb 18 crashes
reading the host):

```
lldb -o 'command script import host/objex_lldb.py' -- build/host/objex-host build/tests/run/NAME
```

On a Mac the run tests use `objex-host`; the VM path is tested by a second
build directory: `cmake -S . -B build-vm -DOBJEX_RUN_VM=ON`, then build and
ctest there. After touching the runtime, `host/` or the VM scripts, repeat
the run tests in parallel several times (`ctest --test-dir build -R Run
-j12`), in both builds: a timing fault in the harness once showed only
under load.

## Toolchain facts that are easy to get wrong

- The GNUstep 2.0 ABI is ELF-only: clang refuses it for Mach-O (every
  version; `gnustep-1.9` crashes on COMDATs). So every program is a static
  aarch64 ELF binary, even on macOS.
- Objective-C sources (tests, `lib/`, `runtime/frame.m`) are compiled by the
  stock `clang` with `-nostdinc`. The runtime's C and assembly are compiled
  by `zig cc -target aarch64-linux-musl`, which also links (musl, lld,
  libunwind).
- On an arm64 Mac a program runs inside a macOS process (`host/`): it is
  linked with `host/guest.c` instead of musl, at the fixed address
  0x200000000000, and `objex-host` copies it there and calls its entry.
  A few ms per run. With `-DOBJEX_RUN_VM=ON`, or on other non-aarch64-Linux
  hosts, it is a musl program run in a qemu VM (`tests/run/vm/`): packed
  into an initramfs with a tiny `init`, booted, and its console output
  captured. About 0.25 s per run; the kernel is downloaded at configure
  time.
- Darwin reserves x18 and may clear it, so nothing in a program may use
  it: clang gets `-ffixed-x18`, zig `-mcpu=baseline+reserve_x18` (zig
  overrides `-ffixed-x18` with its own CPU features). Both builds use the
  flags, so the objects are the same.
- `build/libobjex.a` is the runtime plus library. It must be linked with
  `--whole-archive`: the runtime finds classes such as `Fault`, `Moment`,
  `NSSmallString` by name.
- Adding a runtime or library source means adding it to the list in
  `tests/run/CMakeLists.txt`; adding a run test means a `run_test(...)`
  line there plus `NAME.m` and `NAME.out`.

## Tests

- `tests/cases/*.m` + `tests/golden/*.{ll,s}`: compile-only. `abi_test.cpp`
  compares IR and assembly with the goldens and checks undefined symbols.
  `Boundary.Complete` requires the union of all cases' undefined symbols
  to equal `tests/primitives.txt`.
- `tests/run/*.m` + `*.out`: linked and run; stdout must match exactly.
  `run_test(NAME SOURCE file FLAGS ... FAILS)` in the CMake file gives
  variants (several tests run at both `-O0` and `-O2`; a difference
  between the two has twice exposed a design error, so keep those pairs).
- Run tests include `tests/run/test.h` and compile with ARC. There are no
  system headers: declare `printf` etc. by hand.

## Architecture

`lib/` is the library in Objective-C (compiled without ARC, counting
references by hand); `runtime/` is C plus `msgsend_aarch64.S`.

**Objects** (`heap.c`, `class.c`): an object is a headerless row in a 64 KB
chunk of its class, all chunks inside one reserved address range, so the
class follows from the address. What the runtime keeps per object
(`struct side`: reference count, flags, revision, birth stamp) is beside
the rows, never in them. Objects outside the heap (classes, constant
strings, protocols, blocks) start with an isa; small strings and small
whole numbers are packed into the pointer (tags 4 and 1). The runtime
computes ivar offsets itself from the ivar list.

**Dispatch** (`msgsend_aarch64.S` → `dispatch.c`): `objc_msgSend` has a fast
path that probes the class's method cache and jumps if the cache entry's
`fast` flag allows (`objex_fast` in `method.c`). Otherwise it saves the
argument registers as a `struct image` and calls `objex_dispatch`, which
either returns a method to jump to or leaves a result in the image. The
assembly reads C structures directly; the offsets are guarded by
`_Static_assert`s in `class.c`. Change both together.

**What a method is** (`method.c`): decided once per method from its type
encoding and name: *question* (returns a value), *change* (returns
`void`), *constructor* (`alloc/new/copy/mutableCopy/init` families), or
plain machinery (methods of `Object`, `World`, `Keeper`, `Fault`,
`Protocol`, `Moment`).

**Answers** (`answer.c`): a remembered question has an entry keyed by
receiver, selector and arguments, holding the answer and its dependencies:
objects with revisions, other entries with their `changed_at` stamps, and
class instance sets. Validity is checked against revisions, with a global
epoch as a shortcut. A stale entry is recomputed by replaying the saved
arguments; an equal answer keeps its stamp, which stops the work above it.
Frames (`objex_top`) record dependencies while a question or keeper runs.

**Moments** (`moment.c`): a change logs the state of each object it touches
(`state.c` copies rows, retaining strong ivars). A change is called from
a frame of the runtime (`objex_run` in `frame.m`, which is Objective-C so
that the compiler writes the exception handler), and is undone from the
log if it throws. When the outermost moment ends, dirty objects get new
revisions, keepers run, deferred (`oneway void`) changes are sent.

**Worlds** (`world.c`): `objc_sync_enter/exit` open a moment when given
`World.moment`, or enter a world when given a `World`. A world holds a
state copy for each object that differs in it and exchanges it with the
row on entry and exit; states carry their revisions, so answers stay
valid across worlds.

**Values** (`value.c`): one object per content, frozen when the outermost
`init` returns.

**The macOS host** (`host/`): `loader.c` is the native program
`objex-host`. It checks the mark `guest.c` leaves in `.objex_guest`
(magic and table version), maps the ELF's segments at their link
addresses, gives
each FDE of `.eh_frame` (found through `.eh_frame_hdr`) to the system
unwinder with `__register_frame`, and calls `objex_guest_start` with the
table of `table.h`. `guest.c` is the program's C library: forwarders
through that table, plus translation where Linux and Darwin differ (mmap
flags, clock ids, and variadic calls). It runs `.init_array`, which is
how `__objc_load` is reached. The personality stays in the guest; the
unwinder is the host's.

`kept.h` declares what `method.c`, `answer.c`, `moment.c`, `world.c` and
`dispatch.c` share; `runtime.h` the rest.

## Constraints learned the hard way

- `@autoreleasepool` cannot carry meaning that depends on leaving it: the
  compiler emits nothing when an exception passes a pool, and any guess
  from stack frames changes with inlining. Moments use `@synchronized`,
  whose exit is called on every path.
- `objc_sync_enter` is a call the compiler treats as unable to throw, so a
  fault thrown from it cannot be caught. Misuse there ends the program
  (`objex_fault`) instead of throwing (`objex_throw_fault`).
- `objex_call` writes the result registers into the image it was given.
  Keep a copy if the arguments are needed afterwards.
- A factory that must return a new object each time has to be named as a
  constructor (`new…`, `init…`); any other value-returning method is a
  question and may be answered from memory.
- Symbols shared between runtime files carry the `objex_` prefix: programs
  link statically with the runtime, so plain names would clash.
- A Linux `va_list` cannot be passed to Darwin: there it is a pointer to
  8-byte slots. `guest.c` walks the format string and copies each
  argument into slots. A new variadic C function the runtime or a test
  uses needs the same treatment there; `%L` (long double) is refused.
- A new C library function the runtime or a test calls needs a forwarder
  in `guest.c` and an entry in `table.h` (bump `OBJEX_HOST_VERSION`), or
  the host link fails with an undefined symbol.

## Conventions

- Comments and documents are written in plain, short sentences, and say
  what the code or the compiler does, not how it came to be. Section
  references into the boundary document look like `§7.4` in code and
  `R§7.4` in `Semantics.md`.
- Figures in `docs/figures/` are Python scripts that print SVG through
  `svg.py`; the SVGs are committed.
