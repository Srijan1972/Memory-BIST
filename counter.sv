module counter #(
    parameter length = 10
)(
    input logic [length-1:0] d_in,
    input logic clk,
    input logic ld,
    input logic u_d,
    input logic cen,
    output logic [length-1:0] q,
    output logic cout
);

always_ff @(posedge clk) begin
    if (cen) begin
        if (ld) begin
            q <= d_in;
            cout <= 1'b0;
        end else if (u_d) begin
            {cout, q} <= {cout, q} + 1;
        end else begin
            {cout, q} <= {cout, q} - 1;
        end
    end
end
    
endmodule
