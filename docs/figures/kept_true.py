"""What one change makes untrue: the keeper, the answer of cart.total, and
the objects that answer consulted, before and after a.count = 3."""

from svg import (Figure, GREY, RED, BLUEF, BLUE_LINE, GREEN, GREEN_LINE,
                 PURPLE, PURPLE_LINE, GREYF, GREY_LINE)

f = Figure(760, 300)

f.box(20, 20, 230, 50, ["keeper", "^{ printf(… cart.total) }"], PURPLE, PURPLE_LINE)
f.text(135, 92, "runs again", fill=RED)
f.box(400, 20, 200, 50, ["answer of", "cart.total"], GREEN, GREEN_LINE)
f.text(610, 50, "asked again", fill=RED, anchor="start")
f.arrow(250, 45, 400, 45, width=1.2)
f.text(325, 37, "consulted", fill=GREY)

# The objects the answer consulted, with their revisions.
y = 190
f.box(270, y, 150, 44, ["a", "revision 5 → 9"], BLUEF, RED)
f.box(445, y, 130, 44, ["cart", "revision 7"], BLUEF, BLUE_LINE)
f.box(600, y, 130, 44, ["b", "revision 6"], BLUEF, BLUE_LINE)
f.arrow(450, 70, 350, y, stroke=RED, width=1.6)
f.arrow(505, 70, 510, y, width=1.2)
f.arrow(560, 70, 660, y, width=1.2)
f.text(335, 130, "price, count", fill=RED)
f.text(480, 150, "items", fill=GREY)
f.text(672, 130, "taken as it is", fill=GREY)

f.box(20, y, 180, 44, ["a.count = 3"], GREYF, GREY_LINE, mono=True)
f.arrow(200, y + 22, 270, y + 22, stroke=RED, width=1.6, dash="5,4")
f.text(110, y + 68, "a change: a is dirty,", fill=GREY)
f.text(110, y + 87, "then gets revision 9", fill=GREY)
f.write()
