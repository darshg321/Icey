---
title: A clock, and your first chip test
part: 1
blurb: Flip-flops and counters on Icey's 48 MHz oscillator, and your first local cocotb test.
---

```recall
Q: What makes a combinational `always` block create a latch?
A: Check yourself against [HDLBits: Avoiding latches](https://hdlbits.01xz.net/wiki/always_nolatches).
From: Day 3

Q: Which ports carry image data, and which mark the start and result?
A: Check your port table and timing sketch in `docs/spec.md`.
From: Day 3
```

## Verilog · 30 minutes

```resource
title: D flip-flop
url: https://hdlbits.01xz.net/wiki/dff
source: HDLBits
time: 4 min
do: Solve it.
```

```resource
title: DFF with reset
url: https://hdlbits.01xz.net/wiki/dff8r
source: HDLBits
time: 4 min
do: Solve it. Every register on the chip gets a reset.
```

```resource
title: From Blinker to RISC-V: Step 2, slower blinky
url: https://github.com/BrunoLevy/learn-fpga/blob/master/FemtoRV/TUTORIALS/FROM_BLINKER_TO_RISCV/README.md
source: Bruno Levy
time: 6 min
do: How a wide counter divides a fast clock down to something you can see.
```

```resource
title: iCE40 Technology Library: SB_HFOSC
url: https://www.latticesemi.com/view_document?document_id=52206
source: Lattice Semiconductor
time: 6 min
do: Icey has no crystal. Search the PDF for `SB_HFOSC` and read its ports and the `CLKHF_DIV` parameter. Lattice's own documentation, written by their engineers.
```


**Icey build: a 1 Hz heartbeat.** Instantiate `SB_HFOSC` for a 48 MHz clock. Before writing anything, work out by hand how wide the counter needs to be to blink LED1 at about 1 Hz. Then show the counter's top three bits on the RGB LED.

**Done when:** LED1 blinks at about once a second and the RGB LED steps through 8 colours.

## Chip · 30 minutes


```resource
title: cocotb: First Steps
url: https://docs.cocotb.org/en/stable/first_steps.html
source: cocotb
time: 10 min
do: How a Python test drives a Verilog module: `dut`, `await`, clocks.
```

```resource
title: The cocotb Python Runner
url: https://docs.cocotb.org/en/stable/runner.html
source: cocotb
time: 4 min
do: How to list RTL sources, select the top module and run tests with Icarus Verilog.
```

**Run:** in `test/`, set up a small simulation around a clocked register with reset. Drive data and reset in cocotb and assert the output on the appropriate cycles. Turn on waveform dumping and inspect a clock edge and reset in GTKWave. Keep the runner for Day 13.

**Done when:** your test passes locally and you’ve checked a waveform.

## What you learned

- A D flip-flop changes on the clock edge, and every register on the chip gets a reset.
- A wide counter divides a fast clock down. A blink of about 1 Hz from 48 MHz needs a counter about 26 bits wide.
- Icey has no crystal. `SB_HFOSC` is its internal 48 MHz oscillator, and `CLKHF_DIV` divides it.
- cocotb tests are Python: they drive `dut` signals, start clocks and `await` edges or timers.
- A small local simulation lets you check the runner and waveform setup before testing the full chip.
