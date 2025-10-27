`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    14:15:18 01/21/2019 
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

// Single-bit adder: takes two bits plus carry-in, returns sum and carry-out.
module full_adder(a,b,cin,sum,cout
    );
	input a;
	input b;
	input cin;
	
	output sum;
	wire sum;
	output cout;
	wire cout;
	
	// XOR counts how many inputs are 1 and keeps only the ones place.
	assign sum = a^b^cin;
	// Carry is 1 whenever at least two inputs are 1.
	assign cout = (a&b)|(b&cin)|(cin&a);
	

endmodule
