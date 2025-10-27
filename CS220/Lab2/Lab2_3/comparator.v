`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    14:03:26 01/28/2019 
// Design Name: 
// Module Name:    comparator 
// Project Name: 
// Target Devices: 
// Tool versions: 
// Description: 
//
// Dependencies: 
//
// Revision: 
// Revision 0.01 - File Created
// Additional Comments: 
//
//////////////////////////////////////////////////////////////////////////////////
module comparator( a, b, li, gi, ei, l, g, e
);
	input a;
	input b;
	input li;
	input gi;
	input ei;

	output l;
	wire l;
	output e;
	wire e;
	output g;
	wire g;
		// l (less-than) becomes true if a<b here or was already true from lower bits.
	assign l = ((((~a)&b)&(ei))|li)&(~gi);
		// e stays true only if bits match so far and no less/greater flag triggered.
	assign e = (a&b | (~a)&(~b))&(~li)&(~gi);
		// g (greater-than) mirrors the less-than logic on the other side.
	assign g = (((a&(~b))&(ei))|gi)&(~li);

endmodule
