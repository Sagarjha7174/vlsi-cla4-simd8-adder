`timescale 1ns/1ps
module simd8 (
    input  wire [7:0] a,
    input  wire [7:0] b,
    input  wire       cin0,
    input  wire       simd_mode,
    output wire [7:0] s,
    output wire       c4,
    output wire       c8
);
    wire cin1;

    cla4  u_cla0 (.a(a[3:0]), .b(b[3:0]), .cin(cin0), .s(s[3:0]), .cout(c4));
    cgate u_gate (.c4(c4), .simd_mode(simd_mode), .cin1(cin1));
    cla4  u_cla1 (.a(a[7:4]), .b(b[7:4]), .cin(cin1), .s(s[7:4]), .cout(c8));
endmodule
