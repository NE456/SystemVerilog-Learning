module add_sub_4bit(
    input logic [3:0] a, b,
    input logic sub,
    output logic [3:0] result,
    output logic carry_out
);

logic [3:0] b_comp;
assign b_comp = b ^ {4{sub}};
assign {carry_out, result} = a + {1'b0, b_comp} + sub;
endmodule