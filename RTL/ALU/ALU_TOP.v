module ALU_TOP 
#(
    parameter IN_DATA_WIDTH    = 8,    
    parameter ARITHMETIC_WIDTH = 16,   
    parameter LOGIC_WIDTH      = 8,    
    parameter SHIFT_WIDTH      = 8,    
    parameter CMP_WIDTH        = 2     
)(
    input  [IN_DATA_WIDTH-1:0]        A, 
    input  [IN_DATA_WIDTH-1:0]        B,
    input  [3:0]                      ALU_FUN,
    input                             ALU_EN,
    input                             CLK, 
    input                             RST,
    output reg [ARITHMETIC_WIDTH-1:0] ALU_OUT, 
    output reg                        OUT_VALID  // Output valid signal
);

//Internal Signals
wire Arith_Enable, Logic_Enable, Shift_Enable, CMP_Enable;
wire [ARITHMETIC_WIDTH-1:0] Arith_OUT;
wire [LOGIC_WIDTH-1:0]      Logic_OUT;
wire [SHIFT_WIDTH-1:0]      Shift_OUT;
wire [CMP_WIDTH-1:0]        CMP_OUT;

// start pulse register to capture the ALU_EN request
reg start_reg;

// Decoder to enable sub-units
DECODER_2x4 DEC (
    .ALU_FUN(ALU_FUN[3:2]),
    .Arith_Enable(Arith_Enable),
    .Logic_Enable(Logic_Enable),
    .Shift_Enable(Shift_Enable),
    .CMP_Enable(CMP_Enable)
);

// Instantiate sub-units
ARITHMETIC_UNIT #(.IN_DATA_WIDTH(IN_DATA_WIDTH), .OUT_DATA_WIDTH(ARITHMETIC_WIDTH)) ARITH (
    .A(A),
    .B(B),
    .ALU_FUN(ALU_FUN[1:0]),
    .Arith_Enable(Arith_Enable),
    .CLK(CLK),
    .RST(RST),
    .Arith_OUT(Arith_OUT)
);

LOGIC_UNIT #(.IN_DATA_WIDTH(IN_DATA_WIDTH), .OUT_DATA_WIDTH(LOGIC_WIDTH)) LOGIC (
    .A(A),
    .B(B),
    .ALU_FUN(ALU_FUN[1:0]),
    .Logic_Enable(Logic_Enable),
    .CLK(CLK),
    .RST(RST),
    .Logic_OUT(Logic_OUT)
);

SHIFT_UNIT #(.IN_DATA_WIDTH(IN_DATA_WIDTH), .OUT_DATA_WIDTH(SHIFT_WIDTH)) SHIFT (
    .A(A),
    .B(B),
    .ALU_FUN(ALU_FUN[1:0]),
    .Shift_Enable(Shift_Enable),
    .CLK(CLK),
    .RST(RST),
    .Shift_OUT(Shift_OUT)
);

CMP_UNIT #(.IN_DATA_WIDTH(IN_DATA_WIDTH), .OUT_DATA_WIDTH(CMP_WIDTH)) CMP (
    .A(A),
    .B(B),
    .ALU_FUN(ALU_FUN[1:0]),
    .CMP_Enable(CMP_Enable),
    .CLK(CLK),
    .RST(RST),
    .CMP_OUT(CMP_OUT)
);

// Registered outputs
// Behavior:
//  - capture ALU_EN into start_reg (pulsed by SYS_CTRL).
//  - on next cycle (start_reg==1) latch selected sub-unit output and assert OUT_VALID for one cycle.
//  - OUT_VALID cleared otherwise.
always @(posedge CLK or negedge RST) 
    begin
        if (!RST) 
            begin
                start_reg <= 1'b0;
                ALU_OUT   <= {ARITHMETIC_WIDTH{1'b0}};
                OUT_VALID <= 1'b0;
            end 
        else 
            begin
                start_reg <= ALU_EN;

                if (start_reg) 
                    begin
                        OUT_VALID <= 1'b1;
                        if (Arith_Enable) 
                            begin
                                ALU_OUT <= Arith_OUT;
                            end 
                        else if (Logic_Enable) 
                            begin
                                ALU_OUT <= {{(ARITHMETIC_WIDTH-LOGIC_WIDTH){1'b0}}, Logic_OUT};
                            end 
                        else if (Shift_Enable) 
                            begin
                                ALU_OUT <= {{(ARITHMETIC_WIDTH-SHIFT_WIDTH){1'b0}}, Shift_OUT};
                            end 
                        else if (CMP_Enable) 
                            begin
                                ALU_OUT <= {{(ARITHMETIC_WIDTH-CMP_WIDTH){1'b0}}, CMP_OUT};
                            end 
                        else 
                            begin
                                ALU_OUT <= {ARITHMETIC_WIDTH{1'b0}};
                            end
                    end 
                else 
                    begin
                        OUT_VALID <= 1'b0;
                        // keep ALU_OUT as-is (or optionally clear) — we keep last value until new result
                    end
            end
    end
endmodule