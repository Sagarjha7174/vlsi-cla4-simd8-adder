`timescale 1ns/1ps
module pg4 (
    input  wire [3:0] a,
    input  wire [3:0] b,
    output wire [3:0] p,
    output wire [3:0] g
);
    assign p = a ^ b;
    assign g = a & b;
endmodule
