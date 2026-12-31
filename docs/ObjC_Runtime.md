# The Objective-C Runtime Boundary

*What Clang emits for the GNUstep 2.0 runtime.*

This document lists everything that code compiled by Clang expects from an
Objective-C runtime: the functions it calls, the data it refers to, the
metadata it lays out, and the conventions that tie them together. It
describes what the compiler emits, not what a runtime does with it. Where
the compiler leaves a value to be filled in later, the document says so and
stops there.

Every fact below comes from a test in [tests/](../tests/): a source in
[tests/cases/](../tests/cases/) and its captured output in
[tests/golden/](../tests/golden/). The test name is given as *(case)*.

## 1. How it was captured

| | |
|:--|:--|
| Compiler | Apple clang 21 (stock, unpatched) |
| Runtime ABI | `-fobjc-runtime=gnustep-2.0` |
| Target | `aarch64-unknown-linux-gnu` (ELF); some cases also `x86_64-` and `riscv64-unknown-linux-gnu` |
| Flags | `-fobjc-exceptions -fblocks -O0 -nostdinc`, plus per case `-fobjc-arc`, `-fobjc-weak`, `-O2`, `-x objective-c++` |
| Headers | none from a system: [objex.h](../tests/cases/objex.h) declares a root class `Object` and helpers |

Each case is compiled three times: to LLVM IR (`.ll`), to assembly (`.s`),
and to an object file. Nothing is linked. The object's undefined symbols
(`nm -u`) are the boundary. The IR alone is not enough: ARC operations are
LLVM intrinsics (`llvm.objc.retain`) in the IR and become calls
(`objc_retain`) only in the backend.

`make test` compares the IR and assembly with the goldens and checks the
symbols each case must and must not use. The test `Boundary.Complete` checks
that the union of all cases' undefined symbols equals
[tests/primitives.txt](../tests/primitives.txt), the list that §14 explains.
`make golden` rewrites the goldens after a compiler change.

## 2. Words

| Term | Meaning |
|:-----------------|:-------------------------------------------------------------------|
| module | one object file, the output of one compilation |
| runtime | the library that defines what the module leaves undefined |
| selector | address of a `{name, types}` pair in `__objc_selectors` |
| IMP | address of a method's function |
| type encoding | the string form of a C type, as `@encode` gives it: `i`, `@`, `{Point=dd}` |
| metadata | the class, protocol, category, selector, string structures the compiler emits |
| `+0`, `+1` | a returned object the caller does not own, or owns |
| `\1` | in symbol names the compiler writes `@` of a type encoding as byte 1 |

## 3. The map

![The runtime boundary. Code calls runtime functions and refers to data
defined elsewhere. Metadata sits in named sections; at load, the module
passes their bounds to `__objc_load`.](figures/boundary.svg)

A module touches the runtime in three ways:

- **Calls**: about 45 functions, from `objc_msgSend` to `_Block_object_assign`.
- **References** to data defined in other modules: classes, protocols, ivar
  offsets, the block classes.
- **Registration**: one call to `__objc_load` at load time, with the bounds
  of eight metadata sections.

There is no other channel. Compiled code reads the runtime's data directly
in three places only: ivar offset variables (§5.2), the `isa` of a
superclass in a class method's super send (§6.3), and the IMP in the slot
that `objc_msg_lookup_sender` returns (§6.2).

## 4. Loading

![Loading. The `.init_array` entry runs `.objcv2_load_function`, which
passes `.objc_init` to `__objc_load`.](figures/load.svg)

Every module with Objective-C code has these hidden symbols, each in its
own comdat, so that one copy survives linking:

- `.objcv2_load_function`: `void f(void) { __objc_load(&.objc_init); }`
- `.objc_ctor`: a pointer to it in section `.init_array`.
- `.objc_init`: `{ i64 version = 0, then start and stop of each section }`.

```c
void __objc_load(struct objc_init *);
```

The eight sections, in the order of `.objc_init`:

| Section | Entry | Entry size (64-bit) |
|:--|:--|:--|
| `__objc_selectors` | selector `{name, types}` | 16 |
| `__objc_classes` | pointer to a class defined here (`._OBJC_INIT_CLASS_X`) | 8 |
| `__objc_class_refs` | pointer to a class (`._OBJC_REF_CLASS_X`) | 8 |
| `__objc_cats` | category structure | 56 |
| `__objc_protocols` | protocol structure | 88 |
| `__objc_protocol_refs` | pointer to a protocol (`._OBJC_REF_PROTOCOL_X`) | 8 |
| `__objc_class_aliases` | `{name, class ref}` | 16 |
| `__objc_constant_string` | constant string object | 32 |

The start and stop are the linker's symbols `__start___objc_selectors`,
`__stop___objc_selectors` and so on: undefined in every module, made by a
GNU-compatible linker for sections with C-identifier names. So that each
section exists, the compiler adds a zeroed entry to each section that
would otherwise be empty:

- `.objc_null_category`, `.objc_null_protocol`
- `.objc_null_protocol_ref`, `.objc_null_class_alias`
- `.objc_null_constant_string`
- `.objc_null_cls_init_ref` (in `__objc_classes`), `.objc_null_class_ref`

