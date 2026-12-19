// =============================================================
//  counter_top — Top-level wrapper
//  Instantiates both counters and selects output via mode
//
//  Inputs
//  ------
//  clk      : system clock
//  reset    : synchronous active-high reset
//  en       : global clock enable
//  load     : parallel load (shared by both counters)
//  dir      : shift direction (shared by both counters)
//  mode     : 0 = Ring Counter output, 1 = Johnson Counter output
//  data_in  : parallel load value
//
//  Outputs
//  -------
//  q        : 4-bit counter output (selected by mode)
//  mode_out : mirrors current mode for observation
// =============================================================

module counter_top (
    input        clk,
    input        reset,
    input        en,
    input        load,
    input        dir,
    input        mode,    // 0=ring, 1=johnson
    input  [3:0] data_in,
    output [3:0] q,
    output       mode_out
);

    wire [3:0] ring_q;
    wire [3:0] johnson_q;

    // --- Instantiate Ring Counter ---
    ring_counter u_ring (
        .clk     (clk),
        .reset   (reset),
        .en      (en),
        .load    (load),
        .dir     (dir),
        .data_in (data_in),
        .q       (ring_q)
    );

    // --- Instantiate Johnson Counter ---
    johnson_counter u_johnson (
        .clk     (clk),
        .reset   (reset),
        .en      (en),
        .load    (load),
        .dir     (dir),
        .data_in (data_in),
        .q       (johnson_q)
    );

    // --- Output mux ---
    assign q        = (mode == 1'b0) ? ring_q : johnson_q;
    assign mode_out = mode;

endmodule
