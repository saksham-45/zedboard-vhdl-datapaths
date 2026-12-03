# ZedBoard VHDL Datapaths

Small VHDL datapaths for the Digilent ZedBoard (Zynq-7020), each with a self-checking testbench, XDC pin constraints and a scripted Vivado build.

## Designs
| Design | Folder | Notes |
|---|---|---|
| 1-bit full adder | `problem1/` | Base cell |
| 4-bit adder | `problem2/` | Dataflow and structural versions |
| BCD-to-binary converter | `problem3/` | Outputs `11111111` on illegal (A-F) digits |

## Simulate
```bash
tests/run_sims.sh          # every testbench in GHDL and nvc
```

## Build bitstreams
```bash
scripts/run_vivado_bitstreams.sh   # Vivado batch, RTL to .bit for each design
```
