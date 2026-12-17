`timescale 1ns / 1ps

module tb_subtractor_8bit;

reg [7:0] a;
reg [7:0] b;
wire bout;
wire [7:0] sum;

integer i, j;

integer num_errors;
reg [8:0] expected;

subtractor_8bit uut (
  .a(a),
  .b(b),
  .bout(bout),
  .sum(sum)
);

initial begin
  $dumpfile("8bit_subtractor.vcd");
  $dumpvars(0, tb_subtractor_8bit);
  
  a = 8'd255;
  b = 8'd255;
  num_errors = 0;
  
  for(i = 255; i >= 0; i = i - 1) begin
    for(j = 255; j >= 0; j = j - 1) begin
      a = i[7:0];
      b = j[7:0];

      #5

      expected = a - b;

      if({bout, sum} !== expected) begin
        $display("ERROR at time %0t: a=%0d, b=%0d | Expected: sum=%0d, bout=%0b | Got: sum=%0d, bout=%0b", $time, a, b, expected[7:0], expected[8], sum, bout);
        num_errors = num_errors + 1;
      end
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
