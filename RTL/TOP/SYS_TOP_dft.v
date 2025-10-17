module SYS_TOP #(
    parameter DATA_WIDTH    = 8,
    parameter RF_ADDR       = 4,
    parameter NUM_OF_CHAINS = 5
) (
    input   wire                          RST_N,
    input   wire                          UART_CLK,
    input   wire                          REF_CLK,
    input   wire                          UART_RX_IN,
    output  wire                          UART_TX_O,
    output  wire                          parity_error,
    output  wire                          framing_error,

    ///////////////// DFT Signals /////////////////////
    input   wire  [NUM_OF_CHAINS-1:0]     SI,
    input   wire                          SE,
    input   wire                          scan_clk,
    input   wire                          scan_rst,
    input   wire                          test_mode,
    output  wire  [NUM_OF_CHAINS-1:0]     SO
);

/////////////////////////////
// Internal wires
/////////////////////////////
wire                                   SYNC_UART_RST;
wire                                   SYNC_REF_RST;

wire                                   TX_CLK;
wire                                   RX_CLK;
wire                                   ALU_CLK;

wire [DATA_WIDTH-1:0]                  Operand_A,
                                       Operand_B,
                                       UART_Config,
                                       DIV_RATIO,
                                       DIV_RATIO_RX;

wire [DATA_WIDTH-1:0]                  UART_RX_OUT;
wire                                   UART_RX_V_OUT;
wire [DATA_WIDTH-1:0]                  UART_RX_SYNC;
wire                                   UART_RX_V_SYNC;

wire [DATA_WIDTH-1:0]                  UART_TX_IN;
wire                                   UART_TX_VLD;
wire [DATA_WIDTH-1:0]                  UART_TX_SYNC;
wire                                   UART_TX_EMPTY;

wire                                   UART_TX_Busy;
wire                                   UART_TX_Busy_PULSE;

wire                                   RF_WrEn;
wire                                   RF_RdEn;
wire [RF_ADDR-1:0]                     RF_Address;
wire [DATA_WIDTH-1:0]                  RF_WrData;
wire [DATA_WIDTH-1:0]                  RF_RdData;
wire                                   RF_RdData_VLD;

wire                                   CLKG_EN;
wire                                   ALU_EN;
wire [3:0]                             ALU_FUN;
wire [DATA_WIDTH*2-1:0]                ALU_OUT;
wire                                   ALU_OUT_VLD;

wire                                   FIFO_FULL;
wire                                   CLKDIV_EN;

/////////////////////////////
// Muxed top-level clocks & resets (DFT)
/////////////////////////////
wire REF_CLK_mux;
wire UART_CLK_mux;
wire TX_CLK_mux;
wire RX_CLK_mux;
wire ALU_CLK_mux;
wire RST_N_mux;
wire SYNC_REF_RST_mux;
wire SYNC_UART_RST_mux;

assign REF_CLK_mux       = (test_mode) ? scan_clk : REF_CLK;
assign UART_CLK_mux      = (test_mode) ? scan_clk : UART_CLK;
assign TX_CLK_mux        = (test_mode) ? scan_clk : TX_CLK;
assign RX_CLK_mux        = (test_mode) ? scan_clk : RX_CLK;
assign ALU_CLK_mux       = (test_mode) ? scan_clk : ALU_CLK;

assign RST_N_mux         = (test_mode) ? scan_rst : RST_N;
assign SYNC_REF_RST_mux  = (test_mode) ? scan_rst : SYNC_REF_RST;
assign SYNC_UART_RST_mux = (test_mode) ? scan_rst : SYNC_UART_RST;

/////////////////////////////
// Reset Synchronizers //
/////////////////////////////
RST_SYNC #(.NUM_STAGES(2)) rst_sync1 (
    .RST(RST_N_mux),         // muxed reset: scan_rst when in test
    .CLK(REF_CLK_mux),       // muxed clock: scan_clk when in test
    .SYNC_RST(SYNC_REF_RST)
);

RST_SYNC #(.NUM_STAGES(2)) rst_sync2 (
    .RST(RST_N_mux),
    .CLK(UART_CLK_mux),
    .SYNC_RST(SYNC_UART_RST)
);

