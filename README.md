# Ex No: 07 - Design and Simulation of a 4-Bit Adder Using Verilog

**Name:** Sivacharan S  |  **Register No.:** 212225060267  |  **Course:** 19EC410 - VLSI Design

## Aim
To design and simulate a **4-bit Adder** using **Verilog HDL** and verify its functionality using **Synopsys VCS**.

## Tools Required
### Synopsys EDA Tools
- **Synopsys VCS** (for Verilog HDL compilation and simulation)

### Computer System
- Minimum **4GB RAM** and a **multi-core processor**

## Procedure
### 1. Writing Verilog Code
- Create a new Verilog module for the **1-bit Full Adder**.
- Implement a **ripple carry adder** using **four 1-bit full adders** to form a **4-bit Adder**.
- Define input ports (**A[3:0], B[3:0], Cin**) and output ports (**Sum[3:0], Cout**).

### Simulation Procedure Using Synopsys VCS
1. Launch the Linux terminal and navigate to the working project directory.
2. Create a Verilog HDL design file and write the required module code.
3. Create a Verilog testbench to provide input stimuli and verify the functionality of the design.
4. Compile the Verilog design and testbench using the Synopsys VCS simulator:
   `vcs -full64 -debug_access+all <design>.v <testbench>.v`
5. Check for compilation errors and rectify them, if any.
6. Execute the generated simulation executable: `./simv`
7. Observe the simulation results in the terminal using system tasks such as `$display` and `$monitor`.
8. Generate waveform data using `$dumpfile` and `$dumpvars`, and view `wave.vcd` in a waveform viewer.
9. Verify the simulated outputs against the expected results.

## Verilog Code for 4-Bit Ripple Carry Adder  ([`src/adder_4bit.v`](src/adder_4bit.v))
```verilog
// Ex 07 - 4-bit Ripple Carry Adder
module adder_4bit (A, B, Cin, Sum, Cout);
    input  [3:0] A, B;
    input        Cin;
    output [3:0] Sum;
    output       Cout;

    wire C1, C2, C3;

    full_adder FA0 (A[0], B[0], Cin, Sum[0], C1);
    full_adder FA1 (A[1], B[1], C1,  Sum[1], C2);
    full_adder FA2 (A[2], B[2], C2,  Sum[2], C3);
    full_adder FA3 (A[3], B[3], C3,  Sum[3], Cout);
endmodule

module full_adder (A, B, Cin, Sum, Cout);
    input  A, B, Cin;
    output Sum, Cout;

    assign Sum  = A ^ B ^ Cin;
    assign Cout = (A & B) | (B & Cin) | (A & Cin);
endmodule
```

## Verilog Testbench Code for 4-Bit Ripple Carry Adder  ([`tb/tb_adder_4bit.v`](tb/tb_adder_4bit.v))
```verilog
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
```

## Truth Table for 4-Bit Adder
<img alt="4-bit adder truth table" src="https://github.com/user-attachments/assets/567af4cf-875d-448b-b616-40e450d5bbde" />

| A | B | Cin | Cout | Sum | Decimal |
|:---:|:---:|:---:|:---:|:---:|:---:|
| 0000 | 0000 | 0 | 0 | 0000 | 0 + 0 + 0 = 0 |
| 0011 | 0101 | 0 | 0 | 1000 | 3 + 5 + 0 = 8 |
| 1111 | 0001 | 0 | 1 | 0000 | 15 + 1 + 0 = 16 |
| 1010 | 0101 | 1 | 1 | 0000 | 10 + 5 + 1 = 16 |
| 1111 | 1111 | 1 | 1 | 1111 | 15 + 15 + 1 = 31 |

## Simulation Results
### Terminal Output ([`sim/simulation_output.txt`](sim/simulation_output.txt))
```
Time=0 | A=0000 B=0000 Cin=0 | Cout=0 Sum=0000 (0)
Time=10000 | A=0011 B=0101 Cin=0 | Cout=0 Sum=1000 (8)
Time=20000 | A=1111 B=0001 Cin=0 | Cout=1 Sum=0000 (16)
Time=30000 | A=1010 B=0101 Cin=1 | Cout=1 Sum=0000 (16)
Time=40000 | A=1111 B=1111 Cin=1 | Cout=1 Sum=1111 (31)
$finish called from file "tb_adder_4bit.v" at time 50 ns
```
<img width="1920" height="1080" alt="Simulation results" src="https://github.com/user-attachments/assets/d4e4b862-de12-400d-9277-2f0f6934cc83" />

### Simulation Waveforms
<img width="1920" height="1080" alt="Simulation waveforms" src="https://github.com/user-attachments/assets/61c4610e-3788-427f-9634-8ccfc42e591d" />

## Repository Structure
```
.
├── README.md
├── src/            Verilog design
├── tb/             Verilog testbench
├── sim/            simulation terminal output
```

## Results
1. Successfully designed the 1-bit Full Adder and the 4-bit Ripple Carry Adder using Verilog HDL.
2. Simulated the design using Synopsys VCS and verified the output.
3. Observed correct addition, including the carry-out, for all test cases.