`.objc_null_selector` is added always. So the runtime may find a null entry among the real
selectors, and a section of only a null entry. *(class_def, categories,
protocols, literals, plain_footprint)*

`+load` and `+initialize` are ordinary class methods to the compiler: they
are in the metaclass's method list and nothing else marks them. The same
holds for `+load` in a category. A C `__attribute__((constructor))` goes to
`.init_array` as usual; the compiler does not order it against
`.objc_ctor`. *(load_initialize)*

## 5. Metadata

### 5.1 Classes

![What `@implementation Child : Root` emits. The class's isa points at
its metaclass, its super_class at the superclass's symbol. The metaclass's
isa and super_class are null.](figures/classes.svg)

For each `@implementation X` the compiler emits:

| Symbol | Linkage | What |
|:--|:--|:--|
| `._OBJC_CLASS_X` | global | the class structure |
| `._OBJC_METACLASS_X` | internal | the metaclass structure |
| `._OBJC_REF_CLASS_X` | global, `__objc_class_refs` | pointer to `._OBJC_CLASS_X` |
| `._OBJC_INIT_CLASS_X` | global, `__objc_classes` | pointer to `._OBJC_CLASS_X` |

Both structures have the same 17 fields:

![The class structure, with the values the compiler sets, and the lists it
points to.](figures/class_layout.svg)

| Field | Class | Metaclass |
|:--------|:----------|:--------|
| `isa` | `._OBJC_METACLASS_X` | null |
| `super_class` | `._OBJC_CLASS_Super`, null for a root class | null |
| `name` | `"X"` | `"X"` |
| `version` | 0 | 0 |
| `info` | 0 | 1 (meta flag) |
| `instance_size` | minus the size of the ivars X adds; 0 if none | 0 |
| `ivars` | ivar list or null | null |
| `methods` | instance method list or null | class method list or null |
| `dtable` | null | null |
| `cxx_construct`, `cxx_destruct` | null | null |
| `subclass_list`, `sibling_class` | null | null |
| `protocols` | protocol list or null | null |
| `extra_data` | null | null |
| `abi_version` | 0 | 0 |
| `properties` | property list or null | null |

So the compiler leaves the metaclass chain, the dispatch table, and the
instance size for the runtime. A negative `instance_size` is the compiler's
sign that the layout is not yet computed. *(class_def, ivars)*

The superclass, when in another module, is the undefined symbol
`._OBJC_CLASS_Super`. Clang reads nothing from it at compile time.

A root class needs no instance variables: `Bare`, declared without an
`isa`, compiles with `ivars` null and `instance_size` 0, and its subclass
`Leaf` starts its own ivars at offset 0. No code the compiler emits reads
an `isa` from an instance. *(bare_root)*

These lists hang off the structures:

| List | Header | Entry |
|:-----|:----------|:------------|
| method list | `ptr next = null; i32 count; i64 entry_size = 24` | `{IMP imp; SEL sel; const char *types}` |
| ivar list | `i32 count; i64 entry_size = 32` | `{const char *name, *type; i32 *offset; i32 size; i32 flags}` |
| property list | `i32 count; i32 entry_size = 40; ptr next = null` | `{const char *name, *attributes, *type; SEL getter, setter}` |
| protocol list | `ptr next = null; i64 count` | `struct protocol *` |

In a method list entry `sel` is the address of a typed selector (§5.6) and
`types` repeats its type encoding. Method functions are internal, named
`_i_Class_Category_sel` (instance) or `_c_…` (class), with `:` as `_`.

Class attributes that change nothing in the output: `objc_runtime_name`
(the name stays `"Renamed"`), `objc_subclassing_restricted`,
`objc_nonlazy_class`, `visibility("hidden")` (the class symbols stay
global). *(misc)*

### 5.2 Instance variables

![An ivar access loads the ivar's offset variable and adds it to self.
The ivar list points at the same variable.](figures/ivar_offset.svg)

Each ivar has an offset variable `__objc_ivar_offset_Class.ivar.type`
(`i32`), for example `__objc_ivar_offset_Shape.c.C`. The type in the name
makes a type mismatch a link error. Visibility: `@public` and `@protected`
ivars get a default-visibility global; `@private`, `@package`, and ivars
declared in an extension or `@implementation` get a hidden one. *(ivars)*

Every access, in the class or out of it (`s->pub`), loads the variable and
adds it to the object address. The compiler never uses a constant offset,
at `-O2` either: each access is still a load of the variable. The value
is zero-extended to 64 bits (`ldr w8`, then `[x0, x8]`), so an offset is an
unsigned number below 4 GB and an ivar cannot lie before the object's
address. The variable must hold the final offset before code that uses it
runs. *(ivars, ivars_O2)*

The initial values are offsets from the start of the class's own ivars
(`pub` 0, `obj` 8, `c` 16 in `Shape`), not from the object's start. A
subclass in the same module gets values that start below 0 (`Square.side`
is −4). Accesses to an ivar of a class from another module make its offset
variable an undefined symbol (`__objc_ivar_offset_Remote.remote.i`,
`__objc_ivar_offset_Object.isa.#` for `isa`). *(ivars, misc)*

Ivar list entry `flags`:

