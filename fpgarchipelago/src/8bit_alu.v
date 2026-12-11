// 8 bit alu for GBZ80 (Sharp SM83)

module 8bit_alu (
  input clk,
  input rst,
  input [7:0] a,
  input [7:0] b,
  input [2:0] opcode,
  output [7:0] c
);
