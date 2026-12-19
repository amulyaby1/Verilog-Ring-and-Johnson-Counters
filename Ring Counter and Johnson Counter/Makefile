# ============================================================
#  Makefile — Ring & Johnson Counter Project
#  Simulator: Icarus Verilog (iverilog + vvp)
#  Waveform:  GTKWave (optional)
# ============================================================

SIM      = iverilog
VVP      = vvp
WAVE     = gtkwave

TOP_TB   = tb_counters
SRCS     = ring_counter.v johnson_counter.v counter_top.v $(TOP_TB).v
OUT      = sim.out
VCD      = counters.vcd

.PHONY: all sim wave clean

all: sim

# Compile and run simulation
sim: $(SRCS)
	$(SIM) -o $(OUT) $(SRCS)
	$(VVP) $(OUT)

# Open waveform in GTKWave
wave: $(VCD)
	$(WAVE) $(VCD) &

# Remove generated files
clean:
	rm -f $(OUT) $(VCD)
