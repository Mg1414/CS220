`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    00:44:12 04/08/2019 
// Design Name: 
// Module Name:    instruction_memory_top 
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
// This top module is the “brain shell” that wires every smaller piece together.
// Think of it as the conductor of a tiny orchestra.
module instruction_memory_top( clk,led
    );

   input clk;
	output [7:0] led;
	
	reg [7:0] led;
	
	// Wires that link all the building blocks of the CPU together, like small roads.
	wire [7:0] PC0;
	wire [2:0] state;
	wire [31:0] instruction;
	wire [5:0] opcode;
	wire [4:0] rs;
	wire [4:0] rt;
	wire [4:0] rd;
	wire [15:0] imm;
	wire [5:0] func;
	wire [7:0] result0;
	wire [7:0] result1;
	wire instruction_invalid;
	wire [7:0] rsv;
	wire [7:0] rtv;
	wire [3:0] i;
	wire load,done;
	wire [1:0] update;
	
	// Stage 0: decide which tiny step of the CPU we are on (a traffic light for the stages).
	state_control SC(clk, PC0, state);
	// Stage 1: fetch the next instruction from the program memory (read the next command card).
	instruction_memory IF(clk, update, imm, state, done, PC0, instruction);
	// Stage 2: decode the instruction into its fields so other blocks can use them (cut the command into smaller words).
	decode ID(clk, state, instruction, opcode, rs, rt, rd, imm, func);
	// Stage 3: grab register values or write back a result (open the cupboard and take the numbers out).
	register_file RF(clk, state, done, rs, rt, (opcode == 6'b0) ? rd : rt, result1, instruction_invalid, rsv, rtv);
	// Stage 4: perform the arithmetic / branch / memory address calculations (the calculator and map reader).
	execute EX(clk, state, opcode, rsv, rtv, imm, func, result0, instruction_invalid,i,load, update);
	// Stage 5: return data from memory when a load instruction asks for it (pick something from the pantry if asked).
	data_memory DM(clk ,state,result0, load , i , result1);
	
	always @ (posedge clk) begin
	   if ((state == 6) || (done == 1)) begin
	   	// Show the value of register $v0 on the LEDs once the program stops (final answer display).
	   	led <= rsv;
		end
	end


endmodule
