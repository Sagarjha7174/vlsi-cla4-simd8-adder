`timescale 1ns/1ps
module dff #(parameter W = 1) (
    input  wire         clk,
    input  wire [W-1:0] d,
    output reg  [W-1:0] q
);
    initial q = {W{1'b0}};
    always @(posedge clk) q <= d;
endmodule
