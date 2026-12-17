// 8 bit 2to1 mux
`timescale 1ns / 1ps

module mux8bit (
  input [7:0] a,
  input [7:0] b,
  input sel,
  output [7:0] y
);

mux m1(.sel(sel), .a(a[0]), .b(b[0]), .y(y[0]));
mux m2(.sel(sel), .a(a[1]), .b(b[1]), .y(y[1]));
mux m3(.sel(sel), .a(a[2]), .b(b[2]), .y(y[2]));
mux m4(.sel(sel), .a(a[3]), .b(b[3]), .y(y[3]));
mux m5(.sel(sel), .a(a[4]), .b(b[4]), .y(y[4]));
mux m6(.sel(sel), .a(a[5]), .b(b[5]), .y(y[5]));
mux m7(.sel(sel), .a(a[6]), .b(b[6]), .y(y[6]));
mux m8(.sel(sel), .a(a[7]), .b(b[7]), .y(y[7]));

endmodule
