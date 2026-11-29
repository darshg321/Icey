---
title: Testing the gates, not the code
part: 3
blurb: Gate-level simulation of the real netlist, and the fifth checkpoint: a routed layout and a passing gate-level regression.
---

```recall
Q: What's a setup violation?
A: Check yourself against [OpenLane: Timing Closure](https://openlane2.readthedocs.io/en/latest/usage/timing_closure/index.html).
From: Day 16

Q: What's Countless's clock, its Fmax on Icey, and its worst slack on the chip?
A: Compare with `docs/results.md`.
From: Day 16
```
**Checkpoint: a routed layout that meets timing and passes the gate-level regression.**

## Verilog · 30 minutes



```resource
title: Writing Testbenches
url: https://docs.cocotb.org/en/stable/writing_testbenches.html
source: cocotb
time: 12 min
do: Assertions, timeouts and logging, so a failure tells you which image and which pin.
```


Make your `test.py` print the failing image's index and expected digit, and give it a timeout so a stuck valid strobe fails instead of hanging.

## Chip · 30 minutes

**Run:** reuse your Day 13 cocotb runner and tests. For this run, compile the routed Verilog netlist (ORFS’s `6_final.v`) instead of the RTL, along with the matching Sky130HD functional cell models from the platform’s PDK, including any required model dependencies. Use the same top module, test images and assertions. Keep this functional simulation separate from the static timing checks on Day 16; it doesn’t validate delays.

**Done when:** the same inputs, including reset, produce matching results in the RTL and gate-level tests, and the routed layout still meets its constraints.

## What you learned

- Gate-level simulation uses the generated netlist and cell models instead of the RTL.
- If the gate-level run disagrees with RTL, check the model setup, unknown values and reset behavior.
- A useful test says which image and which pin failed, and has a timeout so a stuck strobe fails instead of hanging.
