module FIFO_RD #(
    parameter PTR_WIDTH = 4
) (
    input                  R_INC, 
    input                  R_RST,
    input                  R_CLK,
    input  [PTR_WIDTH-1:0] rq2_ptr, //4bits
    output [PTR_WIDTH-1:0] Rptr,    //4bits
    output [PTR_WIDTH-2:0] RD_ADDR, //3bits
    output                 EMPTY
);

reg  [PTR_WIDTH-1:0] Rbin;    // Binary pointer
wire [PTR_WIDTH-1:0] Rgray;   // Gray-coded pointer

// Binary-to-Gray conversion
assign Rgray = (Rbin >> 1) ^ Rbin;

// Assign outputs
assign RD_ADDR = Rbin[PTR_WIDTH-2:0]; 
assign Rptr    = Rgray;

// FIFO empty when next write pointer == read pointer
assign EMPTY = (Rgray == rq2_ptr)? 1'b1 : 1'b0;

always @(posedge R_CLK or negedge R_RST)
    begin
        if(!R_RST)
            begin
                Rbin <= 'b0;
            end
        else if(R_INC && !EMPTY)
            begin
                Rbin <= Rbin + 1'b1;
            end
    end
    
endmodule
