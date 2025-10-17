module SHIFT_UNIT 
#(
    parameter IN_DATA_WIDTH = 8,  // Input data width for shift operations
    parameter OUT_DATA_WIDTH = 8  // Output data width for shift operations
)(
    input [IN_DATA_WIDTH-1:0]       A,
    input [IN_DATA_WIDTH-1:0]       B,
    input [1:0]                     ALU_FUN,
    input                           Shift_Enable, 
    input                           CLK, 
    input                           RST,
    output reg [OUT_DATA_WIDTH-1:0] Shift_OUT
);

always @(posedge CLK or negedge RST)
 begin 
    if(!RST)
    begin
        Shift_OUT <= 'b0;
    end
    else if (Shift_Enable)
    begin
        case (ALU_FUN)
            2'b00: begin // Logical Right Shift A
                Shift_OUT <= A >> 1;
            end
            2'b01: begin // Logical Left Shift A
                Shift_OUT <= A << 1;
            end
            2'b10: begin // Logical Right Shift B
                Shift_OUT <= B >> 1;
            end
            2'b11: begin // Logical Left Shift B
                Shift_OUT <= B << 1;
            end
        endcase
    end
    else
        begin
            Shift_OUT <= 'b0; // Reset output if not enabled
        end
 end
endmodule