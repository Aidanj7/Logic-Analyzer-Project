module logic_analyzer_top(
    input logic clk,
    input logic reset,
    input logic [7:0] channels,
    input logic [2:0] channel_sel,
    input logic rearm,
    output logic done  
);

//Internal modules
logic trigger_in;
logic rise;
logic capturing;
logic buffer_full;

detection edge_detector(    //edge_detector.sv
    .clk(clk),
    .reset(reset),
    .trigger_in(trigger_in),
    .rise(rise)
);

trigger_select selector (   //trigger_select.sv
    .channels(channels),
    .channel_sel(channel_sel),
    .trigger_in(trigger_in)
);

capture_controller capture(     //capture_controller.sv
    .clk(clk),
    .reset(reset),
    .rise(rise),
    .buffer_full(buffer_full),
    .rearm(rearm),
    .capturing(capturing),
    .done(done)
);

controller_function functions(  //controller_functions.sv
    .clk(clk),
    .reset(reset),
    .capturing(capturing),
    .buffer_full(buffer_full),
    .channels(channels)
);

endmodule