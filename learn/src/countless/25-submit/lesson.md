---
title: Archive the design
part: 4
blurb: Check that someone can rebuild the layout and repeat the tests from your files.
---

```recall
Q: Which revision passed the full regression, and where are its results?
A: Compare the Day 24 tag with the revision recorded in `docs/results.md`.
From: Day 24
```

## Verilog · 30 minutes

**Check the design reference.** Cross-check the port table, reset behavior, result latency and measured numbers against the tagged RTL, waveforms and reports. Label Icey measurements, ASIC timing estimates and hypothetical bring-up steps separately.

## Chip · 30 minutes

**Make a local design archive:**

- RTL, training and generation scripts, and the exact weights used in the layout
- Simulation tests, test vectors and the Icey test rig
- ASIC configuration and timing constraints, plus the tool and platform versions
- The routed layout (GDS), gate-level netlist, and area, timing and regression reports for that revision
- A README with the commands to repeat the tests and build, plus the interface reference and bring-up notes

**Check reproducibility:** use a fresh checkout of the tagged revision. Rerun at least the RTL tests and verify that the documented flow can find all its inputs without relying on files from your working tree. If you find a missing dependency, document or fix it and rerun the affected checks before updating the archive.

**Done when:** you can identify which sources made the layout and which tests passed. The result is a verified core layout, not a packaged chip or a manufacturing sign-off.
