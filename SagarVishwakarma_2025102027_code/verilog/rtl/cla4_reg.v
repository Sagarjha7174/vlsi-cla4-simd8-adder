`timescale 1ns/1ps
module cla4_reg (
    input  wire       clk,
    input  wire [3:0] a_in,
    input  wire [3:0] b_in,
    input  wire       cin_in,
    output wire [3:0] sum,
    output wire       cout
);
    wire [3:0] a, b, s;
    wire       cin, c4;

    dff #(4) ff_a   (.clk(clk), .d(a_in),   .q(a));
    dff #(4) ff_b   (.clk(clk), .d(b_in),   .q(b));
    dff #(1) ff_cin (.clk(clk), .d(cin_in), .q(cin));

    cla4 u_core (.a(a), .b(b), .cin(cin), .s(s), .cout(c4));

    dff #(4) ff_s    (.clk(clk), .d(s),  .q(sum));
    dff #(1) ff_cout (.clk(clk), .d(c4), .q(cout));
endmodule
