`timescale 1ns/1ps
module simd8_reg (
    input  wire       clk,
    input  wire [7:0] a_in,
    input  wire [7:0] b_in,
    input  wire       cin_in,
    input  wire       mode_in,
    output wire [7:0] sum,
    output wire       c4,
    output wire       c8
);
    wire [7:0] a, b, s;
    wire       cin0, mode, c4_w, c8_w;

    dff #(8) ff_a    (.clk(clk), .d(a_in),    .q(a));
    dff #(8) ff_b    (.clk(clk), .d(b_in),    .q(b));
    dff #(1) ff_cin  (.clk(clk), .d(cin_in),  .q(cin0));
    dff #(1) ff_mode (.clk(clk), .d(mode_in), .q(mode));

    simd8 u_core (.a(a), .b(b), .cin0(cin0), .simd_mode(mode),
                  .s(s), .c4(c4_w), .c8(c8_w));

    dff #(8) ff_s  (.clk(clk), .d(s),    .q(sum));
    dff #(1) ff_c4 (.clk(clk), .d(c4_w), .q(c4));
    dff #(1) ff_c8 (.clk(clk), .d(c8_w), .q(c8));
endmodule
