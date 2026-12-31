"""A small SVG writer for the figures of the docs.

Each figure script builds a Figure, draws on it and prints it:
python3 NAME.py > NAME.svg (see docs/Makefile). Coordinates are pixels from
the top left corner. Only plain SVG elements are used (no markers, filters
or CSS), so that browsers, GitHub and typst draw the figures alike.
"""

import math
import sys
from xml.sax.saxutils import escape

FONT = "Helvetica, Arial, sans-serif"
MONO = "Menlo, Courier, monospace"

INK = "#333333"
GREY = "#777777"
RED = "#e8342c"
BLUE = "#3333ff"

YELLOW, YELLOW_LINE = "#fff2cc", "#d6b656"
PURPLE, PURPLE_LINE = "#e1d5e7", "#9673a6"
GREEN, GREEN_LINE = "#d5e8d4", "#82b366"
BLUEF, BLUE_LINE = "#dae8fc", "#6c8ebf"
GREYF, GREY_LINE = "#f5f5f5", "#999999"


# Figures are printed at the text width (docs/tables.typ):
# about 500 pt (US letter) for 760 px, so 14.5 px is the smallest size near
# 9 pt on paper.
SIZE = 14.5
NOTE = 14.5


def width_of(s, size, mono=False):
    """A rough width of a text: enough to catch overflows."""
    return len(s) * size * (0.6 if mono else 0.56)


def warn(msg):
    sys.stderr.write(f"{sys.argv[0]}: {msg}\n")


def num(v):
    """A coordinate without needless digits."""
    s = f"{v:.2f}".rstrip("0").rstrip(".")
    return "0" if s == "-0" else s


