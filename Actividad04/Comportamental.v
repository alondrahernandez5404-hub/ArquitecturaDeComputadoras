module Sum_com4b (
    input [3:0] bit1,
    input [3:0] bit2,
    output [3:0] o_Suma,
    output o_Carry
);
    assign {o_Carry, o_Suma} = bit1 + bit2;
endmodule

module Sum_com8b (
    input [7:0] bit1,
    input [7:0] bit2,
    output [7:0] o_Suma,
    output o_Carry
);
    assign {o_Carry, o_Suma} = bit1 + bit2;
endmodule

module Tb_Sum4b();
    reg [3:0] A, B;
    wire [3:0] Suma;
    wire Carry;

    Sum_com4b dut (.bit1(A), .bit2(B), .o_Suma(Suma), .o_Carry(Carry));

    initial begin

        A = 4'd5;  B = 4'd3;  #10;

        A = 4'd10; B = 4'd2;  #10;

        A = 4'd15; B = 4'd1;  #10;

        A = 4'd7;  B = 4'd7;  #10;

        A = 4'd0;  B = 4'd1;  #10;
        
        $stop;
    end
endmodule

module Tb_Sum8b();
    reg [7:0] A8, B8;
    wire [7:0] Suma8;
    wire Carry8;

    Sum_com8b dut8 (.bit1(A8), .bit2(B8), .o_Suma(Suma8), .o_Carry(Carry8));

    initial begin

        A8 = 8'd100; B8 = 8'd50;  #10;

        A8 = 8'd200; B8 = 8'd10;  #10;

        A8 = 8'd250; B8 = 8'd10;  #10;

        A8 = 8'd128; B8 = 8'd128; #10;

        A8 = 8'd1;   B8 = 8'd1;   #10;
        
        $stop;
    end
endmodule
