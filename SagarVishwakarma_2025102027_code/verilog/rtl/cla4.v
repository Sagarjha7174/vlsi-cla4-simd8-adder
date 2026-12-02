`timescale 1ns/1ps
module cla4 (
    input  wire [3:0] a,
    input  wire [3:0] b,
    input  wire       cin,
    output wire [3:0] s,
    output wire       cout
);
    wire [3:0] p, g;
    wire [4:1] c;

    pg4    u_pg  (.a(a), .b(b), .p(p), .g(g));
    carry4 u_cla (.p(p), .g(g), .c0(cin), .c(c));
    sum4   u_sum (.p(p), .c({c[3:1], cin}), .s(s));

    assign cout = c[4];
endmodule
