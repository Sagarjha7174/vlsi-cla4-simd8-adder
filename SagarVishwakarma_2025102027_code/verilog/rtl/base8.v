`timescale 1ns/1ps
module base8 (
    input  wire [7:0] a,
    input  wire [7:0] b,
    input  wire       cin0,
    output wire [7:0] s,
    output wire       c4,
    output wire       c8
);
    cla4 u_cla0 (.a(a[3:0]), .b(b[3:0]), .cin(cin0), .s(s[3:0]), .cout(c4));
    cla4 u_cla1 (.a(a[7:4]), .b(b[7:4]), .cin(c4),   .s(s[7:4]), .cout(c8));
endmodule
