`timescale 1ns / 1ps

module ripple_counter (
        input  wire clk,
        input  wire rst,
        output wire [2:0] q
);

t_ff stage0 (
	.clk(clk),  
	.rst(rst), 
	.t(1'b1), 
	.q(q[0])
);

t_ff stage1 (
	.clk(q[0]), 
	.rst(rst), 
	.t(1'b1), 
	.q(q[1])
);

t_ff stage2 (
	.clk(q[1]), 
	.rst(rst), 
	.t(1'b1), 
	.q(q[2])
);

endmodule
