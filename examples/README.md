# Examples

Three small programs from the domains objex is meant for. Each prints a
short trace of what it does. Its methods print when they run, so the
trace also shows the work that was not done.

| Program | What it models | What it shows |
|:--|:--|:--|
| [spreadsheet.m](spreadsheet.m) | cells holding numbers or formulas | a cell's value is a question; an edit works out again only the cells that depend on it, and stops where a value comes out as it was (§6); a keeper as the screen (§10); several edits in one moment (§8); a what-if in a world (§12); undo and redo |
| [typecheck.m](typecheck.m) | a type checker and an evaluator over a syntax tree | categories add questions to classes that hold state only (§13); an edit that keeps a node's type checks nothing above it, though its value is worked out again; a type error is the answer of a question, and is thrown again until the tree changes (§9) |
| [budget.m](budget.m) | accounts, bills, and a planner for which bills to pay | a payment that fails half way never happened, alone or in a moment (§9); a planner that tries payments in worlds of its own is a question, and its answer is remembered (§12); a plan carried out in a world and committed as one moment |

Section numbers point into [docs/Semantics.md](../docs/Semantics.md).

`make all` builds them into `build/examples/`. On an arm64 Mac, run one
with:

```
build/host/objex-host build/examples/spreadsheet
```

In a build with `-DOBJEX_RUN_VM=ON`, or on a host that is neither an
arm64 Mac nor aarch64 Linux:

```
tests/run/vm/run.sh build/tests/run/vmlinuz-virt build/tests/run/init \
    tests/run/vm/mkcpio.py build/examples/spreadsheet
```

They are not tests: their output is not checked.
