//Simple trigger select module, channels holds 8 bits, one dedicated to each channel, channel select specifies which singular channel.
module trigger_select(
    input logic[7:0] channels,
    input logic [2:0] channel_sel,
    output logic trigger_in
);

assign trigger_in = channels[channel_sel];

endmodule