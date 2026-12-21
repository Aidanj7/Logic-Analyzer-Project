module controller_function(
    input logic clk,
    input logic reset,
    input logic capturing,
    input logic [7:0] channels,
    output logic buffer_full
);

//Declare 8 index buffer w/ 16 indices each. (8 Channels, 16 Samples)
logic [7:0] buffer [0:15];
logic [3:0] write_index;

always_ff @(posedge clk) begin
//Reset or not capturing resets write index and buffer full flag
    if(reset || !capturing) begin
        write_index <= 4'd0;
        buffer_full <= 1'b0;
    end

/*While the buffer isnt full, read every channel into current sample index (out of 16),
then increment index until 16th sample*/
//Channels will hold every current logic reading, currently 8 channels, 8 bits represent 1 bit per channel.
    else if(!buffer_full) begin
        buffer[write_index] <= channels;

        if(write_index == 4'd15)
            buffer_full <= 1'b1;   
        else
            write_index <= write_index + 4'd1;  
    end      
end

endmodule