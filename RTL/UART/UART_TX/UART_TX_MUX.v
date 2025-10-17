module UART_TX_MUX (
    input [1:0] mux_sel,
    input       par_bit,
    input       Ser_Data,
    output reg  TX_OUT
);


// Mux logic to select the output based on mux_sel
always @(*) 
    begin
        case (mux_sel)
            2'b00: TX_OUT = 1'b0;       // Start bit
            2'b01: TX_OUT = Ser_Data;   // Serialized data
            2'b10: TX_OUT = par_bit;    // Parity bit
            2'b11: TX_OUT = 1'b1;       // Stop bit
            default: TX_OUT = 1'b1;     // Default case "High"
        endcase
    end
endmodule
