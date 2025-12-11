# ============================================
# Makefile for 1x3 Router Simulation
# Supports:
#   - sync RTL testbench
#   - full UVM testbench
# ============================================

# Tools
IVERILOG = iverilog
VVP      = vvp
WAVE     = gtkwave

# Paths
RTL_PATH = ../rtl
TB_PATH  = ../tb
UVM_PATH = ../uvm_tb

# Output directory
BUILD = build

# Create build folder
$(shell mkdir -p $(BUILD))
$(shell mkdir -p waves)

# ===================================================
# 1) Compile & simulate SYNC block only
# ===================================================
sync:
	$(IVERILOG) -g2012 -o $(BUILD)/sync_tb.out \
		$(TB_PATH)/sync_tb.v \
		$(RTL_PATH)/router_sync.v
	$(VVP) $(BUILD)/sync_tb.out
	mv *.vcd waves/

# ===================================================
# 2) Compile & simulate FULL UVM TESTBENCH
# ===================================================
uvm:
	$(IVERILOG) -g2012 -o $(BUILD)/uvm_tb.out \
		$(RTL_PATH)/*.v \
		$(UVM_PATH)/*.sv \
		$(UVM_PATH)/tb/*.sv \
		$(UVM_PATH)/test/*.sv \
		-DUVM_NO_DPI
	$(VVP) $(BUILD)/uvm_tb.out
	mv *.vcd waves/

# ===================================================
# Waveform Viewer
# ===================================================
wave:
	$(WAVE) waves/*.vcd &

clean:
	rm -rf $(BUILD) waves/*.vcd
