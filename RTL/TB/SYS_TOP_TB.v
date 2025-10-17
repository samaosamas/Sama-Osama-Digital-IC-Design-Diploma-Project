`timescale 1ns/1ps

module SYS_TOP_TB;

  // ---------------- Parameters ----------------
  localparam DATA_WIDTH = 8;
  localparam RF_ADDR    = 4;

  // UART timing based on prescale = 32
  localparam integer BIT_T       = 271;      // UART_CLK period in ns (~3.6864 MHz)
  localparam integer BIT_PERIOD  = 32*BIT_T; // one UART bit time = 8672 ns (~115200 baud)

  // ---------------- DUT Ports ----------------
  reg                   RST_N;
  reg                   UART_CLK;
  reg                   REF_CLK;
  reg                   UART_RX_IN;
  wire                  UART_TX_O;
  wire                  parity_error;
  wire                  framing_error;

  // ---------------- Instantiate DUT ----------------
  SYS_TOP #(
      .DATA_WIDTH(DATA_WIDTH),
      .RF_ADDR   (RF_ADDR)
  ) dut (
      .RST_N        (RST_N),
      .UART_CLK     (UART_CLK),
      .REF_CLK      (REF_CLK),
      .UART_RX_IN   (UART_RX_IN),
      .UART_TX_O    (UART_TX_O),
      .parity_error (parity_error),
      .framing_error(framing_error)
  );

  // ---------------- Clock Generation ----------------
  // UART clock (3.6864 MHz)
  initial 
      begin
        UART_CLK = 0;
        forever #(BIT_T/2) UART_CLK = ~UART_CLK;
      end

  // REF clock (50 MHz)
  initial 
      begin
        REF_CLK = 0;
        forever #10 REF_CLK = ~REF_CLK;
      end

  // ---------------- Reset ----------------
  initial 
      begin
          RST_N = 0;
          UART_RX_IN = 1; // idle line
          #1000;
          RST_N = 1;
      end

  // ---------------- UART WRITE TASK ----------------
  task UART_WRITE_BYTE;
    input [7:0] data;
    integer i;
        begin
          // Start bit
          UART_RX_IN = 0;
          #(BIT_PERIOD);

          // Data bits (LSB first)
          for (i = 0; i < 8; i = i+1) 
            begin
              UART_RX_IN = data[i];
              #(BIT_PERIOD);
            end

          // Stop bit
          UART_RX_IN = 1;
          #(BIT_PERIOD);

          $display("[INPUT] TB Sent Byte: 0x%0h at time %0t", data, $time);
        end
  endtask

  // ---------------------  TX Monitor Task --------------------
  task MONITOR_TX_BYTE;
    integer i;
    reg [7:0] rx_shift;
        begin
          // Wait for start bit
          @(negedge UART_TX_O);

          // Sample 8 data bits in the middle of each bit period
          #(BIT_PERIOD + BIT_PERIOD/2);
          rx_shift[0] = UART_TX_O;

          for (i = 1; i < 8; i = i+1) 
            begin
              #(BIT_PERIOD);
              rx_shift[i] = UART_TX_O;
            end

          // Stop bit (not stored)
          #(BIT_PERIOD);

          // Print final captured byte
          $display("[OUTPUT] DUT TX Byte: 0x%0h at time %0t", rx_shift, $time);
        end
  endtask

  // ---------------- TX Monitor Process ----------------
  initial 
      begin
        forever 
          begin
            MONITOR_TX_BYTE();
          end
      end

  // ---------------- Stimulus ----------------
  initial 
      begin
        // Wait for reset
        @(posedge RST_N);
        #10000;

        // === RegFile Write Test ===
        $display("----------------------- RegFile Write Test ---------------------");
        UART_WRITE_BYTE(8'hAA); // Write command
        UART_WRITE_BYTE(8'h05); // Address
        UART_WRITE_BYTE(8'hA5); // Data
        #200000;

        // === ALU With Operands Test ===
        $display("----------------------- ALU With Operands Test ---------------------");
        UART_WRITE_BYTE(8'hCC); // ALU command
        UART_WRITE_BYTE(8'h12); // Operand A
        UART_WRITE_BYTE(8'h34); // Operand B
        UART_WRITE_BYTE(8'h02); // Function // Arithmetic Multiply // result supposed to be = 16'h03a8
        #200000;

        // === RegFile Read Test ===
        $display("----------------------- RegFile Read Test ---------------------");
        UART_WRITE_BYTE(8'hBB); // Read command
        UART_WRITE_BYTE(8'h05); // Address // Rd_Data should be = 8'hA5
        #200000;

        // === ALU No Operands Test ===
        $display("----------------------- ALU No Operands Test ---------------------");
        UART_WRITE_BYTE(8'hDD); // ALU no operands
        UART_WRITE_BYTE(8'h07); // Function // Logic NOR // result supposed to be = 16′h00C9
        #200000;

        $display("----------------------- Test Complete ---------------------");
        #1000000;
        $stop;
      end
endmodule