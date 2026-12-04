module mux4(
    input logic [3:0] a, 
    input logic [3:0] b,
    input logic sel,
    output logic [3:0] y
);

assign y = (sel == 1'b0) ? a : b;

endmodule