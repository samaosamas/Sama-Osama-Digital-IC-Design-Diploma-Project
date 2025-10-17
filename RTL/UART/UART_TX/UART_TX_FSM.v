module UART_TX_FSM #(
    parameter DATA_WIDTH = 8
) (
    input DATA_VALID,
    input CLK, RST,
    input Ser_Done,
    input PAR_EN,
    output reg busy,
    output reg Ser_EN,
    output reg [1:0] mux_sel
);

// FSM States
localparam [2:0] IDLE   = 3'b000, 
                 START  = 3'b001, 
                 DATA   = 3'b010,
                 PARITY = 3'b011, 
                 STOP   = 3'b100;

// State registers
reg [2:0] current_state, next_state;

// State transition logic
always @(posedge CLK or negedge RST)
    begin
        if (!RST) 
            begin
                current_state <= IDLE;
            end 
        else 
            begin
                current_state <= next_state;
            end
    end


// Next state logic
always @(*) 
    begin
        case (current_state)
            IDLE   : next_state = (DATA_VALID)? START : IDLE;
            START  : next_state = DATA;
            DATA   : next_state = (Ser_Done) ? ((PAR_EN) ? PARITY : STOP) : DATA;
            PARITY : next_state = STOP;
            STOP   : next_state = IDLE;
            default: next_state = IDLE;
        endcase
    end

// Output logic
always @(*)
    begin
        //Default values
        busy = 1'b0;
        mux_sel = 2'b11;
        Ser_EN = 1'b0;

        case(current_state)
            IDLE:
                begin
                    Ser_EN  = 1'b0;
                    busy    = 1'b0;
                    mux_sel = 2'b11; // Default state "STOP BIT"
                end
            START:
                begin
                    Ser_EN  = 1'b1;
                    busy    = 1'b1;
                    mux_sel = 2'b00; // "START BIT" state
                end
            DATA:
                begin
                    Ser_EN  = 1'b1;
                    busy    = 1'b1;
                    mux_sel = 2'b01; // "SERIAL DATA" state
                end
            PARITY:
                begin
                    Ser_EN  = 1'b0;
                    busy    = 1'b1;
                    mux_sel = 2'b10; // "PARITY BIT" state
                end
            STOP:
                begin
                    Ser_EN  = 1'b0;
                    busy    = 1'b1;
                    mux_sel = 2'b11; // "STOP BIT" state
                end
            default:
                begin
                    Ser_EN  = 1'b0;
                    busy    = 1'b0;
                    mux_sel = 2'b11; // Default state "STOP BIT"
                end
        endcase
    end

endmodule