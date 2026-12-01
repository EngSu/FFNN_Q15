`timescale 1ns / 1ps

// Output layer: 2 hidden activations (Q1.15) -> 2 output scores (Q30).
// score_k = act0 * w[0][k] + act1 * w[1][k]   (no bias, matches fixed_inference.c)
//
// Weight files hold one weight per line: line j of output_w<k>_q15.hex is
// output_weights[j][k]. Combinational; the parent registers the result.
//
// Note: relative file paths are resolved from the simulator/synthesis
// working directory. Override OW0_FILE / OW1_FILE with absolute paths in
// Vivado if the default does not resolve.

module output_layer_q15 #(
    parameter OW0_FILE = "data/test_vectors/q15_baseline/output_w0_q15.hex",
    parameter OW1_FILE = "data/test_vectors/q15_baseline/output_w1_q15.hex"
)(
    input  wire signed [15:0] act0_q15,
    input  wire signed [15:0] act1_q15,
    output wire signed [63:0] score0_q30,
    output wire signed [63:0] score1_q30
);

    reg signed [15:0] ow0 [0:1];
    reg signed [15:0] ow1 [0:1];

    initial begin
        $readmemh(OW0_FILE, ow0);
        $readmemh(OW1_FILE, ow1);
    end

    wire signed [31:0] p00 = act0_q15 * ow0[0];
    wire signed [31:0] p10 = act1_q15 * ow0[1];
    wire signed [31:0] p01 = act0_q15 * ow1[0];
    wire signed [31:0] p11 = act1_q15 * ow1[1];

    assign score0_q30 = $signed({{32{p00[31]}}, p00}) + $signed({{32{p10[31]}}, p10});
    assign score1_q30 = $signed({{32{p01[31]}}, p01}) + $signed({{32{p11[31]}}, p11});

endmodule
