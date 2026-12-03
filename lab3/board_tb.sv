`timescale 1ns/1ps
module board_tb;
    reg CLOCK_50 = 0, KEY0_N = 0;
    reg [7:0] SW = 0;
    wire [7:0] LEDR;
    reg passed = 0;
    board_top dut(.*);
    always #10 CLOCK_50 = ~CLOCK_50;

    time previous_phase;
    task phase(input [7:0] expected, input integer ticks);
        time elapsed;
        begin
            @(LEDR);
            if (LEDR !== expected)
                $fatal(1, "Unexpected phase %h (expected %h)", LEDR, expected);
            elapsed = $time - previous_phase;
            if (ticks != 0 && (elapsed < 4000*ticks - 5000 ||
                               elapsed > 4000*ticks + 5000))
                $fatal(1, "Unexpected phase duration %0t", elapsed);
            previous_phase = $time;
            $display("%0t traffic LEDR=%02h", $time, LEDR);
        end
    endtask

    initial begin
        repeat (8) @(negedge CLOCK_50);
        KEY0_N = 1;
        wait (dut.system_i.timer.counter_is_running);
        // Keep the real timer and its handshake. Shorten its period in simulation.
        @(negedge CLOCK_50);
        force dut.system_i.timer.counter_load_value = 199;
        force dut.system_i.timer.internal_counter = 199;
        #1 release dut.system_i.timer.internal_counter;
        if (LEDR !== 8'h09) phase(8'h09, 0);
        else previous_phase = $time;
        phase(8'h0c, 10);
        phase(8'h0a, 120);
        phase(8'h09, 20);
        phase(8'h21, 10);
        phase(8'h11, 60);
        phase(8'h09, 20);
        phase(8'h0c, 10);
        SW = 8'hA5;
        phase(8'hA5, 0);
        SW = 0;
        phase(8'h09, 0);
        passed = 1;
        $display("PASS lab3 Nios II firmware: cycle and switch mirror");

    end

endmodule



