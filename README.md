# Parameterized Sync FIFO in SystemVerilog

A simple synchronous FIFO design with parameterized depth/width, and a plain-Verilog testbench.

## Features
- Parameters: `DEPTH` (default 8), `DWIDTH` (default 16)
- Single-clock design
- Leave-one-slot-empty scheme for `full` and `empty`
- Active-low synchronous reset

## Files
- `rtl/fifo_s.sv` — FIFO DUT
- `sim/fifo_tb.v` — testbench (stimulus + monitor)

## How to run in Vivado
1. Create a new project.
2. Add `rtl/fifo_s.sv` as **Design Source** (SystemVerilog).
3. Add `sim/fifo_tb.v` as **Simulation Source**, set as **Top**.
4. Run **Behavioral Simulation**.
5. Add signals (`clk, rstn, wr_en, rd_en, din, dout, empty, full`) to waveform.

## Example Behavior
- After reset, `empty=1`, `full=0`.
- Writing pushes random 16-bit values into the FIFO.
- Reading returns them in the same order (FIFO = First-In, First-Out).
- `full` asserts when occupancy reaches DEPTH-1.

## License
MIT
