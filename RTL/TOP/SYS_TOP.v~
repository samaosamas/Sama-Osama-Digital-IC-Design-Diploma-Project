module SYS_TOP #(
    parameter DATA_WIDTH = 8,
    parameter RF_ADDR = 4
) (
    input   wire                          RST_N,
    input   wire                          UART_CLK,
    input   wire                          REF_CLK,
    input   wire                          UART_RX_IN,
    output  wire                          UART_TX_O,
    output  wire                          parity_error,
    output  wire                          framing_error
);

//Internal wires
wire                                   SYNC_UART_RST,
                                       SYNC_REF_RST;
									   
wire					               TX_CLK;
wire					               RX_CLK;


wire      [DATA_WIDTH-1:0]             Operand_A,
                                       Operand_B,
									   UART_Config,
									   DIV_RATIO;
									   
wire      [DATA_WIDTH-1:0]             DIV_RATIO_RX;
									   
wire      [DATA_WIDTH-1:0]             UART_RX_OUT;
wire         						   UART_RX_V_OUT;
wire      [DATA_WIDTH-1:0]			   UART_RX_SYNC;
wire                                   UART_RX_V_SYNC;

wire      [DATA_WIDTH-1:0]             UART_TX_IN;
wire        						   UART_TX_VLD;
wire      [DATA_WIDTH-1:0]             UART_TX_SYNC;
wire        						   UART_TX_EMPTY;

wire                                   UART_TX_Busy;	
wire                                   UART_TX_Busy_PULSE;	
									   
wire                                   RF_WrEn;
wire                                   RF_RdEn;
wire      [RF_ADDR-1:0]                RF_Address;
wire      [DATA_WIDTH-1:0]             RF_WrData;
wire      [DATA_WIDTH-1:0]             RF_RdData;
wire                                   RF_RdData_VLD;									   

wire                                   CLKG_EN;
wire                                   ALU_EN;
wire      [3:0]                        ALU_FUN; 
wire      [DATA_WIDTH*2-1:0]           ALU_OUT;
wire                                   ALU_OUT_VLD; 
									   
wire                                   ALU_CLK ;								   

wire                                   FIFO_FULL ;
	
wire                                   CLKDIV_EN ;

///********************************************************///
//////////////////// Reset synchronizers /////////////////////
///********************************************************///

RST_SYNC #(
    .NUM_STAGES(2)
) rst_sync1 (
    .RST(RST_N),
    .CLK(REF_CLK),
    .SYNC_RST(SYNC_REF_RST)
);

RST_SYNC #(
    .NUM_STAGES(2)
) rst_sync2 (
    .RST(RST_N),
    .CLK(UART_CLK),
    .SYNC_RST(SYNC_UART_RST)
);

///********************************************************///
////////////////////// Data Synchronizer /////////////////////
///********************************************************///

DATA_SYNC #(
    .NUM_STAGES(2),
	.BUS_WIDTH(DATA_WIDTH)
) data_sync (
    .CLK(REF_CLK),
    .RST(SYNC_REF_RST),
    .unsync_bus(UART_RX_OUT),
    .bus_enable(UART_RX_V_OUT),
    .sync_bus(UART_RX_SYNC),
    .enable_pulse(UART_RX_V_SYNC)
);

///********************************************************///
///////////////////////// Async FIFO /////////////////////////
///********************************************************///

ASYNC_FIFO #(
    .DATA_WIDTH(DATA_WIDTH),
    .FIFO_DEPTH(8),
    .PTR_WIDTH(4)   
) fifo (
    .W_INC(UART_TX_VLD),
    .R_INC(UART_TX_Busy_PULSE),
    .W_CLK(REF_CLK),
    .R_CLK(TX_CLK),
    .W_RST(SYNC_REF_RST),
    .R_RST(SYNC_UART_RST),
    .WR_DATA(UART_TX_IN),
    .RD_DATA(UART_TX_SYNC),
    .FULL(FIFO_FULL),
    .EMPTY(UART_TX_EMPTY)
);

///********************************************************///
//////////////////////// Pulse Generator /////////////////////
///********************************************************///

PULSE_GEN pulse_gen (
    .CLK(TX_CLK),
    .RST(SYNC_UART_RST),
    .LVL_SIG(UART_TX_Busy),
    .PULSE_SIG(UART_TX_Busy_PULSE)
);

///********************************************************///
//////////// Clock Divider for UART_TX Clock /////////////////
///********************************************************///
 
CLK_Divider #(
    .DIV_RATIO_WIDTH(8)
) tx_clk_div (
    .i_div_ratio(DIV_RATIO), 
    .i_ref_clk(UART_CLK),
    .i_rst_n(SYNC_UART_RST),
    .i_clk_en(CLKDIV_EN),
    .o_div_clk(TX_CLK) 
);