| Bits | Meaning | Values seen |
|:--|:--|:--|
| 0–1 | ownership | 0 none, 1 strong, 2 weak, 3 unsafe_unretained |
| 2 | extended type encoding | always set |
| 3–8 | log2 of the alignment | 0 (char) … 3 (double, id) |

Bitfields: each has its own entry and variable; adjacent bitfields share the
same offset value, and the entry's type is the underlying type (`I`), not
the bitfield's `b…` encoding.

### 5.3 Protocols

`@protocol P` is emitted only if the module uses it: adopted by a class, or
named by `@protocol(P)`. The unused `@protocol Unused` is absent.
*(protocols)*

| Symbol | Linkage | What |
|:--|:--|:--|
| `._OBJC_PROTOCOL_P` | global, comdat, `__objc_protocols` | the structure |
| `._OBJC_REF_PROTOCOL_P` | `linkonce_odr`, `__objc_protocol_refs` | pointer to it |

The structure has 11 pointer fields:

| Field | Value |
|:--|:--|
| `isa` | the integer 4 (a layout version, not a pointer) |
| `name` | `"P"` |
| `protocols` | inherited protocols (protocol list) |
| `instance_methods`, `class_methods` | required methods |
| `optional_instance_methods`, `optional_class_methods` | `@optional` methods |
| `properties`, `optional_properties` | instance properties |
| `class_properties`, `optional_class_properties` | class properties |

Protocol method lists are `{i32 count; i32 entry_size = 16; {SEL sel; const
char *types}[]}`, always present, empty when there are none. Property
accessors of a protocol's properties appear as methods too.

`@protocol(P)` loads `._OBJC_REF_PROTOCOL_P`. For a protocol only
forward-declared (`@protocol Remote;`) Clang warns and makes
`._OBJC_PROTOCOL_Remote` an undefined symbol; another module must define
it.

### 5.4 Categories

Each `@implementation C (Cat)` emits an internal
`.objc_category_CCat` in `__objc_cats`:

| Field | Value |
|:--|:--|
| `name` | `"Cat"` |
| `class_name` | `"C"`, a string: no reference to the class |
| `instance_methods`, `class_methods` | method lists or null |
| `protocols` | protocol list (empty if none) |
| `properties` | property list or null |
| `class_properties` | null |

The class may be in another module: `Object (Helpers)` refers to `Object`
only by name. A class extension `@interface C ()` is not a category: its
methods join the main `@implementation`'s lists. *(categories)*

### 5.5 Class references and aliases

A class used as a receiver or value (`[Foo alloc]`, `[Foo class]`) is a load
of `._OBJC_REF_CLASS_Foo`:

- `Foo` defined in this module: the reference is defined here, in
  `__objc_class_refs`.
- `Foo` from another module: `._OBJC_REF_CLASS_Foo` is undefined; the module
  that defines `Foo` provides it.
- `Foo` declared `__attribute__((weak_import))`: a local
  `._OBJC_WEAK_REF_CLASS_Foo`, not in any section, pointing at the weak
  undefined `._OBJC_CLASS_Foo`.
- `@class Foo` alone emits nothing.

*(class_refs)*

`@compatibility_alias Crate Box` emits `.objc_class_aliasCrate =
{"Crate", &._OBJC_REF_CLASS_Box}` in `__objc_class_aliases`. Sends to
`Crate` use `Box`'s reference directly. *(class_alias)*

### 5.6 Selectors

![A selector is the address of a `{name, types}` pair. Call sites and
method lists use that address.](figures/selector.svg)

Every selector the module uses is a pair `{const char *name; const char
*types}` in `__objc_selectors`, `linkonce_odr hidden` in a comdat, so
identical ones in different modules merge at link time:

- **typed**: `.objc_selector_NAME_TYPES`, when the compiler knows the
  method's types, for sends and method lists.
- **untyped**: `.objc_selector_NAME_`, `types` null, for `@selector(…)`,
  `[super …]`, and the fast enumeration send.

The name strings are `.objc_sel_name_NAME` and the type strings
`.objc_sel_types_TYPES`. A `SEL` is the address of a pair; `@selector(a) ==
s` compares addresses. *(selectors, msg_send)*

The types of a typed selector start with the return type, so the selector
of a send tells whether a result is expected: `add:` is `v24@0:8q16`, the
setter of `o.count = 2` is `setCount:` with the same types, a `oneway
void` method is `Vv24@0:8q16`, and the getter `total` is `q16@0:8`. A send
through `id` takes its types from a visible declaration of the selector
and gives the same typed selector. *(questions)*

### 5.7 Constant strings

`@"…"` has three forms. *(literals)*

| String | Representation |
|:--|:--|
| ASCII, at most 8 characters (64-bit targets) | a tagged pointer constant, no object |
| other ASCII | object `.objc_str_TEXT`, `linkonce_odr hidden`, merged across modules |
| not ASCII | private object `.objc_string`, data in UTF-16 |

Tagged constant: bits 0–2 are 4, bits 3–6 the length, and the characters 7
bits each from bit 57 down. `@"hi"` is `0xd1a4000000000014`.

The object, in `__objc_constant_string`:

```c
struct {
    Class isa;          // ._OBJC_CLASS_NSConstantString (undefined)
    uint32_t flags;     // 0 ASCII, 2 UTF-16
    uint32_t length;    // characters (UTF-16 code units)
    uint32_t size;      // bytes of data
    uint32_t hash;      // 0
    const char *data;   // NUL-terminated
};
```

