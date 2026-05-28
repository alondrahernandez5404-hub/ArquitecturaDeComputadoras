module Alondra (input a, input b, output c, output d, output e, output f, output g, output h, output i);

assign c = a | b;     //OR
assign d = a & b;     //AND
assign e = ~a ;       //NOT
assign f = ~(a & b);  //NAND
assign g = ~(a | b);  //NOR
assign h = a ^ b;     //XOR

endmodule
