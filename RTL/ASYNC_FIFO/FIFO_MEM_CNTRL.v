module FIFO_MEM_CNTRL #(
    parameter DATA_WIDTH = 8,
    parameter FIFO_DEPTH = 8,
    parameter PTR_WIDTH = 4
)(
    input [DATA_WIDTH-1:0]  WR_DATA,
    input [PTR_WIDTH-2:0]   WR_ADDR, //3 bits
    input [PTR_WIDTH-2:0]   RD_ADDR, //3 bits
    input                   W_CLK,
    input                   W_INC,
    input                   W_RST,
    input                   FULL,
    output [DATA_WIDTH-1:0] RD_DATA
);

wire WCLK_EN;
reg [DATA_WIDTH-1:0] MEM [0:FIFO_DEPTH-1];
reg [FIFO_DEPTH-1:0] i;

assign RD_DATA = MEM[RD_ADDR];  //Read Data
assign WCLK_EN = W_INC && !FULL;

//Logic for writing
always @(posedge W_CLK or negedge W_RST)
    begin
        if(!W_RST)
            begin
                for(i = 0; i < FIFO_DEPTH; i = i + 1)
                    MEM[i] <= {DATA_WIDTH{1'b0}};
            end
        else if(WCLK_EN)
            begin
                MEM[WR_ADDR] <= WR_DATA;
            end
    end
endmodule
