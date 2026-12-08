# 4-Bit ALU – TinyTapeout

A combinational 4-bit Arithmetic Logic Unit (ALU) designed using Verilog HDL for TinyTapeout.

## Features

- 4-bit operands: A and B
- 3-bit opcode
- 4-bit result
- Zero (Z), Carry/Borrow (C), and Overflow (V) flags
- Combinational design

## Operations

| Opcode | Operation | Function |
|---|---|---|
| 000 | Addition | A + B |
| 001 | Subtraction | A - B |
| 010 | Decrement | A - 1 |
| 011 | Increment | A + 1 |
| 100 | AND | A & B |
| 101 | OR | A \| B |
| 110 | NOT | ~A |
| 111 | XOR | A ^ B |

## Pin Mapping

| Signal | Description |
|---|---|
| ui_in[3:0] | Operand A |
| ui_in[7:4] | Operand B |
| uio_in[2:0] | Opcode |
| uo_out[3:0] | ALU result |
| uo_out[4] | Zero flag |
| uo_out[5] | Carry/Borrow flag |
| uo_out[6] | Overflow flag |
| uo_out[7] | Unused |
| uio_out | All zeros |
| uio_oe | All zeros |

## Verification Results

- RTL simulation: Passed
- Gate-level simulation: Passed
- LVS: Passed
- Magic DRC: Passed
- Antenna check: Passed
- Maximum slew violations: 0
- Maximum capacitance violations: 0
- Final GDS generated successfully

## Project Structure

- `src/` – Verilog RTL and configuration
- `test/` – Cocotb testbench
- `docs/` – Project documentation
- `results/final/` – Final GDS file
- `results/verification/` – Physical verification reports
- `results/gatelevel/` – Gate-level simulation results

## Author

Dharm Jasnai
ECE – SVNIT
