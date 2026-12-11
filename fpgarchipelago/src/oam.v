// 1 KB 32-bit OAM
// object-attribute memory
// fast-access, holds 128 sprites (just indeces and attributes)
// 07000000-070003FF

module oam (
  input clk,
  input rst,
  input [15:0] bus,
  output [15:0] out
);
