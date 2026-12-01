`timescale 1ns / 1ps

// End-to-end RTL inference check against the frozen C reference.
// For each selected image the testbench reloads the image ROM, runs one
// inference and compares EVERY intermediate result (hidden sums, Q4.12
// pre-activations, sigmoid outputs, output scores, prediction) with the
// row of expected_inference_all_2115.csv. Run from the repository root.
//
// Default run: the five images that have committed per-image hex files.
// With +ALL (vvp top +ALL) all 2,115 images are run; see scripts/gen_q15_images.py.

module tb_nn_inference_top;

    localparam string CSV_FILE = "data/test_vectors/q15_baseline/expected_inference_all_2115.csv";
    localparam int    NIMG_TOTAL = 2115;
    // Default: the 5 committed images. With +ALL, every image 1..2115 is run from
    // build/q15_images (create it with: python3 scripts/gen_q15_images.py).
    int n_sel = 5;
    int IMG_LIST [];
    string img_dir = "data/test_vectors/q15_baseline";

    logic clk = 0;
    always #5 clk = ~clk;
    logic reset_n = 0;
    logic start = 0;

    wire busy, done, prediction;
    wire signed [63:0] hs0, hs1, sc0, sc1;
    wire signed [15:0] pre0, pre1, a0, a1;

    nn_inference_top dut (
        .clk(clk), .reset_n(reset_n), .start(start),
        .busy(busy), .done(done), .prediction(prediction),
        .hidden_sum0_q30(hs0), .hidden_sum1_q30(hs1),
        .hidden_pre0_q412(pre0), .hidden_pre1_q412(pre1),
        .act0_q15(a0), .act1_q15(a1),
        .score0_q30(sc0), .score1_q30(sc1)
    );

    // Expected rows from the CSV, indexed by image number (1-based).
    longint e_s0 [1:NIMG_TOTAL], e_s1 [1:NIMG_TOTAL];
    int     e_p0 [1:NIMG_TOTAL], e_p1 [1:NIMG_TOTAL];
    int     e_a0 [1:NIMG_TOTAL], e_a1 [1:NIMG_TOTAL];
    longint e_c0 [1:NIMG_TOTAL], e_c1 [1:NIMG_TOTAL];
    int     e_pr [1:NIMG_TOTAL];

    int fd, rc, rows = 0, errors = 0, done_pulses = 0;
    int img, i_s, wait_cycles;
    longint ls0, ls1, lc0, lc1;
    int ip0, ip1, ia0, ia1, ipr, iimg;
    reg [8*256-1:0] header;
    string path;

    always @(posedge clk) if (done) done_pulses++;

    task automatic fail(input string msg);
        begin errors++; $display("FAIL: %s", msg); end
    endtask

    task automatic run_image(input int n);
        int pulses_before;
        begin
            path = $sformatf("%s/image_%04d_q15.hex", img_dir, n);
            $readmemh(path, dut.u_hidden.u_image_rom.mem);
            pulses_before = done_pulses;

            @(negedge clk); start = 1;
            @(negedge clk); start = 0;

            // For image 1 also fire a stray start mid-run; it must be ignored.
            if (n == 1) begin
                repeat (100) @(negedge clk);
                start = 1; @(negedge clk); start = 0;
            end

            wait_cycles = 0;
            while (!done && wait_cycles < 2000) begin
                @(negedge clk); wait_cycles++;
            end
            if (!done) fail($sformatf("image %0d: timeout", n));
            else begin
            if (busy) fail($sformatf("image %0d: busy high while done", n));
            if (hs0 !== e_s0[n] || hs1 !== e_s1[n])
                fail($sformatf("image %0d: hidden sums %0d,%0d exp %0d,%0d", n, hs0, hs1, e_s0[n], e_s1[n]));
            if (pre0 !== e_p0[n][15:0] || pre1 !== e_p1[n][15:0])
                fail($sformatf("image %0d: pre-act %0d,%0d exp %0d,%0d", n, pre0, pre1, e_p0[n], e_p1[n]));
            if (a0 !== e_a0[n][15:0] || a1 !== e_a1[n][15:0])
                fail($sformatf("image %0d: sigmoid %0d,%0d exp %0d,%0d", n, a0, a1, e_a0[n], e_a1[n]));
            if (sc0 !== e_c0[n] || sc1 !== e_c1[n])
                fail($sformatf("image %0d: scores %0d,%0d exp %0d,%0d", n, sc0, sc1, e_c0[n], e_c1[n]));
            if (prediction !== e_pr[n][0])
                fail($sformatf("image %0d: prediction %0d exp %0d", n, prediction, e_pr[n]));

            repeat (10) @(negedge clk);
            if (done_pulses - pulses_before != 1)
                fail($sformatf("image %0d: %0d done pulses, expected 1", n, done_pulses - pulses_before));
            end
        end
    endtask

    initial begin
        if ($test$plusargs("ALL")) begin
            n_sel = NIMG_TOTAL;
            img_dir = "build/q15_images";
            IMG_LIST = new[n_sel];
            for (int k = 0; k < n_sel; k++) IMG_LIST[k] = k + 1;
        end else begin
            IMG_LIST = new[5];
            IMG_LIST[0] = 1; IMG_LIST[1] = 2; IMG_LIST[2] = 3; IMG_LIST[3] = 4; IMG_LIST[4] = 925;
        end
        fd = $fopen(CSV_FILE, "r");
        if (fd == 0) begin $display("FAIL: cannot open %s", CSV_FILE); $finish; end
        rc = $fgets(header, fd);
        while (!$feof(fd)) begin
            rc = $fscanf(fd, "%d,%d,%d,%d,%d,%d,%d,%d,%d,%d\n",
                         iimg, ls0, ls1, ip0, ip1, ia0, ia1, lc0, lc1, ipr);
            if (rc == 10) begin
                e_s0[iimg] = ls0; e_s1[iimg] = ls1;
                e_p0[iimg] = ip0; e_p1[iimg] = ip1;
                e_a0[iimg] = ia0; e_a1[iimg] = ia1;
                e_c0[iimg] = lc0; e_c1[iimg] = lc1;
                e_pr[iimg] = ipr;
                rows++;
            end
        end
        $fclose(fd);
        if (rows != NIMG_TOTAL) begin fail($sformatf("CSV rows %0d != %0d", rows, NIMG_TOTAL)); $finish; end

        repeat (3) @(negedge clk);
        reset_n = 1;
        repeat (2) @(negedge clk);

        for (i_s = 0; i_s < n_sel; i_s++) begin
            run_image(IMG_LIST[i_s]);
            if (errors == 0 && (n_sel <= 5 || IMG_LIST[i_s] % 500 == 0))
                $display("PASS: image %0d (pred=%0d)", IMG_LIST[i_s], e_pr[IMG_LIST[i_s]]);
            if (errors > 20) begin $display("FAIL: too many errors, stopping"); $finish; end
        end

        // Asynchronous reset clears the result registers.
        @(negedge clk); reset_n = 0; #1;
        if (prediction !== 0 || sc0 !== 0 || sc1 !== 0 || a0 !== 0 || pre0 !== 0 || done !== 0)
            fail("asynchronous reset did not clear results");
        else $display("PASS: asynchronous reset");

        if (errors == 0) $display("ALL NN INFERENCE TOP TESTS PASSED (%0d images)", n_sel);
        else             $display("FAIL: %0d errors", errors);
        $finish;
    end

    initial begin
        #400000000;
        $display("FAIL: global watchdog");
        $finish;
    end
endmodule
