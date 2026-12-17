`timescale 1ns / 1ps

module tb_full_adder;
  
  reg a;
  reg b;
  reg cin;
  wire sum;
  wire cout;

  integer i;

  full_adder uut (
    .a(a),
    .b(b),
    .cin(cin),
    .sum(sum),
    .cout(cout)
  );

  initial begin

    $dumpfile("full_adder.vcd");
    $dumpvars(0, tb_full_adder);


    for(i = 0; i < 8; i = i + 1) begin
      {a, b, cin} = i[2:0];
      #10;
      $display("Time=%0t | a=%b  b=%b  cin=%b  -> sum=%b  cout=%b", $time, a, b, cin, sum, cout);
    end

    $display("Simulation finished.");
    $finish;

  end
  
endmodule
