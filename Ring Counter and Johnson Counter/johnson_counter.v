// =============================================================
//  Johnson (Twisted-Ring) Counter with Control Logic
//  - Synchronous active-high reset  (resets to 4'b0000)
//  - Enable  : counter advances only when en=1
//  - Load    : parallel load of data_in when load=1
//  - Dir     : 0 = forward (shift left, invert MSB into LSB)
//              1 = reverse (shift right, invert LSB into MSB)
// =============================================================

module johnson_counter (
    input        clk,
    input        reset,   // synchronous active-high reset
    input        en,      // clock enable
    input        load,    // parallel load
    input        dir,     // 0=forward, 1=reverse
    input  [3:0] data_in, // parallel load value
    output reg [3:0] q
);

    always @(posedge clk) begin
        if (reset)
            q <= 4'b0000;                  // all-zeros reset state
        else if (load)
            q <= data_in;                  // parallel load
        else if (en) begin
            if (dir == 1'b0)
                q <= {q[2:0], ~q[3]};      // forward: MSB inverted feeds LSB
            else
                q <= {~q[0], q[3:1]};      // reverse: LSB inverted feeds MSB
        end
        // en=0 and no load/reset: hold current state
    end

endmodule
