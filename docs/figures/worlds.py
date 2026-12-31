"""Moments on the line of the main world, and a world w that branches off:
inside @synchronized (w) its states are in place."""

from svg import (Figure, GREY, RED, INK, GREEN, GREEN_LINE, YELLOW, YELLOW_LINE)

f = Figure(760, 290)

# The main world: three moments, each with the revision it gave.
y = 70
f.text(20, 24, "main world", anchor="start", weight="bold")
f.line(20, y + 22, 740, y + 22, stroke=GREY, width=1)
moments = [(40, ["moment", "add:a add:b"], "cart gets 7"),
           (220, ["moment", "a.count = 3"], "a gets 9"),
           (580, ["moment", "[w commit]"], "a gets 12")]
for x, lines, rev in moments:
    f.box(x, y, 150, 44, lines, YELLOW, YELLOW_LINE)
    f.text(x + 75, y - 10, rev, fill=GREY)

# The world w.
yw = 200
f.text(20, yw + 27, "world w", anchor="start", weight="bold")
f.line(300, yw + 22, 715, yw + 22, stroke=GREY, width=1, dash="5,4")
f.box(330, yw, 180, 44, ["@synchronized (w)", "a.price = 7"], GREEN, GREEN_LINE)
f.text(420, yw + 66, "a gets 11, only in w", fill=GREY)
f.arrow(300, y + 44, 330, yw, stroke=INK, width=1.2)
f.text(295, 165, "enter: states of w", fill=GREY, anchor="end")
f.arrow(510, yw, 540, y + 26, stroke=INK, width=1.2, dash="5,4")
f.text(548, 165, "exit: states put back", fill=GREY, anchor="start")
f.arrow(715, yw + 22, 715, y + 46, stroke=RED, width=1.6)
f.text(705, yw + 12, "commit", fill=RED, anchor="end")
f.write()
