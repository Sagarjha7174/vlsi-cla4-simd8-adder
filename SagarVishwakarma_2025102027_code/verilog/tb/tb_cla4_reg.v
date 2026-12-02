`timescale 1ns/1ps
module tb_cla4_reg;
    localparam T = 20;
    reg        clk = 0;
    reg  [3:0] a_in = 0, b_in = 0;
    reg        cin_in = 0;
    wire [3:0] sum;
    wire       cout;
    reg  [8*28:1] label = "reset";

    cla4_reg dut (.clk(clk), .a_in(a_in), .b_in(b_in), .cin_in(cin_in),
                  .sum(sum), .cout(cout));

    always #(T/2) clk = ~clk;

    reg  [4:0] exp_q = 0;  reg exp_v = 0;
    integer    errors = 0, checked = 0;
    always @(posedge clk) begin
        #1;
        if (exp_v) begin
            checked = checked + 1;
            if ({cout, sum} !== exp_q) begin
                errors = errors + 1;
                $display("FAIL t=%0t: got cout=%b sum=%h, expected %h", $time, cout, sum, exp_q);
            end
        end
        exp_q = a_in + b_in + cin_in;
        exp_v = 1;
    end

    task apply(input [3:0] a, input [3:0] b, input c, input [8*28:1] txt);
        reg [4:0] e;
        begin
            e = a + b + c;
            @(negedge clk);
            a_in = a; b_in = b; cin_in = c; label = txt;
            $display("%-28s a=%b b=%b cin=%b -> expect cout=%b sum=%b",
                     txt, a, b, c, e[4], e[3:0]);
        end
    endtask

    integer i;
    initial begin
        $dumpfile("waves/tb_cla4_reg.vcd");
        $dumpvars(0, tb_cla4_reg);
        apply(4'b0000, 4'b0000, 0, "T1 zero");
        apply(4'b1111, 4'b0000, 0, "T2 crit: cin=0");
        apply(4'b1111, 4'b0000, 1, "T3 crit: cin 0->1");
        apply(4'b1111, 4'b0000, 0, "T4 crit: cin 1->0");
        apply(4'b1111, 4'b1111, 1, "T5 all generate");
        apply(4'b0101, 4'b1010, 0, "T6 all propagate");
        apply(4'b0101, 4'b1010, 1, "T7 propagate + cin");
        apply(4'b1000, 4'b1000, 0, "T8 MSB generate");
        apply(4'b0001, 4'b0111, 0, "T9 ripple from bit 0");
        apply(4'b1001, 4'b0110, 1, "T10 9+6+1");
        apply(4'b0000, 4'b0000, 0, "T11 back to zero");
        for (i = 0; i < 512; i = i + 1) begin
            @(negedge clk);
            {cin_in, a_in, b_in} = i[8:0];
            label = "exhaustive";
        end
        @(negedge clk); @(negedge clk);
        $display("tb_cla4_reg: %0d clocked vectors checked, %0d errors -> %s",
                 checked, errors, errors ? "FAIL" : "PASS");
        $finish;
    end
endmodule
