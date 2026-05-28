module ALU32 (
input [31:0] A,
input [31:0] B,
input [31:0] ALUctl,
output [31:0] R
);

wire [31:0] sumador_w;
wire [31:0] restador_w;
wire [31:0] sushi_w;
wire [31:0] tacos_w;
wire [31:0] donas_w;

Sumascomportamentales U1 (
.A(A),
.B(B),
.R(sumador_w)
);

Restascomportamentales U2 (
.A(A),
.B(B),
.R(restador_w)
);

AND U3 (
.A(A),
.B(B),
.R(sushi_w)
);

OR U4 (
.A(A),
.B(B),
.R(tacos_w)
);

STL U5 (
.A(A),
.B(B),
.R(donas_w)
);

mux5a1 U6 (
.suma(sumador_w),
.resta(restador_w),
._or(tacos_w),
._and(sushi_w),
._stl(donas_w),
.ALUctl(ALU32),
.R(R)
);

endmodule