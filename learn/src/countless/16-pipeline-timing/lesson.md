---
title: Timing, and a pipeline if it needs one
part: 3
blurb: Static timing on both Icey and the chip, and a register in the right place.
---

```recall
Q: What does utilisation measure, and how does your measured utilisation compare with your floorplan target?
A: Compare your layout report with [OpenROAD: Flow Variables](https://openroad-flow-scripts.readthedocs.io/en/latest/user/FlowVariables.html).
From: Day 15

Q: Is Countless bit-exact on Icey?
A: Rerun `icey/run.py`.
From: Day 15
```

## Verilog · 30 minutes

```resource
title: Strategies for pipelining logic
url: https://zipcpu.com/blog/2017/08/14/strategies-for-pipelining.html
source: Dan Gisselquist, ZipCPU
time: 15 min
do: When a pipeline register helps, and how valid signals travel with the data.
```


**Icey build: find Countless's speed on the FPGA.** Read the Fmax nextpnr prints for your rig. Raise the clock to 48 MHz if timing allows, rerun the bit-exact test, and record both numbers.

## Chip · 30 minutes

```resource
title: Timing Closure
url: https://openlane2.readthedocs.io/en/latest/usage/timing_closure/index.html
source: OpenLane 2 docs
time: 12 min
do: Setup and hold, slack, and the timing reports to look for in your physical-design flow. Find the worst path in yours.
```




**Decide and do:** is the worst path the layer-1 adder trees, layer 2, or the argmax? If slack is negative at your target clock, add one pipeline register where the timing report points, update the valid strobe's delay, and update the cocotb test and `model.py` notes. Record the clock period in `asic/constraint.sdc` and update `docs/spec.md` with the supported clock and result latency.

**Done when:** the routed design meets its setup and hold constraints, the cocotb tests pass, and Icey is still bit-exact.

## What you learned

- A pipeline register splits a long path so the clock can run faster, at the cost of a clock of latency, and the valid strobe has to move with the data.
- nextpnr reports the Fmax of the Icey build.
- Negative slack means a timing constraint failed. Inspect whether it’s setup or hold before deciding what to change.
- Record the clock period and I/O assumptions used to close timing.
- With one image every 4 clocks, the load sets the throughput, not the network.
