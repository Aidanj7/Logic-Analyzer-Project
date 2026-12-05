logic trigger_in;
logic rise;

detection edge_detector(
    .clk(clk)
    .reset(reset)
    .trigger_in(trigger_in)
    .rise(rise)
)

trigger_select selector (
    .channels(channels),
    .channel_sel(channel_sel),
    .trigger_in(trigger_in)
);

capture_controller capture(
    .clk(clk)
    .reset(reset)
    .rise(rise)
    .buffer_full(buffer_full)
    .rearm(rearm)
    .capturing(capturing)
    .done(done)
)