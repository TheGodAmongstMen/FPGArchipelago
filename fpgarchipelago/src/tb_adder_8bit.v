`timescale 1ns / 1ps

module tb_adder_8bit;
  
  reg [7:0] a;
  reg [7:0] b;
  reg cin;
  wire cout;
  wire [7:0] sum;

  integer i;
  integer j;
  integer k;

  integer num_errors;
  reg [8:0] expected;

  adder_8bit uut (
    .a(a),
    .b(b),
    .cin(cin),
    .cout(cout),
    .sum(sum)
  );

  initial begin
    $dumpfile("8bit_adder.vcd");
    $dumpvars(0, tb_8bit_adder);

    a = 8'd0;
    b = 8'd0;
    cin = 1'd0;
    num_errors = 0;

    for(i = 0; i < 256; i = i + 1) begin
      for(j = 0; j < 256; j = j + 1) begin
        for(k = 0; k < 2; k = k + 1) begin
          a = i[7:0];
          b = j[7:0];
          cin = k[0];

          #5

          expected = a + b + cin;

          if({cout, sum} !== expected) begin
            $display("ERROR at time %0t: a=%0d, b=%0d, cin=%0b | Expected: sum=%0d, cout=%0b | Got: sum=%0d, cout=%0b", $time, a, b, cin, expected[7:0], expected[8], sum, cout);
            num_errors = num_errors + 1;
          
          end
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


