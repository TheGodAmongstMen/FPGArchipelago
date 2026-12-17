// testbench for 2to1 mux
`timescale 1ns / 1ps

module tb_mux;

reg sel;
reg a;
reg b;
wire y;

integer i, j, k;

mux uut (
  .sel(sel),
  .a(a),
  .b(b),
  .y(y)
);

initial begin
  $dumpfile("mux.vcd");
  $dumpvars(0, tb_mux);

  for(i = 0; i < 8; i = i + 1) begin
    {sel, a, b} = i[2:0];
    #10
    $display("Time=%0t | sel=%b a=%b b=%b -> y=%b", $time, sel, a, b, y);
  end

  $display("Simulation finished.");
  $finish;
end

endmodule

