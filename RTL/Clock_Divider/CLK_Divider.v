module CLK_Divider #(
    parameter DIV_RATIO_WIDTH = 8
) (
    input [DIV_RATIO_WIDTH-1:0] i_div_ratio,
    input                       i_ref_clk,
    input                       i_rst_n,
    input                       i_clk_en,
    output                      o_div_clk
);

//Internal Signals
reg [7:0] half_togg_1, half_togg_2;
reg [7:0] counter;
reg CLK_DIV_EN;
reg div_clk_reg;
reg odd;
reg flag;

//Internal Signals Assignment
always @(*)
    begin
        CLK_DIV_EN  = i_clk_en && ( i_div_ratio > 1);
        half_togg_1 = i_div_ratio >> 1;    // Shift Right -> Divide by 2
        half_togg_2 = half_togg_1 + 1;     // Odd i_div_ratio case
        odd = i_div_ratio[0];              // Equal 1 when odd and 0 otherwise
    end

assign o_div_clk = (!i_rst_n || !CLK_DIV_EN) ? i_ref_clk : div_clk_reg;

//Main Logic
always @(posedge i_ref_clk or negedge i_rst_n)
    begin
        if(!i_rst_n)
            begin
                div_clk_reg <= 1'b0;
                counter   <= 8'b0;
                flag      <= 1'b0;
            end
        else if(CLK_DIV_EN)
            begin
                if(!odd && counter == half_togg_1 - 1)  //Even Case
                    begin
                        div_clk_reg <= ~ div_clk_reg;
                        counter   <= 8'b0;
                    end 
                else if(odd && ((counter == half_togg_1 - 1 && !flag ) ||
                                (counter == half_togg_2 - 1 && flag ))) //Odd Case
                    begin
                        div_clk_reg <= ~ div_clk_reg;
                        counter   <= 8'b0;
                        flag      <= ~flag;
                    end
                else
                    begin
                        counter <= counter + 1; //Increment Counter
                    end
            end
        else
            begin
                div_clk_reg <= 1'b0;
                counter   <= 8'b0;
                flag      <= 1'b0;
            end
    end
endmodule
