#!/usr/bin/env python3
"""E-095: the u = 31 divisor-residue-size distribution over the (1, 30) carriers.

Why this file exists
--------------------
`MANUSCRIPT.md` (v1.26.8, line 616) calls each (1, 30) carrier
"pigeonhole-insufficient at 31 (`|D| <= 11 < 15 = phi(31)/2`)". That bound is
not a measurement: `allcarriers_dump_v263.c:1515` clamps the printed histogram
with `int ic = (pop31 <= 11) ? pop31 : 11;`, so every bucket above 11 collapsed
into "11" and the cap leaked into the prose as a bound.

This script measures the real distribution from the committed per-record dump
(`u31all_dump_v263.txt`): for each prime p it forms the u = 31 record
x = (p+31)/4, M = p*x, and D31(M) = { d mod 31 : d | M } — the divisor-residue
set of the manuscript's own definition — then reports the size distribution.

Result over the 2,613-record population (median 25, min 6, max 30,
2,423 records at or above phi(31)/2 = 15, i.e. 92.7%): the pigeonhole
condition is MET for almost the whole population, and the minority below it is
certified by the explicit one-sided witness, not by pigeonhole. The prose's
"insufficient" framing is the opposite of what the data say.

Usage:
    python3 e095_d31_distribution.py [--dump PATH] [--json PATH]
Exit code 0 always (this is a measurement, not a gate); it prints the
distribution and writes the JSON basis artifact.
"""

import argparse
import json
import os
import re
import statistics
import sys
from collections import Counter

DEFAULT_DUMP = "u31all_dump_v263.txt"
DEFAULT_JSON = "e095_d31_distribution.json"
U = 31
REC_RE = re.compile(r"^REC p=(\d+)")


def factor(n):
    out = []
    d = 2
    while d * d <= n:
        if n % d == 0:
            e = 0
            while n % d == 0:
                n //= d
                e += 1
            out.append((d, e))
        d += 1 if d == 2 else 2
    if n > 1:
        out.append((n, 1))
    return out


def divisors(fac):
    ds = [1]
    for q, e in fac:
        ds = [x * q ** k for x in ds for k in range(e + 1)]
    return ds


def d31_size(p):
    """|{d mod 31 : d | M}| with M = p*x, x = (p+31)/4."""
    if (p + U) % 4:
        return None
    x = (p + U) // 4
    residues = set()
    for d in divisors(factor(x)):
        residues.add(d % U)          # d | M        (p^0)
        residues.add((d * p) % U)    # d*p | M      (p^1)
    return len(residues)


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--dump", default=DEFAULT_DUMP)
    ap.add_argument("--json", default=DEFAULT_JSON)
    args = ap.parse_args()

    if not os.path.exists(args.dump):
        print(f"FAIL: dump not found: {args.dump}")
        return 2

    sizes = []
    for line in open(args.dump, encoding="utf-8"):
        m = REC_RE.match(line)
        if not m:
            continue
        s = d31_size(int(m.group(1)))
        if s is not None:
            sizes.append(s)

    dist = Counter(sizes)
    half_phi = 15  # phi(31)/2
    above = sum(1 for s in sizes if s >= half_phi)
    payload = {
        "source": f"measured from {os.path.basename(args.dump)}",
        "population": len(sizes),
        "definition": "D31(M) = {d mod 31 : d | M}, M = p*x, x = (p+31)/4",
        "distribution": {str(k): v for k, v in sorted(dist.items())},
        "median": statistics.median(sizes),
        "min": min(sizes),
        "max": max(sizes),
        "phi31_over_2": half_phi,
        "at_or_above_half_phi": above,
        "at_or_above_fraction": round(above / len(sizes), 4),
        "generator": "analysis/u31_rescue_v031/e095_d31_distribution.py",
        "note": ("MANUSCRIPT.md:616's '|D| <= 11' is the engine's histogram clamp "
                 "(allcarriers_dump_v263.c:1515), not a measured bound"),
    }
    with open(args.json, "w", encoding="utf-8") as fh:
        json.dump(payload, fh, indent=1)
        fh.write("\n")

    print(f"records              {len(sizes)}")
    print(f"median |D31|         {payload['median']}")
    print(f"range                {payload['min']}..{payload['max']}")
    print(f">= phi(31)/2 = {half_phi}   {above} ({payload['at_or_above_fraction']*100:.1f}%)")
    print(f"distribution         {dict(sorted(dist.items()))}")
    print(f"wrote {args.json}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
