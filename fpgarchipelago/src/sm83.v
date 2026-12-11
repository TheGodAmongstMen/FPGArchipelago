// connects to cpu control
//
`timescale 1ns / 1ps

module sm83 (
  clk,
  rst,
  opcode,
  pins_in,
  pins_out
  );

input clk;
input rst;
input [7:0] opcode;
input [11:0] pins_in;
output reg [15:0] pins_out;

// cpu registers
reg [7:0] reg_a; // accumulator //111
reg [7:0] reg_b;               //000
reg [7:0] reg_c;
reg [7:0] reg_d;                //101
reg [7:0] reg_e;                //011

reg [7:0] reg_f; // flags register 
// bit 7 zero flag 6 sub 5 half carry 4 carry, lower four all '0'
reg [7:0] reg_h;                
reg [7:0] reg_l;

reg [15:0] reg_sp; //stack-pointer
reg [15:0] reg_pc; // program counter


// regs start at zero
initial begin
  reg_a <= 0;
  reg_b <= 0;
  reg_c <= 0;
  reg_d <= 0;
  reg_e <= 0;
  reg_f <= 0;
  reg_h <= 0;
  reg_l <= 0;
  pins_out <= 0;
end

// at reset, all regs to 0
/*always @(posedge rst) begin
  reg_a <= 0;
  reg_b <= 0;
  reg_c <= 0;
  reg_d <= 0;
  reg_e <= 0;
  reg_f <= 0;
  reg_h <= 0;
  reg_l <= 0;
  pins_out <= 0;
end*/

/*always @(posedge clk) begin
  pins_out[7:0] <= reg_a;
end
*/
always @(posedge clk) begin 
end

endmodule


