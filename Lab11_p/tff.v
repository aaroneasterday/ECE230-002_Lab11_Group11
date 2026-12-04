`timescale 1ns / 1ps
module t_ff (
        input  wire clk,
        input  wire rst,
        input  wire t,
        output wire q
);
   
wire d = t ^ q;

d_ff dff (
	.clk(clk), 
	.rst(rst), 
	.d(d), 
	.q(q)
);

endmodule
