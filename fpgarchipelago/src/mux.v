// basic 2 to 1 mux
// useful building block for things
`timescale 1ns / 1ps

module mux(
  input sel,
  input a,
  input b,
  output y
);

wire x, z, t;

assign t = ~sel;
and a1(x, t, a);
and a2(z, sel, b);
or o1(y, x, z);

endmodule
