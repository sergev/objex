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

Early design stage.
