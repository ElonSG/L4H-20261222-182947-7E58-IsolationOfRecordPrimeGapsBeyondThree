from bisect import bisect_right
from math import isqrt
from pathlib import Path
import sys

root = Path(__file__).resolve().parent
stop = int(sys.argv[1]) if len(sys.argv) > 1 else 155921
if stop < 7:
    raise ValueError("choose a prime greater than five as the endpoint")
limit = stop + 1000
flags = bytearray(b"\x01") * (limit + 1)
flags[:2] = b"\x00\x00"
for d in range(2, isqrt(limit) + 1):
    if flags[d]:
        flags[d*d::d] = b"\x00" * ((limit - d*d)//d + 1)
primes = [p for p in range(2, limit + 1) if flags[p]]
assert flags[stop]
records = []
peak = 0
for a,b in zip(primes, primes[1:]):
    gap = b-a
    if gap > peak:
        peak = gap
        records.append((a,b))
    if a >= stop:
        break
intervals = [(a,b, records[k+1][0] if k+1 < len(records) else stop)
             for k,(a,b) in enumerate(records) if 3 <= a < stop]
assert all(a < b < c for a,b,c in intervals)
assert intervals[0][0] == 3 and intervals[-1][2] == stop

code = ["import Mesh", "", "namespace RecordGapResearch", ""]

def combine(names):
    if len(names) == 1:
        return names[0]
    mid = len(names)//2
    return f"(Mesh.join {combine(names[:mid])} {combine(names[mid:])})"

for idx,(a,b,c) in enumerate(intervals):
    w = b-a
    endpoints = [b]
    while endpoints[-1] < c:
        next_p = primes[bisect_right(primes, min(c, endpoints[-1]+w))-1]
        assert endpoints[-1] < next_p <= c
        endpoints.append(next_p)
    assert endpoints[-1] == c
    assert all(flags[x] for x in endpoints)
    assert all(0 < y-x <= w for x,y in zip(endpoints,endpoints[1:]))
    assert not any(flags[x] for x in range(a+1,b))
    names = []
    for pos in range(0, len(endpoints)-1, 64):
        chunk = endpoints[pos:pos+65]
        start, end = chunk[0],chunk[-1]
        name = f"block{idx}_mesh{len(names)}"
        names.append(name)
        tail = ", ".join(str(x) for x in chunk[1:])
        code.extend([
            "set_option maxRecDepth 8192 in",
            "set_option maxHeartbeats 0 in",
            f"private theorem {name} : Mesh {w} {start} {end} :=",
            f"  meshCheck_sound (xs := [{tail}]) (by decide +kernel)",
            ""
        ])
    code += [
        "set_option maxRecDepth 8192 in",
        "set_option maxHeartbeats 0 in",
        f"private theorem block{idx}_pair : primePair {a} {b} := by",
        "  unfold primePair",
        "  decide +kernel",
        "",
        f"private theorem block{idx}_cover : Mesh {w} {b} {c} :=",
        "  " + combine(names),
        "",
        f"private theorem block{idx}_safe (i : ℕ) (ha : {a} ≤ p i) (hc : p i < {c}) :",
        "    ¬ (strictPrimeGapRecord i ∧ strictPrimeGapRecord (i + 1)) :=",
        f"  intervalCertificate block{idx}_pair block{idx}_cover (by decide) ha hc",
        ""
    ]
    print(f"{a} -> {b}, width {w}, cover to {c}, {len(endpoints)-1} links, {len(names)} chunks")
code += [
    f"theorem finiteThrough{stop} (i : ℕ) (hp : 3 < p i) (hstop : p i < {stop}) :",
    "    ¬ (strictPrimeGapRecord i ∧ strictPrimeGapRecord (i + 1)) := by"
]
for idx,(a,b,c) in enumerate(intervals[:-1]):
    code += [
        f"  by_cases h{idx} : p i < {c}",
        f"  · exact block{idx}_safe i (by omega) h{idx}"
    ]
code.append(f"  exact block{len(intervals)-1}_safe i (by omega) hstop")
code += ["", "end RecordGapResearch", "", f"#print axioms RecordGapResearch.finiteThrough{stop}", ""]
(root / f"Finite{stop}.lean").write_text("\n".join(code))
