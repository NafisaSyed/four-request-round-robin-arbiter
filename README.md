# Four-Requester Round-Robin Arbiter

A Verilog HDL implementation of a four-requester round-robin arbiter.

## Design overview

- Four request inputs: `req[3:0]`
- Four one-hot grant outputs: `grant[3:0]`
- Two-bit round-robin priority pointer
- Active-low asynchronous reset (`rst_n`)
- Combinational grant selection and sequential priority update

## Repository structure

```text
.
├── rtl/
│   └── round_robin_arbiter.v
└── testbench/
    └── round_robin_arbiter_tb.v
```

## Testbench coverage

The testbench applies reset, idle, simultaneous-request, priority-rotation, inactive-requester and single-request scenarios. The testbench source has been added to the repository; run it in a Verilog simulator to independently reproduce the checks.

## Physical-design report

The supplied OpenROAD finish report records:

| Metric | Reported value |
|---|---:|
| WNS | 0.00 |
| TNS | 0.00 |
| Worst slack | 4.37 ns |
| Minimum clock period | 5.63 ns |
| Fmax | 177.51 MHz |

These are values transcribed from the provided `6_finish.rpt`.

## Tools

- Verilog HDL
- ModelSim (simulation waveform supplied separately)
- OpenROAD (physical-design flow)
- SkyWater SKY130 standard-cell library (referenced in the timing report)

## Note

The GDSII layout, OpenROAD database, timing report file and waveform screenshots are project artifacts intended to be added under `results/` and `simulation/`. They are not all present in this repository yet.
