module LOGIC_UNIT 
#(
    parameter IN_DATA_WIDTH  = 8,   // Input data width for logic operations
    parameter OUT_DATA_WIDTH = 8    // Output data width for logic operations
)(
    input [IN_DATA_WIDTH-1:0]       A,
    input [IN_DATA_WIDTH-1:0]       B,
    input [1:0]                     ALU_FUN,
    input                           Logic_Enable, 
    input                           CLK, 
    input                           RST,
    output reg [OUT_DATA_WIDTH-1:0] Logic_OUT
);

always @(posedge CLK or negedge RST) 
begin
    if (!RST) 
    begin
        Logic_OUT <= 'b0;
    end 
    else if (Logic_Enable) 
    begin
        case (ALU_FUN)
            2'b00: begin // AND
                Logic_OUT <= A & B;
            end
            2'b01: begin // OR
                Logic_OUT <= A | B;
            end
            2'b10: begin // NAND
                Logic_OUT <= ~(A & B);
            end
            2'b11: begin // NOR
                Logic_OUT <= ~(A | B);
            end
        endcase
    end 
    else
        begin
            Logic_OUT <= 'b0; // Reset output if not enabled
        end
end
endmodule