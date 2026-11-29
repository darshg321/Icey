---
title: Full speed on Icey
part: 3
blurb: Thousands of digits stored in Icey's SPRAM and classified at full clock, timed by the hardware itself.
---

```recall
Q: Which coding style rule stops simulation and hardware disagreeing in clocked blocks?
A: Check yourself against [Cummings](https://rfsoc.mit.edu/6S965/_static/F24/lectures/CummingsSNUG2000SJ_NBA.pdf).
From: Day 18

Q: Which weights are in your repo now, and what's their accuracy?
A: Compare with `docs/results.md`.
From: Day 18
```

## Verilog · 30 minutes

```resource
title: SPRAM on iCE40 FPGA
url: https://projectf.io/posts/spram-ice40-fpga/
source: Will Green, Project F
time: 12 min
do: The UP5K's 128 KB of single-port RAM, and how to use `SB_SPRAM256KA`.
```

```resource
title: iCE40 Technology Library: SB_SPRAM256KA
url: https://www.latticesemi.com/view_document?document_id=52206
source: Lattice Semiconductor
time: 6 min
do: Search for `SB_SPRAM256KA`. Check the port widths against Will Green's description.
```


**Icey build: a fast path.** Add a second mode to `icey/`. It loads a few thousand images into SPRAM over UART, then streams them into Countless one image every 4 clocks at full speed. It counts clocks and correct answers in hardware, and sends both numbers back at the end.

## Chip · 30 minutes

**Measure:** run the fast path. From the clock count and clock rate, work out digits per second and latency per digit, and compare with what you'd expect from the clock rate and the 4-clock load. Check the accuracy matches the UART path exactly.

**Done when:** `docs/results.md` has measured speed from Icey, with how it was measured.

## What you learned

- The iCE40 UP5K has 128 KB of single-port RAM, used through `SB_SPRAM256KA`.
- Loading images into SPRAM lets Icey feed the design at full clock, with the UART out of the way.
- Counting clocks and correct answers in hardware gives a measured speed instead of an estimate.
- Digits per second is the clock rate divided by 4 clocks per image, so the pins set the limit, not the maths.
