module avalon_apb(
    input clk, reset_n,
    input [1:0] address,
    input read, write,
    input [31:0] writedata,
    output [31:0] readdata,
    output waitrequest
);
    localparam IDLE = 0, SETUP = 1, ACCESS = 2;
    reg [1:0] state;
    reg [31:0] paddr, pwdata;
    reg pwrite;
    wire psel = state != IDLE;
    wire penable = state == ACCESS;
    wire pready, pslverr;

    // Avalon presents a register index. APB uses byte offsets.
    // Hold Avalon stalled until the APB ACCESS is completed.
    assign waitrequest = !penable || !pready;

    always @(posedge clk or negedge reset_n)
        if (!reset_n) begin
            state <= IDLE;
            paddr <= 0;
            pwdata <= 0;
            pwrite <= 0;
        end else begin
            case (state)
                IDLE: if (read || write) begin
                    paddr <= {28'b0, address, 2'b00};
                    pwdata <= writedata;
                    pwrite <= write;
                    state <= SETUP;
                end
                SETUP: state <= ACCESS;
                ACCESS: if (pready) state <= IDLE;
                default: state <= IDLE;
            endcase
        end

    apb_slave peripheral(
        .pclk(clk), .presetn(reset_n), .psel(psel), .penable(penable),
        .paddr(paddr), .pwdata(pwdata), .pwrite(pwrite),
        .pready(pready), .pslverr(pslverr), .prdata(readdata)
    );
endmodule
