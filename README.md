# Can two adjacent prime gaps both set records beyond three?

## Original statement

Write $p_0=2,p_1=3,\ldots$ for the increasing sequence of primes, and let $g_i=p_{i+1}-p_i$. Call $i$ a record if $g_i>g_j$ for every $0\le j<i$. Is it true that for every $i\ge0$ with $p_i>3$, the indices $i$ and $i+1$ cannot both be records?

## Source or original work

Đào Thanh Oai asked this on MathOverflow. Gerry Myerson linked the record table and Wojowu commented on the heuristic. The indexing agrees with the Open Math Agents statement by @KIRKR101. The bounded results credited there to @apullin and proverW46 cover different finite ranges.

## Definitions and assumptions

Indices start at zero. A tie with an earlier gap does not count. Consecutive gaps share their middle prime. The cutoff $p_i>3$ applies to the prime starting the first gap. The question is unbounded.

[Portal preparation and Lean input](lean/preparation/portal-publication/README.md)

## Original paper

Whether consecutive maximal prime gaps exist for primes greater than three?

https://api.stackexchange.com/2.3/revisions/8A5CDEB2-0304-4D0E-AC15-BF176E599543?site=mathoverflow&filter=%21X%2Ae7ZtwXGmYxmriqOsSXO

Paper 6b2aa8e9e3a24feb00048157 / 3 / root

SHA-256: 6d13119afa820a1a46af1acabbeb17748e7a3c034af99e41e6d817c35cfde335

MathOverflow 509519, revision 1, Question paragraph, second sentence

Question: Among the 84 known maximal prime gaps, consecutive records only occur for $p=2$ and $p=3$. Is it possible that for all $p > 3$, record-breaking gaps are strictly isolated?
