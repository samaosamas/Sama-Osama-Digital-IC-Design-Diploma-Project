module Edge_Bit_Counter (
    input            edge_cnt_en, //Enable
    input            CLK, RST,
    input      [5:0] prescale, // can be 8, 16 or 32
    output reg       bit_done,
    output reg [3:0] bit_cnt,
    output reg [4:0] edge_cnt
);


    always @(posedge CLK or negedge RST)
        begin
            if(!RST)
                begin
                    edge_cnt <= 5'b0;
                    bit_cnt  <= 4'b0;
                    bit_done <= 1'b0;
                end
            else if(edge_cnt_en)
                begin
                    if(edge_cnt == (prescale - 1))
                        begin
                            edge_cnt <= 5'd0; //Reset the edge counter when bit done
                            bit_cnt  <= bit_cnt + 4'd1; //Increment the bit counter
                            bit_done <= 1'b1;
                        end
                    else 
                        begin
                            edge_cnt <= edge_cnt + 5'd1; //Increment the edge counter
                            bit_done <= 1'b0;
                        end
                end
            else
                begin
                    edge_cnt <= 5'b0;
                    bit_cnt  <= 4'b0;
                    bit_done <= 1'b0;
                end
        end
endmodule