class Figure:
    def __init__(self, width, height):
        self.width, self.height = width, height
        self.items = []

    def rect(self, x, y, w, h, fill="none", stroke=INK, width=1, dash=None, r=0):
        d = f' stroke-dasharray="{dash}"' if dash else ""
        rr = f' rx="{num(r)}"' if r else ""
        self.items.append(
            f'<rect x="{num(x)}" y="{num(y)}" width="{num(w)}" height="{num(h)}"{rr} '
            f'fill="{fill}" stroke="{stroke}" stroke-width="{num(width)}"{d}/>')

    def line(self, x1, y1, x2, y2, stroke=INK, width=1, dash=None):
        d = f' stroke-dasharray="{dash}"' if dash else ""
        self.items.append(
            f'<line x1="{num(x1)}" y1="{num(y1)}" x2="{num(x2)}" y2="{num(y2)}" '
            f'stroke="{stroke}" stroke-width="{num(width)}"{d}/>')

    def polygon(self, points, fill, stroke="none", width=1):
        ps = " ".join(f"{num(x)},{num(y)}" for x, y in points)
        self.items.append(
            f'<polygon points="{ps}" fill="{fill}" stroke="{stroke}" stroke-width="{num(width)}"/>')

    def path(self, d, stroke=INK, width=1, fill="none", dash=None):
        dd = f' stroke-dasharray="{dash}"' if dash else ""
        self.items.append(
            f'<path d="{d}" fill="{fill}" stroke="{stroke}" stroke-width="{num(width)}"{dd}/>')

    def text(self, x, y, s, size=SIZE, fill=INK, anchor="middle", weight="normal", mono=False):
        """Text whose baseline is at y; anchor is start, middle or end."""
        if size < SIZE:
            warn(f"text {s!r} at {size}px, below {SIZE}px")
        w = width_of(s, size, mono)
        x0 = {"start": x, "middle": x - w / 2, "end": x - w}[anchor]
        if x0 < 0 or x0 + w > self.width:
            warn(f"text {s!r} leaves the figure")
        w = f' font-weight="{weight}"' if weight != "normal" else ""
        self.items.append(
            f'<text x="{num(x)}" y="{num(y)}" font-family="{MONO if mono else FONT}" '
            f'font-size="{num(size)}" fill="{fill}" text-anchor="{anchor}"{w}>{escape(s)}</text>')

    def lines(self, x, y, strings, size=SIZE, fill=INK, anchor="middle", spacing=1.25, mono=False):
        """Lines of text, the first baseline at y."""
        for i, s in enumerate(strings):
            self.text(x, y + i * size * spacing, s, size, fill, anchor, mono=mono)

    def head(self, x, y, angle, stroke, size):
        """An arrow head with its tip at (x, y), pointing along angle."""
        a, b = angle + math.pi - 0.4, angle + math.pi + 0.4
        self.polygon([(x, y), (x + size * math.cos(a), y + size * math.sin(a)),
                      (x + size * math.cos(b), y + size * math.sin(b))], fill=stroke)

    def arrow(self, x1, y1, x2, y2, stroke=INK, width=1, both=False, head=7, dash=None):
        """A line from (x1, y1) to (x2, y2) with a head at the end, or both."""
        angle = math.atan2(y2 - y1, x2 - x1)
        dx, dy = head * 0.8 * math.cos(angle), head * 0.8 * math.sin(angle)
        sx, sy = (x1 + dx, y1 + dy) if both else (x1, y1)
        self.line(sx, sy, x2 - dx, y2 - dy, stroke, width, dash)
        self.head(x2, y2, angle, stroke, head)
        if both:
            self.head(x1, y1, angle + math.pi, stroke, head)

    def elbow(self, points, stroke=INK, width=1, head=7, dash=None):
        """A polyline through points with a head at the last one."""
        for (x1, y1), (x2, y2) in zip(points[:-2], points[1:-1]):
            self.line(x1, y1, x2, y2, stroke, width, dash)
        (x1, y1), (x2, y2) = points[-2], points[-1]
        self.arrow(x1, y1, x2, y2, stroke, width, head=head, dash=dash)

    def box(self, x, y, w, h, lines, fill=YELLOW, stroke=YELLOW_LINE, size=SIZE, mono=False,
            bold=False, dash=None):
        """A box with centred lines of text."""
        self.rect(x, y, w, h, fill=fill, stroke=stroke, width=1.3, dash=dash, r=3)
        n = len(lines)
        for s in lines:
            if width_of(s, size, mono) > w - 8:
                warn(f"text {s!r} overflows its box")
        if n * size * 1.25 > h:
            warn(f"box of {lines[0]!r} too low")
        y0 = y + h / 2 - (n - 1) * size * 0.625 + size * 0.35
        for i, s in enumerate(lines):
            self.text(x + w / 2, y0 + i * size * 1.25, s, size,
                      weight="bold" if bold and i == 0 else "normal", mono=mono)

    def record(self, x, y, w, title, fields, row=22, fill=BLUEF, stroke=BLUE_LINE, size=SIZE,
               note_w=0):
        """A struct drawn as a column of fields under a title. Each field is
        a string or (name, note); notes go right of the column, in grey.
        Returns the y of the middle of each field."""
        self.text(x, y - 7, title, size + 1, anchor="start", weight="bold", mono=True)
        mids = []
        for i, f in enumerate(fields):
            name, note = (f, "") if isinstance(f, str) else f
            yy = y + i * row
            self.rect(x, yy, w, row, fill=fill, stroke=stroke, width=1)
            if width_of(name, size, True) > w - 10:
                warn(f"field {name!r} overflows")
            self.text(x + 6, yy + row / 2 + size * 0.35, name, size, anchor="start", mono=True)
            if note:
                self.text(x + w + 8, yy + row / 2 + size * 0.35, note, NOTE, fill=GREY,
                          anchor="start")
            mids.append(yy + row / 2)
        return mids

    def svg(self):
        head = (f'<svg xmlns="http://www.w3.org/2000/svg" width="{num(self.width)}" '
                f'height="{num(self.height)}" viewBox="0 0 {num(self.width)} {num(self.height)}">')
        bg = f'<rect width="{num(self.width)}" height="{num(self.height)}" fill="white"/>'
        return "\n".join([head, bg] + self.items + ["</svg>"]) + "\n"

    def write(self):
        sys.stdout.write(self.svg())
