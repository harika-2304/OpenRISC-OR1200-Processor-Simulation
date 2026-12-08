# OpenRISC OR1200 Processor Simulation

## Project Overview
RTL compilation and basic reset/clock simulation of the OpenRISC OR1200 32-bit processor using Verilog and Icarus Verilog.

## Tools Used
- Verilog HDL
- Icarus Verilog
- GTKWave
- GitHub

## Project Files
- `or1200_tb.v` – Testbench
- `or1200_wave.vcd` – Simulation waveform data
- `or1200_waveform.png` – Waveform screenshot
- `or1200_wave.gtkw` – GTKWave signal configuration

## Simulation
- Compiled the OR1200 RTL source files successfully.
- Applied clock and reset signals.
- Observed instruction and data Wishbone interface signals.
- Generated and viewed the waveform using GTKWave.

## Waveform

![OR1200 Waveform](or1200_waveform.png)

## Note
This testbench demonstrates basic clock, reset and bus-signal simulation. Full processor instruction execution testing is not included.
