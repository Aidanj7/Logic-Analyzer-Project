module trigger_select(
    input logic[7:0] channels,
    input logic [2:0] channel_sel,
    output logic trigger_in
);

assign trigger_in = channels[channel_sel];

endmodule