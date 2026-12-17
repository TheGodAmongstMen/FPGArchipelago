// 8 bit subtractor for 8bit ALU

`timescale 1ns / 1ps

module subtractor_8bit (
  input [7:0] a,
  input [7:0] b,
  output [7:0] sum,
  output bout
);
wire sub;
wire c1, c2, c3, c4, c5, c6, c7;
wire s1, s2, s3, s4, s5, s6, s7, s8;
wire cin;
wire cout;

assign sub = 1'b1;

xor x0(cin, 1'b0, sub);
xor x1(s1, b[0], sub);
xor x1(s2, b[1], sub);
xor x1(s3, b[2], sub);
xor x1(s4, b[3], sub);
xor x1(s5, b[4], sub);
xor x1(s6, b[5], sub);
xor x1(s7, b[6], sub);
xor x1(s8, b[7], sub);

full_adder fa1(.a(a[0]), .b(s1), .cin(cin), .cout(c1), .sum(sum[0]));
full_adder fa2(.a(a[1]), .b(s2), .cin(c1), .cout(c2), .sum(sum[1]));
full_adder fa3(.a(a[2]), .b(s3), .cin(c2), .cout(c3), .sum(sum[2]));
full_adder fa4(.a(a[3]), .b(s4), .cin(c3), .cout(c4), .sum(sum[3]));
full_adder fa5(.a(a[4]), .b(s5), .cin(c4), .cout(c5), .sum(sum[4]));
full_adder fa6(.a(a[5]), .b(s6), .cin(c5), .cout(c6), .sum(sum[5]));
full_adder fa7(.a(a[6]), .b(s7), .cin(c6), .cout(c7), .sum(sum[6]));
full_adder fa8(.a(a[7]), .b(s8), .cin(c7), .cout(cout), .sum(sum[7]));

assign bout = ~cout;

endmodule

