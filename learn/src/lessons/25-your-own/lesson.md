---
title: Your own design
part: 4
blurb: Pick a project, plan it, build it in pieces, and bring it up on the board when it doesn't work the first time.
---

The last lesson has no exercise. You pick something to build on Icey, and these links are about how to go about it.

```recall
Q: What does an induction proof need, beyond assertions that are true?
A: Assertions strong enough to rule out the unreachable states the solver would otherwise start from.
From: Lesson 24 · [ZipCPU: An Exercise in using Formal Induction](https://zipcpu.com/blog/2018/03/10/induction-exercise.html)
```

## Read

```resource
title: Rules for new FPGA designers
url: https://zipcpu.com/blog/2017/08/21/rules-for-newbies.html
source: Dan Gisselquist, ZipCPU
time: 15 min
do: Read it all, and check your designs from this course against it.
```

```resource
title: FPGA Hell
url: https://zipcpu.com/blog/2017/05/19/fpga-hell.html
source: Dan Gisselquist, ZipCPU
time: 10 min
do: Read it all. It's what happens when the board does nothing and you can't see inside, and how simulation and formal checks keep you out of it.
```

```resource
title: Lessons in Hardware Reuse
url: https://zipcpu.com/blog/2020/01/13/reuse.html
source: Dan Gisselquist, ZipCPU
time: 15 min
do: Read it all. Your UART, debouncer and SPI controller are now a library. This is how to keep them useful.
```

```resource
title: Project F tutorials
url: https://projectf.io/tutorials/
source: Will Green, Project F
time: browse
do: Look through the graphics, maths and RISC-V series for an idea. Most of it runs on an iCE40.
```

## Pick something

A good first project uses something only hardware can do: lots of things in parallel, exact timing, or a pin wiggled faster than software can manage. Ideas that use what's on Icey:

- A logic analyser: sample the header pins `P1`–`P9` into block RAM and stream it over the UART.
- A text terminal on VGA with a keyboard plugged into the board's USB host port (see `firmware/examples/icestudio/showcase_vga.ice`).
- A synthesiser: a PWM or sigma-delta audio output on a header pin ([fpga4fun: PWM DAC 2](https://www.fpga4fun.com/PWM_DAC_2.html)).
- Something from [From Blinker to RISC-V](https://github.com/BrunoLevy/learn-fpga/blob/master/FemtoRV/TUTORIALS/FROM_BLINKER_TO_RISCV/README.md), all the way to running C.
- A design for [Tiny Tapeout](https://tinytapeout.com/), tested on Icey first. The **Make a chip** path on this site does exactly that.

Before you write any Verilog, write down what the design does, its inputs and outputs, and the modules it's made of. Write a testbench for each module before you connect them.

## When it doesn't work on the board

These are the things that actually went wrong while Icey was brought up and this course was written. Go through them in order before you change any logic.

1. **Loaded?** LED2 goes out when the FPGA is configured. Rev 1 forgets the design at power-off.
2. **Clock?** There's no clock pin, so you need `SB_HFOSC`. Put a counter's top bit on LED1 as a heartbeat.
3. **Pin names?** Look for nextpnr's unconstrained-IO warning. A port name that isn't in `icey.pcf` goes on a random pin.
4. **Active low?** The button, the RGB LED, sync pulses and chip selects all are.
5. **Widths?** Verilog truncates and extends silently.
6. **Latches?** Search the Yosys log for "Latch inferred".
7. **Timing?** Is Fmax above your clock, with margin for the oscillator's ±10%?
8. **Outside signals?** Every asynchronous input needs a synchroniser.
9. **Same parameters?** Tests often shrink timing constants. Make sure the real ones are back.

If you're still stuck, make the design tell you what it's doing: send internal signals out over the UART, onto LEDs, or onto header pins.

```reflect
What will you build, and what's the first module you'll write and test on its own?
```
