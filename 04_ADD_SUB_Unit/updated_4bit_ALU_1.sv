module alu_4bit(
    input logic [3:0] a,b,
    input logic [2:0] sel,
    output logic [3:0] result,
    output logic carry_out
);

logic [3:0] b_comp;

always_comb begin

result = 4'b0000;
carry_out = 1'b0;
b_comp = b;

case(sel)

3'b000, 3'b001: begin

b_comp = b ^ {4{sel[0]}};
{carry_out, result} = {1'b0, a} + {1'b0, b_comp} + sel[0];
if (sel == 3'b001)
carry_out = 1'b0;
end

3'b010 : begin
result = a & b;
end

3'b011 : begin
result = a | b;
end

3'b100 : begin
result = a ^ b;
end

3'b101 : begin
result = ~a;
end

3'b110 : begin
result = ~(a & b);
end

3'b111 : begin
result = ~(a | b);
end

default : begin
result = 4'b0000;
carry_out = 1'b0;
end

endcase
end
endmodule 