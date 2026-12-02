// Shift-left-by-1 register, 10 bits, ring, one-hot (variant 20).
// D[9:0] - next state of the register, set by switches SW[9..0].
// Q[9:0] - current state, from which the register moves to D
// by a left shift: Q(t+1) = Q(t) << 1, after 10_0000_0000 comes 00_0000_0001.
module Reg1L
(
    C, D, Q
);
input C;            // clock (pin A4)
input [9:0] D;      // next state of the register
output [9:0] Q;     // current state of the register
reg [9:0] Q;

always @(D)
    case (D)
        10'b 00_0000_0001 : Q = 10'b 10_0000_0000;
        10'b 00_0000_0010 : Q = 10'b 00_0000_0001;
        10'b 00_0000_0100 : Q = 10'b 00_0000_0010;
        10'b 00_0000_1000 : Q = 10'b 00_0000_0100;
        10'b 00_0001_0000 : Q = 10'b 00_0000_1000;
        10'b 00_0010_0000 : Q = 10'b 00_0001_0000;
        10'b 00_0100_0000 : Q = 10'b 00_0010_0000;
        10'b 00_1000_0000 : Q = 10'b 00_0100_0000;
        10'b 01_0000_0000 : Q = 10'b 00_1000_0000;
        10'b 10_0000_0000 : Q = 10'b 01_0000_0000;
        default           : Q = 10'b 00_0000_0000;  // invalid switch combination
    endcase

endmodule

