`timescale 1ns/1ps
module tb_blocks;
    reg  [3:0] a, b, p, g, cc;
    reg        c0, c4, mode;
    wire [3:0] pp, gg, s;
    wire [4:1] c;
    wire       cin1;
    reg  [4:0] r;
    integer    i, k, e_pg = 0, e_cy = 0, e_s = 0, e_g = 0;

    pg4    u_pg  (.a(a), .b(b), .p(pp), .g(gg));
    carry4 u_cy  (.p(p), .g(g), .c0(c0), .c(c));
    sum4   u_sum (.p(p), .c(cc), .s(s));
    cgate  u_g   (.c4(c4), .simd_mode(mode), .cin1(cin1));

    initial begin
        for (i = 0; i < 256; i = i + 1) begin
            {a, b} = i[7:0]; #1;
            if (pp !== (a ^ b) || gg !== (a & b)) e_pg = e_pg + 1;
        end
        for (i = 0; i < 512; i = i + 1) begin
            {c0, p, g} = i[8:0]; #1;
            r[0] = c0;
            for (k = 0; k < 4; k = k + 1) r[k+1] = g[k] | (p[k] & r[k]);
            if (c !== r[4:1]) e_cy = e_cy + 1;
        end
        for (i = 0; i < 256; i = i + 1) begin
            {p, cc} = i[7:0]; #1;
            if (s !== (p ^ cc)) e_s = e_s + 1;
        end
        for (i = 0; i < 4; i = i + 1) begin
            {c4, mode} = i[1:0]; #1;
            $display("cgate: c4=%b mode=%b -> cin1=%b", c4, mode, cin1);
            if (cin1 !== (c4 & ~mode)) e_g = e_g + 1;
        end
        $display("tb_blocks: pg4 256 vectors %0d errors | carry4 512 vectors %0d errors | sum4 256 vectors %0d errors | cgate 4 vectors %0d errors",
                 e_pg, e_cy, e_s, e_g);
        $display("tb_blocks: %s", (e_pg | e_cy | e_s | e_g) ? "FAIL" : "PASS");
        $finish;
    end
endmodule
