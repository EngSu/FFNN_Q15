`timescale 1ns / 1ps

// GENERATED FILE - do not edit by hand.
// Source: simulator/fixed_point/tests/export_sigmoid_lut32.c
// Derived from sigmoid_lut32_q15() in simulator/fixed_point/src/fixed_inference.c.
//
// Q4.12 pre-activation -> Q1.15 sigmoid, 32-entry positive-half LUT.
// Saturation matches the C model: |x| >= 24576 (6.0) returns 32687 (positive)
// or 81 (negative), NOT 32767 / 0.
// Negative inputs use y = 32768 - table[idx] (symmetry).
// Purely combinational; register the output in the parent design.

module sigmoid_lut32 (
    input  wire signed [15:0] x_q412,
    output wire signed [15:0] y_q15
);

    localparam [16:0] LIMIT = 17'd24576;

    wire        neg = x_q412[15];
    wire [16:0] mag = neg ? (17'd0 - {x_q412[15], x_q412}) : {1'b0, x_q412};  // |x|, up to 32768
    wire        sat = (mag >= LIMIT);

    // Index = number of thresholds reached (monotonic thermometer code).
    wire [30:0] ge = {
        (mag >= 17'd24180),
        (mag >= 17'd23387),
        (mag >= 17'd22595),
        (mag >= 17'd21802),
        (mag >= 17'd21009),
        (mag >= 17'd20216),
        (mag >= 17'd19423),
        (mag >= 17'd18631),
        (mag >= 17'd17838),
        (mag >= 17'd17045),
        (mag >= 17'd16252),
        (mag >= 17'd15460),
        (mag >= 17'd14667),
        (mag >= 17'd13874),
        (mag >= 17'd13081),
        (mag >= 17'd12288),
        (mag >= 17'd11496),
        (mag >= 17'd10703),
        (mag >= 17'd9910),
        (mag >= 17'd9117),
        (mag >= 17'd8325),
        (mag >= 17'd7532),
        (mag >= 17'd6739),
        (mag >= 17'd5946),
        (mag >= 17'd5154),
        (mag >= 17'd4361),
        (mag >= 17'd3568),
        (mag >= 17'd2775),
        (mag >= 17'd1982),
        (mag >= 17'd1190),
        (mag >= 17'd397)
    };

    reg [4:0] idx;
    integer k;
    always @* begin
        idx = 5'd0;
        for (k = 0; k < 31; k = k + 1)
            idx = idx + {4'd0, ge[k]};
        if (sat) idx = 5'd31;
    end

    reg [15:0] tbl;
    always @* begin
        case (idx)
            5'd0: tbl = 16'd16384;
            5'd1: tbl = 16'd17965;
            5'd2: tbl = 16'd19516;
            5'd3: tbl = 16'd21011;
            5'd4: tbl = 16'd22427;
            5'd5: tbl = 16'd23746;
            5'd6: tbl = 16'd24955;
            5'd7: tbl = 16'd26048;
            5'd8: tbl = 16'd27023;
            5'd9: tbl = 16'd27883;
            5'd10: tbl = 16'd28634;
            5'd11: tbl = 16'd29285;
            5'd12: tbl = 16'd29843;
            5'd13: tbl = 16'd30319;
            5'd14: tbl = 16'd30723;
            5'd15: tbl = 16'd31064;
            5'd16: tbl = 16'd31351;
            5'd17: tbl = 16'd31591;
            5'd18: tbl = 16'd31792;
            5'd19: tbl = 16'd31960;
            5'd20: tbl = 16'd32099;
            5'd21: tbl = 16'd32215;
            5'd22: tbl = 16'd32311;
            5'd23: tbl = 16'd32390;
            5'd24: tbl = 16'd32456;
            5'd25: tbl = 16'd32511;
            5'd26: tbl = 16'd32556;
            5'd27: tbl = 16'd32593;
            5'd28: tbl = 16'd32623;
            5'd29: tbl = 16'd32649;
            5'd30: tbl = 16'd32670;
            5'd31: tbl = 16'd32687;
            default: tbl = 16'd0;
        endcase
    end

    wire [15:0] y_mag = neg ? (16'd32768 - tbl) : tbl;
    assign y_q15 = y_mag;

endmodule
