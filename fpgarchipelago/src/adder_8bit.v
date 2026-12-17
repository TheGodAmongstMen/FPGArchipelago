// 8bit adder for 8bit alu

`timescale 1ns / 1ps

module adder_8bit (
  input [7:0] a,
  input [7:0] b,
  input cin,
  output cout,
  output [7:0] sum
);
wire c1;
wire c2;
wire c3;
wire c4;
wire c5;
wire c6;
wire c7;

// its just 8 1-bit adders strung together
full_adder fa1(.a(a[0]), .b(b[0]), .cin(cin), .cout(c1), .sum(sum[0]));
full_adder fa2(.a(a[1]), .b(b[1]), .cin(c1), .cout(c2), .sum(sum[1]));
full_adder fa3(.a(a[2]), .b(b[2]), .cin(c2), .cout(c3), .sum(sum[2]));
full_adder fa4(.a(a[3]), .b(b[3]), .cin(c3), .cout(c4), .sum(sum[3]));
full_adder fa5(.a(a[4]), .b(b[4]), .cin(c4), .cout(c5), .sum(sum[4]));
full_adder fa6(.a(a[5]), .b(b[5]), .cin(c5), .cout(c6), .sum(sum[5]));
full_adder fa7(.a(a[6]), .b(b[6]), .cin(c6), .cout(c7), .sum(sum[6]));
full_adder fa8(.a(a[7]), .b(b[7]), .cin(c7), .cout(cout), .sum(sum[7]));

endmodule

