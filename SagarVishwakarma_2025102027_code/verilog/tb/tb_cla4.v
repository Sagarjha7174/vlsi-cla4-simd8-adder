`timescale 1ns/1ps
module tb_cla4;
    reg  [3:0] a, b;
    reg        cin;
    wire [3:0] s;
    wire       cout;
    integer    i, errors = 0, checked = 0;

    cla4 dut (.a(a), .b(b), .cin(cin), .s(s), .cout(cout));

    initial begin
        $dumpfile("waves/tb_cla4.vcd");
        $dumpvars(0, tb_cla4);
        for (i = 0; i < 512; i = i + 1) begin
            {cin, a, b} = i[8:0];
            #5;
            checked = checked + 1;
            if ({cout, s} !== a + b + cin) begin
                errors = errors + 1;
                $display("FAIL a=%h b=%h cin=%b : got cout=%b s=%h, expected %h",
                         a, b, cin, cout, s, a + b + cin);
            end
        end
        $display("tb_cla4: %0d vectors checked, %0d errors -> %s",
                 checked, errors, errors ? "FAIL" : "PASS");
        $finish;
    end
endmodule
