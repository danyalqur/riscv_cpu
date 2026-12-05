# RV32I Processor

## Overview
An independently developed RISC-V processor implemented in SystemVerilog.
<br>
This project explores digital design, CPU architecture, RTL verification and microarchitecture.

## Objectives
- Develop a functional RV32I processor step by step
- Implement and verify modular RTL components in SystemVerilog
- Develop a Python based verification environment using cocotb as well as exploring testbenching in SystemVerilog
- Explore pipelining and CPU performance of design
- Investigate synthesis and physical implementation once design reaches maturity

## Toolchain
- SystemVerilog
- Verilator
- cocotb
- Python
- GTKWave
- Git

## Current Progress
ALU - basic version implemented, basic tests in SystemVerilog and cocotb complete

## Engineering Notes
03/12/26 ALU is implemented, cocotb and SystemVerilog testbench is complete and passing. I'm considering bringing in flags V, C, N, Z; but for simplicity's sake this can come later in design. Next steps are detailed below.

04/12/26 Next steps that were complete:
- Look at setting up a software reference model in Python : software reference model set up 
- Look at constrained random testing and reference model based verification and set this up in cocotb testbench : 1000 test constrained random testing made, ran and passed
- Write RTL for RISC-V Register File
Working on tests for RV32I register file next

# Next steps
- Make tests for register file
- Consider directed testing of edge cases if time permits (important for verification) X
- Work on next hardware/ state elements