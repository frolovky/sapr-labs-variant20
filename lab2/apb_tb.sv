`timescale 1ns/1ps
module apb_tb;
    parameter DEMO_MODE = 0;
    reg pclk = 0, presetn = 0;
    always #10 pclk = ~pclk;
    wire psel, penable, pwrite, pready, pslverr;
    wire [31:0] paddr, pwdata, prdata;

    apb_master master(.*);
    apb_slave #(.DEMO_MODE(DEMO_MODE)) slave(.*);

    reg passed = 0;
    initial begin
        repeat (3) @(negedge pclk);
        presetn = 1;
        if (DEMO_MODE) begin
            master.transfer(1, 0, 0, 0, 0);
            master.transfer(0, 0, 0, 32'hAAAA_AAAA, 0);
            master.transfer(1, 0, 1, 0, 0);
            master.transfer(0, 0, 0, 32'h5555_5555, 0);
        end else begin
            master.transfer(0, 0, 0, 0, 0);
            master.transfer(1, 0, 20, 0, 0);
            master.transfer(1, 4, 32'h05012005, 0, 0);
            master.transfer(1, 8, "TOMB", 0, 0);
            master.transfer(1, 12, "MIKH", 0, 0);
            master.transfer(0, 0, 0, 20, 0);
            master.transfer(0, 4, 0, 32'h05012005, 0);
            master.transfer(0, 8, 0, "TOMB", 0);
            master.transfer(0, 12, 0, "MIKH", 0);
            master.transfer(1, 32'h100, 42, 0, 1);
            master.transfer(0, 3, 0, 0, 1);
            master.transfer(0, 0, 0, 20, 0);
            presetn = 0;
            repeat (2) @(negedge pclk);
            presetn = 1;
            master.transfer(0, 12, 0, 0, 0);
        end
        $display("PASS lab2 DEMO_MODE=%0d", DEMO_MODE);
        passed = 1;
    end
    initial #10000 $fatal(1, "Timeout");
endmodule


