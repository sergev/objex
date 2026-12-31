"""The runtime boundary: what a compiled module takes from outside. Code
calls runtime functions and refers to data defined elsewhere; metadata in
named sections is handed to the runtime by __objc_load, the sections' bounds
coming from the linker."""

from svg import (Figure, GREY, BLUEF, BLUE_LINE, GREEN, GREEN_LINE, YELLOW, YELLOW_LINE,
                 PURPLE, PURPLE_LINE, GREYF, GREY_LINE)

f = Figure(760, 470)
L, R, W = 30, 450, 280
f.rect(L - 15, 32, W + 30, 425, fill=GREYF, stroke=GREY_LINE, width=1.3, r=4)
f.text(L + W / 2, 24, "compiled module (.o)", 16, weight="bold")
f.box(L, 50, W, 75, ["code", "message sends, ARC operations,", "@try, @synchronized, blocks"],
      GREEN, GREEN_LINE, bold=True)
f.box(L, 145, W, 175, ["metadata sections", "__objc_selectors", "__objc_classes  __objc_class_refs",
                       "__objc_cats  __objc_protocols", "__objc_protocol_refs",
                       "__objc_class_aliases", "__objc_constant_string"],
      BLUEF, BLUE_LINE, bold=True)
f.box(L, 370, W, 65, [".init_array: .objc_ctor", "→ .objcv2_load_function"],
      YELLOW, YELLOW_LINE, mono=True)

f.rect(R - 15, 32, W + 30, 425, fill=GREYF, stroke=GREY_LINE, width=1.3, r=4)
f.text(R + W / 2, 24, "runtime and other modules", 16, weight="bold")
f.box(R, 50, W, 145, ["functions", "objc_msgSend…", "objc_retain…  objc_storeWeak…",
                      "objc_getProperty…", "objc_exception_throw…",
                      "objc_sync_enter…  _Block_…"],
      PURPLE, PURPLE_LINE, bold=True)
f.box(R, 212, W, 145, ["data", "._OBJC_CLASS_*", "._OBJC_REF_CLASS_*", "._OBJC_PROTOCOL_*",
                       "__objc_ivar_offset_*", "_NSConcrete…Block"],
      PURPLE, PURPLE_LINE, bold=True)
f.box(R, 370, W, 65, ["__objc_load(", "  &.objc_init)"], PURPLE, PURPLE_LINE, mono=True)

f.arrow(L + W, 88, R, 110, width=1.4)
f.text(380, 88, "calls", fill=GREY)
f.arrow(L + W, 230, R, 275, width=1.4)
f.text(380, 236, "refers to", fill=GREY)
f.arrow(L + W, 412, R, 412, width=1.4)
f.text(380, 404, "calls at load", fill=GREY)
f.arrow(R, 385, L + W, 300, width=1.4, dash="4 3")
f.text(372, 318, "reads", fill=GREY)
f.write()
