"""A selector is the address of a {name, types} pair in __objc_selectors.
Call sites pass that address as _cmd; method lists point at it."""

from svg import Figure, GREY, BLUEF, BLUE_LINE, GREEN, GREEN_LINE

f = Figure(700, 250)
f.box(10, 20, 270, 60, ["objc_msgSend(o,", "  &.objc_selector_m:_…)"], GREEN, GREEN_LINE,
      mono=True)
f.box(10, 130, 270, 60, ["method list entry", "{imp, &selector, types}"], GREEN, GREEN_LINE,
      mono=True)
f.record(360, 70, 140, ".objc_selector_m:_i20\\1:8i16",
         [("name", '→ "m:"'), ("types", '→ "i20@0:8i16"')], row=26)
f.lines(360, 160, ["section __objc_selectors,", "linkonce_odr hidden, comdat;",
                   "untyped form: types = null;", "in symbol names @ is \\1"], fill=GREY,
        anchor="start")
f.arrow(280, 50, 360, 80, width=1.2)
f.arrow(280, 160, 360, 90, width=1.2)
f.write()
