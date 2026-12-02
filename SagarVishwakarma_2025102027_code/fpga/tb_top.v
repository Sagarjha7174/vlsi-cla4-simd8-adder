`timescale 1ns/1ps
module tb_top;
    reg clk = 0;
    reg [15:0] sw = 16'h8000;
    reg btnL = 0, btnR = 0, btnC = 0;
    wire [15:0] led_c, led_s;
    wire [7:0] ja_c, ja_s, jb_s;
    integer i, errors = 0, checks = 0;
    reg [8:0] exp_c [0:1];
    reg [9:0] exp_s [0:1];
    reg [8:0] want;

    top_cla4  dut_c (.clk(clk), .sw(sw), .led(led_c), .JA(ja_c));
    top_simd8 dut_s (.clk(clk), .sw(16'h0000), .btnL(btnL), .btnR(btnR), .btnC(btnC), .led(led_s), .JA(ja_s), .JB(jb_s));

    always #5 clk = ~clk;

    function [9:0] simd_sum;
        input [7:0] a, b;
        input cin, mode;
        reg [4:0] lo, hi;
        reg [8:0] full;
        begin
            lo = a[3:0] + b[3:0] + cin;
            if (mode) begin
                hi = a[7:4] + b[7:4];
                simd_sum = {hi[4], lo[4], hi[3:0], lo[3:0]};
            end else begin
                full = a + b + cin;
                simd_sum = {full[8], lo[4], full[7:0]};
            end
        end
    endfunction

    initial begin
        for (i = 0; i < 30; i = i + 1) begin
            @(posedge dut_c.slow_clk);
            #1;
            if (i >= 2) begin
                checks = checks + 1;
                want = exp_c[1];
                if ({led_c[4], led_c[3:0]} != want[4:0]) begin
                    errors = errors + 1;
                    $display("CLA4 mismatch at step %0d: got %b expected %b", i, {led_c[4], led_c[3:0]}, want[4:0]);
                end
                if ({led_s[9], led_s[8], led_s[7:0]} != exp_s[1]) begin
                    errors = errors + 1;
                    $display("SIMD8 mismatch at step %0d: got %b expected %b", i, {led_s[9], led_s[8], led_s[7:0]}, exp_s[1]);
                end
            end
            exp_c[1] = exp_c[0];
            exp_s[1] = exp_s[0];
            exp_c[0] = dut_c.a_in + dut_c.b_in + dut_c.cin_in;
            exp_s[0] = simd_sum(dut_s.a_in, dut_s.b_in, dut_s.cin_in, dut_s.mode_in);
        end
        $display("FPGA top check: %0d cycles checked, %0d errors", checks, errors);
        $finish;
    end
endmodule
