module alu_4bit_directed_tb;

logic [3:0] a, b ,result;
logic [2:0] sel;
logic carry_out;

logic [4:0] expected;

integer pass_count , fail_count;

alu_4bit dut(
    .a(a),
    .b(b),
    .sel(sel),
    .carry_out(carry_out),
    .result(result)
);

task check_result(
    input logic [3:0] test_a , test_b ,
    input logic [2:0] test_sel,
    input logic [4:0] expected_result
);

begin 

a = test_a;
b = test_b;
sel = test_sel;
expected = expected_result;

#10;

if({carry_out,result} !== expected) begin
fail_count += 1;
$display("A = %b , B = %b , SEL = %b , ACTUAL = %b not equal to EXPECTED = %b" , a,b,sel,{carry_out,result},expected);
end 

else begin
pass_count += 1;
$display("A = %b , B = %b , SEL = %b , ACTUAL = %b is equal to EXPECTED = %b" , a,b,sel,{carry_out,result},expected);
end

end
endtask

initial begin

$dumpfile("4bit_alu_directed.vcd");
$dumpvars(0);

pass_count = 0;
fail_count = 0;

check_result(4'b0000, 4'b0000, 3'b000, 5'b00000);
check_result(4'b1111, 4'b0001, 3'b000, 5'b10000);
check_result(4'b0101, 4'b0011, 3'b001, 5'b00010);
check_result(4'b1010, 4'b0101, 3'b010, 5'b00000);
check_result(4'b1010, 4'b0101, 3'b011, 5'b01111);
check_result(4'b1010, 4'b0101, 3'b100, 5'b01111);
check_result(4'b1111, 4'b0000, 3'b101, 5'b00000);
check_result(4'b1010, 4'b1100, 3'b110, 5'b01011);
check_result(4'b1010, 4'b1100, 3'b111, 5'b00011);

$display("total number of PASS : %d" , pass_count);
$display("total number of FAIL : %d" , fail_count);

$finish;
end
endmodule