module controller (
    input logic start,
    input logic rst,
    input logic clk,
    input logic cout,
    output logic NbarT,
    output logic ld
);

typedef enum logic {reset, test} state_e;

state_e state, next_state;

always_ff @(posedge clk) begin
    if (rst) begin
        state <= reset;
    end else begin
        state <= next_state;
    end
end

always_comb begin
    case (state)
        reset: begin
            NbarT = 1'b0;
            ld = 1'b1;
            if (start) begin
                next_state = test;
            end else begin
                next_state = reset;
            end
        end
        test: begin
            NbarT = 1'b1;
            ld = 1'b0;
            if (cout) begin
                next_state = reset;
            end else begin
                next_state = test;
            end
        end
    endcase
end
    
endmodule
