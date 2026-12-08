# 4-Bit ALU

## How it works

This project implements a combinational 4-bit Arithmetic Logic Unit (ALU).

It takes two 4-bit inputs A and B and a 3-bit opcode to select one of eight operations.

## Operations

| Opcode | Operation |
|---|---|
| 000 | Addition |
| 001 | Subtraction |
| 010 | Decrement A |
| 011 | Increment A |
| 100 | Bitwise AND |
| 101 | Bitwise OR |
| 110 | Bitwise NOT A |
| 111 | Bitwise XOR |

## Output Flags

- Z: Set when the result is zero.
- C: Carry, borrow, or boundary indication depending on the operation.
- V: Signed arithmetic overflow.

## How to test

1. Apply operand A to `ui_in[3:0]`.
2. Apply operand B to `ui_in[7:4]`.
3. Apply the opcode to `uio_in[2:0]`.
4. Observe the result on `uo_out[3:0]`.
5. Observe flags Z, C and V on `uo_out[4]`, `uo_out[5]` and `uo_out[6]`.

## External hardware

No external hardware is required for simulation. The design can be tested using the TinyTapeout flow and its supported demo board.
