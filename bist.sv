module bist #(
    parameter int size = 6,
    parameter int length = 8
) (
    input logic start,
    input logic rst,
    input logic clk,
    input logic csin,
    input logic rwbarin,
    input logic opr,
    input logic [size-1:0] address,
    input logic [length-1:0] datain,
    output logic [length-1:0] dataout,
    output logic fail
);

logic [7:0] data_t;
logic gt, eq, lt;

comparator comp(
    .data_t(data_t),
    .ramout(dataout),
    .gt(gt),
    .eq(eq),
    .lt(lt)
);

logic [9:0] d_in;
logic ld;
logic u_d;
logic cen;
logic [9:0] q;
logic cout;

assign d_in = 10'd0;
assign u_d  = 1'b1;
assign cen  = 1'b1;
    
counter #(10) cnt(
    .d_in(d_in),
    .clk(clk),
    .ld(ld),
    .u_d(u_d),
    .cen(cen),
    .q(q),
    .cout(cout)
);

decoder dec(
    .q(q[9:7]),
    .data_t(data_t)
);

logic NbarT;

controller cont(
    .start(start),
    .rst(rst),
    .clk(clk),
    .cout(cout),
    .NbarT(NbarT),
    .ld(ld)
);

logic [size-1:0] ramaddr;

multiplexer #(size) mux_a(
    .normal_in(address),
    .bist_in(q[size-1:0]),
    .NbarT(NbarT),
    .out(ramaddr)
);

logic [length-1:0] ramin;

multiplexer #(length) mux_d(
    .normal_in(datain),
    .bist_in(data_t),
    .NbarT(NbarT),
    .out(ramin)
);

logic rwbar;

multiplexer #(1) mux1(
    .normal_in(rwbarin),
    .bist_in(q[6]),
    .NbarT(NbarT),
    .out(rwbar)
);

logic hi;
logic cs;

assign hi = 1'b1;

multiplexer #(1) mux2(
    .normal_in(csin),
    .bist_in(hi),
    .NbarT(NbarT),
    .out(cs)
);

sram memory(
    .ramaddr(ramaddr),
    .ramin(ramin),
    .rwbar(rwbar),
    .clk(clk),
    .cs(cs),
    .ramout(dataout)
);

always_ff @(posedge clk) begin
    if (NbarT && rwbar && ~eq && opr) begin
        fail <= 1'b1;
    end else begin
        fail <= 1'b0;
    end
end

endmodule
