#include <inttypes.h>
#include <stdbool.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <time.h>

enum { BLOCK_ODDS = 1 << 20, BASE_LIMIT = 100000 };

static unsigned char base[BASE_LIMIT + 1];
static unsigned char block[BLOCK_ODDS];

int main(int argc, char **argv) {
    uint64_t bound = argc == 2 ? strtoull(argv[1], NULL, 10) : UINT64_C(1000000000);
    uint64_t scan_limit = bound + 1000000;
    if (bound < 3 || scan_limit > (uint64_t)BASE_LIMIT * BASE_LIMIT) return 2;
    clock_t begin = clock();
    for (uint64_t p = 2; p * p <= BASE_LIMIT; ++p) {
        if (base[p]) continue;
        for (uint64_t m = p * p; m <= BASE_LIMIT; m += p) base[m] = 1;
    }
    uint64_t prev = 2, prev_start = 0, peak = 0, primes = 1, records = 0, violations = 0;
    uint64_t beyond = 0, last_start = 0;
    bool prev_record = false;
    for (uint64_t lo = 3; lo <= scan_limit && beyond < 2; lo += 2 * BLOCK_ODDS) {
        uint64_t hi = lo + 2 * (BLOCK_ODDS - 1);
        if (hi > scan_limit) hi = scan_limit - (scan_limit % 2 == 0);
        size_t n = (size_t)((hi - lo) / 2 + 1);
        memset(block, 0, n);
        for (uint64_t p = 3; p * p <= hi; p += 2) {
            if (base[p]) continue;
            uint64_t m = ((lo + p - 1) / p) * p;
            if (m < p * p) m = p * p;
            if (m % 2 == 0) m += p;
            for (; m <= hi; m += 2 * p) block[(m - lo) / 2] = 1;
        }
        for (size_t j = 0; j < n; ++j) {
            if (block[j]) continue;
            uint64_t q = lo + 2 * j;
            uint64_t gap = q - prev;
            bool record = gap > peak;
            if (prev_record && prev_start <= bound) {
                printf("following %" PRIu64 " %" PRIu64 " %" PRIu64 "\n", prev_start, prev, gap);
                if (record && prev_start > 3) ++violations;
            }
            if (record) {
                peak = gap;
                if (prev <= bound) {
                    ++records;
                    printf("record %" PRIu64 " %" PRIu64 " %" PRIu64 "\n", prev, q, gap);
                }
            }
            if (prev <= bound) last_start = prev;
            prev_start = prev;
            prev_record = record;
            prev = q;
            if (q <= bound) ++primes;
            else if (++beyond == 2) break;
        }
    }
    printf("bound %" PRIu64 " primes %" PRIu64 " records %" PRIu64 " last_start %" PRIu64
           " last_prime_checked %" PRIu64 " successors %" PRIu64 " violations %" PRIu64 " cpu_seconds %.3f\n",
           bound, primes, records, last_start, prev, beyond, violations, (double)(clock() - begin) / CLOCKS_PER_SEC);
    return beyond == 2 && violations == 0 ? 0 : 1;
}
