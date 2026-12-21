module capture_controller(
    input logic clk,
    input logic reset,
    input logic rise,
    input logic buffer_full,
    input logic rearm,
    output logic capturing,
    output logic done
);
    //State Decleration
    typedef enum logic[1:0](    
        IDLE,
        CAPTURE,
        DONE
    ) state_t;
    state_t state, next_state;

    //Clock behavior
    always_ff @(posedge clk) begin
        if(reset)
            state <= IDLE;
        else
            state <= next_state;
    end

    //State behavior
    always_comb begin
        next_state = state;
        case(state)
            IDLE: begin
                if(rise)
                    next_state = CAPTURE;
            end
            CAPTURE: begin
                if(buffer_full)
                    next_state = DONE;
            end
            DONE: begin
                if(rearm)
                    next_state = IDLE;
            end
            default: 
                next_state = IDLE;
        endcase 
    end

    assign capturing = (state == CAPTURE);
    assign done = (state == DONE);
endmodule