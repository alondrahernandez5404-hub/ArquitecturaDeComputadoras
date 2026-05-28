module restador (
input [31:0] A,
input [31:] B, 
output [31:0] S
);

assign S= A-B;
endmodule