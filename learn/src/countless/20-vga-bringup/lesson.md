---
title: Showing it, and planning the real chip's bring-up
part: 3
blurb: An optional VGA readout, and a plan for testing the design if it were fabricated.
---

```recall
Q: How did you count clocks in the fast path, and what could make that count wrong?
A: Compare with your `icey/` code.
From: Day 19

Q: What's Countless's measured speed on Icey?
A: Compare with `docs/results.md`.
From: Day 19
```

## Verilog · 30 minutes

```resource
title: Beginning FPGA Graphics
url: https://projectf.io/posts/fpga-graphics/
source: Will Green, Project F
time: 15 min
do: VGA timing and drawing from the pixel position.
```


**Icey build (optional, worth it for the write-up):** show the current 8×8 image big on a monitor and the digit Countless gives next to it. Icey's VGA works at 640×480 from the internal oscillator through the PLL. If time is short, skip it and spend the 30 minutes on the chip half instead.

## Chip · 30 minutes

```resource
title: A Guide to Voltage Translation With TXB-Type Translators
url: https://www.ti.com/lit/an/scea043/scea043.pdf
source: Texas Instruments
time: 10 min
do: Read the selection guidance. What would you check before connecting Icey’s 3.3 V I/O to a chip with a different I/O voltage?
```

**Write `docs/bringup.md`:** plan the first test of a hypothetical physical chip: check supplies, clock and reset; send one known image at a conservative clock; then run the full vector set and measure speed. Explain how a host would drive the logical ports, and what packaging, I/O pads, voltage compatibility and test connections would need to be resolved first. Icey can exercise the protocol now, but the direct connection is only a plan until electrical limits and pin availability are known.

## What you learned

- VGA is a pixel clock plus horizontal and vertical sync, and what you draw is a function of the current pixel's position.
- Check voltage thresholds, direction and drive limits before connecting devices; choose level translation only if needed.
- `docs/bringup.md` describes how you’d verify physical hardware separately from the FPGA prototype.
