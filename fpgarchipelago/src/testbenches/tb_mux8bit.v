// test the 8 bit mux
`timescale 1ns / 1ps

module tb_mux8bit;

reg [7:0] a;
reg [7:0] b;
reg sel;
wire [7:0] y;

integer num_errors;
reg [7:0] expected;

mux8bit uut (
  .a(a),
  .b(b),
  .sel(sel),
  .y(y)
  );

initial begin
  $dumpfile("mux8bit.vcd");
  $dumpvars(0, tb_mux8bit);

  a = 8'b00001111;
  b = 8'b11110000;
  
  sel = 1'b0;
  #10
  expected = 8'b00001111;
  if(expected != y) begin
    $display("ERROR at time %0t: Expected y=%b | Got y=%b", $time, expected, y);
    num_errors = num_errors + 1;
  end

  sel = 1'b1;
  #10
  expected = 8'b11110000;
  if(expected != y) begin
    $display("ERROR at time %0t: Expected y=%b | Got y=%b", $time, expected, y);
    num_errors = num_errors + 1;
  end

    if(num_errors == 0) begin
      $display("PASS: No errors reported.");
    end else begin
      $display("FAIL: %0d errors reported.", num_errors);
    end
    $finish;
end
 
endmodule

