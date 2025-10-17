module Start_Check (
    input      strt_chk_en,
    input      sampled_bit,
    input      CLK, RST,
    input      frame_end,
    output reg strt_glitch
);

//Main Logic
always @(posedge CLK or negedge RST)
    begin
        if(!RST)
            begin
                strt_glitch <= 1'b0;
            end
        else if (frame_end) 
            begin
                // Clear error flag at end of frame
                strt_glitch <= 1'b0;
            end
        else if(strt_chk_en)
            begin
                strt_glitch <= (sampled_bit)? 1'b1 : 1'b0;
            end
    end
endmodule