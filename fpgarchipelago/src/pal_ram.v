// 1 KB 16-bit PAL RAM
// two big palettes, each 256 15-bit colors
// memory addresses: 05000000-050003FF

module pal_ram(
    input clk,
    input pal_idx,
    input [7:0] color_idx,
    output [14:0] color_out
);

// figure out how to populate pal_ram from game ROM
signal [14:0] pal_0 [0:255];
signal [14:0] pal_1 [0:255];

always @(posedge clk) begin
    if(pal_idx) 
        color_out <= pal_1[color_idx];
    else
        color_out <= pal_0[color_idx];
end


endmodule