/////////////////////////////
// Data Synchronizer
/////////////////////////////
DATA_SYNC #(.NUM_STAGES(2), .BUS_WIDTH(DATA_WIDTH)) data_sync (
    .CLK(REF_CLK_mux),
    .RST(SYNC_REF_RST_mux),
    .unsync_bus(UART_RX_OUT),
    .bus_enable(UART_RX_V_OUT),
    .sync_bus(UART_RX_SYNC),
    .enable_pulse(UART_RX_V_SYNC)
);

/////////////////////////////
// Async FIFO
/////////////////////////////
ASYNC_FIFO #(.DATA_WIDTH(DATA_WIDTH), .FIFO_DEPTH(8), .PTR_WIDTH(4)) fifo (
    .W_INC(UART_TX_VLD),
    .R_INC(UART_TX_Busy_PULSE),
    .W_CLK(REF_CLK_mux),
    .R_CLK(TX_CLK_mux),
    .W_RST(SYNC_REF_RST_mux),
    .R_RST(SYNC_UART_RST_mux),
    .WR_DATA(UART_TX_IN),
    .RD_DATA(UART_TX_SYNC),
    .FULL(FIFO_FULL),
    .EMPTY(UART_TX_EMPTY)
);

/////////////////////////////
// Pulse Generator
/////////////////////////////
PULSE_GEN pulse_gen (
    .CLK(TX_CLK_mux),
    .RST(SYNC_UART_RST_mux),
    .LVL_SIG(UART_TX_Busy),
    .PULSE_SIG(UART_TX_Busy_PULSE)
);

/////////////////////////////
// Clock Divider TX //
/////////////////////////////
CLK_Divider #(.DIV_RATIO_WIDTH(8)) tx_clk_div (
    .i_div_ratio(DIV_RATIO),
    .i_ref_clk(UART_CLK_mux),     
    .i_rst_n(SYNC_UART_RST_mux),
    .i_clk_en(CLKDIV_EN),
    .o_div_clk(TX_CLK)
);

/////////////////////////////
// Custom Mux Clock (unchanged)
/////////////////////////////
MUX_CLKDIV #(.DIV_RATIO_WIDTH(8)) mux (
    .prescale(UART_Config[7:2]),
    .mux_div_ratio(DIV_RATIO_RX)
);

/////////////////////////////
// Clock Divider RX //
/////////////////////////////
CLK_Divider #(.DIV_RATIO_WIDTH(8)) rx_clk_div (
    .i_div_ratio(DIV_RATIO_RX),
    .i_ref_clk(UART_CLK_mux), 
    .i_rst_n(SYNC_UART_RST_mux),
    .i_clk_en(CLKDIV_EN),
    .o_div_clk(RX_CLK)
);

/////////////////////////////
// Clock Gating
/////////////////////////////
TLATNTSCAX2M u_icg (
    .CK  (REF_CLK_mux),
    .E   (CLKG_EN),
    .SE  (1'b0),
    .ECK (ALU_CLK)
);

/////////////////////////////
// UART
/////////////////////////////
UART_TOP #(.DATA_WIDTH(DATA_WIDTH)) uart (
    .TX_CLK(TX_CLK_mux),
    .TX_IN_V(!UART_TX_EMPTY),
    .TX_IN_P(UART_TX_SYNC),
    .RST(SYNC_UART_RST_mux),
    .RX_CLK(RX_CLK_mux),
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

/////////////////////////////
// Register File
/////////////////////////////
Regfile_8x16 #(.DATA_WIDTH(8), .ADDR_WIDTH(4)) regfile (
    .CLK(REF_CLK_mux),
    .RST(SYNC_REF_RST_mux),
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

/////////////////////////////
// ALU
/////////////////////////////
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
    .CLK(ALU_CLK_mux),
    .RST(SYNC_REF_RST_mux),
    .ALU_OUT(ALU_OUT),
    .OUT_VALID(ALU_OUT_VLD)
);

/////////////////////////////
// System Controller
/////////////////////////////
SYS_CTRL #(.DATA_WIDTH(DATA_WIDTH), .ALU_OUT_WIDTH(16)) cntrl (
    .CLK(REF_CLK_mux),
    .RST(SYNC_REF_RST_mux),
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
