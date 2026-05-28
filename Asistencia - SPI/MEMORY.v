//Alondra

module system;

    reg [31:0] mem1 [0:31];
    reg [0:31] mem2 [0:31];
    reg [31:0] mem3 [31:0];

    initial begin

        mem1[0] = 5;
        mem1[1] = 10;
        mem1[2] = 15;

        mem2[0] = 20;
        mem2[1] = 25;
        mem2[2] = 30;

        mem3[0] = 35;
        mem3[1] = 40;
        mem3[2] = 45;



        $display("mem1[0] = %d", mem1[0]);
        $display("mem1[1] = %d", mem1[1]);
        $display("mem1[2] = %d", mem1[2]);

        $display("mem2[0] = %d", mem2[0]);
        $display("mem2[1] = %d", mem2[1]);
        $display("mem2[2] = %d", mem2[2]);

        $display("mem3[0] = %d", mem3[0]);
        $display("mem3[1] = %d", mem3[1]);
        $display("mem3[2] = %d", mem3[2]);

        $finish;
    end

endmodule