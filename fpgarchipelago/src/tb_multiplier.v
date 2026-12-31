// test the multiplier
`timescale 1ns / 1ps

module tb_mulitplier;
  
reg [3:0] a;
reg [3:0] b;
wire [7:0] p;

integer i;
integer j;
integer num_errors;
reg [7:0] expected;

multiplier uut (
  .a(a),
  .b(b),
  .p(p)
);

initial begin
  $dumpfile("multiplier.vcd");
  $dumpvars(0, tb_multiplier);

  for(i = 0; i < 16; i = i + 1) begin
    for(j = 0; j < 16; j = j + 1) begin
      a = i[3:0];
      b = j[3:0];
      #10
      expected = i[3:0] * j[3:0];

      if(expected != p) begin
        $display("ERROR at time %0t: a=%d, b=%d | Expected p=%d: | Got: p=%d", $time, a, b, expected, p);
        num_errors = num_errors + 1;
      end // if
    end // j loop
  end // i loop

  if(num_errors == 0) begin
    $display("PASS: No errors reported.");
  end else begin
    $display("FAIL: %0d errors reported.", num_errors);
  end
  $finish;
end 

endmodule
