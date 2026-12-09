module alu_4bit_tb;
logic [3:0] a, b, result;
logic [2:0] sel;
logic carry_out;

alu_4bit dut(
    .a(a),
    .b(b),
    .result(result),
    .sel(sel),
    .carry_out(carry_out)
);

initial begin

$dumpfile("alu_4bit.vcd");
$dumpvars(0);

$display(a,b,result,carry_out);

a = 4'b0101;
b = 4'b0011;

sel = 3'b000; #10; //add
sel = 3'b001; #10; //subtract
sel = 3'b010; #10; //AND
sel = 3'b011; #10; //OR
sel = 3'b100; #10; //XOR
sel = 3'b101; #10; //NOT
sel = 3'b110; #10; //NAND
sel = 3'b111; #10; //NOR

$finish;
end
endmodule
