module UART_TX_serializer #(
    parameter DATA_WIDTH = 8
) (
    input [DATA_WIDTH-1:0] P_DATA,
    input CLK, RST,
    input Ser_EN,
    input DATA_VALID,
    input busy,
    output reg Ser_Data,
    output reg Ser_Done
);

// Internal signals
    reg [2:0] out_count; // Counter for the number of bits serialized
    reg [DATA_WIDTH-1:0] data_reg; // Register to hold the data to be serialized

// Serializer logic
always @(posedge CLK or negedge RST) 
begin
    if (!RST) 
        begin
            Ser_Data     <= 1'b0;
            Ser_Done     <= 1'b0;
            out_count    <= 3'd0;
            data_reg     <= 'b0;
        end 
    else 
        begin
            if (DATA_VALID && !busy)
                data_reg <= P_DATA;

            if (Ser_EN) 
                begin
                    if (out_count < DATA_WIDTH-1) 
                        begin
                            Ser_Data  <= data_reg[0];
                            data_reg  <= data_reg >> 1;
                            out_count <= out_count + 1;
                            Ser_Done  <= 1'b0;   
                        end
                    else 
                        begin
                            Ser_Data  <= data_reg[0];
                            Ser_Done  <= 1'b1;
                            out_count <= 3'd0;
                        end
                end 
            else 
                begin
                    out_count <= 3'b0;
                    Ser_Data <= 1'b0;
                    Ser_Done <= 1'b0;
                end
        end
end
endmodule
