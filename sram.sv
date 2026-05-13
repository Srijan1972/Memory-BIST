module sram (
    input logic [5:0] ramaddr,
    input logic [7:0] ramin,
    input logic rwbar,
    input logic clk,
    input logic cs,
    output logic [7:0] ramout
);

logic [5:0] addr_reg;
logic [7:0] mem [0:63];

assign addr_reg = ramaddr;
assign ramout = cs & rwbar ? mem[addr_reg] : '0;

always_ff @(posedge clk) begin
    if (cs & !rwbar) begin
        mem[addr_reg] <= ramin;
    end
end
    
endmodule
