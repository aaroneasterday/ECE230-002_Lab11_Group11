`timescale 1ns / 1ps
module modulo_divider (
        input  wire       clk,
        input  wire       rst,
        output wire [2:0] count,
        output wire       out
);

wire [2:0] sum;
wire c1, c2, c3;

full_adder fa0 (
	.a(count[0]), 
	.b(1'b1), 
	.cin(1'b0), 
	.sum(sum[0]), 
	.cout(c1)
);

full_adder fa1 (
	.a(count[1]), 
	.b(1'b0), 
	.cin(c1),   
	.sum(sum[1]), 
	.cout(c2)
);

full_adder fa2 (
	.a(count[2]), 
	.b(1'b0), 
	.cin(c2),   
	.sum(sum[2]), 
	.cout(c3)
);

wire match = count[2] & ~count[1] & count[0];
wire [2:0] next_count = sum & {3{~match}};

mod_dff c0 (
	.clk(clk), 
	.rst(rst), 
	.d(next_count[0]), 
	.q(count[0])
);

mod_dff c1r(
	.clk(clk), 
	.rst(rst), 
	.d(next_count[1]), 
	.q(count[1])
);

mod_dff c2r(
	.clk(clk), 
	.rst(rst), 
	.d(next_count[2]), 
	.q(count[2])
);

wire out_d = out ^ match;

mod_dff outff (
	.clk(clk), 
	.rst(rst),
	.d(out_d), 
	.q(out)
);

endmodule
