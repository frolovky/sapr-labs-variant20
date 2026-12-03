module board_top(
    input CLOCK_50, KEY0_N,
    input [7:0] SW,
    output [7:0] LEDR
);
    // Switches are asynchronous to the 50 MHz clock.
    reg [7:0] sw_meta = 0;
    reg [7:0] sw_sync = 0;
    always @(posedge CLOCK_50) begin
        sw_meta <= SW;
        sw_sync <= sw_meta;
    end

    nios_system system_i(
        .clk_clk(CLOCK_50),
        .reset_reset_n(KEY0_N),
        .switches_export(sw_sync),
        .leds_export(LEDR)
    );
endmodule
