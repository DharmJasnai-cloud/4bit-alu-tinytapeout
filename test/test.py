
import cocotb
from cocotb.triggers import Timer


def alu_expected(a, b, op):

    f = 0
    c = 0
    v = 0

    if op == 0:                 # ADD
        temp = a + b
        f = temp & 0xF
        c = (temp >> 4) & 1
        v = int(((a ^ b) & 8) == 0 and ((a ^ f) & 8) != 0)

    elif op == 1:               # SUB
        f = (a - b) & 0xF
        c = int(a < b)
        v = int(((a ^ b) & 8) != 0 and
                ((a ^ f) & 8) != 0)

    elif op == 2:               # DECREMENT
        f = (a - 1) & 0xF
        c = int(a == 0)
        v = int(a == 8)

    elif op == 3:               # INCREMENT
        f = (a + 1) & 0xF
        c = int(a == 15)
        v = int(a == 7)

    elif op == 4:               # AND
        f = a & b

    elif op == 5:               # OR
        f = a | b

    elif op == 6:               # NOT
        f = (~a) & 0xF

    elif op == 7:               # XOR
        f = a ^ b

    z = int(f == 0)

    return (v << 6) | (c << 5) | (z << 4) | f


@cocotb.test()
async def test_all_alu_operations(dut):

    dut._log.info("Starting 4-bit ALU verification")

    dut.ena.value = 1
    dut.clk.value = 0
    dut.rst_n.value = 1

    total = 0

    for op in range(8):

        dut._log.info(f"Testing opcode {op:03b}")

        for a in range(16):

            for b in range(16):

                # Apply inputs
                dut.ui_in.value = (b << 4) | a
                dut.uio_in.value = op

                # Wait for combinational output
                await Timer(1, unit="ns")

                # Read actual output
                actual = int(dut.uo_out.value)

                # Calculate expected output
                expected = alu_expected(a, b, op)

                # Compare outputs
                assert actual == expected, (
                    f"FAIL: OP={op:03b}, "
                    f"A={a}, B={b}, "
                    f"Expected={expected:08b}, "
                    f"Actual={actual:08b}"
                )

                total += 1

    # Check unused output pins
    assert int(dut.uio_out.value) == 0
    assert int(dut.uio_oe.value) == 0

    dut._log.info(f"Total test cases passed: {total}")
    dut._log.info("ALL ALU OPERATIONS PASSED!")
