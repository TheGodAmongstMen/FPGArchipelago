// testbench for 8 to 1 mux
`timescale 1ns / 1ps

module tb_mux8to1;

reg [7:0] a;
reg [7:0] b;
reg [7:0] c;
reg [7:0] d;
reg [7:0] e;
reg [7:0] f;
reg [7:0] g;
reg [7:0] h;
reg [2:0] sel;
wire [7:0] y;

integer i;

integer num_errors;
reg [7:0] expected;

mux8to1 uut (
  .a(a),
  .b(b),
  .c(c),
  .d(d),
  .e(e),
  .f(f),
  .g(g),
  .h(h),
  .sel(sel),
  .y(y)
);

initial begin
  $dumpfile("mux8to1.vcd");
  $dumpvars(0, tb_mux8to1);
  
  a = 8'b00000001;
  b = 8'b00000010;
  c = 8'b00000100;
  d = 8'b00001000;
  e = 8'b00010000;
  f = 8'b00100000;
  g = 8'b01000000;
  h = 8'b10000000;
  for(i = 0; i <8; i = i + 1) begin
    {sel} = i[2:0];
    #10
    expected = 8'b00000001 << i;

    if(expected !== y) begin
      $display("ERROR at time %0t: Expected: y=%b | Got: y=%b", $time, expected, y);
      num_errors = num_errors + 1;
    end
  end

  if(num_errors == 0) begin
    $display("PASS: No errors reported.");
  end else begin
    $display("FAIL: %0d errors reported.", num_errors);
  end
  $finish;
end

endmodule
