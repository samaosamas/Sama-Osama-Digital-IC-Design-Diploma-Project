module MUX_CLKDIV #(
    parameter DIV_RATIO_WIDTH = 8
)(
    input      [5:0]                 prescale,
    output reg [DIV_RATIO_WIDTH-1:0] mux_div_ratio
);

always @(*) 
    begin
        case (prescale)
            6'd4:  mux_div_ratio = 8'd8;
            6'd8:  mux_div_ratio = 8'd4;
            6'd16: mux_div_ratio = 8'd2;
            6'd32: mux_div_ratio = 8'd1;
            default: mux_div_ratio = 8'd1;
        endcase
    end
endmodule
