`timescale 1ns/1ps
module top_cla4 (
    input  wire        clk,
    input  wire [15:0] sw,
    output wire [15:0] led,
    output wire [7:0]  JA
);
    reg [16:0] count = 0;
    reg [3:0]  step = 0;
    reg [8:0]  vec;
    wire       slow_clk = count[16];
    wire [3:0] a_in, b_in, sum;
    wire       cin_in, cout;

    always @(posedge clk)
        count <= count + 1;

    always @(posedge slow_clk) begin
        if (step == 9)
            step <= 0;
        else
            step <= step + 1;
    end

    always @(*) begin
        case (step)
            0: vec = {4'b0000, 4'b0000, 1'b0};
            1: vec = {4'b1111, 4'b0000, 1'b0};
            2: vec = {4'b1111, 4'b0000, 1'b1};
            3: vec = {4'b1111, 4'b0000, 1'b0};
            4: vec = {4'b1111, 4'b1111, 1'b1};
            5: vec = {4'b0101, 4'b1010, 1'b0};
            6: vec = {4'b0101, 4'b1010, 1'b1};
            7: vec = {4'b1000, 4'b1000, 1'b0};
            8: vec = {4'b0001, 4'b0111, 1'b0};
            default: vec = {4'b1001, 4'b0110, 1'b1};
        endcase
    end

    assign a_in   = sw[15] ? vec[8:5] : sw[3:0];
    assign b_in   = sw[15] ? vec[4:1] : sw[7:4];
    assign cin_in = sw[15] ? vec[0]   : sw[8];

    cla4_reg u_cla (.clk(slow_clk), .a_in(a_in), .b_in(b_in), .cin_in(cin_in), .sum(sum), .cout(cout));

    assign led[3:0]   = sum;
    assign led[4]     = cout;
    assign led[15:5]  = 11'b0;
    assign JA = {cout, sum[3], sum[2], sum[1], sum[0], cin_in, a_in[0], slow_clk};
endmodule
