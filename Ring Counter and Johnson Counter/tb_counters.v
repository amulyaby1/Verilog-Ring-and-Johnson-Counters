`timescale 1ns / 1ps

// =============================================================
//  Testbench for counter_top (Ring + Johnson with Control Logic)
//
//  Test plan:
//   1. Reset behaviour
//   2. Ring counter — forward direction, en=1
//   3. Ring counter — enable pause/resume
//   4. Ring counter — parallel load
//   5. Ring counter — reverse direction
//   6. Johnson counter — forward direction, en=1
//   7. Johnson counter — enable pause/resume
//   8. Johnson counter — parallel load
//   9. Johnson counter — reverse direction
//  10. Mode switching mid-run
// =============================================================

module tb_counters;

    // ------- DUT signals -------
    reg        clk;
    reg        reset;
    reg        en;
    reg        load;
    reg        dir;
    reg        mode;
    reg  [3:0] data_in;
    wire [3:0] q;
    wire       mode_out;

    // ------- Instantiate DUT -------
    counter_top dut (
        .clk     (clk),
        .reset   (reset),
        .en      (en),
        .load    (load),
        .dir     (dir),
        .mode    (mode),
        .data_in (data_in),
        .q       (q),
        .mode_out(mode_out)
    );

    // ------- Clock: 10 ns period -------
    initial clk = 0;
    always #5 clk = ~clk;

    // ------- VCD dump -------
    initial begin
        $dumpfile("counters.vcd");
        $dumpvars(0, tb_counters);
    end

    // ------- Monitor -------
    initial begin
        $monitor("[%0t ns]  reset=%b en=%b load=%b dir=%b mode=%b data_in=%b | q=%b",
                 $time, reset, en, load, dir, mode, data_in, q);
    end

    // ------- Helper task: run N rising edges -------
    task run_cycles;
        input integer n;
        integer i;
        begin
            for (i = 0; i < n; i = i + 1) begin
                @(posedge clk); #1;
            end
        end
    endtask

    // ------- Main stimulus -------
    initial begin

        // ---- defaults ----
        reset   = 1; en = 0; load = 0; dir = 0;
        mode    = 0; data_in = 4'b0000;

        // ===================================================
        // TEST 1 — Reset
        // ===================================================
        $display("\n=== TEST 1: Reset ===");
        @(posedge clk); #1;
        reset = 0;
        $display("After reset deasserted: ring should be 4'b0001");

        // ===================================================
        // TEST 2 — Ring counter, forward (dir=0), 8 cycles
        // ===================================================
        $display("\n=== TEST 2: Ring counter — forward, 8 cycles ===");
        mode = 0; dir = 0; en = 1;
        run_cycles(8);

        // ===================================================
        // TEST 3 — Ring counter, enable pause
        // ===================================================
        $display("\n=== TEST 3: Ring counter — enable pause (2 cycles hold) ===");
        en = 0;
        run_cycles(2);
        $display("Counter should have held value above");
        en = 1;
        run_cycles(4);

        // ===================================================
        // TEST 4 — Ring counter, parallel load
        // ===================================================
        $display("\n=== TEST 4: Ring counter — parallel load 4'b1010 ===");
        data_in = 4'b1010; load = 1;
        @(posedge clk); #1;
        load = 0;
        $display("Ring q should be 4'b1010");
        run_cycles(4);

        // ===================================================
        // TEST 5 — Ring counter, reverse direction (dir=1)
        // ===================================================
        $display("\n=== TEST 5: Ring counter — reverse direction, 8 cycles ===");
        reset = 1; @(posedge clk); #1; reset = 0;
        dir = 1;
        run_cycles(8);

        // ===================================================
        // TEST 6 — Johnson counter, forward (dir=0), 8 cycles
        // ===================================================
        $display("\n=== TEST 6: Johnson counter — forward, 8 cycles ===");
        reset = 1; @(posedge clk); #1; reset = 0;
        mode = 1; dir = 0; en = 1;
        run_cycles(8);

        // ===================================================
        // TEST 7 — Johnson counter, enable pause
        // ===================================================
        $display("\n=== TEST 7: Johnson counter — enable pause (2 cycles hold) ===");
        en = 0;
        run_cycles(2);
        $display("Counter should have held value");
        en = 1;
        run_cycles(4);

        // ===================================================
        // TEST 8 — Johnson counter, parallel load
        // ===================================================
        $display("\n=== TEST 8: Johnson counter — parallel load 4'b1100 ===");
        data_in = 4'b1100; load = 1;
        @(posedge clk); #1;
        load = 0;
        $display("Johnson q should be 4'b1100");
        run_cycles(4);

        // ===================================================
        // TEST 9 — Johnson counter, reverse direction (dir=1)
        // ===================================================
        $display("\n=== TEST 9: Johnson counter — reverse direction, 8 cycles ===");
        reset = 1; @(posedge clk); #1; reset = 0;
        dir = 1;
        run_cycles(8);

        // ===================================================
        // TEST 10 — Hot mode switch (ring -> johnson mid-run)
        // ===================================================
        $display("\n=== TEST 10: Mode switch ring->johnson mid-run ===");
        reset = 1; @(posedge clk); #1; reset = 0;
        mode = 0; dir = 0; en = 1;
        run_cycles(4);
        $display("Switching to Johnson counter...");
        mode = 1;
        run_cycles(4);

        $display("\n=== All tests complete ===");
        $finish;
    end

endmodule
