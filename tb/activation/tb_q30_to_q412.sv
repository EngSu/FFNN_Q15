`timescale 1ns / 1ps

// Self-checking testbench for q30_to_q412.
// Run from the repository root (paths below are root-relative).
//
// Check 1: directed + pseudo-random vectors produced by the frozen C function
//          q30_to_q412_rne() (see simulator/fixed_point/tests/export_q412_vectors.c).
// Check 2: all hidden_sum*_q30 values in the 2,115-image reference CSV must
//          produce the CSV's hidden_pre*_q412 values.

module tb_q30_to_q412;

    localparam string VEC_FILE = "data/test_vectors/q412_converter/q30_to_q412_vectors.txt";
    localparam string CSV_FILE = "data/test_vectors/q15_baseline/expected_inference_all_2115.csv";

    logic signed [63:0] acc;
    wire  signed [15:0] q412;

    q30_to_q412 dut (.acc_q30(acc), .q412(q412));

    int errors = 0;
    int checks = 0;

    task automatic check(input logic signed [63:0] a, input logic signed [15:0] exp, input string tag);
        acc = a;
        #1;
        checks++;
        if (q412 !== exp) begin
            errors++;
            if (errors <= 20)
                $display("FAIL [%s] acc=%0d got=%0d exp=%0d", tag, a, q412, exp);
        end
    endtask

    int fd, rc, n_vec, n_img;
    logic [63:0] v_acc;
    logic [15:0] v_exp;
    int img, s0, s1, p0, p1, a0, a1, c0, c1, pred;
    longint ls0, ls1, lc0, lc1;
    reg [8*256-1:0] header;

    initial begin
        // ---- Check 1: C-generated vectors ----
        fd = $fopen(VEC_FILE, "r");
        if (fd == 0) begin $display("FAIL: cannot open %s", VEC_FILE); $finish; end
        n_vec = 0;
        while (!$feof(fd)) begin
            rc = $fscanf(fd, "%h %h\n", v_acc, v_exp);
            if (rc == 2) begin
                check($signed(v_acc), $signed(v_exp), "vec");
                n_vec++;
            end
        end
        $fclose(fd);
        $display("INFO: %0d C-generated vectors checked", n_vec);

        // ---- Check 2: dataset hidden_sum -> hidden_pre ----
        fd = $fopen(CSV_FILE, "r");
        if (fd == 0) begin $display("FAIL: cannot open %s", CSV_FILE); $finish; end
        rc = $fgets(header, fd);
        n_img = 0;
        while (!$feof(fd)) begin
            rc = $fscanf(fd, "%d,%d,%d,%d,%d,%d,%d,%d,%d,%d\n",
                         img, ls0, ls1, p0, p1, a0, a1, lc0, lc1, pred);
            if (rc == 10) begin
                check(ls0, p0[15:0], "csv0");
                check(ls1, p1[15:0], "csv1");
                n_img++;
            end
        end
        $fclose(fd);
        $display("INFO: %0d dataset images (2 hidden sums each) checked", n_img);

        if (n_vec == 0 || n_img != 2115) begin
            errors++;
            $display("FAIL: unexpected counts (vectors=%0d, images=%0d, expected 2115)", n_vec, n_img);
        end

        if (errors == 0) begin
            $display("PASS: %0d total checks, 0 mismatches", checks);
            $display("ALL Q30->Q4.12 CONVERTER TESTS PASSED");
        end else
            $display("FAIL: %0d mismatches in %0d checks", errors, checks);
        $finish;
    end
endmodule
