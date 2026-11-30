# Single-Cycle RISC-V Processor (Verilog)

A single-cycle 32-bit RISC-V processor written in Verilog for an FPGA board, from a digital design lab.

## Modules (`Code/`)

| File | Role |
|---|---|
| `TOP.v` | Top level: connects all modules, board LEDs and seven-segment display |
| `PC.v`, `instmem.v` | Program counter and instruction memory |
| `CTRL.v`, `ALU_CTRL.v` | Main control unit and ALU control |
| `RF.v` | Register file |
| `ImmGen.v` | Immediate generator |
| `ALU.v`, `RCA.v` | ALU and ripple-carry adder |
| `datamem.v` | Data memory |
| `mux.v`, `shift_left.v` | Multiplexers and branch-offset shifter |
| `BCD.v`, `Four_Digit_Seven_Segment_Driver_Optimized.v` | Seven-segment display output |
| `constraint file/const.xdc` | Pin constraints |
| `test bench/tb.v` | Testbench |

## Test program

`Exp2.txt` and the instruction memory in `TOP.v` hold a test program that exercises load, add, branch and store:

```
lw  x1, 0(x0)
lw  x2, 4(x0)
add x2, x2, x2
beq x1, x2, -4
add x4, x0, x2
sw  x4, 12(x0)
```

## Run

Simulate with `tb.v` in Vivado (or any Verilog simulator). To run on hardware, synthesise `TOP` with the provided `.xdc` constraints.
