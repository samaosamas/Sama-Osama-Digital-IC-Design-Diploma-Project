module RST_SYNC #(
    parameter NUM_STAGES = 2
)(
    input  RST,
    input  CLK,
    output SYNC_RST
);

reg [NUM_STAGES-1:0] SYNC_RST_reg;

//----------------- Multi flop synchronizer --------------
always @(posedge CLK or negedge RST)
    begin
        if(!RST)  // active Low
            begin
                SYNC_RST_reg <= 'b0;  // all flops cleared
            end
        else
            begin
                SYNC_RST_reg <= {SYNC_RST_reg[NUM_STAGES-2:0], 1'b1}; // shift in 1's
            end
    end

//----------------- Output assignment -----------------
assign SYNC_RST = SYNC_RST_reg[NUM_STAGES-1];

endmodule
