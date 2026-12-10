
module alu_4bit_tb;

logic [3:0] a, b;
logic [2:0] sel;
logic [3:0] result;
logic carry_out;

logic [3:0] expected;
logic expected_carry;

integer i;

alu_4bit dut (
.a(a),
.b(b),
.sel(sel),
.result(result),
.carry_out(carry_out)
);

initial begin

$dumpfile("alu_4bit.vcd");
$dumpvars(0);

a = 4'b1111;
b = 4'b0001;

for (i = 0; i < 8; i = i + 1) begin
sel = i;
#10;

case (sel)

3'b000: begin
{expected_carry, expected} =
{1'b0, a} + {1'b0, b};
end

3'b001: begin
expected = a - b;
expected_carry = 0;
end

3'b010: begin
expected = a & b;
expected_carry = 0;
end

3'b011: begin
expected = a | b;
expected_carry = 0;
end

3'b100: begin
expected = a ^ b;
expected_carry = 0;
end

3'b101: begin
expected = ~a;
expected_carry = 0;
end

3'b110: begin
expected = ~(a & b);
expected_carry = 0;
end

3'b111: begin
expected = ~(a | b);
expected_carry = 0;
end

endcase

if ((result !== expected) || (carry_out !== expected_carry)) begin

$display("FAIL: sel=%b result=%b expected=%b",sel, result, expected);

end
else begin
$display("PASS: sel=%b result=%b carry=%b",sel, result, carry_out);

end
end
$finish;
end
endmodule
