module UART_RX_FSM (
    input       RX_IN,
    input       PAR_EN,
    input       par_error, strt_glitch, stp_error,
    input [4:0] edge_cnt, 
    input [3:0] bit_cnt,
    input       bit_done,
    input       CLK, RST,
    output reg  edge_cnt_en, data_sample_en,
    output reg  par_chk_en, strt_chk_en, stp_chk_en, deser_en,
    output reg  DATA_VALID,
    output reg  frame_end //High when Frame ends
);

reg  [2:0] current_state, next_state;

localparam [2:0]  IDLE   = 3'b000,
                  START  = 3'b001,
                  DATA   = 3'b010,
                  PARITY = 3'b011,
                  STOP   = 3'b100,
                  VALID  = 3'b101;

//State Transition Logic
always @(posedge CLK or negedge RST)
    begin
        if(!RST)
            begin
                current_state <= IDLE;
            end
        else
            begin
                current_state <= next_state;
            end
    end

//Next State Logic
always @(*)
    begin
        case(current_state)
            IDLE:   next_state = (!RX_IN) ? START : IDLE;
            START:  next_state = bit_done ? ((strt_glitch) ? IDLE : DATA) : START;
            DATA:   next_state = ((bit_cnt == 4'd9) && bit_done) ? ((PAR_EN) ? PARITY : STOP) : DATA;
            PARITY: next_state = bit_done ? STOP : PARITY;
            STOP: next_state   = bit_done ? ((stp_error) ? IDLE : VALID) : STOP;
            VALID:  next_state = IDLE;
            default:next_state = IDLE;
        endcase
    end

//Output Logic
always @(*)
    begin
        //Initialize outputs
        edge_cnt_en    = 1'b0;
        data_sample_en = 1'b0;
        par_chk_en     = 1'b0;
        strt_chk_en    = 1'b0;
        stp_chk_en     = 1'b0;
        deser_en       = 1'b0;
        DATA_VALID     = 1'b0;

        case(current_state)
            IDLE:  
                begin
                   DATA_VALID = 1'b0; //Keep enables = zeroes
                end
            START:
                begin 
                    edge_cnt_en    = 1'b1;
                    data_sample_en = 1'b1;
                    strt_chk_en    = bit_done;
                end
            DATA: 
                begin
                    edge_cnt_en    = 1'b1;
                    data_sample_en = 1'b1;
                    deser_en       = bit_done;  // <-- pulse only once per bit
                end
            PARITY:
                begin
                    edge_cnt_en    = 1'b1;
                    data_sample_en = 1'b1;
                    par_chk_en     = bit_done;  // <-- pulse only once per bit;
                end
            STOP: 
                begin
                    edge_cnt_en    = 1'b1;
                    data_sample_en = 1'b1;
                    stp_chk_en     = bit_done;  // <-- pulse only once
                end
            VALID:
                begin
                    // Pulse DATA_VALID only if no errors
                    DATA_VALID = ~(par_error | stp_error);
                end
            default:
                begin
                    edge_cnt_en    = 1'b0;
                    data_sample_en = 1'b0;
                    par_chk_en     = 1'b0;
                    strt_chk_en    = 1'b0;
                    stp_chk_en     = 1'b0;
                    deser_en       = 1'b0;
                    DATA_VALID     = 1'b0;
                end
        endcase
    end

//Frame End Logic
always @(posedge CLK or negedge RST)
    begin
        if (!RST)
            frame_end <= 1'b0;
        else 
            begin
                // default low
                    frame_end <= 1'b0;

                // assert for one cycle when STOP finishes
                if (current_state == STOP && (next_state == VALID || next_state == IDLE))
                    frame_end <= 1'b1;
            end
    end
endmodule
