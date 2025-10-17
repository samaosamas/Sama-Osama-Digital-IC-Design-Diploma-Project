module UART_RX_TOP #(
    parameter DATA_WIDTH = 8
)(
    input        RX_IN,
    input [5:0]  prescale,
    input        PAR_EN,
    input        PAR_TYPE,
    input        CLK, RST,
    output       DATA_VALID,
    output [7:0] P_DATA,
    output       parity_error,
    output       framing_error
);

//Internal Wires
wire [4:0] edge_cnt;
wire [3:0] bit_cnt;
wire bit_done, sampled_bit;
wire strt_chk_en, stp_chk_en, edge_cnt_en, par_chk_en, data_sample_en, deser_en;
wire frame_end;
wire strt_glitch;


//Instantiate Edge Bit Counter
Edge_Bit_Counter edge_bit_cnt (
    .CLK(CLK),
    .RST(RST),
    .edge_cnt_en(edge_cnt_en),
    .prescale(prescale),
    .bit_done(bit_done),
    .edge_cnt(edge_cnt),
    .bit_cnt(bit_cnt)
);

//Instantiate Parity Check Block
Parity_Check par_chk (
    .CLK(CLK),
    .RST(RST),
    .frame_end(frame_end),
    .sampled_bit(sampled_bit),
    .PAR_TYPE(PAR_TYPE),
    .P_DATA(P_DATA),
    .par_chk_en(par_chk_en),
    .par_error(parity_error)
);

//Instantiate Start Check Block
Start_Check strt_chk (
    .CLK(CLK),
    .RST(RST),
    .frame_end(frame_end),
    .sampled_bit(sampled_bit),
    .strt_chk_en(strt_chk_en),
    .strt_glitch(strt_glitch)
);

//Instantiate Stop Check Block
Stop_Check stp_chk (
    .CLK(CLK),
    .RST(RST),
    .frame_end(frame_end),
    .sampled_bit(sampled_bit),
    .stp_chk_en(stp_chk_en),
    .stp_error(framing_error)
);

//Instantiate Data Sampling Block
Data_Sampling sample (
    .CLK(CLK),
    .RST(RST),
    .sampled_bit(sampled_bit),
    .RX_IN(RX_IN),
    .prescale(prescale),
    .data_sample_en(data_sample_en),
    .edge_cnt(edge_cnt)
);

//Instantiate the Deserializer Block
Deserializer #(
     .DATA_WIDTH(DATA_WIDTH)
)deser (
    .CLK(CLK),
    .RST(RST),
    .sampled_bit(sampled_bit),
    .deser_en(deser_en),
    .P_DATA(P_DATA)
);

//Instantiate the FSM Block
UART_RX_FSM fsm (
    .CLK(CLK),
    .RST(RST),
    .RX_IN(RX_IN),
    .PAR_EN(PAR_EN),
    .par_error(parity_error),
    .strt_glitch(strt_glitch),
    .stp_error(framing_error),
    .edge_cnt(edge_cnt),
    .bit_cnt(bit_cnt),
    .bit_done(bit_done),
    .edge_cnt_en(edge_cnt_en),
    .data_sample_en(data_sample_en),
    .par_chk_en(par_chk_en),
    .strt_chk_en(strt_chk_en),
    .stp_chk_en(stp_chk_en),
    .deser_en(deser_en),
    .DATA_VALID(DATA_VALID),
    .frame_end(frame_end)
);
endmodule