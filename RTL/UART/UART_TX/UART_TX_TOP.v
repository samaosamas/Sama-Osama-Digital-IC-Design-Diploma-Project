module UART_TX_TOP #(
    parameter DATA_WIDTH = 8
) (
    input [DATA_WIDTH-1:0] P_DATA,
    input  CLK, 
    input  RST,
    input  DATA_VALID,
    input  PAR_EN, 
    input  PAR_TYPE,
    output TX_OUT,
    output busy
);

 // Internal signals
 wire Ser_Data, Ser_Done, Ser_EN;
 wire par_bit;
 wire [1:0] mux_sel;

 // Instantiate the serializer
UART_TX_serializer #(
    .DATA_WIDTH(DATA_WIDTH)
) serializer (
    .P_DATA(P_DATA),
    .CLK(CLK),
    .RST(RST),
    .Ser_EN(Ser_EN),
    .Ser_Data(Ser_Data),
    .Ser_Done(Ser_Done),
    .DATA_VALID(DATA_VALID),
    .busy(busy)
);

//Instantiate the FSM
UART_TX_FSM #(
    .DATA_WIDTH(DATA_WIDTH)
) fsm (
    .DATA_VALID(DATA_VALID),
    .CLK(CLK),
    .RST(RST),
    .Ser_Done(Ser_Done),
    .PAR_EN(PAR_EN),
    .busy(busy),
    .Ser_EN(Ser_EN),
    .mux_sel(mux_sel)
);

// Instantiate the parity calculator
UART_TX_ParityCalc #(
    .DATA_WIDTH(DATA_WIDTH)
) parity_calc (
    .P_DATA(P_DATA),
    .PAR_TYPE(PAR_TYPE),
    .DATA_VALID(DATA_VALID),
    .CLK(CLK),
    .RST(RST),
    .par_bit(par_bit),
    .busy(busy)
);

// Instantiate the multiplexer
UART_TX_MUX mux (
    .mux_sel(mux_sel),
    .par_bit(par_bit),
    .Ser_Data(Ser_Data),
    .TX_OUT(TX_OUT)
);
endmodule