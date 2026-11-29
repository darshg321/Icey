---
title: First light on Icey
part: 2
blurb: The fourth checkpoint: Countless classifying digits on real hardware.
---

```recall
Q: What happens if you reset the controller in the middle of loading an image?
A: Check your Day 3 timing sketch and Day 13 RTL.
From: Day 13

Q: How many clocks after the last pixels does your valid strobe arrive?
A: Check your Day 13 waveform.
From: Day 13
```
**Checkpoint: the first digits classified on Icey.**

## Verilog · 30 minutes

```resource
title: FPGA to ASIC
url: https://tinytapeout.com/hdl/fpga_vs_asic/
source: Tiny Tapeout
time: 6 min
do: What carries over from an FPGA to a chip and what doesn't. Icey proves your logic, not your layout.
```

```resource
title: Controlling Timing within an FPGA
url: https://zipcpu.com/blog/2017/06/02/generating-timing.html
source: Dan Gisselquist, ZipCPU
time: 8 min
do: Clock enables, so the slow UART and the fast design can live together.
```


**Icey build: the test rig.** Make `icey/` in the countless repo. It isn't on the chip, but it's still your code. Its `top` uses your Day 9 receiver, your Day 13 collector and your Day 8 transmitter. It holds `countless_top` unchanged, drives its pins for 4 clocks per image as a host would, and sends the digit back. Start with a slow clock (`CLKHF_DIV` for 12 MHz).

## Chip · 30 minutes

**Write `icey/run.py`:** for each test image, it packs 8 bytes in your Day 10 bit order, sends them, reads the digit, and compares it with `model.py`. It prints mismatches, accuracy, and how long the run took.

**Done when:** the first 100 test digits come back from Icey, whatever the score. Matching comes next.

## What you learned

- An FPGA proves your logic, not your layout. Timing, IO and power are different on the real chip.
- Clock enables let the slow UART and the fast design share one clock.
- The `icey/` rig wraps the unchanged top module with your receiver, collector and transmitter, and plays the host.
- `icey/run.py` packs each image in the same bit order as `model.py`, sends it and compares the answer.
