"""Access to an ivar: the code loads the ivar's offset variable and adds
it to self. The ivar list of the class points at the same variable."""

from svg import Figure, GREY, BLUEF, BLUE_LINE, GREEN, GREEN_LINE, YELLOW, YELLOW_LINE, RED

f = Figure(700, 290)
f.box(10, 20, 300, 90, ["self->x = 1", "", "load @__objc_ivar_offset_Foo.x.i",
                        "store 1 at self + offset"], GREEN, GREEN_LINE, mono=True)
f.box(380, 40, 250, 50, ["__objc_ivar_offset_Foo.x.i", "i32"], YELLOW, YELLOW_LINE, mono=True)
f.record(380, 160, 250, "ivar list of Foo, entry x",
         [('name   "x"', ""), ('type   "i"', ""), ("offset → variable", ""),
          ("size 4, flags", "")], row=24)
f.arrow(310, 65, 380, 65, width=1.3)
f.text(345, 57, "reads", fill=GREY)
f.elbow([(630, 232), (660, 232), (660, 65), (630, 65)], stroke=GREY, width=1.2)
f.lines(10, 150, ["The name holds class, ivar and", "type: a mismatch fails to link."],
        fill=RED, anchor="start")
f.lines(10, 205, ["Defined in the class's module;", "undefined in other modules", "that use the ivar."],
        fill=GREY, anchor="start")
f.write()
