`timescale 1ns/1ps
module tb_simd8_reg;
    localparam T = 20;
    reg        clk = 0;
    reg  [7:0] a_in = 0, b_in = 0;
    reg        cin_in = 0, mode_in = 0;
    wire [7:0] sum;
    wire       c4, c8;
    reg  [8*30:1] label = "reset";

    simd8_reg dut (.clk(clk), .a_in(a_in), .b_in(b_in), .cin_in(cin_in),
                   .mode_in(mode_in), .sum(sum), .c4(c4), .c8(c8));

    always #(T/2) clk = ~clk;

    function [9:0] ref_model(input [7:0] a, input [7:0] b, input c, input m);
        reg [4:0] lo, hi; reg [8:0] full;
        begin
            lo   = a[3:0] + b[3:0] + c;
            full = a + b + c;
            hi   = a[7:4] + b[7:4] + (m ? 1'b0 : lo[4]);
            ref_model = m ? {hi[4], lo[4], hi[3:0], lo[3:0]}
                          : {full[8], lo[4], full[7:0]};
        end
    endfunction

    reg  [9:0] exp_q = 0; reg exp_v = 0;
    integer    errors = 0, checked = 0;
    always @(posedge clk) begin
        #1;
        if (exp_v) begin
            checked = checked + 1;
            if ({c8, c4, sum} !== exp_q) begin
                errors = errors + 1;
                $display("FAIL t=%0t: got c8=%b c4=%b sum=%h, expected c8=%b c4=%b sum=%h",
                         $time, c8, c4, sum, exp_q[9], exp_q[8], exp_q[7:0]);
            end
        end
        exp_q = ref_model(a_in, b_in, cin_in, mode_in);
        exp_v = 1;
    end

    task apply(input m, input [7:0] a, input [7:0] b, input c, input [8*30:1] txt);
        reg [9:0] e;
        begin
            @(negedge clk);
            mode_in = m; a_in = a; b_in = b; cin_in = c; label = txt;
            e = ref_model(a, b, c, m);
            $display("%-30s M=%b A=%h B=%h cin=%b -> expect S=%h c4=%b c8=%b",
                     txt, m, a, b, c, e[7:0], e[8], e[9]);
        end
    endtask

    integer i;
    initial begin
        $dumpfile("waves/tb_simd8_reg.vcd");
        $dumpvars(0, tb_simd8_reg);
        apply(0, 8'h00, 8'h00, 0, "S1 M0 zero");
        apply(0, 8'hFF, 8'h00, 0, "S2 M0 crit cin=0");
        apply(0, 8'hFF, 8'h00, 1, "S3 M0 crit cin 0->1");
        apply(0, 8'h0F, 8'h01, 0, "S4 M0 carry crosses lanes");
        apply(1, 8'h0F, 8'h01, 0, "S5 M1 same, carry killed");
        apply(0, 8'h0F, 8'h01, 0, "S6 M0 again");
        apply(1, 8'hFF, 8'h00, 1, "S7 M1 crit vector");
        apply(1, 8'h88, 8'h88, 0, "S8 M1 both lanes carry");
        apply(1, 8'h37, 8'h29, 0, "S9 M1 INT4 (3+2,7+9)");
        apply(0, 8'h37, 8'h29, 0, "S10 M0 same operands");
        apply(0, 8'hFF, 8'hFF, 1, "S11 M0 max");
        apply(1, 8'hFF, 8'hFF, 1, "S12 M1 max");
        apply(0, 8'h00, 8'h00, 0, "S13 back to zero");
        for (i = 0; i < 5000; i = i + 1) begin
            @(negedge clk);
            {mode_in, cin_in, a_in, b_in} = $random;
            label = "random";
        end
        @(negedge clk); @(negedge clk);
        $display("tb_simd8_reg: %0d clocked vectors checked, %0d errors -> %s",
                 checked, errors, errors ? "FAIL" : "PASS");
        $finish;
    end
endmodule
