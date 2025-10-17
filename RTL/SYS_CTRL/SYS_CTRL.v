module SYS_CTRL #(
    parameter DATA_WIDTH = 8,
    parameter ALU_OUT_WIDTH = 16
) (
    input                       CLK,
    input                       RST,            // active low
    input [ALU_OUT_WIDTH-1:0]   ALU_OUT,
    input                       OUT_VALID,
    input [DATA_WIDTH-1:0]      RdData,
    input                       RdData_Valid,
    input [DATA_WIDTH-1:0]      RX_P_DATA,
    input                       RX_D_VLD,
    input                       FIFO_FULL,

    output reg [3:0]            ALU_FUN,
    output reg                  ALU_EN,
    output reg                  CLK_EN,
    output reg [3:0]            Address,
    output reg                  WrEn,
    output reg                  RdEn,
    output reg [DATA_WIDTH-1:0] WrData,
    output reg [DATA_WIDTH-1:0] TX_P_DATA,
    output reg                  TX_D_VLD,
    output reg                  clk_div_en
);

// State Encoding
localparam  [2:0]   IDLE          = 3'b000,
                    RF_WRITE      = 3'b001,
                    RF_READ       = 3'b010,
                    ALU_WRITE_OPS = 3'b011,
                    ALU_NO_OPS    = 3'b100,
                    WAIT_ALU      = 3'b101,
                    SEND_RESULT   = 3'b110;

reg [2:0]            current_state;
reg [1:0]            frame_cnt;                      // counts frames within multi-frame commands (0..3)
reg                  send_cnt;                       // 0 or 1 to send low/high byte of ALU result
reg                  result_is_alu;                  // latched type of result sent
reg [DATA_WIDTH-1:0] read_data_reg;                  // hold RegFile read data until sent
reg [DATA_WIDTH-1:0] rx_sample;                      // sampled RX byte when RX_D_VLD
reg                  rx_valid;                       // registered one-cycle valid marker

