---
title: Freeze
part: 4
blurb: The sixth checkpoint: the design is final.
---

```recall
Q: Which commit passed the full regression?
A: Compare with `docs/results.md`.
From: Day 23
```
**Checkpoint: design frozen.** From here, only fix bugs. No new features.

## Verilog · 30 minutes

**Last read-through:** compare `src/countless_top.v`, the generated network and `asic/constraint.sdc` against the interface and timing docs. Look for mismatched widths, undriven ports, missing timing constraints and clocks or latencies that the docs got wrong.

## Chip · 30 minutes

**Record the proof on Icey:** run the full bit-exact test and the fast path, and save the logs and numbers in the write-up. A clip of the VGA readout is optional.

**Tag the commit** that passes everything (for example `v1.0`) so the source, logs and physical-design files can be traced to the same revision.

**Done when:** the regression passes on the tagged revision and the Icey results are recorded.

## What you learned

- After the freeze only bug fixes go in.
- The final RTL, timing constraints and interface docs should agree.
- A tag identifies exactly which source revision produced the results.
- Icey test logs document behavior on the FPGA, not on fabricated silicon.
