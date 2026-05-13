module tb_counter();

logic [9:0] d_in;
logic clk;
logic ld;
logic u_d;
logic cen;
logic [9:0] q;
logic cout;

counter #(10) dut (.*);

always #5 clk = ~clk;

task check_output(input logic [9:0] exp_q, input logic exp_cout); begin
    if (q !== exp_q || cout !== exp_cout) begin
        $display("@@@FAIL");
        $finish();
    end
end
endtask

initial begin
    clk = 1'b0;
    d_in = 10'd0;
    ld = 1'b0;
    u_d = 1'b1;
    cen = 1'b0;

    cen = 1'b1;
    ld  = 1'b1;
    d_in = 10'd5;
    @(posedge clk);
    #1;
    check_output(10'd5, 1'b0);

    ld  = 1'b0;
    u_d = 1'b1;
    @(posedge clk);
    #1;
    check_output(10'd6, 1'b0);

    cen = 1'b0;
    @(posedge clk);
    #1;
    check_output(10'd6, 1'b0);

    cen = 1'b1;
    u_d = 1'b0;
    @(posedge clk);
    #1;
    check_output(10'd5, 1'b0);

    ld = 1'b1;
    d_in = 10'd1023;
    @(posedge clk);
    #1;
    check_output(10'd1023, 1'b0);

    ld = 1'b0;
    u_d = 1'b1;
    @(posedge clk);
    #1;
    check_output(10'd0, 1'b1);

    @(posedge clk);
    #1;
    check_output(10'd1, 1'b1);

    ld = 1'b1;
    d_in = 10'd0;
    @(posedge clk);
    #1;
    check_output(10'd0, 1'b0);

    ld = 1'b0;
    u_d = 1'b0;
    @(posedge clk);
    #1;
    check_output(10'd1023, 1'b1);

    @(posedge clk);
    #1;
    check_output(10'd1022, 1'b1);

    $display("@@@PASS");
    $finish();
end

endmodule
