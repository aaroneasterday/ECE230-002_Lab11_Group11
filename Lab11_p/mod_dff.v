`timescale 1ns / 1ps
module mod_dff (
	input  wire clk,
	input  wire rst,
	input  wire d,
	output reg  q
);

always @(posedge clk or posedge rst) begin
        if (rst & clk) q <= 1'b0;
        else     q <= d;
end

endmodule
