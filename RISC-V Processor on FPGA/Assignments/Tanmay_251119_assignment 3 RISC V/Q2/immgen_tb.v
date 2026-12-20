
module immgen_tb;

    reg [31:0] instr;
    wire [31:0] imm;

    immgen dut(instr, imm);

    initial begin
        $dumpfile("immgen.vcd");
        $dumpvars(0, immgen_tb);

        // I-type positive and negative
        instr = 32'h00500093; #10;
        instr = 32'hFFF00093; #10;

        // LW positive and negative
        instr = 32'h00802083; #10;
        instr = 32'hFF802083; #10;

        // S-type positive and negative
        instr = 32'h00502423; #10;
        instr = 32'hFE502C23; #10;

        // B-type positive and negative
        instr = 32'h00208463; #10;
        instr = 32'hFE208EE3; #10;

        // Unsupported opcode
        instr = 32'h00000037; #10;

        $finish;
    end

endmodule
