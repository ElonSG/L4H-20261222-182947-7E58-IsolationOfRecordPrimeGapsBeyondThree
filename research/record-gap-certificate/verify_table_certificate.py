"""Replay the certificate using only Python's exact integer arithmetic."""
from pathlib import Path
from math import gcd, prod
import hashlib
import json

root = Path(__file__).resolve().parent
raw = (root / "table-certificates.json").read_bytes()
certificate = json.loads(raw)
primes = {int(n): proof for n,proof in certificate["prime_certificates"].items()}
validated = set()

def prime(n):
    if n in validated:
        return
    proof = primes[n]
    if n == 2:
        assert proof == {"base":True}
    else:
        assert n > 2 and n % 2 == 1
        factors = proof["factors"]
        assert len({q for q,e in factors}) == len(factors)
        assert all(2 <= q < n and e >= 1 for q,e in factors)
        assert prod(q**e for q,e in factors) == n-1
        for q,e in factors:
            prime(q)
        a = proof["witness"]
        assert 1 < a < n and pow(a,n-1,n) == 1
        assert all(gcd(pow(a,(n-1)//q,n)-1,n) == 1 for q,e in factors)
    validated.add(n)

def composite(n, proof):
    kind,a = proof
    if kind == "factor":
        assert 1 < a < n and n % a == 0
        return
    assert kind == "mr" and n > 2 and n % 2 == 1 and 1 < a < n
    d = n-1
    while d % 2 == 0:
        d //= 2
    residues = []
    x = pow(a,d,n)
    exponent = d
    while exponent < n-1:
        residues.append(x)
        x = (x*x) % n
        exponent *= 2
    assert residues[0] != 1 and n-1 not in residues

def table(name):
    return [tuple(map(int,line.split()[:2])) for line in (root / name).read_text().splitlines()
            if line.strip() and not line.lstrip().startswith("#")]

rows = certificate["records"]
original_starts = table("b002386.txt")[:len(rows)]
original_widths = table("b005250.txt")[:len(rows)]
assert len(rows) == len(original_starts) == len(original_widths)
composite_count = 0
for row,(rank,start),(width_rank,width) in zip(rows,original_starts,original_widths):
    p,q,r = (row[k] for k in ("p","q","r"))
    assert row["rank"] == rank == width_rank and p == start and q-p == width
    assert p < q < r
    for n in (p,q,r):
        prime(n)
    for a,b,name in ((p,q,"first"), (q,r,"second")):
        assert len(row[name]) == b-a-1
        for n,proof in zip(range(a+1,b), row[name]):
            composite(n,proof)
            composite_count += 1
    if p > 3:
        assert r-q <= q-p
    print(rank,p,q,r,q-p,r-q)
assert set(primes) == validated
print(f"Verified {len(rows)} listed prime triples, {len(validated)} recursive prime certificates, {composite_count} interior composite certificates.")
print("SHA-256",hashlib.sha256(raw).hexdigest())
