`timescale 1ns / 1ps

module tb_adder_4bit;
  reg [3:0] a;
  reg [3:0] b;
  wire cout;
  wire [3:0] sum;

  integer i, j;

  integer num_errors;
  reg [4:0] expected;

  adder_4bit uut (
    .a(a),
    .b(b),
    .cout(cout),
    .sum(sum)
  );

  initial begin
    $dumpfile("adder_4bit.vcd");
    $dumpvars(0, tb_adder_4bit);

    a = 4'd0;
    b = 4'd0;
    num_errors = 0;

    for(i = 0; i < 16; i = i + 1) begin
      for(j = 0; j < 16; j = j + 1) begin
        a = i[3:0];
        b = j[3:0];
        #10
        
        expected = a + b;
        //$display("Time=%0t | a=%0d b=%0d -> sum=%0d cout=%0b", $time, a, b, sum, cout);
        if({cout, sum} !== expected) begin
          $display("ERROR at time %0t: a=%0d, b=%0d | Expected sum=%0d, cout=%0b | Got: sum=%0d, cout=%0b", $time, a, b, expected[3:0], expected[4], sum, cout);
          num_errors = num_errors + 1;
        end
      end
    end
    
    if(num_errors == 0) begin
      $display("PASS: No errors reported.");
    end else begin
      $display("FAIL: %0d errors reported.", num_errors);
    end
    //$display("Simulation finished");
    $finish;

  end
endmodule
