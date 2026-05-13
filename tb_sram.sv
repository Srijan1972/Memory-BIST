module tb_sram();

logic [5:0] ramaddr;
logic [7:0] ramin;
logic rwbar, clk, cs;
logic [7:0] ramout;
logic [7:0] shadow_mem [0:63];
logic [7:0] expected_ramout;

sram dut(.*);

initial begin
    clk = 1'b0;
    forever #5 clk = ~clk;
end

assign expected_ramout = cs & rwbar ? shadow_mem[ramaddr] : '0;

always_ff @(posedge clk) begin
    if (cs & !rwbar) begin
        shadow_mem[ramaddr] <= ramin;
    end
end

 always @(negedge clk) begin
    if ($time > 0) begin
        if (ramout !== expected_ramout) begin
            $display("@@@FAIL");
            $finish();
        end
    end
end

initial begin
    ramaddr = '0;
    ramin = '0;
    rwbar = 1'b1;
    cs = 1'b0;
        
    // for (int i = 0; i < 64; i++) begin
    //     shadow_mem[i] = 8'hxx;
    // end

    repeat(2) @(negedge clk);

    cs = 1'b0;
    rwbar = 1'b1;
    for (int i = 0; i < 5; i++) begin
        ramaddr = i;
        @(negedge clk);
    end

    cs = 1'b1;
    rwbar = 1'b0;
    for (int i = 0; i < 64; i++) begin
        ramaddr = i;
        ramin   = ~i;
        @(negedge clk);
    end

    cs = 1'b1;
    rwbar = 1'b1;
    for (int i = 0; i < 64; i++) begin
        ramaddr = i;
        @(negedge clk);
    end

    for (int i = 0; i < 5000; i++) begin
        cs = $urandom_range(0, 10) > 2;
        rwbar = $urandom_range(0, 1);
        ramaddr = $urandom_range(0, 63);
        ramin = $urandom;
        @(negedge clk);
    end

    repeat(2) @(negedge clk);
    $display("@@@PASS");    
    $finish();
end

endmodule
