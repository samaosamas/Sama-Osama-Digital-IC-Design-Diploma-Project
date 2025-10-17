`timescale 1ns/1ps

module UART_TOP_TB();

//Parameters
    parameter DATA_WIDTH = 8;
    parameter Prescale_N = 32; // Common values: 8, 16, 32
    parameter TX_CLK_PERIOD = 8680.5;
    parameter RX_CLK_PERIOD = TX_CLK_PERIOD / Prescale_N;

//Ports 
reg                   TX_CLK_TB;     //UART TX Clock Signal
reg                   TX_IN_V_TB;     //Input TX data valid signal
reg [DATA_WIDTH-1:0]  TX_IN_P_TB;     //Input TX data byte
reg                   RST_TB;
reg                   RX_CLK_TB;
reg [5:0]             prescale_TB;    //Oversampling Prescale
reg                   RX_IN_S_TB;     //Input RX UART frame
reg                   PAR_EN_TB;
reg                   PAR_TYPE_TB;
//Outputs
wire                  TX_OUT_S_TB;    //TX Frame Serial Out
wire                  TX_OUT_V_TB;    //TX Out Valid signal
wire [DATA_WIDTH-1:0] RX_OUT_P_TB;    //RX Out Data
wire                  RX_OUT_V_TB;    //RX Out Data Valid signal

//Instantiate Top Module
UART_TOP #(
    .DATA_WIDTH(DATA_WIDTH)
) uart (
    .TX_CLK(TX_CLK_TB),
    .TX_IN_V(TX_IN_V_TB),
    .TX_IN_P(TX_IN_P_TB),
    .RST(RST_TB),
    .RX_CLK(RX_CLK_TB),
    .prescale(prescale_TB),
    .RX_IN_S(RX_IN_S_TB),
    .PAR_EN(PAR_EN_TB),
    .PAR_TYPE(PAR_TYPE_TB),
    .TX_OUT_S(TX_OUT_S_TB),
    .TX_OUT_V(TX_OUT_V_TB),
    .RX_OUT_P(RX_OUT_P_TB),
    .RX_OUT_V(RX_OUT_V_TB),
    .parity_error(parity_error),
    .framing_error(framing_error)
);

//Clock Generation
always #(RX_CLK_PERIOD/2) RX_CLK_TB = ~ RX_CLK_TB;
always #(TX_CLK_PERIOD/2) TX_CLK_TB = ~ TX_CLK_TB;

//Initial Block
initial 
    begin
        $dumpfile("UART_TOP_TB.vcd");
        $dumpvars;

        // Initialize Inputs
        Initialize();
        #(TX_CLK_PERIOD);

        //Reset
        reset();
        $monitor("Time: %0t | TX_OUT_S: %b | TX_OUT_V: %b | RX_OUT_P: %b | RX_OUT_V: %b | Parity Error: %b | Framing Error: %b", $time, TX_OUT_S_TB, TX_OUT_V_TB, RX_OUT_P_TB, RX_OUT_V_TB, parity_error, framing_error);
        $display("----------------- UART SIMULATION  ----------------------");

        // ----- Test Case 1: No Parity -----
        PAR_EN_TB   = 0;
        PAR_TYPE_TB = 0;
        send_byte(8'hA5);   // Example byte: 1010_0101
        wait(RX_OUT_V_TB);  // Wait until RX signals valid
        check_data(8'hA5);

        // ----- Test Case 2: Even Parity -----
        PAR_EN_TB   = 1;
        PAR_TYPE_TB = 0;   // 0 = even parity
        send_byte(8'h3C);  
        wait(RX_OUT_V_TB);
        check_data(8'h3C);

        // ----- Test Case 3: Odd Parity -----
        PAR_EN_TB   = 1;
        PAR_TYPE_TB = 1;   // 1 = odd parity
        send_byte(8'hF0);  
        wait(RX_OUT_V_TB);
        check_data(8'hF0);

        $display("All tests finished!");
        $stop;
        
    end
//Loopback connection
always @(*) 
    begin
        RX_IN_S_TB = TX_OUT_S_TB;   // TX drives RX
    end

// -------------------------- Tasks --------------------------
task Initialize();
    begin
        prescale_TB = Prescale_N;
        TX_CLK_TB   = 1'b0;
        RX_CLK_TB   = 1'b0;
        RST_TB      = 1'b1;
        TX_IN_V_TB  = 1'b0;
        TX_IN_P_TB  = 'b0;
        RX_IN_S_TB  = 1'b0;
        PAR_EN_TB   = 1'b0;
        PAR_TYPE_TB = 1'b0; 
    end
endtask

task reset();
    begin
        RST_TB = 1'b0;
        #(TX_CLK_PERIOD);
        RST_TB = 1'b1;
    end
endtask

task send_byte(input [DATA_WIDTH-1:0] data);
    begin
        @(posedge TX_CLK_TB);
        TX_IN_P_TB  = data;
        TX_IN_V_TB  = 1'b1;
        @(posedge TX_CLK_TB);
        TX_IN_V_TB  = 1'b0;  // One-cycle strobe
    end
endtask

task check_data(input [DATA_WIDTH-1:0] expected);
    begin
        if (RX_OUT_P_TB == expected)
            $display("PASS: Transmitted = %h, Received = %h", expected, RX_OUT_P_TB);
        else
            $display("FAIL: Transmitted = %h, Received = %h", expected, RX_OUT_P_TB);
    end
endtask
endmodule