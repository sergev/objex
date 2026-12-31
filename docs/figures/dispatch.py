"""The three shapes of a message send: objc_msgSend called in place of the
method; objc_msg_lookup_sender returning a slot whose IMP is then called;
objc_msg_lookup_super returning the IMP for an objc_super."""

from svg import Figure, GREY, GREEN, GREEN_LINE, PURPLE, PURPLE_LINE, YELLOW, YELLOW_LINE

f = Figure(760, 330)
W = 240


def column(x, title, steps):
    f.text(x + W / 2, 22, title, 15.5, weight="bold")
    y = 36
    for i, (kind, lines) in enumerate(steps):
        fill, line = {"code": (GREEN, GREEN_LINE), "rt": (PURPLE, PURPLE_LINE),
                      "m": (YELLOW, YELLOW_LINE)}[kind]
        h = 16 + 17 * len(lines)
        f.box(x, y, W, h, lines, fill, line, mono=True)
        if i:
            f.arrow(x + W / 2, y - 20, x + W / 2, y, width=1.2)
        y += h + 20


column(10, "objc_msgSend", [
    ("code", ["objc_msgSend(self,", "  &sel, args...)"]),
    ("rt", ["objc_msgSend:", "finds the IMP,", "jumps to it"]),
    ("m", ["method(self, _cmd,", "  args...)", "returns to caller"]),
])
column(260, "objc_msg_lookup_sender", [
    ("code", ["slot = lookup_sender(", "  &receiver, &sel,", "  sender)"]),
    ("rt", ["returns a slot:", "{ptr, ptr, ptr,", " i32, IMP}"]),
    ("code", ["imp = slot->field4", "imp(receiver, &sel,", "    args...)"]),
])
column(510, "[super m]", [
    ("code", ["s = {self, cls}", "imp = lookup_super(", "  &s, &sel)"]),
    ("rt", ["returns the IMP", "of m, found", "from cls"]),
    ("code", ["imp(self, &sel,", "    args...)"]),
])
f.text(380, 318, "aarch64, x86_64: objc_msgSend.  riscv64: lookup_sender.  All: lookup_super.",
       fill=GREY)
f.write()
