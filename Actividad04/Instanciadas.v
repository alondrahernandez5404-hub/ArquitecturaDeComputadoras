module HA (
    input a, 
    input b, 
    output s, 
    output c
);

    assign s = a ^ b; 
    assign c = a & b; 
endmodule

module FA (
    input a, 
    input b, 
    input cin, 
    output s, 
    output cout
);
    wire s1, c1, c2;


    HA instancia_HA1 (
        .a(a), 
        .b(b), 
        .s(s1), 
        .c(c1)
    );


    HA instancia_HA2 (
        .a(s1), 
        .b(cin), 
        .s(s), 
        .c(c2)
    );
    

    assign cout = c1 | c2; 
endmodule

module Sum_instancia4b (
    input [3:0] bit1,
    input [3:0] bit2,
    output [3:0] o_Suma,
    output o_Carry
);
    wire c1, c2, c3;

    FA bit0 (.a(bit1[0]), .b(bit2[0]), .cin(1'b0), .s(o_Suma[0]), .cout(c1));
    FA bit1_inst (.a(bit1[1]), .b(bit2[1]), .cin(c1),   .s(o_Suma[1]), .cout(c2));
    FA bit2_inst (.a(bit1[2]), .b(bit2[2]), .cin(c2),   .s(o_Suma[2]), .cout(c3));
    FA bit3_inst (.a(bit1[3]), .b(bit2[3]), .cin(c3),   .s(o_Suma[3]), .cout(o_Carry));
endmodule

module Sum_instancia8b (
    input [7:0] bit1,
    input [7:0] bit2,
    output [7:0] o_Suma,
    output o_Carry
);
    wire c_medio;

    Sum_instancia4b parte_baja (
        .bit1(bit1[3:0]), 
        .bit2(bit2[3:0]), 
        .o_Suma(o_Suma[3:0]), 
        .o_Carry(c_medio)
    );

    Sum_instancia8b_helper parte_alta (
        .bit1(bit1[7:4]), 
        .bit2(bit2[7:4]), 
        .cin(c_medio), 
        .o_Suma(o_Suma[7:4]), 
        .o_Carry(o_Carry)
    );
endmodule 
