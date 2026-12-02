module lab1(
    input C,
    input [9:0] D,
    output [2:0] Y
);
    wire [9:0] Q;
    Reg1L state_from_switches(C, D, Q);
    rsp distributor(Q, Y);
endmodule
