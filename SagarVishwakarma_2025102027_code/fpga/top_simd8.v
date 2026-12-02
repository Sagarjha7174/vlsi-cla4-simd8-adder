`timescale 1ns/1ps
module top_simd8 (
    input  wire        clk,
    input  wire [15:0] sw,
    input  wire        btnL,
    input  wire        btnR,
    input  wire        btnC,
    output wire [15:0] led,
    output wire [7:0]  JA,
    output wire [7:0]  JB
);
    reg [16:0] count = 0;
    reg [3:0]  step = 0;
    reg [17:0] vec;
    reg        auto = 1;
    reg        btn_old = 0;
    wire       slow_clk = count[16];
    wire [7:0] a_in, b_in, sum;
    wire       cin_in, mode_in, c4, c8;

    always @(posedge clk)
        count <= count + 1;

    always @(posedge slow_clk) begin
        btn_old <= btnC;
        if (btnC && !btn_old)
            auto <= !auto;
        if (step == 11)
            step <= 0;
        else
            step <= step + 1;
    end

    always @(*) begin
        case (step)
            0:  vec = {1'b0, 8'h00, 8'h00, 1'b0};
            1:  vec = {1'b0, 8'hFF, 8'h00, 1'b0};
            2:  vec = {1'b0, 8'hFF, 8'h00, 1'b1};
            3:  vec = {1'b0, 8'hFF, 8'h00, 1'b0};
            4:  vec = {1'b0, 8'h0F, 8'h01, 1'b0};
            5:  vec = {1'b1, 8'h0F, 8'h01, 1'b0};
            6:  vec = {1'b1, 8'hFF, 8'h00, 1'b1};
            7:  vec = {1'b1, 8'hFF, 8'h01, 1'b0};
            8:  vec = {1'b0, 8'hFF, 8'h01, 1'b0};
            9:  vec = {1'b1, 8'h37, 8'h59, 1'b1};
            10: vec = {1'b0, 8'h37, 8'h59, 1'b1};
            default: vec = {1'b1, 8'h88, 8'h88, 1'b0};
        endcase
    end

    assign mode_in = auto ? vec[17]    : btnR;
    assign a_in    = auto ? vec[16:9]  : sw[7:0];
    assign b_in    = auto ? vec[8:1]   : sw[15:8];
    assign cin_in  = auto ? vec[0]     : btnL;

    simd8_reg u_simd (.clk(slow_clk), .a_in(a_in), .b_in(b_in), .cin_in(cin_in), .mode_in(mode_in),
                      .sum(sum), .c4(c4), .c8(c8));

    assign led[7:0]   = sum;
    assign led[8]     = c4;
    assign led[9]     = c8;
    assign led[13:10] = 4'b0000;
    assign led[14]    = mode_in;
    assign led[15]    = auto;
    assign JA = {c8, sum[7], sum[6], sum[5], sum[4], c4, cin_in, slow_clk};
    assign JB = {sum[3], sum[2], sum[1], sum[0], mode_in, a_in[7], b_in[0], slow_clk};
endmodule
