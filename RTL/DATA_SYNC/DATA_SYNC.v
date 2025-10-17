module DATA_SYNC #(
    parameter NUM_STAGES = 2 ,
	parameter BUS_WIDTH = 8 
) (
    input      [BUS_WIDTH-1:0]  unsync_bus,
    input                       bus_enable,
    input                       CLK, 
    input                       RST,
    output reg [BUS_WIDTH-1:0]  sync_bus,
    output reg                  enable_pulse
);

//Internal Registers
reg  [NUM_STAGES-1:0] multisync_flop;
reg                   enable_flop;
wire [BUS_WIDTH-1:0]  sync_bus_reg;
wire                 enable_pulse_wire;

//Multi-Flop Enable Signal Synchronizer
always @(posedge CLK or negedge RST)
    begin
        if(!RST)
            begin
                multisync_flop <= 'b0;
            end 
        else
            begin
                multisync_flop <= {multisync_flop[NUM_STAGES-2:0], bus_enable};  // Shift 
            end
    end

//Pulse generator
always @(posedge CLK or negedge RST)
    begin
        if(!RST)
            begin
               enable_flop <= 1'b0; 
            end
        else 
            begin
                enable_flop <= multisync_flop[NUM_STAGES-1];
            end
    end

assign enable_pulse_wire = multisync_flop[NUM_STAGES-1] && !enable_flop;

//Multiplexing
assign sync_bus_reg =(enable_pulse_wire)? unsync_bus : sync_bus;

//Register the synchronized bus output
always @(posedge CLK or negedge RST)
    begin
        if(!RST)
            begin
                sync_bus <= 'b0;
            end
        else 
            begin
                sync_bus <= sync_bus_reg;
            end
    end  

//Register the enable pulse output
always @(posedge CLK or negedge RST)
    begin
        if(!RST)
            begin
                enable_pulse <= 1'b0;
            end
        else 
            begin
                enable_pulse <= enable_pulse_wire;
            end
    end  
endmodule