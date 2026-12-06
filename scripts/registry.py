"""Read and patch Elm's registry.dat (Haskell Data.Binary encoding)."""
import struct, sys

def rd_version(b, i):
    if b[i] == 255:
        ma, mi, pa = struct.unpack(">HHH", b[i+1:i+7]); return (ma, mi, pa), i + 7
    return (b[i], b[i+1], b[i+2]), i + 3

def wr_version(v):
    return bytes(v) if all(x < 255 for x in v) else b"\xff" + struct.pack(">HHH", *v)

def rd_str(b, i):
    n = b[i]; return b[i+1:i+1+n].decode(), i + 1 + n

def wr_str(s):
    e = s.encode(); return bytes([len(e)]) + e

def parse(b):
    count, n = struct.unpack(">qq", b[:16]); i = 16; m = {}
    for _ in range(n):
        a, i = rd_str(b, i); p, i = rd_str(b, i)
        newest, i = rd_version(b, i)
        (k,), i = struct.unpack(">q", b[i:i+8]), i + 8
        prev = []
        for _ in range(k):
            v, i = rd_version(b, i); prev.append(v)
        m[(a, p)] = (newest, prev)
    assert i == len(b), (i, len(b))
    return count, m

def dump(count, m):
    out = [struct.pack(">qq", count, len(m))]
    for (a, p) in sorted(m):
        newest, prev = m[(a, p)]
        out += [wr_str(a), wr_str(p), wr_version(newest), struct.pack(">q", len(prev))] + [wr_version(v) for v in prev]
    return b"".join(out)

if __name__ == "__main__":
    path, name, ver = sys.argv[1], sys.argv[2], tuple(int(x) for x in sys.argv[3].split("."))
    b = open(path, "rb").read(); count, m = parse(b)
    assert dump(count, m) == b, "round trip failed"
    a, p = name.split("/")
    if (a, p) in m:
        newest, prev = m[(a, p)]
        if ver != newest and ver not in prev: m[(a, p)] = (max(newest, ver), sorted(set(prev + [min(newest, ver)])))
    else:
        m[(a, p)] = (ver, [])
    open(path, "wb").write(dump(count, m)); print(f"{len(m)} packages, count={count}")