///********************************************************///
/////////////////////// Custom Mux Clock /////////////////////
///********************************************************///

MUX_CLKDIV #(
    .DIV_RATIO_WIDTH(8)
) mux ( 
    .prescale(UART_Config[7:2]),
    .mux_div_ratio(DIV_RATIO_RX)
);

///********************************************************///
//////////// Clock Divider for UART_RX Clock /////////////////
///********************************************************///

CLK_Divider #(
    .DIV_RATIO_WIDTH(8)
) rx_clk_div (
    .i_div_ratio(DIV_RATIO_RX), 
    .i_ref_clk(UART_CLK),
    .i_rst_n(SYNC_UART_RST),
    .i_clk_en(CLKDIV_EN),
    .o_div_clk(RX_CLK) 
);

///********************************************************///
///////////////////////// Clock Gating ///////////////////////
///********************************************************///

// Gated clock cell instance
TLATNTSCAX2M u_icg (
    .CK  (REF_CLK),   // input reference clock
    .E   (CLKG_EN),   // clock enable
    .SE  (1'b0),        // scan enable
    .ECK (ALU_CLK)    // gated clock output
);

///********************************************************///
/////////////////////////// UART /////////////////////////////
///********************************************************///

UART_TOP #(
    .DATA_WIDTH(DATA_WIDTH)
) uart (
    .TX_CLK(TX_CLK),
    .TX_IN_V(!UART_TX_EMPTY),
    .TX_IN_P(UART_TX_SYNC),
    .RST(SYNC_UART_RST),
    .RX_CLK(RX_CLK),
    .prescale(UART_Config[7:2]),
    .RX_IN_S(UART_RX_IN),
    .PAR_EN(UART_Config[0]),
    .PAR_TYPE(UART_Config[1]),
    .TX_OUT_S(UART_TX_O),
    .TX_OUT_V(UART_TX_Busy),
    .RX_OUT_P(UART_RX_OUT),
    .RX_OUT_V(UART_RX_V_OUT),
    .parity_error(parity_error),
    .framing_error(framing_error)
);


///********************************************************///
/////////////////////// Register File ////////////////////////
///********************************************************///

Regfile_8x16 #(
    .DATA_WIDTH(8),
    .ADDR_WIDTH(4)
) regfile (
    .CLK(REF_CLK),
    .RST(SYNC_REF_RST),
    .WrEn(RF_WrEn),
    .RdEn(RF_RdEn),
    .Address(RF_Address),
    .WrData(RF_WrData),
    .RdData(RF_RdData),
    .RdData_Valid(RF_RdData_VLD),
    .Reg0(Operand_A),
    .Reg1(Operand_B),
    .Reg2(UART_Config),
    .Reg3(DIV_RATIO)
);


///********************************************************///
//////////////////////////// ALU /////////////////////////////
///********************************************************///

ALU_TOP #(
    .IN_DATA_WIDTH(DATA_WIDTH),
    .ARITHMETIC_WIDTH(16),
    .LOGIC_WIDTH(8),
    .SHIFT_WIDTH(8),
    .CMP_WIDTH(2)
) alu (
    .A(Operand_A), 
    .B(Operand_B),
    .ALU_FUN(ALU_FUN),
    .ALU_EN(ALU_EN),
    .CLK(ALU_CLK), 
    .RST(SYNC_REF_RST),
    .ALU_OUT(ALU_OUT), 
    .OUT_VALID(ALU_OUT_VLD)
);

///********************************************************///
//////////////////// System Controller ///////////////////////
///********************************************************///

SYS_CTRL #(
    .DATA_WIDTH(DATA_WIDTH),
    .ALU_OUT_WIDTH(16)
) cntrl (
    .CLK(REF_CLK),
    .RST(SYNC_REF_RST),
    .RdData(RF_RdData),
    .RdData_Valid(RF_RdData_VLD),
    .RX_P_DATA(UART_RX_SYNC),
    .RX_D_VLD(UART_RX_V_SYNC),
    .ALU_FUN(ALU_FUN),
    .ALU_OUT(ALU_OUT),
    .ALU_EN(ALU_EN),
    .OUT_VALID(ALU_OUT_VLD),
    .CLK_EN(CLKG_EN),
    .Address(RF_Address),
    .WrEn(RF_WrEn),
    .RdEn(RF_RdEn),
    .WrData(RF_WrData),
    .TX_P_DATA(UART_TX_IN),
    .TX_D_VLD(UART_TX_VLD),
    .clk_div_en(CLKDIV_EN),   
    .FIFO_FULL(FIFO_FULL)
);
endmodule
