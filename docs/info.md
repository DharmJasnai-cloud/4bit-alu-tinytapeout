## How it works

This project implements a 4-bit combinational Arithmetic Logic Unit (`tt_um_dharmjasnai_alu`) on TinyTapeout. It accepts two 4-bit operands (`A = ui_in[3:0]`, `B = ui_in[7:4]`) and a 3-bit operation select opcode (`S = uio_in[2:0]`), producing a 4-bit result `F = uo_out[3:0]` along with three status flags:

* **Z (`uo_out[4]`)**: Zero flag, asserted high (`1`) when `F == 4'b0000`.
* **C (`uo_out[5]`)**: Carry-out for addition/increment (`000`, `011`) or borrow indicator for subtraction/decrement (`001`, `010`).
* **V (`uo_out[6]`)**: Signed two's-complement overflow flag for arithmetic operations.

| Opcode `S[2:0]` | Operation | Expression | Flags Updated |
| :--- | :--- | :--- | :--- |
| `000` | Addition | `A + B` | `Z`, `C`, `V` |
| `001` | Subtraction | `A - B` | `Z`, `C` (Borrow), `V` |
| `010` | Decrement | `A - 1` | `Z`, `C` (Borrow), `V` |
| `011` | Increment | `A + 1` | `Z`, `C`, `V` |
| `100` | Bitwise AND | `A & B` | `Z` |
| `101` | Bitwise OR | `A \| B` | `Z` |
| `110` | Bitwise NOT | `~A` | `Z` |
| `111` | Bitwise XOR | `A ^ B` | `Z` |

## How to test

1. Drive operand `A` on `ui_in[3:0]` and operand `B` on `ui_in[7:4]`.
2. Configure bidirectional pins `uio[2:0]` as inputs and apply the 3-bit opcode `S[2:0]`.
3. Read the 4-bit result `F` on `uo_out[3:0]` and status flags `Z`, `C`, `V` on `uo_out[4]`, `uo_out[5]`, and `uo_out[6]`.
4. An exhaustive Cocotb testbench (`test/test.py`) verifies all $8 \times 16 \times 16 = 2,048$ input combinations.

## External hardware

None required; can be driven directly via the TinyTapeout demo board DIP switches/RP2040 microcontroller and observed on the onboard LEDs or logic analyzer.
