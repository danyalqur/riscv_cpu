#tb/alu_cocotb.py

import cocotb
from cocotb.triggers import Timer

@cocotb.test()
async def test_alu_behavior(dut):
    """Test that our ALU works correctly"""

    # Test default case
    dut.a.value = 20
    dut.b.value = 10
    dut.op.value = 0b1111

    await Timer(10, "ns")

    assert dut.result.value == 0, f"Default result is incorrect: default case output of {dut.result.value} != 0"



    # Test addition
    dut.a.value = 20
    dut.b.value = 10
    dut.op.value = 0b0000

    await Timer(10, "ns")

    assert dut.result.value == 30, f"Addition result is incorrect: {dut.a.value} + {dut.b.value} gave result {dut.result.value}"



    # Test Subtraction
    dut.op.value = 0b0001

    await Timer(10, "ns")

    assert dut.result.value == 10, f"Subtraction result is incorrect: {dut.a.value} - {dut.b.value} gave result {dut.result.value}"



    # Test bitwise AND 
    dut.a.value = 0b00001111 
    dut.b.value = 0b00001010 
    dut.op.value = 0b0010

    await Timer(10, "ns")

    assert dut.result.value == 0b00001010, f"bitwise AND result is incorrect: {dut.a.value} & {dut.b.value} gave result {dut.result.value}"



    # Test bitwise OR 
    dut.op.value = 0b0011

    await Timer(10, "ns")

    assert dut.result.value == 0b00001111, f"bitwise OR result is incorrect: {dut.a.value} | {dut.b.value} gave result {dut.result.value}"



    # Test bitwise XOR
    dut.op.value = 0b0100

    await Timer(10, "ns")

    assert dut.result.value == 0b00000101, f"bitwise XOR result is incorrect: {dut.a.value} ^ {dut.b.value} gave result {dut.result.value}"



    # Test signed less than
    dut.a.value = 0x0000_0001 
    dut.b.value = 0x8000_0001
    dut.op.value = 0b0101

    await Timer(10, "ns")

    assert dut.result.value == 0b0, f"signed less than result is incorrect: {dut.a.value} < {dut.b.value} gave result {dut.result.value}"


    # Test unsigned less than
    dut.op.value = 0b0110

    await Timer(10, "ns")

    assert dut.result.value == 0b1, f"unsigned less than result is incorrect: {dut.a.value} < {dut.b.value} gave result {dut.result.value}"



    # Test logical left shift
    dut.a.value = 0b0000_1001 
    dut.b.value = 2 
    dut.op.value = 0b0111

    await Timer(10, "ns")

    assert dut.result.value == 0b0010_0100, f"logical left shift result is incorrect: {dut.a.value} << {dut.b.value} gave result {dut.result.value}"



    # Test logical right shift
    dut.a.value = 0b0000_1001
    dut.b.value = 2
    dut.op.value = 0b1000

    await Timer(10, "ns")

    assert dut.result.value == 0b0000_0010, f"logical right shift result is incorrect: {dut.a.value} >> {dut.b.value} gave result {dut.result.value}"


    # Test arithmetic right shift 
    dut.a.value = 0x8000_1001
    dut.b.value = 2
    dut.op.value = 0b1001

    await Timer(10, "ns")

    assert dut.result.value == 0b1110_0000_0000_0000_0000_0100_0000_0000, f"arithmetic right shift result is incorrect: {dut.a.value} >> {dut.b.value} gave result {dut.result.value}"

    await Timer(10, "ns")

    dut._log.info("All tests passed!")