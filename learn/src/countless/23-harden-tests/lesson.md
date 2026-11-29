---
title: Tests that would catch the next bug
part: 4
blurb: Random and edge-case tests, and the last full regression before the freeze.
---

```recall
Q: Where would someone find the port directions, widths and timing?
A: Check `docs/info.md` against `docs/spec.md`.
From: Day 22
```

## Verilog · 30 minutes

```resource
title: Writing Testbenches
url: https://docs.cocotb.org/en/stable/writing_testbenches.html
source: cocotb
time: 8 min
do: Reread it for random stimulus and test structure.
```

```resource
title: SymbiYosys quickstart
url: https://yosyshq.readthedocs.io/projects/sby/en/latest/quickstart.html
source: YosysHQ
time: 10 min
do: Optional: a formal property, for example that valid pulses exactly once per image, holds for *every* input sequence, not just the ones you tried.
```


**Add tests:** random images, not just digits. Add back-to-back images with no gap, reset in the middle of a load, and a new start before the answer (using the behavior you specified on Day 3). Each should have a clear expected result from `model.py` or your spec.

## Chip · 30 minutes

**Full regression:** run the RTL simulation, ASIC layout and timing checks, gate-level simulation on that netlist, the Icey bit-exact test on the whole test set (UART path), and the Icey fast path. Check that the interface docs still match. Put every result with the commit hash in `docs/results.md`.

**Done when:** everything passes on one commit.

## What you learned

- Random images and edge cases (back-to-back images, reset mid-load, a start before the answer) find bugs that ordinary digits don't.
- A formal property holds for every input sequence, not just the ones you tried.
- A full regression on one commit, recorded with its hash, is what you freeze.
