module FIFO_WR #(
    parameter PTR_WIDTH = 4
) (
    input                  W_INC, 
    input                  W_RST,
    input                  W_CLK,
    input  [PTR_WIDTH-1:0] wq2_ptr, //4bits
    output [PTR_WIDTH-1:0] Wptr,    //4bits
    output [PTR_WIDTH-2:0] WR_ADDR, //3bits
    output                 FULL
);
 
    reg  [PTR_WIDTH-1:0] Wbin;    // Binary pointer
    wire [PTR_WIDTH-1:0] Wgray;   // Gray-coded pointer

    // Binary-to-Gray conversion
    assign Wgray = (Wbin >> 1) ^ Wbin;

    // Assign outputs
    assign WR_ADDR = Wbin[PTR_WIDTH-2:0]; 
    assign Wptr    = Wgray;

    // Next pointer
    wire [PTR_WIDTH-1:0] Wbin_plus1  = Wbin + 1'b1;
    wire [PTR_WIDTH-1:0] Wgray_plus1 = (Wbin_plus1 >> 1) ^ Wbin_plus1;

    // FIFO full when next write pointer == read pointer with MSBs different
    assign FULL = ((Wgray_plus1[PTR_WIDTH-1]  != wq2_ptr[PTR_WIDTH-1]) &   // MSB differs
                (Wgray_plus1[PTR_WIDTH-2]   != wq2_ptr[PTR_WIDTH-2]) &   // next MSB differs
                (Wgray_plus1[PTR_WIDTH-3:0] == wq2_ptr[PTR_WIDTH-3:0]))?  // lower bits equal
                1'b1 : 1'b0;

    // Increment Pointer
    always @(posedge W_CLK or negedge W_RST) 
        begin
            if (!W_RST) 
                begin
                    Wbin <= 'b0;
                end 
            else if (W_INC && !FULL)
                begin
                    Wbin <= Wbin + 1'b1;
                end
        end
endmodule