`-fconstant-string-class=MyString` changes only the class symbol, to
`._OBJC_CLASS_MyString`. *(literals_string_class)*

### 5.8 Type encodings

The compiler puts type encodings in selectors, method lists, ivar lists,
properties and block descriptors; `@encode` gives the same strings.
*(encodings)*

| Type | Code | Type | Code |
|:--|:--|:--|:--|
| `char`, `unsigned char` | `c` `C` | `id`, `Class`, `SEL` | `@` `#` `:` |
| `short`, `unsigned short` | `s` `S` | `Enc *` (in ivars, properties) | `@"Enc"` |
| `int`, `unsigned` | `i` `I` | `char *`, `void *` | `*` `^v` |
| `long`, `long long` (LP64) | `q` `q` | `const int *` | `r^i` |
| `unsigned long` | `Q` | `struct Point` | `{Point=dd}` |
| `float`, `double` | `f` `d` | `union U` | `(U=if)` |
| `long double` | `D` | `int[4]` | `[4i]` |
| `_Bool`, `void` | `B` `v` | block | `@?`; in ivars and method types `@?<v@?>` |
| `_Complex double` | `jd` | bitfield `unsigned a:3` | `b0I3` (offset, type, width) |
| `__int128` | `t` | | |

A method type is the return type, the total argument size, then each
argument with its offset: `i20@0:8i16` is `-(int)m:(int)a`. Method
qualifiers prefix their argument: `V` oneway, `N` inout, `n` in, `o` out,
`O` bycopy, `R` byref.

Property attributes: `T` and the type, then `R` readonly, `C` copy, `&`
strong or retain, `W` weak, `N` nonatomic, `G`/`S` custom getter/setter,
`D` dynamic, `V` and the ivar. For example `T@,&,N,V_nonatomicStrong`,
`TB,GisOn,Sturn:,V_on`, `T@,R,C,N,Gg`. *(properties, encodings)*

## 6. Message sending

![The three shapes of a send.](figures/dispatch.svg)

Every `[receiver sel…]` that is not to `super` and not to a direct method
is one of the forms below. The receiver is evaluated by the program; for a
class it is a load of `._OBJC_REF_CLASS_X`. The selector is the address of a
typed selector; the send the compiler makes for `for…in` uses an untyped
one.

### 6.1 `objc_msgSend` (aarch64, x86_64)

```c
id objc_msgSend(id self, SEL op, ...);      // called with the method's own signature
void objc_msgSend_stret(void *ret, id self, SEL op, ...);
long double objc_msgSend_fpret(id self, SEL op, ...);   // x86_64 only
```

The call has the method's argument and return types, as if it called the
method itself: `objc_msgSend` must reach the method without touching the
arguments. *(msg_send)*

| Return type | Function, aarch64 | Function, x86_64 |
|:--|:--|:--|
| void, integers, pointers, `float`, `double` | `objc_msgSend` | `objc_msgSend` |
| `long double` | `objc_msgSend` (fp128 in registers) | `objc_msgSend_fpret` |
| struct in registers (`{int, int}`) | `objc_msgSend` | `objc_msgSend` |
| struct in memory (`{long ×5}`) | `objc_msgSend_stret`, result address in `x8` | `objc_msgSend_stret`, result address first |

Variadic methods are called through `objc_msgSend` as a variadic call.
Before a send that returns a struct, the compiler tests the receiver: if
nil, it zeroes the result with `memset` and skips the call. It does not do
so for other return types; a nil receiver of those reaches `objc_msgSend`.
*(msg_send, msg_send_x86_64)*

### 6.2 `objc_msg_lookup_sender` (other targets)

On targets where Clang has no `objc_msgSend` for GNUstep (riscv64 here),
every send is a lookup and a call:

```c
struct objc_slot *objc_msg_lookup_sender(id *receiver, SEL op, id sender);
```

`receiver` is the address of a stack copy of the receiver; after the call
the code reloads the receiver from it (volatile load), so the runtime may
replace it. `sender` is `self` in a method and null elsewhere. The result is
a slot `{ptr, ptr, ptr, i32, IMP}`; the code calls field 4 with the receiver,
the selector and the arguments. *(msg_lookup_riscv64)*

### 6.3 `super`

```c
struct objc_super { id receiver; Class class; };
IMP objc_msg_lookup_super(struct objc_super *, SEL op);
```

`[super m]` builds an `objc_super` on the stack and calls the returned IMP
with `self`. The class field is:

- in an instance method: the superclass, loaded from `._OBJC_REF_CLASS_Super`;
- in a class method: the superclass's `isa`, a load through the loaded
  superclass.

The selector is untyped. This form is used on every target. *(super,
super_riscv64)*

### 6.4 Direct methods

`objc_direct` and `objc_direct_members` are reported as not implemented for
this runtime; methods marked `objc_direct` are still sent with
`objc_msgSend`. But a method declared in an `objc_direct_members`
extension becomes a hidden function `_i_Class__sel(self)`, without `_cmd`,
that returns zero for a nil `self`, and calls of it are direct calls. It is
not in any method list. *(direct_methods)*

