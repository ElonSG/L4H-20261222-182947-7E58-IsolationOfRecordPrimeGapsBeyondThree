"""Build exact primality/compositeness certificates for the published record sites."""
from pathlib import Path
from math import gcd
from time import monotonic
import json
import sympy

root = Path(__file__).resolve().parent
begin = monotonic()
primes = {}

def prime_certificate(n):
    if n in primes:
        return
    if n == 2:
        primes[n] = {"base": True}
        return
    assert n > 2 and sympy.isprime(n)
    factors = {int(q): int(e) for q,e in sympy.factorint(n-1).items()}
    for q in factors:
        prime_certificate(q)
    a = 2
    while a < n:
        if pow(a, n-1, n) == 1 and all(
            gcd(pow(a, (n-1)//q, n)-1, n) == 1 for q in factors
        ):
            primes[n] = {"factors": sorted(factors.items()), "witness": a}
            return
        a += 1
    raise ValueError(f"no Lucas certificate for {n}")

def strong_pass(n, a):
    d = n-1
    s = 0
    while d % 2 == 0:
        d //= 2
        s += 1
    x = pow(a, d, n)
    if x == 1 or x == n-1:
        return True
    for _ in range(s-1):
        x = x*x % n
        if x == n-1:
            return True
    return False

small_factors = list(map(int, sympy.primerange(2, 100)))

def composite_certificate(n):
    for q in small_factors:
        if 1 < q < n and n % q == 0:
            return ["factor",q]
    for a in range(2, 20):
        if a >= n:
            break
        if not strong_pass(n,a):
            return ["mr",a]
    factors = sympy.factorint(n)
    for q in factors:
        if 1 < q < n and n % q == 0:
            return ["factor",int(q)]
    raise ValueError(f"no compositeness certificate for {n}")

def read_table(filename):
    rows = []
    for line in (root / filename).read_text().splitlines():
        if line.strip() and not line.lstrip().startswith("#"):
            idx,num = map(int,line.split()[:2])
            rows.append((idx,num))
    return rows

start_table = read_table("b002386.txt")[:85]
width_table = read_table("b005250.txt")[:85]
assert len(start_table) == len(width_table) == 85
assert [i for i,_ in start_table] == [i for i,_ in width_table]

rows = []
for (rank,p), (_,g) in zip(start_table, width_table):
    q = p+g
    prime_certificate(p)
    prime_certificate(q)
    r = q+1
    while not sympy.isprime(r):
        r += 1
    prime_certificate(r)
    first = [composite_certificate(n) for n in range(p+1,q)]
    second = [composite_certificate(n) for n in range(q+1,r)]
    assert p <= 3 or r-q <= q-p
    rows.append({"rank": rank, "p":p, "q":q, "r":r, "first":first, "second":second})
    print(f"checked {rank}: {p}, {q}, {r}, gaps {g}, {r-q}", flush=True)

certificate = {
    "source_tables": ["b002386.txt", "b005250.txt"],
    "prime_certificates": primes,
    "records": rows
}
(root / "table-certificates.json").write_text(json.dumps(certificate, separators=(",", ":"))+"\n")
print(f"generated {len(rows)} entries and {len(primes)} recursive prime certificates in {monotonic()-begin:.3f} seconds")
