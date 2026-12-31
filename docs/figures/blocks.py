"""A block literal, its descriptor, and a __block variable's byref
structure, as the compiler lays them out on a 64-bit target."""

from svg import Figure, GREY, BLUEF, BLUE_LINE

f = Figure(760, 470)
lit = f.record(30, 30, 175, "block literal", [
    ("isa", "_NSConcrete…Block"),
    ("i32 flags", ""),
    ("i32 reserved", "0"),
    ("invoke", "fn(block, args…)"),
    ("descriptor", ""),
    ("captures…", "from offset 32"),
], row=24)
desc = f.record(30, 225, 175, "descriptor", [
    ("i64 reserved", "0"),
    ("i64 size", "of the literal"),
    ("copy helper", "if flag 1<<25"),
    ("dispose helper", "if flag 1<<25"),
    ("signature", "type encoding"),
    ("layout", "null"),
], row=24)
f.elbow([(30, lit[4]), (14, lit[4]), (14, desc[0]), (30, desc[0])], stroke=GREY, width=1.2)

X = 440
byref = f.record(X, 30, 160, "__block byref", [
    ("isa", "null"),
    ("forwarding", "→ itself"),
    ("i32 flags", ""),
    ("i32 size", ""),
    ("copy helper", "if 1<<25"),
    ("dispose helper", "if 1<<25"),
    ("variable", ""),
], row=24)
f.elbow([(X, byref[1]), (X - 16, byref[1]), (X - 16, byref[0]), (X, byref[0])],
        stroke=GREY, width=1.2)
f.lines(X - 16, 235, ["Access:", "byref->forwarding->variable"], anchor="start")
f.lines(X - 16, 290, ["Block flags: 1<<25 copy/dispose,", "1<<28 global, 1<<30 signature,",
                      "1<<31 extended layout.", "",
                      "Byref flags: 1<<25 copy/dispose;", "bits 28-31 layout: 2 non-object,",
                      "3 strong, 4 weak, 5 unretained."], fill=GREY, anchor="start")
f.write()
