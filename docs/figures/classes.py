"""What the compiler emits for @implementation Child : Root, Root being
in another module: the class and its metaclass, as far as their isa and
super_class fields are set at compile time."""

from svg import Figure, GREY, BLUEF, BLUE_LINE, PURPLE, PURPLE_LINE, GREYF, GREY_LINE, RED

f = Figure(700, 330)


def obj(x, y, title, isa, sup, name, info, fill=BLUEF, line=BLUE_LINE):
    return f.record(x, y, 160, title, [("isa", isa), ("super_class", sup), ("name", name),
                                        ("version", "0"), ("info", info)],
                    fill=fill, stroke=line)


m1 = obj(40, 40, "._OBJC_CLASS_Child", "", "", '"Child"', "0")
m2 = obj(40, 200, "._OBJC_METACLASS_Child", "null", "null", '"Child"', "1 (meta)",
         PURPLE, PURPLE_LINE)
f.box(430, 30, 250, 55, ["._OBJC_CLASS_Root", "undefined: another module"], GREYF, GREY_LINE,
      mono=False, dash="4 3")
f.elbow([(40, m1[0]), (20, m1[0]), (20, m2[0]), (40, m2[0])], width=1.3)
f.arrow(200, m1[1], 430, 70, width=1.3)
f.lines(330, 150, ["The metaclass's isa and super_class", "are null in the object file.",
                   "The class's super_class points at the", "superclass symbol (null for a",
                   "root class)."], fill=RED, anchor="start")
f.write()
