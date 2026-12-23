# OpenROAD finish report — summary

Source file: `6_finish.rpt`

## Reported timing metrics

| Metric | Value |
|---|---:|
| Total negative slack (TNS) | 0.00 |
| Worst negative slack (WNS) | 0.00 |
| Worst slack | 4.37 ns |
| Minimum clock period | 5.63 ns |
| Maximum frequency (Fmax) | 177.51 MHz |
| Setup skew | 0.00 ns |

## Critical-path observation

The report's maximum-delay path starts at the `rr_ptr[0]` register and ends at output `grant[0]`. The reported data arrival time is 4.63 ns.

## Library references

The timing report references SkyWater SKY130 high-density standard cells (`sky130_fd_sc_hd`).

## Interpretation

The reported WNS and TNS are both zero, and the report lists 4.37 ns worst slack. The reported minimum clock period is 5.63 ns, corresponding to Fmax of 177.51 MHz.

This file is a concise transcription of selected metrics from the supplied finish report, not a replacement for the original report.
