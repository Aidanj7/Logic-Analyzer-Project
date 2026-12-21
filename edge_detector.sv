module detection(
    input logic clk, reset, trigger_in,
    output logic rise
);
    logic prev;

    //Simple edge detection, wait for high input only after low input.
    always_ff @(posedge clk) begin
        if(reset)
            prev <= 1'b0;
        else
            prev <= trigger_in;
    end 
    assign rise = trigger_in & ~prev;    
endmodule