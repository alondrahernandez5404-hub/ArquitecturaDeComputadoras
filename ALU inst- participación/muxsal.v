//creacion del modulo y sus IO
module mux5a1 (

input [31:0] suma, resta, _or, _and, _stl,
input [3:0] ALUctl,

output [31:0] R
);
//2.declaracion de wires:NA, regs:NA


//3.cuerpo del modulo, instancias:NA, assigns:NA, Bloque secuencial:SI
always @(ALUctl) //cualquier asignacion dentro de un bloque secuencial es de tipo Reg
    begin
	   case(ALUctl)
	   4'b0000:R=suma;
	   4'b0001:R=resta;
	   4'b0010:R=_or;
	   4'b0011:R=_and;
	   4'b0100:R=_stl;
	   endcase
    end

endmodule