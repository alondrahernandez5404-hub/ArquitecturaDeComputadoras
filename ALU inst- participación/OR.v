module tacos (
input [31:0] D,
input [31:0] L,
output [31:0] Y
);

assign Y = D | L;
endmodule