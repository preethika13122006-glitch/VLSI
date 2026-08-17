# VLSI Design & Implementation Projects

This repository contains Verilog RTL designs, testbenches, synthesis scripts, reports, and Cadence EDA flow files.

## Project Structure

| Directory | Description | Key Files |
|---|---|---|
| **`halfadder/`** | 1-bit Half Adder design and simulation | `halfadder.v`, `halfadder_tb.v`, `cds.lib`, `hdl.var` |
| **`fulladder/`** | 1-bit Full Adder RTL and testbench | `fulladder.v`, `fulladder_tb.v` |
| **`rca/`** | 4-bit Ripple Carry Adder (RCA) with Genus synthesis | `rca.v`, `rca_tb.v`, `rca_netlist.v`, `rca.tcl`, `syn_*.rpt` |
| **`serial adder/`** | Serial Adder module with synthesis scripts & constraints | `sa.v`, `sa_tb.v`, `sa_netlist.v`, `sa.tcl`, `*.sdc`, `syn_*.rpt` |
| **`counter/`** | Counter RTL, Genus synthesis, Innovus PnR & GDSII stream | `counter.v`, `counter_tb.v`, `counter_netlist.v`, `counter.gds`, `syn_*.rpt` |
| **`inverter/`** | Cadence Virtuoso CMOS Inverter OA library | Schematic, Symbol & OA view data |

## EDA Flow
- **Simulation**: Cadence NC-Verilog / Incisive (`irun` / `ncsim`)
- **Synthesis**: Cadence Genus Synthesis Solution (`genus`)
- **Physical Design (PnR)**: Cadence Innovus (`innovus`)
- **Custom IC Design**: Cadence Virtuoso
