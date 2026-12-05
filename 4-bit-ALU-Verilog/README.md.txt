# 4-Bit Arithmetic Logic Unit (ALU) using Verilog

## Project Overview

This project implements a 4-bit Arithmetic Logic Unit (ALU) using Verilog HDL. The design performs arithmetic and logical operations based on a 3-bit selection input.

The project was developed and simulated using AMD Xilinx Vivado 2025.1.

## Features

- 4-bit input operands A and B
- 3-bit operation selection input
- 4-bit result output
- Carry output
- Combinational logic design

## Supported Operations

| Select | Operation |
|---|---|
| 000 | Addition |
| 001 | Subtraction |
| 010 | Increment |
| 011 | Decrement |
| 100 | AND |
| 101 | OR |
| 110 | XOR |
| 111 | NOT |

## Tools Used

- Verilog HDL
- AMD Xilinx Vivado 2025.1
- XSim Simulator
- Artix-7 XC7A35T target device

## Project Structure

```text
4-bit-ALU-Verilog/
├── src/
│   └── alu.v
├── testbench/
│   └── alu_tb.v
├── documentation/
│   ├── rtl_schematic.png
│   ├── simulation_success.png
│   ├── utilization_synth.png
│   └── utilization_placed.png
└── README.md
```

## Simulation and Verification

The ALU was verified using a Verilog testbench in Vivado XSim.

The simulation completed with the message:

**ALL TESTS PASSED!**

The testbench reports 2,048 successful test cases.

## RTL Schematic

![RTL Schematic](documentation/rtl_schematic.png)

## Simulation Results

![Simulation Success](documentation/simulation_success.png)

## FPGA Resource Utilization

The synthesized design uses:

| Resource | Utilization |
|---|---:|
| Slice LUTs | 15 |
| LUT Utilization | 0.07% |
| Slice Registers | 0 |
| LUT as Memory | 0 |

### Synthesis Report

![Synthesis Utilization](documentation/utilization_synth.png)

### Implementation Report

![Placed Utilization](documentation/utilization_placed.png)

## Implementation

Synthesis and implementation completed successfully in Vivado.

The project was evaluated through RTL simulation and FPGA implementation reports. No physical FPGA board testing was performed.

## Author

John Benedict

Electronics and Communication Engineering

## License

This project is available under the MIT License.