### 6.5 Syntax that becomes sends

| Syntax | Messages |
|:-------|:------------------|
| `o.p`, `o.p = v`, `o.p += 1` | `p`, `setP:` (getter, setter) |
| `@42`, `@'c'`, `@YES`, `@1.5` | `+[NSNumber numberWithInt:]` etc. by type: `Char` (`UnsignedChar` where char is unsigned), `Int`, `UnsignedInt`, `Long`, `UnsignedLong`, `LongLong`, `UnsignedLongLong`, `Float`, `Double`, `Bool` |
| `@(cstring)` | `+[NSString stringWithUTF8String:]` |
| `@(struct)` (`objc_boxable`) | `+[NSValue valueWithBytes:objCType:]` |
| `@[a, b]` | `+[NSArray arrayWithObjects:count:]`, objects in a stack array |
| `@{k: v}` | `+[NSDictionary dictionaryWithObjects:forKeys:count:]` |
| `a[i]`, `a[i] = o` | `objectAtIndexedSubscript:`, `setObject:atIndexedSubscript:` |
| `m[k]`, `m[k] = o` | `objectForKeyedSubscript:`, `setObject:forKeyedSubscript:` |
| `for (x in c)` | `countByEnumeratingWithState:objects:count:` (§12) |

The classes `NSNumber`, `NSString`, `NSValue`, `NSArray`, `NSDictionary` are
referenced as `._OBJC_REF_CLASS_NSNumber` and so on: the compiler requires
their declarations with these methods, and a module that defines them.
*(dot_syntax, literals, subscripting)*

## 7. Memory management

### 7.1 Manual reference counting

Without ARC, `retain`, `release`, `autorelease` and `dealloc` are plain
messages, and `[super dealloc]` is an ordinary super send. The compiler
calls no reference counting function. *(mrr)*

### 7.2 ARC

With `-fobjc-arc` the compiler calls these functions; at `-O0` it uses
`objc_storeStrong` for most local stores. *(arc_basic, arc_qualifiers,
alloc_init, blocks_arc)*

| Function | Used for |
|:--|:--|
| `id objc_retain(id)` | taking ownership: copying a strong value, `__bridge_retained`, an `ns_consumed` argument, self of an `init` |
| `void objc_release(id)` | dropping ownership at end of scope |
| `void objc_storeStrong(id *p, id v)` | strong store: retains v, releases the old `*p`; `objc_storeStrong(p, nil)` ends a strong variable |
| `id objc_autorelease(id)` | storing to an `__autoreleasing` out-parameter |
| `id objc_autoreleaseReturnValue(id)` | returning an owned value from a method or function that returns `+0` |
| `id objc_retainAutoreleasedReturnValue(id)` | taking ownership of a `+0` result right after the call |
| `id objc_retainAutoreleaseReturnValue(id)` | retain and return `+0`, made by the optimizer (`-O2`) from a retain and an autoreleaseReturnValue |
| `id objc_retainAutorelease(id)` | `@throw` under `-fobjc-arc-exceptions` |
| `id objc_retainBlock(id)` | copying a block to a strong variable or a return value |

Method families decide what a call returns. `alloc`, `new`, `copy`,
`mutableCopy`, `init`, by name or by `ns_returns_retained`, return `+1`: no
call follows them. Every other send, and `ns_returns_not_retained`, returns
`+0`: `objc_retainAutoreleasedReturnValue` follows. For an `ns_consumed`
argument the caller retains the argument before the send and releases it
after (marked `clang.imprecise_release`); for `ns_consumes_self` it retains
the receiver before the send and does not release it. The compiler never calls `objc_alloc`, `objc_alloc_init`,
`objc_opt_new`, `objc_opt_class`, or `objc_opt_self` for this runtime.
*(alloc_init)*

![An autoreleased return: the marker between the call and
`objc_retainAutoreleasedReturnValue`.](figures/arc_return.svg)

Between a call and the following `objc_retainAutoreleasedReturnValue` the
compiler places the marker instruction `mov x29, x29` (inline assembly,
`mov fp, fp`). At `-O2` the pair is a call with the
`clang.arc.attachedcall` bundle; the machine code is the same: call, marker,
`objc_retainAutoreleasedReturnValue`. *(arc_basic, arc_basic_O2)*

C structs with strong fields get compiler-written copy and destroy helpers
(`__copy_constructor_8_8_s0_s8`, `__destructor_8_s0_s8`) that call the same
functions. *(arc_qualifiers)*

### 7.3 Weak references

```c
id   objc_initWeak(id *p, id v);       // a new __weak variable
id   objc_storeWeak(id *p, id v);      // assignment
id   objc_loadWeakRetained(id *p);     // read, under ARC: +1, released after use
id   objc_loadWeak(id *p);             // read, without ARC (-fobjc-weak)
void objc_copyWeak(id *dst, id *src);  // init from another __weak
void objc_moveWeak(id *dst, id *src);  // __block __weak moved to the heap
void objc_destroyWeak(id *p);          // end of a __weak variable
```

