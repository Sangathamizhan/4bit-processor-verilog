# Project Report: Design and Simulation of a 4-bit Processor

## Objective
Create a small processor with a custom instruction set and implement its ALU, register file, control logic, program memory, data memory, and output interface in Verilog.

## Architecture
The processor uses an accumulator-centered datapath. Each 8-bit instruction contains a 4-bit opcode and a 4-bit operand. Register instructions use the lower two operand bits to select one of four registers. Memory and branch instructions use the complete four-bit operand as an address.

## Modules
1. `alu4.v`: arithmetic and logic operations.
2. `register_file.v`: four 4-bit general-purpose registers.
3. `processor4.v`: program counter, memories, accumulator, decoder/control logic, and output port.
4. `processor4_tb.v`: demonstration program and self-checking verification.

## Verification program
The test program stores 5 and 3 in R0 and R1, adds them, transfers the answer to the output port, and halts. The expected output is hexadecimal 8.

## Result
The design demonstrates the fetch, decode, execute, output, and halt sequence of a basic CPU. It can be extended with flags, stack operations, interrupts, and FPGA I/O.