// synchronous FSM + registered outputs
always @(posedge CLK or negedge RST) 
    begin
        if (!RST) 
            begin
                // reset everything to known state
                current_state <= IDLE;
                frame_cnt     <= 2'd0;
                send_cnt      <= 1'b0;
                result_is_alu <= 1'b0;
                read_data_reg <= {DATA_WIDTH{1'b0}};
                rx_sample     <= {DATA_WIDTH{1'b0}};
                rx_valid      <= 1'b0;

                // outputs
                ALU_FUN    <= 4'd0;
                ALU_EN     <= 1'b0;
                CLK_EN     <= 1'b0;
                Address    <= 4'd0;
                WrEn       <= 1'b0;
                RdEn       <= 1'b0;
                WrData     <= {DATA_WIDTH{1'b0}};
                TX_P_DATA  <= {DATA_WIDTH{1'b0}};
                TX_D_VLD   <= 1'b0;
                clk_div_en <= 1'b1; // per spec, always on
            end 
        else 
            begin
            // default: clear 1-cycle pulse outputs each clock
            ALU_EN     <= 1'b0;
            WrEn       <= 1'b0;
            RdEn       <= 1'b0;
            TX_D_VLD   <= 1'b0;
            CLK_EN     <= 1'b0;
            clk_div_en <= 1'b1; // keep enabled

            // sample incoming RX byte on its valid pulse
            if (RX_D_VLD) 
                begin
                    rx_sample <= RX_P_DATA;
                    rx_valid  <= 1'b1;
                end 
            else 
                begin
                    rx_valid  <= 1'b0;
                end

            // --------------------- FSM ---------------------
            case (current_state)
                IDLE: 
                    begin
                        frame_cnt <= 2'd0;
                        send_cnt  <= 1'b0;
                        result_is_alu <= 1'b0;

                        // if a command byte arrived, branch immediately
                        if (rx_valid) 
                            begin
                                case (rx_sample)
                                    8'hAA: begin current_state <= RF_WRITE;      end
                                    8'hBB: begin current_state <= RF_READ;       end
                                    8'hCC: begin current_state <= ALU_WRITE_OPS; end
                                    8'hDD: begin current_state <= ALU_NO_OPS;    end
                                    default: current_state <= IDLE;
                                endcase
                            end
                    end

                // Register File write: expect Address then Data (2 frames after cmd)
                RF_WRITE: 
                    begin
                        if (rx_valid) 
                        begin
                            if (frame_cnt == 2'd0) 
                                begin
                                    Address <= rx_sample[3:0];
                                    frame_cnt <= 2'd1;
                                end 
                            else if (frame_cnt == 2'd1) 
                                begin
                                    WrData <= rx_sample;
                                    WrEn   <= 1'b1;
                                    frame_cnt <= 2'd0;
                                    current_state <= IDLE;
                                end
                        end
                    end

                // Register File read: expect Address then wait for RdData_Valid -> send
                RF_READ: 
                    begin
                        if (rx_valid) 
                            begin
                                Address <= rx_sample[3:0];
                                RdEn <= 1'b1;
                            end

                        if (RdData_Valid) 
                            begin
                                read_data_reg <= RdData;
                                result_is_alu <= 1'b0;
                                send_cnt <= 1'b0;
                                current_state <= SEND_RESULT;
                            end
                    end

                // ALU operation with operands: operand A (REG0), operand B (REG1), ALU_FUN
                ALU_WRITE_OPS: 
                    begin
                        if (rx_valid) 
                            begin
                                if (frame_cnt == 2'd0) 
                                    begin
                                        Address <= 4'h0;      // REG0 (operand A)
                                        WrData  <= rx_sample;
                                        WrEn    <= 1'b1;
                                        frame_cnt <= 2'd1;
                                    end 
                                else if (frame_cnt == 2'd1) 
                                    begin
                                        Address <= 4'h1;      // REG1 (operand B)
                                        WrData  <= rx_sample;
                                        WrEn    <= 1'b1;
                                        frame_cnt <= 2'd2;
                                    end 
                                else if (frame_cnt == 2'd2) 
                                    begin
                                        ALU_FUN <= rx_sample[3:0];
                                        ALU_EN  <= 1'b1;
                                        CLK_EN  <= 1'b1;      // enable gated clock for ALU for this cycle
                                        frame_cnt <= 2'd0;
                                        current_state <= WAIT_ALU;
                                    end
                            end
                    end

                // ALU operation without operands: ALU_FUN only
                ALU_NO_OPS: 
                    begin
                        if (rx_valid) 
                        begin
                            ALU_FUN <= rx_sample[3:0];
                            ALU_EN  <= 1'b1;
                            CLK_EN  <= 1'b1;
                            current_state <= WAIT_ALU;
                        end
                    end

                // Wait for ALU to assert OUT_VALID, then send result
                WAIT_ALU: 
                    begin
                        CLK_EN <= 1'b1; // keep ALU clock enabled while waiting
                        if (OUT_VALID) 
                            begin
                                result_is_alu <= 1'b1;
                                send_cnt <= 1'b0;
                                current_state <= SEND_RESULT;
                            end
                    end

                // Send the result (either 1 frame for reg read or 2 frames for alu)
                SEND_RESULT: 
                    begin
                        if (!FIFO_FULL) 
                        begin
                            if (result_is_alu) 
                                begin
                                    // send lower byte first then upper byte
                                    if (send_cnt == 1'b0) 
                                        begin
                                            TX_P_DATA <= ALU_OUT[7:0];
                                            TX_D_VLD  <= 1'b1;
                                            send_cnt <= 1'b1;
                                        end 
                                    else 
                                        begin
                                            TX_P_DATA <= ALU_OUT[ALU_OUT_WIDTH-1:8];
                                            TX_D_VLD  <= 1'b1;
                                            send_cnt <= 1'b0;
                                            result_is_alu <= 1'b0;
                                            current_state <= IDLE;
                                        end
                                end 
                            else 
                                begin
                                    // register read result (single frame)
                                    TX_P_DATA <= read_data_reg;
                                    TX_D_VLD  <= 1'b1;
                                    current_state <= IDLE;
                                end
                        end
                        // if FIFO_FULL == 1, stay in SEND_RESULT
                    end

                default: current_state <= IDLE;
            endcase
        end
    end
endmodule