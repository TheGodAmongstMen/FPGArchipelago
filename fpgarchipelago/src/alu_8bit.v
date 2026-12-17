// this is the 8bit alu for the GBZ80
// the original Z80 silicon actually has a four bit ALU
// and only operates on 4-bits at a time 
// i wanted to simplify it
// i'm not sure if the Sharp SM83 also only has a 4-bit ALU
// huge thanks to gekkio (Joonas Javanainen) for his breakdown
// on the Sharp SM83

`timescale 1ns / 1ps

module alu_bit (
  input [7:0] a,
  input [7:0] b,
  input [2:0] opcode,
  output [7:0] out
);

wire [7:0] t1;
wire [7:0] t2;
wire [7:0] t3;
wire [7:0] t4;
wire [7:0] t5;
wire [7:0] t6;
wire [7:0] t7;
wire [7:0] t8;

wire cout; // for the carry flag
wire neg; // for the negative flag

not n1(t1, a);
or o1(t2, a, b);
xor x1(t3, a, b);
and a1(t4, a, b);

// the 4x4 multiplier uses lower-nibble slicing
// I couldnt find how the actual ALU did multiplication
// It seems like most of the opcodes rely on addition and subtraction
// this might not matter too much
// remains to be seen
multiplier mult (
  .a(a[3:0]),
  .b(b[3:0]),
  .p(t5)
);

// generic 8bit adder
adder_8bit add (
  .a(a),
  .b(b),
  .cin(1'b0),
  .cout(cout),
  .sum(t6)
);

// generic 8bit 2's complement subtractor
subtractor_8bit sub (
  .a(a),
  .b(b),
  .sum(t7),
  .cout(neg)
);

assign t8 = 1'd0;


// now that we have all the math
// we multiplex to get the one we want
mux8to1 muxxer (
  .a(t1),
  .b(t2),
  .c(t3),
  .d(t4),
  .e(t5),
  .f(t6),
  .g(t7),
  .h(t8),
  .sel(opcode),
  .y(out)
);

endmodule



