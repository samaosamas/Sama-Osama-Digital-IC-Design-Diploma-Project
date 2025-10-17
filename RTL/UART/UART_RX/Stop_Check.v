module Stop_Check (
    input      stp_chk_en,
    input      sampled_bit,
    input      CLK, RST,
    input      frame_end,
    output reg stp_error
);

//Main Logic
always @(posedge CLK or negedge RST)
    begin
        if(!RST)
            begin
                stp_error <= 1'b0;
            end
        else if (frame_end) 
            begin
                stp_error <= 1'b0;
            end
        else if(stp_chk_en)
            begin
                stp_error <= (sampled_bit)? 1'b0 : 1'b1;
            end
    end
endmodule