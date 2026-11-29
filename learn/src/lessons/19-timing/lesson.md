---
title: Too slow? Pipeline it
part: 3
blurb: What sets a design's top speed, how to read the critical path, and the trade that fixes it. Plus the hardware multipliers.
---

Every path from one flip-flop to the next has to settle within one clock period. Today you take a VGA effect that's too slow for the pixel clock, find its critical path, and make it fast enough, first by pipelining and then with the iCE40's multipliers.

```recall
Q: How many pixel clocks are in one VGA line, and in one frame, at 640 × 480?
A: 800 per line, 525 lines, 420,000 per frame.
From: Lesson 18 · [Project F: Beginning FPGA Graphics](https://projectf.io/posts/fpga-graphics/)
```

## Read

```resource
title: Static timing analysis
url: https://en.wikipedia.org/wiki/Static_timing_analysis
source: Wikipedia
time: 10 min
do: Read **Purpose** and **Definitions** (critical path, arrival time, slack). nextpnr's "Max frequency" comes from this analysis.
```

```resource
title: Strategies for pipelining logic
url: https://zipcpu.com/blog/2017/08/14/strategies-for-pipelining.html
source: Dan Gisselquist, ZipCPU
time: 25 min
do: Read the introduction and **The global valid signal for sampled data**. The handshake sections are for later. Pipelining means more registers, and the hard part is keeping everything else lined up with the delayed result.
```

```resource
title: Multiplication with FPGA DSPs
url: https://projectf.io/posts/multiplication-fpga-dsps/
source: Will Green, Project F
time: 15 min
do: Read **DSP Blocks**, **Using DSPs**, **Yosys DSP Inference** and the **Squared** and **Circle** examples. The UP5K has eight `SB_MAC16` blocks, and Yosys only uses them with `synth_ice40 -dsp`.
```

```resource
title: DSP Function Usage Guide for iCE40 Devices
url: https://www.latticesemi.com/view_document?document_id=50669
source: Lattice Semiconductor
time: 10 min
do: Optional. The `SB_MAC16` block in detail, for when you need to instantiate one yourself.
```

## On Icey

- **This site** builds with `-dsp` by default. The first exercise turns it off so you have a slow design to fix.
- **Icestudio** builds without `-dsp`, so `*` turns into logic there. When Icey's showcase demo hit 106% of the chip because of that, instantiating `SB_MAC16` blocks by hand brought it down to 95%.
- **Margin:** the internal oscillator is ±10%, so leave headroom. The Life engine in the next lesson runs at 24 MHz rather than 48 for that reason.

## Build

Build the starter for Icey first and follow the red line in the chip view. Then fix it. The colour comes out later now, so the sync signals have to be delayed by the same number of clocks.

@exercise pipeline

```predict
Q: You add two pipeline stages. What happens to the picture if you forget to delay hsync and vsync to match?
A: The picture moves two pixels right relative to the sync pulses, and the black border from `visible` no longer lines up with it. It looks almost right, which makes it easy to miss.
```

@exercise dsp

```reflect
Pipelining made the design faster without making any single calculation quicker. How?
```
