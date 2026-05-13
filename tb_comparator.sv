module tb_comparator();
    
logic [7:0] data_t;
logic [7:0] ramout;
logic gt;
logic eq;
logic lt;

logic exp_gt;
logic exp_eq;
logic exp_lt;

comparator dut(.*);

initial begin
    for (int i = 0; i < 256; i++) begin
        for (int j = 0; j < 256; j++) begin
            data_t = i[7:0];
            ramout = j[7:0];
            exp_gt = (data_t > ramout);
            exp_eq = (data_t == ramout);
            exp_lt = (data_t < ramout);
            #1; 
            if ((gt !== exp_gt) || (eq !== exp_eq) || (lt !== exp_lt)) begin
                $display("@@@FAIL");
                $finish();
            end
        end
    end
    
    $display("@@@PASS");
    $finish();
end

endmodule
