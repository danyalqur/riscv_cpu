# Makefile
SIM ?= verilator
TOPLEVEL_LANG ?= verilog

# Tell Verilator to trace waveforms
EXTRA_ARGS += --trace --trace-structs

# Runtime waveform file path and name (cocotb 2.0+)
SIM_ARGS += --dump-file=sim/alu_cocotb_dump.vcd

# Point to your sandbox RTL files
VERILOG_SOURCES += $(PWD)/rtl/alu.sv

# The target hardware module we are testing
TOPLEVEL = alu

# The Python file containing the tests (tb/alu_cocotb.py)
COCOTB_TEST_MODULES = tb.alu_cocotb

include $(shell cocotb-config --makefiles)/Makefile.sim