`__weak` locals, ivars, struct fields, block captures and `__block`
variables use them. A block that captures a weak variable copies it with
`objc_copyWeak` and destroys it with `objc_destroyWeak` in its helpers; a
`__block __weak` byref moves it with `objc_moveWeak`. `-fobjc-weak` without
ARC uses the same functions, with `objc_loadWeak` for reads. *(arc_weak,
weak_mrr)*

### 7.4 Autorelease pools

```c
void *objc_autoreleasePoolPush(void);
void  objc_autoreleasePoolPop(void *);
```

`@autoreleasepool { … }` is a push, the body, and a pop of the pushed value
on every normal exit, including `return`. The same calls are made with and
without ARC. *(autoreleasepool, autoreleasepool_mrr)*

An exception that passes through the block does not pop: the function gets
no landing pad for the pool, with ARC, without it, and with
`-fobjc-arc-exceptions` alike. `@synchronized` in the same position does
call `objc_sync_exit` from a cleanup (§10). Inside a `@try`, the pop itself
is an `invoke`: an exception thrown by `objc_autoreleasePoolPop` reaches
the handlers. *(pool_unwind, pool_unwind_arc, pool_unwind_arc_exceptions)*

### 7.5 dealloc and `.cxx_destruct`

Under ARC the compiler adds to a class with strong or weak ivars an instance
method `.cxx_destruct` (types `v16@0:8`). It ends each strong ivar with
`objc_storeStrong(&ivar, nil)` and each weak one with `objc_destroyWeak`;
`__unsafe_unretained` and scalar ivars are left alone. It is only an entry
in the method list: the class's `cxx_destruct` field stays null, and nothing
calls it. A user `-dealloc` under ARC ends with a super send of `dealloc`
that the compiler adds. *(arc_dealloc)*

In Objective-C++, ivars with C++ constructors or destructors give
`.cxx_construct` (types `@16@0:8`, returns self) and `.cxx_destruct`, also
as method list entries only. *(objcxx)*

## 8. Properties

`@synthesize` writes accessors that read or write the ivar directly, or call
a runtime function, by the property's attributes. *(properties,
properties_arc)*

```c
id   objc_getProperty(id self, SEL _cmd, ptrdiff_t offset, BOOL atomic);
void objc_setProperty_atomic(id self, SEL _cmd, id v, ptrdiff_t offset);
void objc_setProperty_nonatomic(id self, SEL _cmd, id v, ptrdiff_t offset);
void objc_setProperty_atomic_copy(id self, SEL _cmd, id v, ptrdiff_t offset);
void objc_setProperty_nonatomic_copy(id self, SEL _cmd, id v, ptrdiff_t offset);
void objc_getPropertyStruct(void *dst, const void *ivar, ptrdiff_t size, BOOL atomic, BOOL strong);
void objc_setPropertyStruct(void *ivar, const void *src, ptrdiff_t size, BOOL atomic, BOOL strong);
```

`offset` is the value of the ivar's offset variable. `atomic` is always true
in the calls seen; `strong` is false for the structs seen.

In the table the `objc_` prefix of the functions is left out.

| Property | Getter | Setter, MRR | Setter, ARC |
|:---------|:----------|:----------|:--------|
| scalar (`int`, `double`, `_Bool`) | atomic or plain load | store | store |
| object, `assign`, `unsafe_unretained` | load | store | store |
| object, atomic `strong`, `retain` | `getProperty` | `setProperty_atomic` | `setProperty_atomic` |
| object, nonatomic `strong` | load | `setProperty_nonatomic` | `storeStrong` |
| object, atomic `copy` | `getProperty` | `setProperty_atomic_copy` | same |
| object, nonatomic `copy` | load | `setProperty_nonatomic_copy` | same |
| object, `weak` (ARC only) | `loadWeakRetained`, `autoreleaseReturnValue` | — | `storeWeak` |
| object, `readonly` (ARC: strong) | `getProperty` | — | — |
| struct, atomic | `getPropertyStruct` | `setPropertyStruct` | same |
| struct, nonatomic | `memcpy` | `memcpy` | same |

`@dynamic` and class properties get no accessors. Custom getter and setter
names change only the selectors.

## 9. Exceptions

![An exception from `@throw` to an `@catch`.](figures/exceptions.svg)

```c
void objc_exception_throw(id);        // @throw e; also @throw; inside @catch
void objc_exception_rethrow(void *);  // end of @finally while unwinding
id   objc_begin_catch(void *);        // start of a handler: the exception object
void objc_end_catch(void);            // end of a handler
```

`__gnustep_objc_personality_v0` is referenced as the personality, never
called by the code.

Exceptions use the Itanium C++ ABI unwinder: functions with `@try`,
`@synchronized`, or cleanups have the personality
`__gnustep_objc_personality_v0`, and cleanups end with `_Unwind_Resume`.
*(exceptions)*

The landing pad's type infos in Objective-C:

| Handler | Type info |
|:--|:--|
| `@catch (Error *e)` | the C string `"Error"` (class name) |
| `@catch (id e)` | the C string `"@id"` |
| `@catch (...)`, `@finally` | null (catch all) |

The handler is chosen by `llvm.eh.typeid.for`, in source order: `Other`
before `Error` before `id`. Each handler runs between `objc_begin_catch`
and `objc_end_catch`. `@throw;` in a handler is `objc_exception_throw` of
the caught object. A `@finally` without a matching handler catches all,
runs, and calls `objc_exception_rethrow`. If `objc_end_catch` itself unwinds
during cleanup, the code calls `abort`.

