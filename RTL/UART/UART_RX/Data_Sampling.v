module Data_Sampling (
    input [5:0] prescale,
    input       data_sample_en,
    input [4:0] edge_cnt,
    input       RX_IN,
    input       CLK, RST,
    output reg  sampled_bit
);

// Internal signals for places to sample at
wire [5:0] MID ,sample1 ,sample3;

assign MID = prescale >> 1;  //Sample at the middle
assign sample1 = MID - 5'd1; 
assign sample3 = MID + 5'd1;

// Internal registers to hold the 3 samples
reg sample_reg1, sample_reg2, sample_reg3;

//Main Logic
always @(posedge CLK or negedge RST)
    begin
        if(!RST)
            begin
                sample_reg1 <= 1'b0;
                sample_reg2 <= 1'b0;
                sample_reg3 <= 1'b0;
                sampled_bit <= 1'b0;
            end
        else if(data_sample_en)
            begin
                if(edge_cnt == sample1) 
                    sample_reg1 <= RX_IN;   //1st sample before middle
                if(edge_cnt == MID)
                    sample_reg2 <= RX_IN;   //2nd sample at the middle
                if(edge_cnt == sample3)
                    sample_reg3 <= RX_IN;   //3rd sample after middle
                
                // Majority vote after 3rd sample
                sampled_bit <=  (sample_reg1 & sample_reg2) |
                                (sample_reg1 & sample_reg3) |
                                (sample_reg2 & sample_reg3);
            end
    end
endmodule