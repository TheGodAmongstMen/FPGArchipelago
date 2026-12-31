// 8 to 1 multiplexer
// used in 8bit ALU
// and probably other places

`timescale 1ns / 1ps

module mux8to1(
  input [7:0] a,
  input [7:0] b,
  input [7:0] c,
  input [7:0] d,
  input [7:0] e,
  input [7:0] f,
  input [7:0] g,
  input [7:0] h,
  input [2:0] sel,
  output [7:0] y
);

wire [7:0] t1; 
wire [7:0] t2;
wire [7:0] t3;
wire [7:0] t4;
wire [7:0] t5;
wire [7:0] t6;

mux8bit m1(.sel(sel[0]), .a(a), .b(b), .y(t1));
mux8bit m2(.sel(sel[0]), .a(c), .b(d), .y(t2));
mux8bit m3(.sel(sel[0]), .a(e), .b(f), .y(t3));
mux8bit m4(.sel(sel[0]), .a(g), .b(h), .y(t4));
mux8bit m5(.sel(sel[1]), .a(t1), .b(t2), .y(t5));
mux8bit m6(.sel(sel[1]), .a(t3), .b(t4), .y(t6));
mux8bit m7(.sel(sel[2]), .a(t5), .b(t6), .y(y));


endmodule
