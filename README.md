# Full Subtractor Verification (SystemVerilog)

A class-based SystemVerilog verification environment for a gate-level 1-bit full subtractor.

## Architecture
- `design.sv` — Gate-level `full_subtractor` RTL (`diff` and `borrow` outputs)
- `interface.sv` — Signal bundle connecting the DUT and testbench
- `transaction.sv` — Randomized input stimulus (`a`, `b`, `c`) and captured outputs
- `generator.sv` — Generates randomized transactions and sends them via `gen2drv` mailbox
- `driver.sv` — Drives stimulus onto the virtual interface
- `monitor.sv` — Samples DUT interface signals and forwards them via `mon2scb` mailbox
- `scoreboard.sv` — Checks `diff` and `borrow` against expected Boolean equations
- `environment.sv` — Instantiates and runs all verification components concurrently
- `test.sv` / `testbench.sv` — Top-level program, DUT instantiation, and VCD waveform dump

## How to Run
1. Load all `.sv` files into [EDA Playground](https://edaplayground.com/) (or Questa, VCS, Xcelium, or Riviera-PRO).
2. Enable **Open EPWave after run** (or open `dump.vcd` in GTKWave) to inspect `a`, `b`, `c`, `diff`, and `borrow`.
