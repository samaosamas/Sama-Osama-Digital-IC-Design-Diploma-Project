module DF_SYNC #(
    parameter PTR_WIDTH = 4 // pointer width clog2(FIFO_DEPTH) + 1
) (
    input      [PTR_WIDTH-1:0] in_ptr,
    input                      CLK,
    input                      RST,
    output reg [PTR_WIDTH-1:0] out_ptr
);

// Two flip-flops for synchronization
reg [PTR_WIDTH-1:0] sync_ff1, sync_ff2 ;

always @(posedge CLK or negedge RST)
    begin
        if(!RST)
            begin
                sync_ff1 <= 'b0;
                sync_ff2 <= 'b0;
                out_ptr  <= 'b0;
            end 
        else
            begin
                sync_ff1 <= in_ptr;
                sync_ff2 <= sync_ff1;
                out_ptr  <= sync_ff2;
            end
    end
endmodule