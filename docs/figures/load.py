"""Loading: the .init_array entry calls .objcv2_load_function, which passes
.objc_init to __objc_load. .objc_init holds a version and the start and
stop of each of the eight metadata sections."""

from svg import Figure, GREY, BLUEF, BLUE_LINE, YELLOW, YELLOW_LINE, PURPLE, PURPLE_LINE

f = Figure(760, 470)
f.box(10, 40, 200, 50, [".init_array", ".objc_ctor"], YELLOW, YELLOW_LINE, mono=True)
f.box(10, 130, 200, 40, [".objcv2_load_function"], YELLOW, YELLOW_LINE, mono=True)
f.box(10, 210, 200, 50, ["__objc_load(", "  &.objc_init)"], PURPLE, PURPLE_LINE, mono=True)
f.arrow(110, 90, 110, 130, width=1.3)
f.arrow(110, 170, 110, 210, width=1.3)

secs = ["selectors", "classes", "class_refs", "cats", "protocols", "protocol_refs",
        "class_aliases", "constant_string"]
fields = [("i64 version = 0", "")]
for s in secs:
    fields.append((f"__start___objc_{s}", ""))
    fields.append((f"__stop___objc_{s}", ""))
X, ROW = 250, 24
mids = f.record(X, 40, 290, ".objc_init", fields, row=ROW)
f.elbow([(210, 235), (230, 235), (230, 52), (X, 52)], width=1.3)
R0 = X + 290

for i, s in enumerate(secs):
    y = 40 + ROW + i * 2 * ROW
    f.rect(590, y + 3, 165, 2 * ROW - 6, fill=BLUEF, stroke=BLUE_LINE, r=2)
    f.text(672, y + ROW + 5, s, mono=True)
    f.line(R0, mids[1 + 2 * i], 590, y + 5, stroke=GREY)
    f.line(R0, mids[2 + 2 * i], 590, y + 2 * ROW - 5, stroke=GREY)
f.text(672, 30, "sections __objc_…", fill=GREY)
f.lines(10, 310, ["Each section: an array", "of entries; a section", "with no entries gets", "one null entry."],
        fill=GREY, anchor="start")
f.write()
