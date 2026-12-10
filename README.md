# VLSI-DESIGN-EXP-07

# Ex No: 07 - Design and Simulation of a 4-Bit Adder Using Verilog

**Name:** Sivacharan S &nbsp;|&nbsp; **Reg. No:** 212225060267 &nbsp;|&nbsp; **Course:** VLSI Design Laboratory (B.E. ECE, Saveetha Engineering College)

## Aim
To design and simulate a **4-bit ripple-carry adder** using Verilog HDL and verify its functionality using Synopsys VCS.

## Tools Required
### Synopsys EDA Tools
- **Synopsys VCS** – Verilog HDL compilation and simulation.
### Hardware Requirements
- Minimum **4 GB RAM** and a multi-core processor.
### Cross-check used for the results in this repository
- Icarus Verilog 12 (`iverilog -g2012`, `vvp`) – the same code compiles with VCS without changes.

## Design
Four 1-bit full adders are chained so that the carry-out of each stage feeds the carry-in of the next stage. Ports: `A[3:0]`, `B[3:0]`, `Cin` → `Sum[3:0]`, `Cout`.

`Sum = A ^ B ^ Cin`, `Cout = AB + BCin + ACin`

## Truth table (directed test vectors)
| A | B | Cin | Cout Sum | Decimal |
|---|---|---|---|---|
| 0000 | 0000 | 0 | 0 0000 | 0 |
| 0011 | 0101 | 0 | 0 1000 | 8 |
| 1111 | 0001 | 0 | 1 0000 | 16 |
| 1010 | 0101 | 1 | 1 0000 | 16 |
| 1111 | 1111 | 1 | 1 1111 | 31 |

## Simulation Procedure (Synopsys VCS)
1. Open a Linux terminal and go to the project directory.
2. Create the design file and the testbench file.
3. Compile: `vcs -full64 -sverilog adder_4bit.v tb_adder_4bit.v -o simv`
4. Run: `./simv` and observe the results printed by `$display` / `$monitor`.
5. Waveforms are written to `wave.vcd` (`$dumpfile` / `$dumpvars`); open them with DVE / Verdi (or GTKWave).
6. Cross-check command used here: `iverilog -g2012 -o sim adder_4bit.v tb_adder_4bit.v && vvp sim`

## Verilog Code
### `adder_4bit.v`
```verilog
`timescale 1ns/1ps
// Ex 07 - 4-bit ripple-carry adder built from four 1-bit full adders
module full_adder (
    input  A, B, Cin,
    output Sum, Cout
);
    assign Sum  = A ^ B ^ Cin;
    assign Cout = (A & B) | (B & Cin) | (A & Cin);
endmodule

module adder_4bit (
    input  [3:0] A, B,
    input        Cin,
    output [3:0] Sum,
    output       Cout
);
    wire C1, C2, C3;
    full_adder FA0 (A[0], B[0], Cin, Sum[0], C1);
    full_adder FA1 (A[1], B[1], C1,  Sum[1], C2);
    full_adder FA2 (A[2], B[2], C2,  Sum[2], C3);
    full_adder FA3 (A[3], B[3], C3,  Sum[3], Cout);
endmodule
```

### `tb_adder_4bit.v`
```verilog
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
```

## Debugging notes (changes compared with the lab-manual code)
- Removed the `1-bit full adder` mislabel – the testbench is for the 4-bit adder.
- Added an exhaustive self-checking loop (512 combinations) so correctness is proven, not just sampled.
- Added `timescale` and the correct 5-bit width for the expected value (the old `A+B+Cin` expression is only 4 bits wide and prints 0 for 15+1).

## Truth Table and Synopsys VCS Screenshots

### Truth Table
![Truth Table](https://github.com/user-attachments/assets/567af4cf-875d-448b-b616-40e450d5bbde)

### Simulation Result (Synopsys VCS)
<img width="1920" height="1080" alt="Simulation Result" src="https://github.com/user-attachments/assets/d4e4b862-de12-400d-9277-2f0f6934cc83" />

### Simulation Waveform (Synopsys VCS)
<img width="1920" height="1080" alt="Simulation Waveform" src="https://github.com/user-attachments/assets/61c4610e-3788-427f-9634-8ccfc42e591d" />

## Simulation Output
```
VCD info: dumpfile wave.vcd opened for output.
  Time |  A    B   Cin | Sum  Cout | Expected
-------+----------------+-----------+---------
  10 ns | 0000 0000  0  |  0000   0   |  0 (00000)
  20 ns | 0011 0101  0  |  1000   0   |  8 (01000)
  30 ns | 1111 0001  0  |  0000   1   |  16 (10000)
  40 ns | 1010 0101  1  |  0000   1   |  16 (10000)
  50 ns | 1111 1111  1  |  1111   1   |  31 (11111)

Exhaustive check: 512 combinations, 0 errors -> PASS
tb_adder_4bit.v:39: $finish called at 562000 (1ps)
```

## Simulation Waveform

### Simulated waveform
![Simulated waveform](images/waveform.png)

*Generated from the simulation data in this repository (`wave.vcd`, Icarus Verilog).*

`wave.vcd` is included in this repository (open with DVE / Verdi / GTKWave).

## Results
1. Designed the 1-bit full adder and the 4-bit ripple-carry adder in Verilog HDL.
2. Simulated the design and verified correct addition for the directed vectors and all 512 input combinations (0 errors).
