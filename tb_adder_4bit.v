`timescale 1ns/1ps
module tb_adder_4bit;
    reg  [3:0] A, B;
    reg        Cin;
    wire [3:0] Sum;
    wire       Cout;
    integer i, j, k, errors, checks;
    reg  [4:0] expected;
    wire [4:0] total = {1'b0,A} + {1'b0,B} + {4'b0,Cin};

    adder_4bit UUT (.A(A), .B(B), .Cin(Cin), .Sum(Sum), .Cout(Cout));

    initial begin
        $dumpfile("wave.vcd");
        $dumpvars(0, tb_adder_4bit);
        errors = 0; checks = 0;
        $timeformat(-9, 0, " ns", 6);
        $display("  Time |  A    B   Cin | Sum  Cout | Expected");
        $display("-------+----------------+-----------+---------");
        // directed vectors (same as lab manual)
        A = 4'b0000; B = 4'b0000; Cin = 0; #10; show;
        A = 4'b0011; B = 4'b0101; Cin = 0; #10; show;
        A = 4'b1111; B = 4'b0001; Cin = 0; #10; show;
        A = 4'b1010; B = 4'b0101; Cin = 1; #10; show;
        A = 4'b1111; B = 4'b1111; Cin = 1; #10; show;
        // exhaustive self-check : 16 x 16 x 2 = 512 combinations
        for (i = 0; i < 16; i = i + 1)
            for (j = 0; j < 16; j = j + 1)
                for (k = 0; k < 2; k = k + 1) begin
                    A = i; B = j; Cin = k; #1;
                    expected = i + j + k;
                    checks = checks + 1;
                    if ({Cout, Sum} !== expected) begin
                        errors = errors + 1;
                        $display("ERROR: A=%0d B=%0d Cin=%0d -> got %b expected %b", A, B, Cin, {Cout,Sum}, expected);
                    end
                end
        $display("\nExhaustive check: %0d combinations, %0d errors -> %s", checks, errors, (errors==0) ? "PASS" : "FAIL");
        $finish;
    end

    task show;
        begin
            $display("%4d ns | %b %b  %b  |  %b   %b   |  %0d (%b)", $time, A, B, Cin, Sum, Cout, total, total);
        end
    endtask
endmodule
