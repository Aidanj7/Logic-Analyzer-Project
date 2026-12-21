`timescale 1ns/1ps

module tb_logic_analyzer_top;
    logic clk = 1'b0;
    logic reset;
    logic rearm;
    logic [7:0] channels;
    logic [2:0] channel_sel;
    logic done;

    always #5 clk = ~clk;

    logic_analyzer_top dut (
        .clk(clk),
        .reset(reset),
        .channels(channels),
        .channel_sel(channel_sel),
        .rearm(rearm),
        .done(done)
    );

    initial begin
        reset = 1'b1;
        rearm = 1'b0;
        channels = '0;
        channel_sel = 3'd3;

        @(negedge clk);
        reset = 1'b0;
        channels[0] = 1'b1;

        @(negedge clk);
        if(dut.capturing !== 1'b0)
            $fatal(1, "Channel 0 triggered capture while channel 3 was selected");
        
        channels[3] = 1'b1;
        @(negedge clk);

        if (dut.capturing !== 1'b1)
            $fatal(1, "Channel 3 failed to start capture");

$display("PASS: Channel 0 was ignored and channel 3 started capture.");
        $finish;
    end
endmodule
