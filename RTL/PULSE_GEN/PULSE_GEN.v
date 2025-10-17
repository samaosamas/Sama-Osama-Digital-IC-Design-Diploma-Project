module PULSE_GEN (
    input      CLK,
    input      RST,
    input      LVL_SIG,
    output     PULSE_SIG
);

//Internal Registers
reg flop1, flop2;

//Pulse Generation Logic
always @(posedge CLK or negedge RST) 
    begin
        if (!RST) 
            begin
                flop1 <= 1'b0;
                flop2 <= 1'b0;
            end 
        else 
            begin
                flop1 <= LVL_SIG;
                flop2 <= flop1;
            end
    end

assign PULSE_SIG = flop1 && !flop2;
endmodule