module Sushi (
input [31:0] F,
input [31:0] K,
output [31:0] P 
);

assign P = F & K;
endmodule
