"""mkcpio.py OUT NAME=FILE...: a newc cpio archive of executable files."""
import os, sys

def entry(name, data, mode):
    name = name.encode() + b"\0"
    head = b"070701" + b"".join(b"%08X" % v for v in (
        0, mode, 0, 0, 1, 0, len(data), 0, 0, 0, 0, len(name), 0))
    out = head + name
    out += b"\0" * (-len(out) % 4)
    out += data + b"\0" * (-len(data) % 4)
    return out

out = b""
for arg in sys.argv[2:]:
    name, path = arg.split("=", 1)
    out += entry(name, open(path, "rb").read(), 0o100755)
out += entry("TRAILER!!!", b"", 0)
open(sys.argv[1], "wb").write(out)
