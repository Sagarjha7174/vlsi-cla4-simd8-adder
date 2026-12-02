`timescale 1ns/1ps
module tb_simd8;
    reg  [7:0] a, b;
    reg        cin0, mode;
    wire [7:0] s, sb;
    wire       c4, c8, c4b, c8b;
    reg  [4:0] lo, hi;
    integer    i, err0 = 0, err1 = 0, errb = 0, n0 = 0, n1 = 0;

    simd8 dut  (.a(a), .b(b), .cin0(cin0), .simd_mode(mode), .s(s), .c4(c4), .c8(c8));
    base8 base (.a(a), .b(b), .cin0(cin0), .s(sb), .c4(c4b), .c8(c8b));

    initial begin
        for (i = 0; i < (1 << 18); i = i + 1) begin
            {mode, cin0, a, b} = i[17:0];
            #1;
            if (!mode) begin
                n0 = n0 + 1;
                if ({c8, s} !== a + b + cin0) err0 = err0 + 1;
                if ({c8b, sb, c4b} !== {c8, s, c4}) errb = errb + 1;
            end else begin
                n1 = n1 + 1;
                lo = a[3:0] + b[3:0] + cin0;
                hi = a[7:4] + b[7:4];
                if ({c4, s[3:0]} !== lo || {c8, s[7:4]} !== hi) err1 = err1 + 1;
            end
        end
        $display("tb_simd8: mode 0 (8-bit)     %0d vectors, %0d errors", n0, err0);
        $display("tb_simd8: mode 1 (dual 4-bit) %0d vectors, %0d errors", n1, err1);
        $display("tb_simd8: base8 == simd8(mode 0) mismatches: %0d", errb);
        $display("tb_simd8: %s", (err0 | err1 | errb) ? "FAIL" : "PASS");
        $finish;
    end
endmodule
