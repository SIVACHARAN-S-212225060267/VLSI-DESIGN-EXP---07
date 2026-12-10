// Ex 07 - Testbench for the 4-bit Ripple Carry Adder
`timescale 1ns/1ps
module tb_adder_4bit;
    reg  [3:0] A, B;
    reg        Cin;
    wire [3:0] Sum;
    wire       Cout;

    // Instantiate the 4-bit adder
    adder_4bit UUT (A, B, Cin, Sum, Cout);

    initial begin
        $monitor("Time=%0t | A=%b B=%b Cin=%b | Cout=%b Sum=%b (%0d)",
                 $time, A, B, Cin, Cout, Sum, {Cout, Sum});

        // Test cases
        A = 4'b0000; B = 4'b0000; Cin = 0; #10;
        A = 4'b0011; B = 4'b0101; Cin = 0; #10;
        A = 4'b1111; B = 4'b0001; Cin = 0; #10;
        A = 4'b1010; B = 4'b0101; Cin = 1; #10;
        A = 4'b1111; B = 4'b1111; Cin = 1; #10;

        $finish;
    end

    initial begin
        $dumpfile("wave.vcd");
        $dumpvars(0, tb_adder_4bit);
    end
endmodule
