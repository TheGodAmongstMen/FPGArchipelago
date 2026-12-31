`timescale 1ns / 1ps

module multiplier (
  input [3:0] a,
  input [3:0] b,
  output [7:0] p
);

  // intermediary wires
  wire t1, t2, t3, t4, t5, t6, t7, t8;
  wire x1, x2, x3, x4, x5, x6, x7, x8;
  wire y1, y2, y3, y4, y5, y6, y7, y8;
  
  and a1(t1, a[0], b[0]);
  and a2(t2, a[1], b[0]);
  and a3(t3, a[2], b[0]);
  and a4(t4, a[3], b[0]);

  and a5(t5, a[0], b[1]);
  and a6(t6, a[1], b[1]);
  and a7(t7, a[2], b[1]);
  and a8(t8, a[3], b[1]);

  and g1(x1, a[0], b[2]);
  and g2(x2, a[1], b[2]);
  and g3(x3, a[2], b[2]);
  and g4(x4, a[3], b[2]);

  and g5(x5, a[0], b[3]);
  and g6(x6, a[1], b[3]);
  and g7(x7, a[2], b[3]);
  and g8(x8, a[3], b[3]);

  assign p[0] = t1;

  adder_4bit fa1(
    .a({t8, t7, t6, t5}), 
    .b({1'b0, t4, t3, t2}), 
    .cout(y4), 
    .sum({y3, y2, y1, p[1]})
  );

  adder_4bit fa2(
    .a({x4, x3, x2, x1}), 
    .b({y4, y3, y2, y1}), 
    .cout(y8),
    .sum({y7, y6, y5, p[2]})
  );

  adder_4bit fa3(
    .a({x8, x7, x6, x5}),
    .b({y8, y7, y6, y5}),
    .cout(p[7]),
    .sum(p[6:3])
  );

  endmodule

