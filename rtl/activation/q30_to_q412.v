`timescale 1ns / 1ps

// Q30 accumulator -> Q4.12 pre-activation.
// Drops 18 fractional bits with round-to-nearest, ties-to-even,
// then saturates to signed 16 bits.
// Bit-exact with q30_to_q412_rne() in simulator/fixed_point/src/fixed_inference.c.
//
// Implementation note: floor quotient (arithmetic shift) plus a non-negative
// remainder (low 18 bits) is equivalent to the C code's truncate-and-adjust
// form for both signs. Ties go to the even result, so the round-up decision
// uses the parity of the FLOOR quotient (bit 18 of the input).
//
// Purely combinational. Register the output in the parent design.

module q30_to_q412 (
    input  wire signed [63:0] acc_q30,
    output wire signed [15:0] q412
);

    localparam signed [47:0] SAT_MAX =  48'sd32767;
    localparam signed [47:0] SAT_MIN = -48'sd32768;
    localparam [17:0]        HALF    = 18'h20000;   // 2^17

    wire signed [45:0] q_floor = acc_q30 >>> 18;     // floor(acc / 2^18)
    wire        [17:0] rem     = acc_q30[17:0];      // acc - q_floor * 2^18, in [0, 2^18)

    wire round_up = (rem > HALF) || ((rem == HALF) && q_floor[0]);

    // One extra bit of headroom for the +1.
    wire signed [47:0] q_rounded = $signed({{2{q_floor[45]}}, q_floor}) + (round_up ? 48'sd1 : 48'sd0);

    assign q412 = (q_rounded > SAT_MAX) ? 16'sh7FFF :
                  (q_rounded < SAT_MIN) ? 16'sh8000 :
                  q_rounded[15:0];

endmodule
