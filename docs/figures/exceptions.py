"""An exception from @throw to an @catch: objc_exception_throw unwinds;
the personality matches the landing pad's type infos; the handler runs
between objc_begin_catch and objc_end_catch."""

from svg import Figure, GREY, GREEN, GREEN_LINE, PURPLE, PURPLE_LINE

f = Figure(760, 300)
steps = [
    ("code", 20, 10, ["@throw e:", "objc_exception_", "  throw(e)"]),
    ("rt", 270, 10, ["unwinder calls", "__gnustep_objc_", "  personality_v0"]),
    ("code", 520, 10, ["landingpad catch", '"Other" "Error"', '"@id" null']),
    ("code", 520, 120, ["select handler", "by type info", "(eh.typeid.for)"]),
    ("rt", 270, 120, ["objc_begin_catch", "handler body", "objc_end_catch"]),
]
W, H = 220, 80
prev = None
for kind, x, y, lines in steps:
    fill, line = (GREEN, GREEN_LINE) if kind == "code" else (PURPLE, PURPLE_LINE)
    f.box(x, y, W, H, lines, fill, line, mono=True)
    if prev:
        px, py = prev
        if py == y:
            f.arrow(px + W if x > px else px, y + H / 2, x if x > px else x + W, y + H / 2,
                    width=1.3)
        else:
            f.arrow(x + W / 2, py + H, x + W / 2, y, width=1.3)
    prev = (x, y)
f.lines(20, 230, ['Type infos: the class name as a C string; "@id" for @catch (id);',
                  "null for @catch (...) and @finally. Cleanups end in _Unwind_Resume.",
                  "Objective-C++ uses C++ type infos and __gnustep_objcxx_personality_v0."],
        anchor="start")
f.write()
