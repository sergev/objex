"""The 17 fields of a class (and metaclass) structure, their offsets on a
64-bit target, and the lists they point to."""

from svg import Figure, GREY, BLUEF, BLUE_LINE, GREEN, GREEN_LINE

FIELDS = [
    ("isa", "metaclass / null"),
    ("super_class", "superclass / null"),
    ("name", "C string"),
    ("version", "0"),
    ("info", "0 class, 1 metaclass"),
    ("instance_size", "−(own ivars) / 0"),
    ("ivars", ""),
    ("methods", ""),
    ("dtable", "null"),
    ("cxx_construct", "null"),
    ("cxx_destruct", "null"),
    ("subclass_list", "null"),
    ("sibling_class", "null"),
    ("protocols", ""),
    ("extra_data", "null"),
    ("abi_version", "0"),
    ("properties", ""),
]

f = Figure(760, 500)
x, y, row = 40, 30, 26
for i in range(len(FIELDS)):
    f.text(x - 6, y + i * row + 17, str(i * 8), anchor="end", fill=GREY)
mids = f.record(x, y, 135, "struct objc_class", FIELDS, row=row)

lists = [
    (6, "ivar list", ["i32 count", "i64 size = 32", "{name, type, &offset,", " size, flags}[]"]),
    (7, "method list", ["next = null", "i32 count", "i64 size = 24", "{imp, sel, types}[]"]),
    (13, "protocol list", ["next = null", "i64 count", "protocols[]"]),
    (16, "property list", ["i32 count", "i32 size = 40", "next = null",
                           "{name, attrs, type,", " getter, setter}[]"]),
]
lx, ly = 535, 14
for idx, title, rows in lists:
    h = 17 * len(rows) + 8
    f.rect(lx, ly + 14, 215, h, fill=GREEN, stroke=GREEN_LINE, width=1.2, r=2)
    f.text(lx, ly + 9, title + " (or null)", anchor="start", weight="bold")
    for j, r in enumerate(rows):
        f.text(lx + 8, ly + 31 + j * 17, r, anchor="start", mono=True)
    f.elbow([(x + 135, mids[idx]), (lx - 20, mids[idx]),
             (lx - 20, ly + 14 + h / 2), (lx, ly + 14 + h / 2)], stroke=GREY)
    ly += h + 26
f.write()
