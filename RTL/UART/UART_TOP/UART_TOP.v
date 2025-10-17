module UART_TOP #(
    parameter DATA_WIDTH = 8
) (
    input                   TX_CLK,      //UART TX Clock Signal
    input                   TX_IN_V,     //Input TX data valid signal
    input [DATA_WIDTH-1:0]  TX_IN_P,     //Input TX data byte
    input                   RST,
    input                   RX_CLK,
    input [5:0]             prescale,    //Oversampling Prescale
    input                   RX_IN_S,     //Input RX UART frame
    input                   PAR_EN,
    input                   PAR_TYPE,
    //Outputs
    output                  TX_OUT_S,    //TX Frame Serial Out
    output                  TX_OUT_V,    //TX Out Valid signal
    output [DATA_WIDTH-1:0] RX_OUT_P,    //RX Out Data
    output                  RX_OUT_V,    //RX Out Data Valid signal
    output                  parity_error,
    output                  framing_error
);

//UART TX Instantiation
UART_TX_TOP #(
     .DATA_WIDTH(DATA_WIDTH)
) uart_tx (
    .P_DATA(TX_IN_P),
    .CLK(TX_CLK), 
    .RST(RST),
    .DATA_VALID(TX_IN_V),
    .PAR_EN(PAR_EN), 
    .PAR_TYPE(PAR_TYPE),
    .TX_OUT(TX_OUT_S),
    .busy(TX_OUT_V)
);

//UART RX Instantiation
UART_RX_TOP  #(
     .DATA_WIDTH(DATA_WIDTH)
) uart_rx (
    .RX_IN(RX_IN_S),
    .prescale(prescale),
    .PAR_EN(PAR_EN),
    .PAR_TYPE(PAR_TYPE),
    .CLK(RX_CLK),
    .RST(RST),
    .DATA_VALID(RX_OUT_V),
    .P_DATA(RX_OUT_P),
    .parity_error(parity_error),
    .framing_error(framing_error)
);
endmodule