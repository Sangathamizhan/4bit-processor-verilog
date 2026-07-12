# Design and Simulation of a 4-bit Processor

## Overview

This project presents the RTL implementation of a custom 4-bit processor using Verilog HDL.

The processor contains an ALU, Register File, Program Counter, Instruction Memory, Data Memory and Control Unit.

The processor was verified using simulation and waveform analysis.

---

## Features

- 4-bit ALU
- Register File
- Program Counter
- Control Unit
- Instruction Memory
- Data Memory
- Self-checking Testbench

---

## Tools Used

- Verilog HDL
- EDA Playground
- Icarus Verilog

---

## Architecture

```mermaid
flowchart LR
    PC[Program Counter]
    IM[Instruction Memory]
    CU[Control Unit]
    RF[Register File]
    ALU[4-bit ALU]
    ACC[Accumulator]
    DM[Data Memory]
    OUT[Output]

    PC --> IM
    IM --> CU
    CU --> RF
    RF --> ALU
    ACC --> ALU
    ALU --> ACC
    CU --> DM
    ACC --> OUT
```

---

## Example Program

```
LDI 5
STORE R0

LDI 3
STORE R1

MOV R0
ADD R1

OUT
HALT
```

Output

```
5 + 3 = 8
```

---

## Simulation Results

The processor was verified using a self-checking Verilog testbench.

### Console Output

![Console](docs/images/processor_console_pass.png)

### Waveform

![Waveform](docs/images/processor_waveform.png)

---

## Future Improvements

- 8-bit processor
- Pipeline architecture
- Interrupt support
- FPGA implementation

---

## Implementation Note

This project was completed as an RTL design and functional simulation. Physical FPGA implementation is proposed as future work because FPGA hardware was unavailable.

---

## Author

**SANGATHAMIZHAN SP**

Digital Electronics and VLSI Internship

2026
