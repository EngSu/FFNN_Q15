/* Generates, from the frozen C function sigmoid_lut32_q15() only:
 *   1. rtl/activation/sigmoid_lut32.v   (self-contained, generated constants)
 *   2. data/test_vectors/sigmoid_lut32/sigmoid_lut32_vectors.txt
 *      (all 65,536 Q4.12 inputs -> expected Q1.15 output, "xxxx yyyy" hex)
 *
 * The 32-entry table is recovered by probing the C function at x_i where the
 * C index calculation yields exactly i; the index thresholds are found by
 * scanning magnitudes. No constant is retyped, so the RTL cannot drift from C.
 *
 * Build (from simulator/fixed_point):
 *   gcc -std=c99 -Wall -Iinclude tests/export_sigmoid_lut32.c \
 *       src/fixed_inference.c src/sigmoid_lut.c -lm -o export_sigmoid_lut32
 * Run (from simulator/fixed_point):
 *   ./export_sigmoid_lut32 ../../rtl/activation/sigmoid_lut32.v \
 *       ../../data/test_vectors/sigmoid_lut32/sigmoid_lut32_vectors.txt
 */
#include <stdio.h>
#include <stdint.h>
#include <stdlib.h>
#include "fixed_inference.h"

#define LIMIT 24576
#define N 32

int main(int argc, char **argv) {
    if (argc != 3) { fprintf(stderr, "usage: %s out.v out_vectors.txt\n", argv[0]); return 2; }
    int tbl[N], thr[N];

    /* Table recovery: x_i = ceil(i*LIMIT/31) gives numerator in [i*LIMIT, i*LIMIT+30]. */
    for (int i = 0; i < N; ++i) {
        int x = (i == 0) ? 0 : (int)(((long)i * LIMIT + (N - 2)) / (N - 1));
        tbl[i] = sigmoid_lut32_q15((q4_12_t)x);
    }
    for (int i = 1; i < N; ++i)
        if (tbl[i] <= tbl[i - 1]) { fprintf(stderr, "table not strictly increasing at %d\n", i); return 1; }

    /* thr[i] = smallest magnitude in [1, LIMIT-1] whose output reaches tbl[i];
     * for i == 31 the saturating magnitude LIMIT is handled separately. */
    thr[0] = 0;
    for (int i = 1; i < N; ++i) {
        thr[i] = -1;
        for (int m = 1; m < LIMIT; ++m)
            if (sigmoid_lut32_q15((q4_12_t)m) >= tbl[i]) { thr[i] = m; break; }
        if (thr[i] < 0) thr[i] = LIMIT;     /* reached only through saturation */
    }

    FILE *v = fopen(argv[1], "w");
    if (!v) { perror(argv[1]); return 1; }
    fprintf(v,
"`timescale 1ns / 1ps\n\n"
"// GENERATED FILE - do not edit by hand.\n"
"// Source: simulator/fixed_point/tests/export_sigmoid_lut32.c\n"
"// Derived from sigmoid_lut32_q15() in simulator/fixed_point/src/fixed_inference.c.\n"
"//\n"
"// Q4.12 pre-activation -> Q1.15 sigmoid, 32-entry positive-half LUT.\n"
"// Saturation matches the C model: |x| >= %d (6.0) returns %d (positive)\n"
"// or %d (negative), NOT 32767 / 0.\n"
"// Negative inputs use y = 32768 - table[idx] (symmetry).\n"
"// Purely combinational; register the output in the parent design.\n\n"
"module sigmoid_lut32 (\n"
"    input  wire signed [15:0] x_q412,\n"
"    output wire signed [15:0] y_q15\n"
");\n\n"
"    localparam [16:0] LIMIT = 17'd%d;\n\n"
"    wire        neg = x_q412[15];\n"
"    wire [16:0] mag = neg ? (17'd0 - {x_q412[15], x_q412}) : {1'b0, x_q412};  // |x|, up to 32768\n"
"    wire        sat = (mag >= LIMIT);\n\n"
"    // Index = number of thresholds reached (monotonic thermometer code).\n"
"    wire [30:0] ge = {\n",
    LIMIT, tbl[N-1], 32768 - tbl[N-1], LIMIT);
    for (int i = N - 1; i >= 1; --i)
        fprintf(v, "        (mag >= 17'd%d)%s\n", thr[i], i > 1 ? "," : "");
    fprintf(v,
"    };\n\n"
"    reg [4:0] idx;\n"
"    integer k;\n"
"    always @* begin\n"
"        idx = 5'd0;\n"
"        for (k = 0; k < 31; k = k + 1)\n"
"            idx = idx + {4'd0, ge[k]};\n"
"        if (sat) idx = 5'd31;\n"
"    end\n\n"
"    reg [15:0] tbl;\n"
"    always @* begin\n"
"        case (idx)\n");
    for (int i = 0; i < N; ++i)
        fprintf(v, "            5'd%d: tbl = 16'd%d;\n", i, tbl[i]);
    fprintf(v,
"            default: tbl = 16'd0;\n"
"        endcase\n"
"    end\n\n"
"    wire [15:0] y_mag = neg ? (16'd32768 - tbl) : tbl;\n"
"    assign y_q15 = y_mag;\n\n"
"endmodule\n");
    fclose(v);

    FILE *t = fopen(argv[2], "w");
    if (!t) { perror(argv[2]); return 1; }
    for (int x = -32768; x <= 32767; ++x)
        fprintf(t, "%04x %04x\n", (unsigned)(uint16_t)(int16_t)x,
                (unsigned)(uint16_t)sigmoid_lut32_q15((q4_12_t)x));
    fclose(t);
    fprintf(stderr, "wrote %s and 65536 vectors\n", argv[1]);
    return 0;
}