Under ARC with `-fobjc-arc-exceptions`, the thrown object first goes through
`objc_retainAutorelease`, and handlers retain the caught object.
*(exceptions_arc)*

Objective-C++ uses C++ machinery throughout: personality
`__gnustep_objcxx_personality_v0`, `@throw` is still `objc_exception_throw`,
C++ `throw` is `__cxa_allocate_exception`/`__cxa_throw`, handlers use
`__cxa_begin_catch`/`__cxa_end_catch`, and termination is
`std::terminate`. Type infos are real C++ type infos:

| Handler | Type info |
|:----------|:----------|
| `catch (Holder *)`, `@catch (Holder *)` | `__objc_eh_typeinfo_Holder`, `linkonce_odr` |
| `@catch (id)` | `__objc_id_type_info` (undefined) |
| `catch (int)` | `_ZTIi` (C++ runtime) |

`__objc_eh_typeinfo_Holder` is `{vtable + 2 words, "Holder"}`, a C++ type
info whose vtable is the undefined
`_ZTVN7gnustep7libobjc22__objc_class_type_infoE`
(`gnustep::libobjc::__objc_class_type_info`). *(objcxx)*

## 10. `@synchronized`

```c
int objc_sync_enter(id);
int objc_sync_exit(id);
```

`@synchronized (lock) { … }` evaluates `lock` once, calls `objc_sync_enter`,
runs the body, and calls `objc_sync_exit` on every exit: normal, `return`,
and unwinding (a cleanup landing pad). The results are ignored.
*(synchronized)*

## 11. Blocks

![A block literal, its descriptor, and a `__block` variable's byref
structure.](figures/blocks.svg)

### 11.1 Block literals

A block literal is `{isa; i32 flags; i32 reserved; invoke; descriptor;
captures…}`, the captures from offset 32 (64-bit). `invoke` takes the block
as its first argument. A call `b(3)` loads `invoke` and calls it with `b`.

| Block | `isa` | flags |
|:--|:--|:--|
| captures nothing | `_NSConcreteGlobalBlock`, literal is a constant | `0x50000000`: global, has signature |
| captures only scalars | `_NSConcreteStackBlock`, literal on the stack | `0xC0000000`: signature, extended layout |
| captures objects, blocks, `__block` | `_NSConcreteStackBlock` | `0xC2000000`: also copy/dispose |

The descriptor `__block_descriptor_SIZE_…` (`linkonce_odr hidden`, shared)
is `{i64 reserved = 0; i64 size; [copy helper; dispose helper;] const char
*signature; layout = null}`. The helpers are present with flag `1<<25`. The
signature is a type encoding of the invoke function, such as `v8@?0`.
*(blocks_global, blocks_stack)*

### 11.2 Helpers

The copy helper `(dst, src)` and dispose helper `(src)` call, per capture:

```c
void _Block_object_assign(void *dst_field, const void *src_value, int flags);
void _Block_object_dispose(const void *value, int flags);
```

| flags | Capture |
|:--|:--|
| 3 | object, MRR |
| 7 | block |
| 8 | `__block` variable (byref) |
| 131 = 128 + 3 | object, from a byref's helpers |
| 135 = 128 + 7 | block, from a byref's helpers |

Under ARC, the helpers copy a captured object with `objc_storeStrong(dst,
src)` and destroy it with `objc_storeStrong(…, nil)`; a captured block is
still copied with `_Block_object_assign(…, 7)` but destroyed like an object.
Weak captures use `objc_copyWeak` and `objc_destroyWeak` (§7.3). `__block`
variables still use flag 8. Creating the block retains each captured
object with `objc_retain`.
*(blocks_stack_arc, blocks_byref_arc, arc_weak)*

### 11.3 `__block` variables

A `__block` variable is a byref structure on the stack: `{isa = null;
forwarding = itself; i32 flags; i32 size; [copy helper; dispose helper;]
variable}`. Every access goes through `forwarding`: `byref->forwarding->
variable`. At scope end the code calls `_Block_object_dispose(&byref, 8)`.

| Byref flags | Variable |
|:--|:--|
| `0x20000000` | scalar (layout 2, non-object) |
| `0x32000000` | strong object under ARC (layout 3, with helpers) |
| `0x42000000` | `__weak` object (layout 4, with helpers) |
| `0x52000000` | object or block without ARC (layout 5, unretained, with helpers) |

*(blocks_byref, blocks_byref_arc, arc_weak)*

### 11.4 Copying

The compiler never calls `_Block_copy` or `_Block_release` itself; a
program may (they are in [primitives.txt](../tests/primitives.txt) because a
case calls them). Under ARC, storing or returning a block calls
`objc_retainBlock`. *(blocks_stack, blocks_arc)*

## 12. Fast enumeration

`for (id x in c)` sends `countByEnumeratingWithState:objects:count:`
(untyped selector) with a zeroed 64-byte state (`memset`) and a stack buffer
of 16 objects:

```c
typedef struct {
    unsigned long state;
    id *itemsPtr;
    unsigned long *mutationsPtr;
    unsigned long extra[5];
} NSFastEnumerationState;
```

