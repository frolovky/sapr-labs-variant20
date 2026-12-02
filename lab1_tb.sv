`timescale 1ns/1ps
module lab1_tb;
    reg C = 0;
    reg [9:0] D;
    wire [2:0] Y;
    reg [2:0] expected;
    integer value, step;
    lab1 dut(.*);
    reg passed = 0;
    initial begin
        // Exercise all switch combinations, including zero and all multi-hot inputs.
        for (value = 0; value < 1024; value = value + 1) begin
            D = value;
            expected = 0;
            for (step = 0; step < 10; step = step + 1)
                if (value == (1 << ((step + 1) % 10)))
                    expected = step < 3 ? 4 : step < 6 || step == 9 ? 2 : 1;
            #25;
            if (Y !== expected)
                $fatal(1, "D=%h Y=%b expected=%b", D, Y, expected);
        end
        $display("PASS lab1: all 1024 switch combinations");
        passed = 1;
    end
endmodule


