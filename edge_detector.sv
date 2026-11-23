module detection(
    input logic clk, reset, trigger_in,
    output logic rise
);
    logic prev;

    always_Ff @(posedge clk) begin
        if(reset)
            prev <= 1'b0;
        else if(trigger_in)
            prev <= trigger_in;
    end 
    assign rise = trigger_in & ~prev;    
endmodule