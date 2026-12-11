// when I say i am building this system from the ground up
// i mean from the GROUND up

// this file is the full adder for the 8bit adder for the ALU
`timescale 1ns / 1ps

module full_adder (
  input a,
  input b,
  input cin,
  output sum,
  output cout
);

  wire x, y, z;

  xor x1 (z, a, b);
  xor x2 (sum, z, cin);
  and a1 (y, a, b);
  and a2 (x, z, cin);
  or o1 (cout, x, y);

endmodule
