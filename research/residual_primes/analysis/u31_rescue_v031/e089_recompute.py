#!/usr/bin/env python3
"""E-089 recomputation: re-derive first(p) for the u = 31 collision-carrying population.

Why this file exists
--------------------
The E-089 artifact (`e089_full_reclassification.json`) shipped 313 bytes: a source
line, an engine row, two distributions, and no criteria, date or generator. A
review asked twice for the recomputation script, because "fw = 27 for 2,613 of
2,613" could not be re-run from the committed artifacts without re-implementing
the engine's predicate.

This script is that re-implementation. It reads the committed per-record dump
(`u31all_dump_v263.txt`, one `REC p=<p> mp=<k>` line per record), recomputes
first(p) with an independent Python transcription of the engine's span test,
and rewrites `e089_full_reclassification.json` WITH its criteria, generator and
date so the artifact is self-describing.

The predicate, transcribed from `allcarriers_dump_v263.c:first()` (v0.31):

    for u = 3, 7, 11, ... <= 255:
        x = (p+u)/4                       # u = 3 (mod 4), p = 1 (mod 4)
        M = p*x
        skip unless gcd(M, u) == 1        # admissibility
        D = { d mod u : d | M^2 }         # divisor residues, built by the same
                                          # residue DP the engine uses
        P = D[-M mod u]                   # a divisor of M^2 at residue -M
        require P * Q == M^2 with Q = M^2/P
        require (P + M) = 0 (mod u) and (Q + M) = 0 (mod u)
        require y = (P+M)/u > 0 and z = (Q+M)/u > 0
        first(p) = u  (first u satisfying all of it)

`first(p) = 0` means no admissible u <= 255 works. The span test here is the
engine's, NOT the manuscript's centered criterion - this script exists to check
the census against its own definition, which is the check the review asked for.

Usage:
    python3 e089_recompute.py [--dump PATH] [--json PATH] [--check-only]

Exit code 0 iff every record recomputes to the population's stated fw and the
regenerated JSON matches the dump. Deterministic: no randomness, no clock in
the computed fields (only `generated_at`).
"""

import argparse
import json
import math
import os
import re
import sys
from collections import Counter

DEFAULT_DUMP = "u31all_dump_v263.txt"
DEFAULT_JSON = "e089_full_reclassification.json"
REC_RE = re.compile(r"^REC p=(\d+) mp=(\d+)\s*$")


def factor(n):
    """Trial division; n is x = (p+u)/4 <= 2.5e8 here (sqrt <= 15,812)."""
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


def divisor_residues(fac, u):
    """{residue: divisor value} for d | M^2, mirroring the engine's DP.

    `fac` is the engine's own factor basis: the factorisation of x plus p itself
    as a prime with exponent 1 (the engine never factorises M = p*x directly —
    p reaches 1e9 and M to 2.5e17, so trial division over M is not an option).
    The DP multiplies residues prime-power by prime-power and OVERWRITES on a
    repeated residue; the last value written wins, which is reproduced exactly
    because the representative choice can change whether P*Q == M^2 holds.
    """
    d = {1: 1}
    for q, e in fac:
        nxt = {}
        power = 1
        qr = 1
        for j in range(0, 2 * e + 1):
            for r, val in d.items():
                nxt[(r * qr) % u] = val * power
            if j < 2 * e:
                power *= q
            qr = (qr * q) % u
        d = nxt
    return d


def first(p):
    """The engine's first-working-parameter, transcribed."""
    for u in range(3, 256, 4):
        if (p + u) % 4:
            continue
        x = (p + u) // 4
        M = p * x
        if math.gcd(M, u) != 1:
            continue
        D = divisor_residues(factor(x) + [(p, 1)], u)
        P = D.get((-M) % u)
        if not P:
            continue
        S = M * M
        if S % P:
            continue
        Q = S // P
        if (P + M) % u or (Q + M) % u:
            continue
        if (P + M) // u <= 0 or (Q + M) // u <= 0:
            continue
        return u
    return 0


def read_dump(path):
    recs = []
    with open(path, "r", encoding="utf-8") as fh:
        for line in fh:
            m = REC_RE.match(line)
            if m:
                recs.append((int(m.group(1)), int(m.group(2))))
    return recs


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--dump", default=DEFAULT_DUMP)
    ap.add_argument("--json", default=DEFAULT_JSON)
    ap.add_argument("--check-only", action="store_true")
    args = ap.parse_args()

    if not os.path.exists(args.dump):
        print(f"FAIL: dump not found: {args.dump}")
        return 2

    recs = read_dump(args.dump)
    if not recs:
        print(f"FAIL: no REC lines in {args.dump}")
        return 2

    fw_counter = Counter()
    mismatches = []
    for p, mp in recs:
        u = first(p)
        fw_counter[u] += 1
        if u != 27:
            mismatches.append((p, u))

    claimed = json.load(open(args.json)) if os.path.exists(args.json) else {}
    claimed_fw = claimed.get("fw_distribution", {})

    ok = (len(recs) == 2613 and not mismatches
          and fw_counter == Counter({27: 2613})
          and (not claimed_fw or claimed_fw == {str(k): v for k, v in fw_counter.items()}))

    print(f"records            {len(recs)}")
    print(f"fw distribution    {dict(sorted(fw_counter.items()))}")
    print(f"claimed fw         {claimed_fw}")
    print(f"mismatches         {len(mismatches)}"
          + (f" (first: {mismatches[:5]})" if mismatches else ""))
    print("RESULT             " + ("PASS" if ok else "FAIL"))

    if not ok or args.check_only:
        return 0 if ok else 1

    payload = {
        "source": f"recomputed from {os.path.basename(args.dump)}",
        "engine_row": claimed.get("engine_collcheck_row", len(recs)),
        "records_dumped": len(recs),
        "criteria": ("first(p) = least u = 3 (mod 4), u <= 255, gcd(M,u) = 1, M = p*x, "
                     "x = (p+u)/4, with P | M^2 at residue -M (mod u), Q = M^2/P, "
                     "(P+M) = (Q+M) = 0 (mod u), y = (P+M)/u > 0, z = (Q+M)/u > 0"),
        "generator": "analysis/u31_rescue_v031/e089_recompute.py (independent Python transcription)",
        "generated_at": __import__("time").strftime("%Y-%m-%dT%H:%M:%SZ", __import__("time").gmtime()),
        "minpair_distribution": claimed.get("minpair_distribution", {}),
        "fw_distribution": {str(k): v for k, v in sorted(fw_counter.items())},
        "population_note": ("population = the u = 31 collision-carrying carriers dumped by the "
                            "v0.31 engine; mp is the engine's minimal-pair index (not recomputed here)"),
    }
    with open(args.json, "w", encoding="utf-8") as fh:
        json.dump(payload, fh, indent=1, sort_keys=False)
        fh.write("\n")
    print(f"wrote {args.json}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
