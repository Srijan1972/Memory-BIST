module tb_decoder();

logic [2:0] q;
logic [7:0] data_t;

logic [7:0] exp_data;

decoder dut(.*);

initial begin
    for (int i = 0; i < 8; i++) begin
        q = i[2:0];

        case (q)
            3'd0: exp_data = 8'b10101010;
            3'd1: exp_data = 8'b01010101;
            3'd2: exp_data = 8'b11110000;
            3'd3: exp_data = 8'b00001111;
            3'd4: exp_data = 8'b00000000;
            3'd5: exp_data = 8'b11111111;
            default: exp_data = 8'bXXXXXXXX; 
        endcase
        
        #1;
        if (data_t !== exp_data) begin
            $display("@@@FAIL");
            $finish();
        end
    end

    $display("@@@PASS");
    $finish();
end

endmodule
