module ASYNC_FIFO #(
    parameter DATA_WIDTH = 8,
    parameter FIFO_DEPTH = 8,
    parameter PTR_WIDTH = 4    
) (
    input                   W_INC, 
    input                   R_INC,
    input                   W_CLK,
    input                   R_CLK,
    input                   W_RST, 
    input                   R_RST,
    input  [DATA_WIDTH-1:0] WR_DATA,
    output [DATA_WIDTH-1:0] RD_DATA,
    output                  FULL,
    output                  EMPTY
);

//Internal Signals
wire [PTR_WIDTH-2:0] WR_ADDR, RD_ADDR;
wire [PTR_WIDTH-1:0] Wptr, Rptr;
wire [PTR_WIDTH-1:0] wq2_ptr, rq2_ptr;

//Instantiate Memory
FIFO_MEM_CNTRL #(
    .DATA_WIDTH(DATA_WIDTH),
    .FIFO_DEPTH(FIFO_DEPTH),
    .PTR_WIDTH(PTR_WIDTH)
) MEMO (
    .WR_ADDR(WR_ADDR),
    .RD_ADDR(RD_ADDR),
    .WR_DATA(WR_DATA),
    .RD_DATA(RD_DATA),
    .W_CLK(W_CLK),
    .W_INC(W_INC),
    .W_RST(W_RST),
    .FULL(FULL)
);

//Instantiate Write Control
FIFO_WR #(
    .PTR_WIDTH(PTR_WIDTH)
) Write (
    .W_CLK(W_CLK),
    .W_INC(W_INC),
    .W_RST(W_RST),
    .WR_ADDR(WR_ADDR),
    .wq2_ptr(wq2_ptr),
    .Wptr(Wptr),
    .FULL(FULL)
);

//Instantiate Read Control
FIFO_RD #(
    .PTR_WIDTH(PTR_WIDTH)
) Read (
    .R_CLK(R_CLK),
    .R_INC(R_INC),
    .R_RST(R_RST),
    .RD_ADDR(RD_ADDR),
    .rq2_ptr(rq2_ptr),
    .Rptr(Rptr),
    .EMPTY(EMPTY)
);

//Instantiate Double Flop Sync For Write
DF_SYNC #(
    .PTR_WIDTH(PTR_WIDTH)
) W_dff (
    .in_ptr(Rptr),
    .out_ptr(wq2_ptr),
    .CLK(W_CLK),
    .RST(W_RST)
);

//Instantiate Double Flop Sync For Read
DF_SYNC #(
    .PTR_WIDTH(PTR_WIDTH)
) R_dff (
    .in_ptr(Wptr),
    .out_ptr(rq2_ptr),
    .CLK(R_CLK),
    .RST(R_RST)
);
endmodule