module ripple_carry_adder_tb;
logic [3:0] a, b, sum;
logic cin, cout;

ripple_carry_adder dut(
    .a(a),
    .b(b),
    .cin(cin),
    .sum(sum),
    .cout(cout)
);

initial begin

$dumpfile("ripple_carry_adder.vcd");
$dumpvars(0);

// 3+2=5
a = 4'b0011;
b = 4'b0010;
cin = 0;
#10;

// 11+5=16
a = 4'b1011;
b = 4'b0101;
cin = 0;
#10;

// 5+7+1=13
a = 4'b0101;
b = 4'b0111;
cin = 1;
#10;

$finish;
end
endmodule