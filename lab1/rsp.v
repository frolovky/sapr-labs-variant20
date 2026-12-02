// Signal distributor (variant 20): y = 3,3,3,2,2,2,1,1,1,2.
// Value y = k lights the k-th LED: 1 -> 001, 2 -> 010, 3 -> 100.
module rsp
(
    Q, Y
);
input [9:0] Q;      // state of the shift register
output [2:0] Y;     // Y[2] - LEDG5, Y[1] - LEDG4, Y[0] - LEDG2
reg [2:0] Y;

always @(Q)
    case (Q)
        10'b 00_0000_0001 : Y = 3'b 100;  // 3
        10'b 00_0000_0010 : Y = 3'b 100;  // 3
        10'b 00_0000_0100 : Y = 3'b 100;  // 3
        10'b 00_0000_1000 : Y = 3'b 010;  // 2
        10'b 00_0001_0000 : Y = 3'b 010;  // 2
        10'b 00_0010_0000 : Y = 3'b 010;  // 2
        10'b 00_0100_0000 : Y = 3'b 001;  // 1
        10'b 00_1000_0000 : Y = 3'b 001;  // 1
        10'b 01_0000_0000 : Y = 3'b 001;  // 1
        10'b 10_0000_0000 : Y = 3'b 010;  // 2
        default           : Y = 3'b 000;  // all LEDs off
    endcase

endmodule
