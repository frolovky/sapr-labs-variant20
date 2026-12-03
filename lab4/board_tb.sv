`timescale 1ns/1ps
module board_tb;
    reg CLOCK_50 = 0, KEY0_N = 0;
    reg [7:0] SW = 0;
    wire [7:0] LEDR;
    reg passed = 0;
    board_top dut(.*);
    always #10 CLOCK_50 = ~CLOCK_50;

    initial begin
        repeat (8) @(negedge CLOCK_50);
        KEY0_N = 1;
        wait (LEDR == 8'h14 || LEDR == 8'hff);
        if (LEDR !== 8'h14)
            $fatal(1, "Firmware detected invalid APB readback");
        for (int word = 0; word < 4; word++) begin
            reg [31:0] expected;
            case (word)
                0: expected = 20;
                1: expected = 32'h05012005;
                2: expected = "TOMB";
                3: expected = "MIKH";
            endcase
            for (int octet = 0; octet < 4; octet++) begin
                SW = word + 4 * octet;
                #15000;
                if (LEDR !== expected[octet*8+:8])
                    $fatal(1, "word=%d byte=%d LEDR=%h expected=%h",
                           word, octet, LEDR, expected[octet*8+:8]);
            end
        end
        passed = 1;
        $display("PASS lab4 Nios II firmware: 16 APB readback bytes");

    end

endmodule

