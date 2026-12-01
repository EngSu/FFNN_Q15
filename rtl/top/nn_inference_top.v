`timescale 1ns / 1ps

// SystolicNN-Zynq: complete 784-2-2 fixed-point inference (single image).
//
//   hidden layer (784 MACs/neuron, 64-bit Q30 accumulators)
//     -> Q30 -> Q4.12 round-to-nearest-even + saturate   (q30_to_q412)
//     -> 32-entry sigmoid LUT, Q4.12 -> Q1.15            (sigmoid_lut32)
//     -> output layer, Q1.15 x Q1.15 -> Q30 scores       (output_layer_q15)
//     -> prediction = (score0 >= score1) ? 0 : 1
//
// After the hidden layer's 'done', a 4-stage register pipeline follows. Each
// stage is load-enabled by a valid bit, so every result register holds its
// value until the next inference reaches that stage. 'done' pulses for one
// cycle when 'prediction' and all debug results are valid.
// 'start' is ignored while busy.

module nn_inference_top #(
    parameter IMAGE_FILE = "data/test_vectors/q15_baseline/image_0001_q15.hex",
    parameter W0_FILE    = "data/test_vectors/q15_baseline/hidden_w0_q15.hex",
    parameter W1_FILE    = "data/test_vectors/q15_baseline/hidden_w1_q15.hex",
    parameter OW0_FILE   = "data/test_vectors/q15_baseline/output_w0_q15.hex",
    parameter OW1_FILE   = "data/test_vectors/q15_baseline/output_w1_q15.hex"
)(
    input  wire clk,
    input  wire reset_n,
    input  wire start,

    output wire busy,
    output reg  done,
    output reg  prediction,

    // Intermediate results, valid when 'done' is high.
    output wire signed [63:0] hidden_sum0_q30,
    output wire signed [63:0] hidden_sum1_q30,
    output reg  signed [15:0] hidden_pre0_q412,
    output reg  signed [15:0] hidden_pre1_q412,
    output reg  signed [15:0] act0_q15,
    output reg  signed [15:0] act1_q15,
    output reg  signed [63:0] score0_q30,
    output reg  signed [63:0] score1_q30
);

    wire hid_busy, hid_done;
    reg  v1, v2, v3;

    assign busy = hid_busy | hid_done | v1 | v2 | v3;

    hidden_layer_rom_top #(
        .IMAGE_FILE(IMAGE_FILE),
        .W0_FILE(W0_FILE),
        .W1_FILE(W1_FILE)
    ) u_hidden (
        .clk(clk), .reset_n(reset_n), .start(start & ~busy),
        .busy(hid_busy), .done(hid_done),
        .hidden_sum0_q30(hidden_sum0_q30),
        .hidden_sum1_q30(hidden_sum1_q30),
        .debug_mem_addr(), .debug_read_en(), .debug_pe_valid()
    );

    // Stage 1 input: Q30 -> Q4.12
    wire signed [15:0] pre0_c, pre1_c;
    q30_to_q412 u_conv0 (.acc_q30(hidden_sum0_q30), .q412(pre0_c));
    q30_to_q412 u_conv1 (.acc_q30(hidden_sum1_q30), .q412(pre1_c));

    // Stage 2 input: sigmoid
    wire signed [15:0] act0_c, act1_c;
    sigmoid_lut32 u_sig0 (.x_q412(hidden_pre0_q412), .y_q15(act0_c));
    sigmoid_lut32 u_sig1 (.x_q412(hidden_pre1_q412), .y_q15(act1_c));

    // Stage 3 input: output layer
    wire signed [63:0] score0_c, score1_c;
    output_layer_q15 #(.OW0_FILE(OW0_FILE), .OW1_FILE(OW1_FILE)) u_out (
        .act0_q15(act0_q15), .act1_q15(act1_q15),
        .score0_q30(score0_c), .score1_q30(score1_c)
    );

    always @(posedge clk or negedge reset_n) begin
        if (!reset_n) begin
            v1 <= 1'b0; v2 <= 1'b0; v3 <= 1'b0; done <= 1'b0;
            hidden_pre0_q412 <= 16'sd0; hidden_pre1_q412 <= 16'sd0;
            act0_q15 <= 16'sd0;         act1_q15 <= 16'sd0;
            score0_q30 <= 64'sd0;       score1_q30 <= 64'sd0;
            prediction <= 1'b0;
        end else begin
            v1   <= hid_done;
            v2   <= v1;
            v3   <= v2;
            done <= v3;

            if (hid_done) begin
                hidden_pre0_q412 <= pre0_c;
                hidden_pre1_q412 <= pre1_c;
            end
            if (v1) begin
                act0_q15 <= act0_c;
                act1_q15 <= act1_c;
            end
            if (v2) begin
                score0_q30 <= score0_c;
                score1_q30 <= score1_c;
            end
            if (v3)
                prediction <= (score0_q30 >= score1_q30) ? 1'b0 : 1'b1;
        end
    end

endmodule
