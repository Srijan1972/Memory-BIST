module tb_multiplexer();

parameter int WIDTH = 16; 

logic [WIDTH-1:0] normal_in;
logic [WIDTH-1:0] bist_in;
logic NbarT;
logic [WIDTH-1:0] out;
logic [WIDTH-1:0] expected_out;

multiplexer #(
    .WIDTH(WIDTH)
) dut(.*);

assign expected_out = NbarT ? bist_in : normal_in;

task verify_output();
    if (out !== expected_out) begin
        $display("@@@FAIL");
        $finish();
    end
endtask

initial begin
    normal_in = '0;
    bist_in = '0;
    NbarT = 1'b0;

    #1;
    verify_output();

    NbarT = 1'b1;
    #1;
    verify_output();

    normal_in = '1;
    bist_in = '0;
    NbarT = 1'b0;
    #1;
    verify_output();

    NbarT = 1'b1;
    #1;
    verify_output();

    normal_in = {WIDTH/2{2'b10}};
    bist_in = {WIDTH/2{2'b01}};
        
    NbarT = 1'b0; #1; verify_output();
    NbarT = 1'b1; #1; verify_output();

    for (int i = 0; i < 10000; i++) begin
        normal_in = $urandom;
        bist_in = $urandom;
        NbarT = $urandom_range(0, 1); 
        #1;
        verify_output();
    end

    $display("@@@PASS");    
    $finish();
end

endmodule
