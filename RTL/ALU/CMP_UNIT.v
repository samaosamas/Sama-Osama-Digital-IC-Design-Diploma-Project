module CMP_UNIT 
#(
    parameter IN_DATA_WIDTH = 8,  // Input data width for comparison operations
    parameter OUT_DATA_WIDTH = 2  // Output data width for comparison operations
)(
    input [IN_DATA_WIDTH-1:0]       A,
    input [IN_DATA_WIDTH-1:0]       B,
    input [1:0]                     ALU_FUN,
    input                           CMP_Enable, 
    input                           CLK,
    input                           RST,
    output reg [OUT_DATA_WIDTH-1:0] CMP_OUT
);

always @(posedge CLK or negedge RST)
 begin
    if(!RST)
    begin
        CMP_OUT <= 'b0;
    end
    else if (CMP_Enable)
    begin
        case (ALU_FUN)
            2'b01: begin // Equal
                CMP_OUT <= (A == B) ? 'd1 : 'd0;
            end
            2'b10: begin // Greater Than
                CMP_OUT <= (A > B) ? 'd2 : 'd0;
            end
            2'b11: begin // Less Than
                CMP_OUT <= (A < B) ? 'd3 : 'd0;
            end
            default: begin // NOP
                CMP_OUT <= 'b0;
            end
        endcase
    end 
    else
        begin
            CMP_OUT <= 'b0; // Reset output if not enabled
        end
 end
endmodule