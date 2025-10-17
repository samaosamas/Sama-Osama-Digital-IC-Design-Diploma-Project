module CLK_GATE (
    input      CLK,
    input      CLK_EN,
    output     Gated_CLK
);

//Internal Signal
reg Latch_out;

//Latch Code
always @(CLK or CLK_EN)
    begin
      if(!CLK)
        begin
            Latch_out <= CLK_EN;
        end
    end

//Gated Clock Assignment
assign Gated_CLK = CLK & Latch_out;
endmodule