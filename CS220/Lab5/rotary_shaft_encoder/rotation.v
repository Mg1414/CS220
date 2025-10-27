`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    14:02:27 02/25/2019 
// Design Name: 
// Module Name:    rotation 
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
// Reads the two quadrature signals and reports pulses plus direction.
module rotation( clk, ROT_A, ROT_B, rotation_event, rotation_direction
    );
	 
	 input clk, ROT_A, ROT_B;
	 
	 output rotation_event, rotation_direction;
	 reg rotation_event, rotation_direction;
	 
	 always@(posedge clk) begin
		// When both lines are high we raise the event flag.
		if(ROT_A == 1 && ROT_B == 1) begin
				rotation_event <= 1;
		end
		// When both go low we clear the event flag.
		else if(ROT_A == 0 && ROT_B == 0) begin
				rotation_event <= 0;
		end
		// Mixed states decide the direction bit (simplified decoder).
		else if(ROT_A == 0 && ROT_B == 1) begin
				rotation_direction <= 1;
		end
		else begin
				rotation_direction <= 0;
		end
	 end
endmodule
	 
