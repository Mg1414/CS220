`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    00:48:43 04/08/2019 
// Design Name: 
// Module Name:    execute 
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
// The calculator + traffic sign maker of the CPU.
module execute(clk, state, opcode, rsv, rtv, imm, func, result, instruction_invalid, i, load, update
    );

   input clk;
	input [2:0] state;
	input [5:0] opcode;
	input [7:0] rsv;
	input [7:0] rtv;
	input [15:0] imm;
	input [5:0] func;
	
	output [7:0] result;
	output instruction_invalid;
	output i,load;
	output [1:0] update;
	
	reg [7:0] result;
	reg instruction_invalid;
	reg [3:0] i;
	reg load;
	reg [1:0]update;
	
	initial begin
	   // Default to invalid instruction until proven otherwise.
	   instruction_invalid = 1;
		i = 4'b0;
		load = 0;
		update = 2'b0;
	end
	
	always @ (posedge clk) begin
	   if (state == 3) begin
	   	// We only do the ALU work during the execute step.
	   	if ((opcode == 6'b0) && (func == 6'h21)) begin //addu
	   		// Unsigned add: add the two cupboard numbers together.
	   		result <= rsv + rtv;
			instruction_invalid <= 0;
			update <= 2'b0;
			load <=0;
		end
		else if ((opcode == 6'b0) && (func == 6'h2A)) begin //slt
	   		// Set less than: compare signed versions, output 1 or 0 like a yes/no flag.
	   		result <= ($signed(rsv)>$signed(rtv))?1:0;
			instruction_invalid <= 0;
			update <= 2'b0;
			load <=0;
		end
		else if (opcode == 6'b001001) begin //addiu
	   		// Add immediate: add the small number from the instruction to rs.
	   		result <= rsv + imm[7:0];
			instruction_invalid <= 0;
			update <= 2'b0;
			load <=0;
		end
		else if (opcode == 6'b000100) begin //beq
	   	// Branch equal: tell fetch to add the offset next time (always taken in this toy build).
	   		update <= 2'b01;
			instruction_invalid <= 0;
			load <=0;
		end
		else if (opcode == 6'b000101) begin //bne
	   	// Branch not equal: still a relative jump. The offset is already prepared and always taken here.
	   		update <= 2'b01;	
			instruction_invalid <= 0;
			load <=0;
		end
		else if ((opcode == 6'b000000)  && (func == 6'h8) ) begin //jr
	   	// Jump register takes us out of the program (used for return).
	   		update <= 2'b10;
			instruction_invalid <= 0;
			load <=0;
		end
		else if (opcode == 6'b000011) begin //jal
	   	// Jump and link to the start of the program (used to restart the loop).
	   		update <= 2'b11;
			instruction_invalid <= 0;
			load <=0;
		end
		else if (opcode == 6'b100011) begin //lw
	   	// Load word: ask the data memory for bytes.
	   		load <= 1;
			i <= rsv+imm[7:0];
			instruction_invalid <= 0;
			update <= 2'b0;
		end	
		else begin
	   		instruction_invalid <= 1;
			load <=0;
			update <= 2'b0;
		end
		end
	end


endmodule
