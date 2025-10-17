module UART_TX_ParityCalc #(
    parameter DATA_WIDTH = 8
) (
    input [DATA_WIDTH-1:0] P_DATA,
    input DATA_VALID,
    input busy,
    input PAR_TYPE, // 0 for even, 1 for odd parity
    input CLK, RST,
    output reg par_bit
);

// Internal register to hold a stable copy of P_DATA
reg [DATA_WIDTH-1:0] data_reg;

//Main Logic
always @(posedge CLK or negedge RST) 
    begin
        if(!RST)
            begin
                par_bit <= 1'b0;
                data_reg <= 'b0;
            end
        else 
            begin
                if (!busy && DATA_VALID)
                    data_reg <= P_DATA;
            
                case (PAR_TYPE)
                    1'b0: par_bit <= ^data_reg;        // Even parity
                    1'b1: par_bit <= ~(^data_reg);     // Odd parity
                endcase
            end
    end
endmodule
