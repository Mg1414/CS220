`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    14:21:47 01/14/2019 
// Design Name: 
// Module Name:    full_adder 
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
// Little math helper: adds three one-bit numbers and tells us the sum plus carry.
module full_adder(a,b,cin,sum,cout
    );
	input a;
	input b;
	input cin;
	
	output sum;
	wire sum;
	output cout;
	wire cout;
	
	// Sum bit is like counting on fingers: XOR keeps track of odd number of 1s.
	assign sum = a^b^cin;
	// Carry pops out when at least two inputs are 1.
	assign cout = (a&b)|(b&cin)|(cin&a);
	

endmodule
