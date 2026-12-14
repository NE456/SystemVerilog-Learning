module add_sub_4bit_tb;
logic [3:0] a, b, result;
logic sub, carry_out;
logic [4:0] expected;
integer pass_count, fail_count;

add_sub_4bit dut(
    .a(a),
    .b(b),
    .sub(sub),
    .carry_out(carry_out),
    .result(result)
);

task check_result(
    input logic [3:0] test_a, test_b,
    input logic test_sub,
    input logic [4:0] expected_result
);

begin
    a = test_a;
    b = test_b;
    sub = test_sub;
    expected = expected_result;

    #10;

    if ({carry_out, result} !== expected) begin
        fail_count += 1;
        $display("A = %b , B = %b , SUB = %b , ACTUAL = %b not equal to EXPECTED = %b", a, b, sub, {carry_out, result}, expected);
    end else begin
        pass_count += 1;
        $display("A = %b , B = %b , SUB = %b , ACTUAL = %b is equal to EXPECTED = %b", a, b, sub, {carry_out, result}, expected);
    end
end
endtask

initial begin
    $dumpfile("add_sub_4bit_tb.vcd");
    $dumpvars(0);

    pass_count = 0;
    fail_count = 0;

    check_result(4'b0101, 4'b0011, 1'b0, 5'b01000);
    check_result(4'b1111, 4'b0001, 1'b0, 5'b10000);
    check_result(4'b0000, 4'b0000, 1'b0, 5'b00001);

    check_result(4'b0101, 4'b0011, 1'b1, 5'b00010);
    check_result(4'b0111, 4'b0010, 1'b1, 5'b00101);
    check_result(4'b0011, 4'b0011, 1'b1, 5'b00001);
    check_result(4'b0010, 4'b0101, 1'b1, 5'b11101);

    $display("Total Pass: %d", pass_count);
    $display("Total Fail: %d", fail_count);

    $finish;
end
endmodule