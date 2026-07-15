`timescale 1ns/1ps
module tb_siso;

reg clk;
reg si;
wire so;

siso uut(
    .clk(clk),
    .si(si),
    .so(so)
);

initial
begin
    clk = 0;
    forever #5 clk = ~clk;
end

initial
begin
    $dumpfile("siso.vcd");
    $dumpvars(0,siso_tb);

    si = 1;
    #10;

    si = 0;
    #10;

    si = 1;
    #10;

    si = 1;
    #10;

    si = 0;
    #10;

    si = 1;
    #10;

    $finish;
end

initial
    $monitor("Time=%0t SI=%b SO=%b",$time,si,so);

endmodule
