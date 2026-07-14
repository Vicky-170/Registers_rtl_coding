`timescale 1ns/1ps
module tb_register_4bit;

reg clk;
reg [3:0] d;
wire [3:0] q;

register4bit uut(
    .clk(clk),
    .d(d),
    .q(q)
);

initial
begin
    clk = 0;
    forever #5 clk = ~clk;
end

initial
begin
    d = 4'b0000;
    #10;

    d = 4'b1010;
    #10;

    d = 4'b1100;
    #10;

    d = 4'b1111;
    #10;

    d = 4'b0011;
    #10;

    d = 4'b0101;
    #10;

    $finish;
end

initial
begin
    $monitor("Time=%0t clk=%b d=%b q=%b", $time, clk, d, q);
end
initial begin
	$dumpfile("register.vcd");
	$dumpvars(0, tb_register_4bit);
	end
endmodule
