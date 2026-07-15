`timescale 1ns/1ps
module siso(
    input clk,
    input si,
    output so
);

reg [3:0] q; 

always @(posedge clk)
begin
    q <= {q[2:0], si};
end

assign so = q[3];

endmodule
