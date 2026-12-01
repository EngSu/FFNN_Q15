`timescale 1ns / 1ps

// Exhaustive self-checking testbench for sigmoid_lut32.
// Every one of the 65,536 Q4.12 inputs is compared with the output of the
// frozen C function sigmoid_lut32_q15() (vectors from export_sigmoid_lut32.c).
// Run from the repository root.

module tb_sigmoid_lut32;

    localparam string VEC_FILE = "data/test_vectors/sigmoid_lut32/sigmoid_lut32_vectors.txt";

    logic signed [15:0] x;
    wire  signed [15:0] y;

    sigmoid_lut32 dut (.x_q412(x), .y_q15(y));

    int fd, rc, n = 0, errors = 0;
    logic [15:0] vx, vy;
    logic seen [0:65535];

    initial begin
        for (int i = 0; i < 65536; i++) seen[i] = 0;
        fd = $fopen(VEC_FILE, "r");
        if (fd == 0) begin $display("FAIL: cannot open %s", VEC_FILE); $finish; end
        while (!$feof(fd)) begin
            rc = $fscanf(fd, "%h %h\n", vx, vy);
            if (rc == 2) begin
                x = $signed(vx);
                #1;
                n++;
                seen[vx] = 1;
                if (y !== $signed(vy)) begin
                    errors++;
                    if (errors <= 20)
                        $display("FAIL x=%0d got=%0d exp=%0d", $signed(vx), y, $signed(vy));
                end
            end
        end
        $fclose(fd);

        for (int i = 0; i < 65536; i++)
            if (!seen[i]) begin errors++; $display("FAIL: input 0x%04x not covered", i); end

        // Spot checks that document the saturation behavior explicitly.
        x = 16'sd24576;  #1; if (y !== 16'sd32687) begin errors++; $display("FAIL: +6.0 -> %0d, expected 32687", y); end
        x = -16'sd24576; #1; if (y !== 16'sd81)    begin errors++; $display("FAIL: -6.0 -> %0d, expected 81", y); end
        x = 16'sd0;      #1; if (y !== 16'sd16384) begin errors++; $display("FAIL: 0 -> %0d, expected 16384", y); end
        x = -16'sd32768; #1; if (y !== 16'sd81)    begin errors++; $display("FAIL: min -> %0d, expected 81", y); end
        x = 16'sd32767;  #1; if (y !== 16'sd32687) begin errors++; $display("FAIL: max -> %0d, expected 32687", y); end

        if (errors == 0) begin
            $display("PASS: %0d inputs, all 65536 covered, 0 mismatches", n);
            $display("ALL SIGMOID LUT TESTS PASSED");
        end else
            $display("FAIL: %0d errors over %0d inputs", errors, n);
        $finish;
    end
endmodule
