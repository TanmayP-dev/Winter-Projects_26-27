
module alu_tb;

    reg [31:0] a, b;
    reg [3:0] alu_ctrl;
    wire [31:0] result;
    wire zero;

    alu dut(a, b, alu_ctrl, result, zero);

    initial begin
        $dumpfile("alu.vcd");
        $dumpvars(0, alu_tb);

        a = 10; b = 5;

        alu_ctrl = 0; #10;
        alu_ctrl = 1; #10;
        alu_ctrl = 2; #10;
        alu_ctrl = 3; #10;
        alu_ctrl = 4; #10;
        alu_ctrl = 5; #10;
        alu_ctrl = 6; #10;
        alu_ctrl = 7; #10;
        alu_ctrl = 8; #10;
        alu_ctrl = 9; #10;

        // Equal operands
        a = 10; b = 10;
        alu_ctrl = 1; #10;

        // Negative operands for SRA
        a = -16; b = 2;
        alu_ctrl = 7; #10;

        // Compare -1 and +1
        a = -1; b = 1;
        alu_ctrl = 8; #10;
        alu_ctrl = 9; #10;

        $finish;
    end

endmodule
