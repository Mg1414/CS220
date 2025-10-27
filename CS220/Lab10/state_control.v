`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    00:28:59 04/08/2019 
// Design Name: 
// Module Name:    state_control 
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
// Mini traffic controller that tells everyone which stage happens now.
module state_control(clk, PC0, state
    );

   input clk;
   input [7:0] PC0;
   output [2:0] state;
   reg [2:0] state;

   // We run a tiny 7 step state machine:
   // 0-Fetch, 1-Decode, 2-Read registers, 3-Execute,
   // 4-Memory, 5-Write back, 6-Done and chill.
   initial begin
   	state = 0;
   end
	
	always @ (posedge clk) begin
		   if ((state == 5) && (PC0 < 14)) begin
	       		// Jump back to fetch for the next instruction while the program runs.
         	state <= 0;
		end
		else if (state != 6) begin
	   		// Otherwise we simply move to the next pipeline step.
	   		state <= state + 1;
		end
	end

endmodule
