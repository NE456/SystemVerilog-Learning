module mux4_tb;

logic [3:0] a,b,y;
logic sel;

mux4 dut(
    .a(a),
    .b(b),
    .sel(sel),
    .y(y)
);

initial begin

$dumpfile("mux4.vcd");
$dumpvars(0);

a = 4'b1111;
b = 4'b1010;

sel = 0;
#10;

sel = 1;
#10;

a = 4'b0000;
b = 4'b0101;

sel = 0;
#10;

sel = 1;
#10;

$finish;
end
endmodule
