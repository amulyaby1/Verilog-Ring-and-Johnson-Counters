# 4-Bit Ring Counter and Johnson Counter using Verilog HDL

## Project Overview
This project implements and simulates a 4-bit Ring Counter and a 4-bit Johnson Counter using Verilog HDL.

Both counters support synchronous reset, enable control, parallel loading, and forward/reverse operation. A top-level module selects between the two counters using a mode signal.

## Features
- 4-bit Ring Counter
- 4-bit Johnson Counter
- Synchronous reset
- Enable and pause functionality
- Parallel data loading
- Forward and reverse counting
- Mode selection between counters

## Project Structure
```text
DLCD-Project/
├── ring_counter.v
├── johnson_counter.v
├── counter_top.v
├── tb_counters.v
├── Makefile
└── README.md
```

## Tools Used
- Verilog HDL
- Icarus Verilog
- GTKWave
- Ubuntu on WSL

## Simulation and Testing

The testbench verifies the following operations:

1. Reset operation
2. Ring counter forward rotation
3. Ring counter enable pause and resume
4. Ring counter parallel loading
5. Ring counter reverse rotation
6. Johnson counter forward operation
7. Johnson counter enable pause and resume
8. Johnson counter parallel loading
9. Johnson counter reverse operation
10. Switching between Ring and Johnson counters

## How to Run

Compile the Verilog files:

```bash
iverilog -o sim.out ring_counter.v johnson_counter.v counter_top.v tb_counters.v
```

Run the simulation:

```bash
vvp sim.out
```

View the waveform:

```bash
gtkwave counters.vcd
```

## Simulation Results
The testbench successfully executes all ten test cases. The simulation output is displayed in the terminal, and the generated VCD file can be opened in GTKWave to observe the signals and counter transitions.

## Learning Outcomes
- Understanding sequential digital circuits
- Designing Ring and Johnson counters
- Using Verilog modules and module instantiation
- Writing testbenches for functional verification
- Analysing simulation waveforms using GTKWave

## Author
Computer Science and Engineering Student
