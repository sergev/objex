"""An autoreleased return under ARC: the callee ends with
objc_autoreleaseReturnValue; the caller, right after the call, executes
the marker instruction and calls objc_retainAutoreleasedReturnValue."""

from svg import Figure, GREY, GREEN, GREEN_LINE, PURPLE, PURPLE_LINE, RED

f = Figure(700, 230)
f.box(10, 20, 340, 120, ["caller", "bl  objc_msgSend", "mov x29, x29   // marker",
                         "bl  objc_retainAutoreleased…", "…, then objc_release"],
      GREEN, GREEN_LINE, mono=True, bold=True)
f.box(430, 20, 260, 120, ["callee (method)", "t = … (+1)", "return objc_autorelease",
                          "  ReturnValue(t)"],
      PURPLE, PURPLE_LINE, mono=True, bold=True)
f.arrow(350, 55, 430, 55, width=1.2)
f.text(390, 47, "call", fill=GREY)
f.arrow(430, 110, 350, 110, width=1.2)
f.text(390, 102, "return", fill=GREY)
f.lines(10, 175, ["The compiler emits the marker as inline assembly (mov fp, fp).",
                  "It only places it; what it means is up to the runtime."], anchor="start")
f.write()
