module half_adder (
    input logic a,
    input logic b,
    output logic sum,
    output logic carry
);

assign sum = a ^ b; // ^ is XOR Gate
assign carry = a & b; // & is AND Gate

endmodule