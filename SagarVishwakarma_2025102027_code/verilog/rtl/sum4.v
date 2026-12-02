`timescale 1ns/1ps
module sum4 (
    input  wire [3:0] p,
    input  wire [3:0] c,
    output wire [3:0] s
);
    assign s = p ^ c;
endmodule
