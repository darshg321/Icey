---
title: Bit-exact, and the first layout
part: 3
blurb: Every test digit matches on Icey, and the first ASIC layout measures area and timing.
---

```recall
Q: What does passing on Icey prove, and what doesn't it?
A: Check against [Tiny Tapeout: FPGA to ASIC](https://tinytapeout.com/hdl/fpga_vs_asic/).
From: Day 14

Q: What clock did you run Icey's copy of Countless at?
A: Check `icey/`.
From: Day 14
```

## Verilog · 30 minutes

**Debug until bit-exact.** Run `icey/run.py` on the whole test set. For every mismatch, work out whether the cause is the bit order, the tie rules, the UART, or a timing problem in your rig. Fix the cause, not the symptom. If a fix touches `src/`, rerun the Day 12 and Day 13 tests too.

```resource
title: Looking at Verilator
url: https://zipcpu.com/blog/2017/06/21/looking-at-verilator.html
source: Dan Gisselquist, ZipCPU
time: 8 min
do: Only if you're stuck. Why you find bugs in simulation rather than on the board, and how.
```


**Done when:** 0 mismatches on every test digit on Icey. Record the run in `docs/results.md`.

## Chip · 30 minutes

```resource
title: OpenROAD Flow Tutorial
url: https://openroad-flow-scripts.readthedocs.io/en/latest/tutorials/FlowTutorial.html
source: OpenROAD
time: 10 min
do: Follow the example through synthesis, floorplanning, placement and routing. Use the GUI or generated layout to inspect the result.
```

```resource
title: Flow Variables
url: https://openroad-flow-scripts.readthedocs.io/en/latest/user/FlowVariables.html
source: OpenROAD
time: 6 min
do: Look up DESIGN_NAME, VERILOG_FILES, SDC_FILE and CORE_UTILIZATION before setting up Countless.
```

**Configure the flow:** use the [Sky130HD GCD example](https://github.com/The-OpenROAD-Project/OpenROAD-flow-scripts/tree/master/flow/designs/sky130hd/gcd) as a reference. Keep your own `asic/config.mk` and `asic/constraint.sdc` in the Countless repository. Set `PLATFORM` to `sky130hd`, `DESIGN_NAME` to `countless_top`, and point `VERILOG_FILES` at the chip RTL and `SDC_FILE` at your constraints. Use paths visible to the flow (mount your workspace if running in a container). Set a starting clock period and input/output delay assumptions in the SDC. Start with a utilisation target for automatic floorplan sizing; don't treat that target as a measured area.

**Run:** from the ORFS `flow/` directory, run `make DESIGN_CONFIG=/path/to/countless/asic/config.mk` after following the tutorial's environment setup. Inspect the reports and routed layout. Record the tool version, core and cell area, utilisation, and worst setup and hold slack in `docs/results.md`. Use the measured area as a baseline for later network experiments.

**Done when:** you’ve inspected the first routed layout, or recorded the stage that failed and why. Clear blockers before moving on to gate-level testing.


## What you learned

- Mismatches on hardware usually come from the bit order, the tie rules, the UART or the rig's timing. Fix the cause, not the symptom.
- A fix in `src/` means rerunning the simulation tests as well.
- Report the actual area and timing; a nonzero-weight count alone doesn’t tell you what fits.
