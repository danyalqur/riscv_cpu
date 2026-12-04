#tb/alu_cocotb_advanced.py

# This testbench is an improvement on the previous that features both a software reference model for the ALU as well as
# constrained random testing

import random
import cocotb
from cocotb.triggers import Timer

@cocotb.test()
async def test_alu_behavior(dut):
    """Test that our ALU works correctly using a software reference model and constrained random testing"""

    # Fixed seed to make failures reproducible
    rng = random.Random(12345)

    num_tests = 1000

    for i in range(num_tests):
        # Generate random inputs
        a = rng.getrandbits(32)
        b = rng.getrandbits(32)
        op = rng.getrandbits(4)

        # Calculate expected result from software reference model
        expected = alu_reference(a, b, op)

        # Apply inputs to DUT
        dut.a.value = a
        dut.b.value = b
        dut.op.value = op

        # allow time for DUT output to settle
        await Timer(10, "ns")

        # Read actual hardware result
        actual = int(dut.result.value)

        # Compare hardware against reference model
        assert actual == expected, (
            f"Test {i} failed: "
            f"A={a:#010x}, " # formatting to 10 character hex with 0x prefix
            f"B={b:#010x}, "
            f"OP={op:#04b}, "
            f"Expected={expected:#010x}, "
            f"Actual={actual:#010x}"
        )

    dut._log.info(f"Successfully passed {num_tests} randomized tests") # changed to f string to pass in test count


# Software reference model for ALU
def alu_reference(a, b, op):
    mask = 0xFFFFFFFF

    if op == 0:
        return (a + b) & mask

    elif op == 1:
        return (a - b) & mask
        
    elif op == 2:
        return a & b
    
    elif op == 3:
        return a | b
    
    elif op == 4:
        return a ^ b
    
    elif op == 5:
        sa = a if a < 0x80000000 else a - 0x100000000  # converting sign by subtracting 2^32 if the number is greater than 2^31 meaning negative
        sb = b if b < 0x80000000 else b - 0x100000000  # converting sign by subtracting 2^32 if the number is greater than 2^31 meaning negative
        return int(sa < sb) # convert this to int so we make it say 1 or 0

    elif op == 6:
        return int(a < b) # convert this to int so we make it say 1 or 0
    
    elif op == 7:
        return (a << (b & 0x1F)) & mask # using 0x1F to get last 5 bits of b, and then masking to ensure 32 bit result
    
    elif op == 8:
        return a >> (b & 0x1F)
    
    elif op == 9:
        sa = a if a < 0x80000000 else a - 0x100000000
        return (sa >> (b & 0x1F)) & mask # python knows to carry out an arithmetic right shift for negative numbers so >> is sufficient
    
    return 0