// testbench for 8 to 1 mux
`timescale 1ns / 1ps

module tb_mux8to1;

reg [7:0] a;
reg [2:0] sel;
wire y;

integer i;

mux8to1 uut (
  .a(a),
  .sel(sel),
  .y(y)
);

initial begin
  $dumpfile("mux8to1.vcd");
  $dumpvars(0, tb_mux8to1);
  
  a = 8'b10101010;
  for(i = 0; i <8; i = i + 1) begin
    {sel} = i[2:0];
    #10
    $display("Time=%0t | a=%b sel=%b -> y=%b", $time, a, sel, y);
  end

end

endmodule
