`timescale 1ns/1ps
module carry4 (
    input  wire [3:0] p,
    input  wire [3:0] g,
    input  wire       c0,
    output wire [4:1] c
);
    wire G10 = g[1] | (p[1] & g[0]);
    wire P10 = p[1] & p[0];
    wire G32 = g[3] | (p[3] & g[2]);
    wire P32 = p[3] & p[2];
    wire G20 = g[2] | (p[2] & G10);
    wire P20 = p[2] & P10;
    wire G30 = G32  | (P32  & G10);
    wire P30 = P32  & P10;
    assign c[1] = g[0] | (p[0] & c0);
    assign c[2] = G10  | (P10  & c0);
    assign c[3] = G20  | (P20  & c0);
    assign c[4] = G30  | (P30  & c0);
endmodule
