`timescale 1ns/1ps
module cgate (
    input  wire c4,
    input  wire simd_mode,
    output wire cin1
);
    assign cin1 = c4 & ~simd_mode;
endmodule
