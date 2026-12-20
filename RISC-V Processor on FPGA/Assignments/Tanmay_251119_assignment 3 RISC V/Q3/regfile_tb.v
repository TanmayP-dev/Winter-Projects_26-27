
module regfile_tb;

    reg clk, we;
    reg [4:0] raddr1, raddr2, waddr;
    reg [31:0] wdata;

    wire [31:0] rdata1, rdata2;

    regfile dut (
        .clk(clk),
        .we(we),
        .raddr1(raddr1),
        .raddr2(raddr2),
        .waddr(waddr),
        .wdata(wdata),
        .rdata1(rdata1),
        .rdata2(rdata2)
    );

    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    initial begin
        $dumpfile("regfile.vcd");
        $dumpvars(0, regfile_tb);

        we = 0;
        waddr = 0;
        wdata = 0;
        raddr1 = 0;
        raddr2 = 0;

        #10;
        we = 1;
        waddr = 1;
        wdata = 100;

        #10;
        we = 0;
        raddr1 = 1;
        #5;
        $display("Register 1 = %d", rdata1);

        we = 1;
        waddr = 2;
        wdata = 200;

        #10;
        we = 0;
        raddr1 = 1;
        raddr2 = 2;

        #5;
        $display("Read 1 = %d, Read 2 = %d",
                  rdata1, rdata2);

        we = 0;
        waddr = 1;
        wdata = 500;

        #10;
        raddr1 = 1;
        #5;
        $display("After disabled write = %d", rdata1);

        we = 1;
        waddr = 0;
        wdata = 999;

        #10;
        we = 0;
        raddr1 = 0;

        #5;
        $display("Register x0 = %d", rdata1);

        $finish;
    end

endmodule
