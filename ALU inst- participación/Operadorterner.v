module Quesadillas (
input [31:0] J,
input [31:0] E,
input sel,
output [31:0] G
);

assign G = sel ? J:E;
endmodule