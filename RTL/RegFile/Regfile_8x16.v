module Regfile_8x16 #(
    parameter DATA_WIDTH = 8,
    parameter ADDR_WIDTH = 4
)(
    input                       WrEn, 
    input                       RdEn, 
    input                       CLK, 
    input                       RST,
    input [DATA_WIDTH-1:0]      WrData,
    input [ADDR_WIDTH-1:0]      Address,
    output reg                  RdData_Valid,
    output reg [DATA_WIDTH-1:0] RdData,

    // Direct register outputs
    output reg [DATA_WIDTH-1:0] Reg0,   //ALU Operand A
    output reg [DATA_WIDTH-1:0] Reg1,   //ALU Operand B
    output reg [DATA_WIDTH-1:0] Reg2,   //UART Config
    output reg [DATA_WIDTH-1:0] Reg3    //Div Ratio
);

//16 Registers with 8-bit width
reg [DATA_WIDTH-1:0] Reg_File [15:0];

always @(posedge CLK or negedge RST)
begin
    if(!RST)
        begin
            Reg_File[0]  <= 'b0;
            Reg_File[1]  <= 'b0;
            Reg_File[2]  <= 'b10000000; // Default UART Config: prescale= 32, Parity En=0, Parity Type=0
            Reg_File[3]  <= 'b00100000; // Default Div Ratio= 32
            Reg_File[4]  <= 'b0;
            Reg_File[5]  <= 'b0;
            Reg_File[6]  <= 'b0;
            Reg_File[7]  <= 'b0;
            Reg_File[8]  <= 'b0;
            Reg_File[9]  <= 'b0;
            Reg_File[10] <= 'b0;
            Reg_File[11] <= 'b0;
            Reg_File[12] <= 'b0;
            Reg_File[13] <= 'b0;
            Reg_File[14] <= 'b0;
            Reg_File[15] <= 'b0;
            RdData       <= 'b0;
            RdData_Valid <= 1'b0;
        end
    else
        begin
            if(WrEn && !RdEn)
                begin
                    Reg_File[Address] <= WrData;
                    RdData_Valid <= 1'b0;
                end
            else if (RdEn && !WrEn)
                begin
                    RdData <= Reg_File[Address];
                    RdData_Valid <= 1'b1;
                end
            else
                 begin
                    RdData <= 'b0;
                    RdData_Valid <= 1'b0;
                 end
        end
end

// Continuous assignment to outputs
always @(*) 
    begin
        Reg0 = Reg_File[0];
        Reg1 = Reg_File[1];
        Reg2 = Reg_File[2];
        Reg3 = Reg_File[3];
    end
endmodule
