module Parity_Check (
    input        par_chk_en,
    input        sampled_bit,
    input        CLK, RST,
    input        PAR_TYPE,
    input        frame_end,   //used to clear flags after the frame is done
    input [7:0]  P_DATA,
    output reg   par_error
);

// Combinational parity bit calculation
wire par_bit_calc;
assign par_bit_calc = (PAR_TYPE == 1'b0) ? (^P_DATA) : ~(^P_DATA);

//Main Logic
always @(posedge CLK or negedge RST) 
    begin
        if(!RST)
            begin
                par_error <= 1'b0;
            end
        else if (frame_end) 
            begin
                // Clear error flag at end of frame
                par_error <= 1'b0;
            end
        else if (par_chk_en)
            begin
                par_error <= (sampled_bit != par_bit_calc);
            end
    end
endmodule