# Design and Simulation of a 4-bit Processor

A compact single-cycle educational processor written in synthesizable Verilog. It contains a 4-bit ALU, four-register file, accumulator, program counter, instruction memory, data memory, control logic, and output port.

## Architecture
- 4-bit data width
- 4-bit program counter
- 16 × 8-bit instruction memory
- 16 × 4-bit data memory
- Four 4-bit general-purpose registers
- 4-bit accumulator
- 8-bit instruction: 4-bit opcode + 4-bit operand
- Halt and output instructions

## Instruction set
| Opcode | Mnemonic | Operation |
|---|---|---|
| 0 | NOP | No operation |
| 1 | LDI imm | ACC ← immediate |
| 2 | MOVR Rn | ACC ← Rn |
| 3 | STOR Rn | Rn ← ACC |
| 4 | ADD Rn | ACC ← ACC + Rn |
| 5 | SUB Rn | ACC ← ACC − Rn |
| 6 | AND Rn | ACC ← ACC AND Rn |
| 7 | OR Rn | ACC ← ACC OR Rn |
| 8 | XOR Rn | ACC ← ACC XOR Rn |
| 9 | LOAD addr | ACC ← data memory[addr] |
| A | STORE addr | data memory[addr] ← ACC |
| B | JMP addr | PC ← addr |
| C | JZ addr | Jump when ACC = 0 |
| D | OUT | Output ← ACC |
| E | NOT | ACC ← NOT ACC |
| F | HLT | Stop execution |

## Demonstration program
The included testbench executes:
```text
LDI 5
STOR R0
LDI 3
STOR R1
MOVR R0
ADD R1
OUT
HLT
```
Expected output: `8`.

## Architecture Diagram

```mermaid
flowchart LR
    PC[4-bit Program Counter] --> IM[16x8 Instruction Memory]
    IM --> CU[Control Unit]
    CU --> RF[4x4 Register File]
    RF --> ALU[4-bit ALU]
    ACC[4-bit Accumulator] --> ALU
    ALU --> ACC
    CU --> DM[16x4 Data Memory]
    ACC --> OUT[4-bit Output Port]
```

## Simulation with Icarus Verilog
```bash
cd sim
./run_iverilog.sh
```

## Vivado/ModelSim
Add the three files in `src/` as design sources and `tb/processor4_tb.v` as the simulation source. Run behavioral simulation and inspect `clk`, `pc_dbg`, `accumulator_dbg`, `registers_dbg`, `out_port`, and `halted`.
## Simulation Results

The processor was functionally verified using a self-checking Verilog testbench with Icarus Verilog on EDA Playground.

The demonstration program performs:

1. Load the value 5
2. Store it in register R0
3. Load the value 3
4. Store it in register R1
5. Move R0 to the accumulator
6. Add R1
7. Transfer the result to the output port
8. Halt execution

The expected and verified output is:

`5 + 3 = 8`

### Console Output

![Processor Console Result](docs/images/processor_console_pass.png)

### Simulation Waveform

![Processor Simulation Waveform](docs/images/processor_waveform.png)

## Implementation Note

This project was completed as an RTL design and functional simulation. Physical FPGA implementation is proposed as future work because FPGA hardware was unavailable.
## Simulation Results

The processor was functionally verified using a self-checking Verilog testbench with Icarus Verilog on EDA Playground.

The demonstration program performs:

1. Load the value 5
2. Store it in register R0
3. Load the value 3
4. Store it in register R1
5. Move R0 into the accumulator
6. Add R1
7. Send the result to the output port
8. Halt execution

The verified output is:

`5 + 3 = 8`

### Console Output

![Processor Console Result](docs/images/4 bit processor _console_pass.png)

### Simulation Waveform

![Processor Simulation Waveform](docs/images/processor_waveform.png)

## Implementation Note

This project was completed as an RTL design and functional simulation. Physical FPGA implementation is proposed as future work because FPGA hardware was unavailable.
## Learning outcomes
- Custom instruction-set design
- Datapath and control integration
- ALU and register-file design
- Program execution through waveform analysis
- Synthesizable RTL organization
