module Deserializer #(
    parameter DATA_WIDTH = 8
)(
    input            deser_en,
    input            sampled_bit,
    input            CLK, RST,
    output reg [7:0] P_DATA
);

//Main Logic
always @(posedge CLK or negedge RST)
    begin
        if(!RST)
            begin
                P_DATA <= {DATA_WIDTH{1'b0}};
            end
        else if(deser_en) 
            begin
                // LSB-first shifting
                P_DATA <= {sampled_bit, P_DATA[DATA_WIDTH-1:1]};
            end 
      end
endmodule