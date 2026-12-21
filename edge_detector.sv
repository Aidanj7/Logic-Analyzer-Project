module detection(
    input logic clk, reset, trigger_in,
    output logic rise
);
    logic prev;

    //Simple edge detection, wait for high input from trigger_in and sets high only after prev low input.
    always_ff @(posedge clk) begin
        if(reset)
            prev <= 1'b0;
        else
            prev <= trigger_in;
    end 
    assign rise = trigger_in & ~prev;    
    //Rise triggers the capture functions in controller_functions.sv
endmodule