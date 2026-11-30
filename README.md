# VLSI-DESIGN-EXP---07

# Ex No: 07 - Design and Simulation of a 4-Bit Adder Using Verilog

## Aim
The aim is to design and simulate a **4-bit Adder** using **Verilog HDL** and verify its functionality using **Synopsys VCS** for simulation.

---

## Tools Required
### Synopsys EDA Tools
- **Synopsys VCS (for Verilog HDL compilation and simulation)** 
### Hardware Requirements
- Minimum **4GB RAM** and a **multi-core processor**

---

## Procedure

### 1. Writing Verilog Code:
- Create a new Verilog module for the **1-bit Full Adder**.
- Implement a **ripple carry adder** using **four 1-bit full adders** to form a **4-bit Adder**.
- Define input ports (**A[3:0], B[3:0], Cin**) and output ports (**Sum[3:0], Cout**).

### 2. Simulation Procedure Using Synopsys VCS:

1. Launch the Linux terminal and navigate to the working project directory.
2. Create a Verilog HDL design file and write the required module code.
3. Create a Verilog testbench to provide input stimuli and verify the functionality of the design.
4. Compile the Verilog design and testbench using the Synopsys VCS simulator.
5. Check for compilation errors and rectify them, if any.
6. Execute the generated simulation executable to perform the simulation.
7. Observe the simulation results in the terminal using appropriate system tasks such as $display and $monitor.
8. Generate waveform data using $dumpfile and $dumpvars, if required and supported by the simulation setup.
9. Verify the simulated outputs against the expected results.

---

## Verilog Code for 4-Bit Ripple carry Adder
```verilog
module adder_4bit (A,B,Cin,Sum,Cout);
    input [3:0] A, B;
    input Cin;
    output [3:0] Sum;
    output Cout;

    wire C1, C2, C3;

    full_adder FA0 (A[0], B[0], Cin, Sum[0], C1);
    full_adder FA1 (A[1], B[1], C1, Sum[1], C2);
    full_adder FA2 (A[2], B[2], C2, Sum[2], C3);
    full_adder FA3 (A[3], B[3], C3, Sum[3], Cout);
endmodule

module full_adder (A, B, Cin,Sum, Cout);
    input A, B, Cin;
    output Sum, Cout;

    assign Sum = A ^ B ^ Cin;
    assign Cout = (A & B) | (B & Cin) | (A & Cin);
endmodule

```
## Verilog Testbench Code for 1-Bit Full Adder
```verilog
module tb_adder_4bit;
    reg [3:0] A, B;
    reg Cin;
    wire [3:0] Sum;
    wire Cout;

    // Instantiate the 4-bit adder
    adder_4bit UUT (A,B,Cin,Sum,Cout);
        

    initial begin
               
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

## Truth Table for 4-Bit Full Adder

![image](https://github.com/user-attachments/assets/567af4cf-875d-448b-b616-40e450d5bbde)


## Simulation Results
<img width="1920" height="1080" alt="image" src="https://github.com/user-attachments/assets/d4e4b862-de12-400d-9277-2f0f6934cc83" />



### Simulation Waveforms
<img width="1920" height="1080" alt="image" src="https://github.com/user-attachments/assets/61c4610e-3788-427f-9634-8ccfc42e591d" />




## Results
Successfully designed the 1-bit Full Adder and 4-bit Adder using Verilog HDL.
Simulated the design using Synopsys VCS and verified the output.
Observed correct addition functionality for all test cases.

