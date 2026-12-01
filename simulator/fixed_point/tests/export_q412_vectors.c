/* Exports directed + pseudo-random Q30 -> Q4.12 vectors computed by the
 * frozen C reference q30_to_q412_rne(). Output: one "acc_hex expected_hex"
 * pair per line (64-bit, 16-bit), consumed by tb_q30_to_q412.sv.
 *
 * Build (from simulator/fixed_point):
 *   gcc -std=c99 -Wall -Iinclude tests/export_q412_vectors.c \
 *       src/fixed_inference.c src/sigmoid_lut.c -lm -o export_q412_vectors
 * Run:
 *   ./export_q412_vectors ../../data/test_vectors/q412_converter/q30_to_q412_vectors.txt
 */
#include <stdio.h>
#include <stdint.h>
#include "fixed_inference.h"

static FILE *out;
static long n;

static void emit(int64_t acc) {
    q4_12_t r = q30_to_q412_rne(acc);
    fprintf(out, "%016llx %04x\n", (unsigned long long)(uint64_t)acc,
            (unsigned)(uint16_t)r);
    ++n;
}

int main(int argc, char **argv) {
    if (argc != 2) { fprintf(stderr, "usage: %s out.txt\n", argv[0]); return 2; }
    out = fopen(argv[1], "w");
    if (!out) { perror("fopen"); return 1; }

    const int64_t H = INT64_C(1) << 17;      /* exact half step */
    const int64_t S = INT64_C(1) << 18;      /* one Q4.12 LSB   */

    /* Exact ties, both signs, even and odd quotients, around zero and elsewhere. */
    for (int64_t q = -6; q <= 6; ++q) {
        emit(q * S + H);  emit(q * S + H - 1);  emit(q * S + H + 1);
        emit(q * S);      emit(q * S + 1);      emit(q * S - 1);
        emit(q * S - H);  emit(q * S - H - 1);  emit(q * S - H + 1);
    }
    /* Saturation boundaries. */
    const int64_t M = 32767, N = -32768;
    for (int64_t d = -2; d <= 2; ++d) {
        emit(M * S + d);  emit(M * S + H + d);  emit((M + 1) * S + d);
        emit(N * S + d);  emit(N * S - H + d);  emit((N - 1) * S + d);
    }
    emit(INT64_MAX);  emit(INT64_MIN);  emit(0);  emit(-1);  emit(1);
    emit(INT64_C(1) << 40);  emit(-(INT64_C(1) << 40));
    /* Observed range of the 784-term hidden accumulator is far below 2^42. */
    emit(INT64_C(0x1FFFFFFFFFF));  emit(-INT64_C(0x20000000000));

    /* Deterministic pseudo-random (xorshift64*), full signed 48-bit range. */
    uint64_t s = UINT64_C(0x9E3779B97F4A7C15);
    for (int i = 0; i < 20000; ++i) {
        s ^= s >> 12; s ^= s << 25; s ^= s >> 27;
        uint64_t r = s * UINT64_C(0x2545F4914F6CDD1D);
        int64_t v = (int64_t)(r << 16) >> 16;          /* sign-extended 48 bit */
        emit(v);
    }
    fclose(out);
    fprintf(stderr, "wrote %ld vectors\n", n);
    return 0;
}
