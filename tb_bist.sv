module tb_bist();

localparam int SIZE = 6;
localparam int LENGTH = 8;

logic start, rst, clk, csin, rwbarin, opr;
logic [SIZE-1:0] address;
logic [LENGTH-1:0] datain;
logic [LENGTH-1:0] dataout;
logic fail;
logic fail_detected;

bist #(
    .size(SIZE),
    .length(LENGTH)
) dut(.*);

always #5 clk = ~clk;

initial begin
    clk = 0;
    start = 0;
    rst = 1;
    csin = 0;
    rwbarin = 1;
    opr = 0;
    address = 0;
    datain = 0;

    @(posedge clk);
    #1;
    rst = 0;
    @(posedge clk);
    #1;
    csin = 1;
    rwbarin = 0;
    address = 6'h10;
    datain = 8'hAA;
    @(posedge clk);
    #1;
    address = 6'h25;
    datain = 8'h55;
    @(posedge clk);
    #1;
    rwbarin = 1;
    address = 6'h10;
    @(posedge clk);
    #1;
    if (dataout != 8'hAA) begin
        $display("@@@FAIL");
        $finish();
    end
    address = 6'h25;
    @(posedge clk);
    #1;
    if (dataout != 8'h55) begin
        $display("@@@FAIL");
        $finish();
    end
    @(posedge clk);
    #1;
    rwbarin = 0;
    address = 6'h10;
    datain = 8'h00;
    @(posedge clk);
    #1;
    address = 6'h25;
    @(posedge clk);
    #1;
    csin = 0;
    rwbarin = 0;
        
    fail_detected = 0;
        
    repeat (2) @(posedge clk);
    #1;
    opr = 1;
    start = 1;
    @(posedge clk);
    #1;
    for (int i = 0; i < 1024; i++) begin
        @(posedge clk);
        #1;
        if (fail) begin
            fail_detected = 1;
        end
    end
    if (fail_detected) begin
        $display("@@@FAIL");
        $finish();
    end
    
    $display("@@@PASS");
    $finish();
    end

endmodule