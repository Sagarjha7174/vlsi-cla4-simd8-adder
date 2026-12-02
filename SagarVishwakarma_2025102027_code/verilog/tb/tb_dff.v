`timescale 1ns/1ps
module tb_dff;
    reg  clk = 0, d = 0;
    wire q;
    integer errors = 0, checked = 0, i;

    dff #(1) dut (.clk(clk), .d(d), .q(q));

    always #5 clk = ~clk;

    reg d_at_edge;
    always @(posedge clk) begin
        d_at_edge = d;
        #1 checked = checked + 1;
        if (q !== d_at_edge) begin
            errors = errors + 1;
            $display("FAIL t=%0t q=%b expected %b", $time, q, d_at_edge);
        end
    end

    realtime last_edge = -1;
    integer  bad_q = 0;
    always @(posedge clk) last_edge = $realtime;
    always @(q) if ($realtime > 0 && $realtime != last_edge) begin
        bad_q = bad_q + 1;
        $display("FAIL t=%0t: q changed between clock edges", $time);
    end

    initial begin
        $dumpfile("waves/tb_dff.vcd");
        $dumpvars(0, tb_dff);
        for (i = 0; i < 40; i = i + 1) begin
            #2 d = $random;
            #4 d = $random;
        end
        #20;
        $display("tb_dff: %0d clock edges checked, %0d errors, %0d changes between edges -> %s",
                 checked, errors, bad_q, (errors | bad_q) ? "FAIL" : "PASS");
        $finish;
    end
endmodule
