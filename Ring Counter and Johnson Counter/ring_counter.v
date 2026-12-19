// =============================================================
//  Ring Counter with Control Logic
//  - Synchronous active-high reset  (resets to 4'b0001)
//  - Enable  : counter advances only when en=1
//  - Load    : parallel load of data_in when load=1
//  - Dir     : 0 = rotate right (LSB->MSB), 1 = rotate left (MSB->LSB)
// =============================================================

module ring_counter (
    input        clk,
    input        reset,   // synchronous active-high reset
    input        en,      // clock enable
    input        load,    // parallel load
    input        dir,     // 0=right, 1=left
    input  [3:0] data_in, // parallel load value
    output reg [3:0] q
);

    always @(posedge clk) begin
        if (reset)
            q <= 4'b0001;           // one-hot reset state
        else if (load)
            q <= data_in;           // parallel load
        else if (en) begin
            if (dir == 1'b0)
                q <= {q[0], q[3:1]};  // rotate right
            else
                q <= {q[2:0], q[3]};  // rotate left
        end
        // en=0 and no load/reset: hold current state
    end

endmodule
