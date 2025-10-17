module ARITHMETIC_UNIT 
#(
    parameter IN_DATA_WIDTH  = 8, // Input data width for arithmetic operations
    parameter OUT_DATA_WIDTH = 16 // Output data width for arithmetic operations
)(
    input signed [IN_DATA_WIDTH-1:0] A,
    input signed [IN_DATA_WIDTH-1:0] B,
    input        [1:0]               ALU_FUN,
    input                            Arith_Enable, 
    input                            CLK, 
    input                            RST,
    output reg signed [OUT_DATA_WIDTH-1:0] Arith_OUT
);

always @(posedge CLK or negedge RST) 
 begin
    if (!RST) //Active Low Reset
     begin
        Arith_OUT <= 'sb0;
     end
     else if (Arith_Enable)
      begin
        case (ALU_FUN)
            2'b00: begin // Addition
                Arith_OUT <= A + B;
            end
            2'b01: begin // Subtraction
                Arith_OUT <= A - B;
            end
            2'b10: begin // Multiplication
                Arith_OUT <= A * B;
            end
            2'b11: begin // Division
                Arith_OUT <= A / B;
            end
        endcase
      end 
    else
        begin
            Arith_OUT <= 'sb0; // Reset output if not enabled
        end
 end
endmodule