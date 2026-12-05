module capture_controller(
    input logic clk,
    input logic reset,
    input logic capturing,
    input logic [7:0] channels
);

//Declare 8 index buffer w/ 16 indices each. (8 Channels, 16 Samples)
logic [7:0] buffer [0:15];
logic [3:0] write_index;

always_ff @(posedge clk) begin
    if(reset || !capturing) begin
        write_index <= 4'd0
    end
    else begin
        buffer[write_index] <= channels;
        if(write_index != 4'd15)
            write_index <= write_index + 4'd1;
    end    
end

endmodule