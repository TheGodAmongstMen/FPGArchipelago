`timescale 1ns / 1ps

module sm83_tb;

  reg clk;
  reg rst;
  reg [7:0] opcode;
  reg [11:0] pins_in;
  reg [15:0] pins_out;

  sm83 dut (
    .clk(clk),
    .rst(rst),
    .opcode(opcode),
    .pins_in(pins_in),
    .pins_out(pins_out)
  );

  initial clk = 0;
  always #10 clk = ~clk;

  initial begin
    // dump file for to view
    $dumpfile("sm83_tb.vcd");
    $dumpvars(0, sm83_tb);

    // Print signal changes to the console
    $monitor("Time=%0t | rst=%b opcode=%b -> pins_out=%b", $time, rst, opcode, pins_out);

    //init inputs
    rst = 0;
    opcode = 8'h3C;

    #10
    opcode = 8'h02;
    opcode = 8'h00;
    #10
    rst = 1;
    
    // end sim
    $finish;
  end
endmodule