It loops while the send returns non-zero. Before each element it compares
`*mutationsPtr` with the value read after the first send; if they differ it
calls `objc_enumerationMutation(c)` and goes on. Under ARC the collection is
retained for the loop and released after; the elements are not retained.
*(fast_enum, fast_enum_arc)*

```c
void objc_enumerationMutation(id);
```

## 13. No footprint

These leave the output unchanged; the test `Abi.NoFootprint` checks that
[no_footprint.m](../tests/cases/no_footprint.m) and
[plain_footprint.m](../tests/cases/plain_footprint.m) give the same IR and
assembly.

- lightweight generics `Box<T>`, `__covariant`;
- nullability `nullable`, `nonnull`;
- `__kindof`, `instancetype`;
- `@class`;
- `@available(macOS …)` compiled for Linux: folded to true *(misc)*;
- `objc_runtime_name`, `objc_subclassing_restricted`, `objc_nonlazy_class`,
  class `visibility` *(misc)*.

## 14. Index

All the symbols a module may leave undefined, from
[tests/primitives.txt](../tests/primitives.txt). `*` is a class, protocol or
ivar name.

| Symbol | Kind | § | Case |
|:------------------------|:------------|:---|:---------|
| `__objc_load` | function | 4 | all |
| `__start___objc_SECTION`, `__stop___objc_SECTION` (8 sections) | linker | 4 | all |
| `._OBJC_CLASS_*` | class (superclass, string class, weak import) | 5.1 | super, literals |
| `._OBJC_REF_CLASS_*` | class reference from another module | 5.5 | msg_send |
| `._OBJC_PROTOCOL_*` | protocol not defined here | 5.3 | protocols |
| `__objc_ivar_offset_*` | ivar of a class from another module | 5.2 | ivars |
| `objc_msgSend` | dispatch | 6.1 | msg_send |
| `objc_msgSend_stret` | dispatch, struct in memory | 6.1 | msg_send |
| `objc_msgSend_fpret` | dispatch, x86_64 `long double` | 6.1 | msg_send_x86_64 |
| `objc_msg_lookup_sender` | dispatch, targets without msgSend | 6.2 | msg_lookup_riscv64 |
| `objc_msg_lookup_super` | super dispatch | 6.3 | super |
| `objc_getProperty` | property | 8 | properties |
| `objc_setProperty_atomic`, `_nonatomic`, `_atomic_copy`, `_nonatomic_copy` | property | 8 | properties |
| `objc_getPropertyStruct`, `objc_setPropertyStruct` | property | 8 | properties |
| `objc_retain`, `objc_release`, `objc_storeStrong` | ARC | 7.2 | arc_basic |
| `objc_autorelease`, `objc_retainAutorelease` | ARC | 7.2 | arc_qualifiers, exceptions_arc |
| `objc_autoreleaseReturnValue`, `objc_retainAutoreleasedReturnValue` | ARC | 7.2 | arc_basic |
| `objc_retainAutoreleaseReturnValue` | ARC, `-O2` | 7.2 | arc_basic_O2 |
| `objc_retainBlock` | ARC | 7.2 | blocks_arc |
| `objc_initWeak`, `objc_storeWeak`, `objc_destroyWeak` | weak | 7.3 | arc_weak |
| `objc_loadWeakRetained`, `objc_loadWeak` | weak | 7.3 | arc_weak, weak_mrr |
| `objc_copyWeak`, `objc_moveWeak` | weak | 7.3 | arc_weak |
| `objc_autoreleasePoolPush`, `objc_autoreleasePoolPop` | pool | 7.4 | autoreleasepool |
| `objc_exception_throw`, `objc_exception_rethrow` | exceptions | 9 | exceptions |
| `objc_begin_catch`, `objc_end_catch` | exceptions | 9 | exceptions |
| `__gnustep_objc_personality_v0` | exceptions | 9 | exceptions |
| `__gnustep_objcxx_personality_v0`, `__objc_id_type_info`, `_ZTVN7gnustep7libobjc22__objc_class_type_infoE` | exceptions, ObjC++ | 9 | objcxx |
| `objc_sync_enter`, `objc_sync_exit` | lock | 10 | synchronized |
| `objc_enumerationMutation` | fast enumeration | 12 | fast_enum |
| `_NSConcreteGlobalBlock`, `_NSConcreteStackBlock` | blocks | 11.1 | blocks_global, blocks_stack |
| `_Block_object_assign`, `_Block_object_dispose` | blocks | 11.2 | blocks_stack |
| `_Block_copy`, `_Block_release` | blocks, called by programs | 11.4 | blocks_stack |
| `_Unwind_Resume`, `abort`, `memset` | C support | 6.1, 9, 12 | exceptions, msg_send |
| `__cxa_allocate_exception`, `__cxa_throw`, `__cxa_begin_catch`, `__cxa_end_catch`, `_ZSt9terminatev`, `_ZTIi` | C++ support | 9 | objcxx |

Not emitted by this compiler for this runtime, though other Objective-C
runtimes have them: `objc_msg_lookup` (plain), `objc_alloc`,
`objc_alloc_init`, `objc_opt_*`, `objc_copyStruct`,
`objc_unsafeClaimAutoreleasedReturnValue`.
