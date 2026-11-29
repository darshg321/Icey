---
title: Meet Icey
part: 2
blurb: The real board, the tools, and your first design on an actual chip.
---

Everything until now ran in this page. Today the same Verilog goes onto the iCE40 on Icey. There's no outside tutorial for this board, so this lesson has more text of its own than the others. All of it is about Icey itself.

![The Icey board](img/icey-photo.webp)

```recall
Q: What are the three parts of every state machine you wrote in lesson 9?
A: A state register, next-state logic, and output logic.
From: Lesson 9 · [HDLBits: Fsm1](https://hdlbits.01xz.net/wiki/fsm1)
```

## Read

```resource
title: Icey firmware and bring-up notes
url: https://github.com/darshg321/Icey/blob/main/firmware/README.md
source: Icey repository
time: 15 min
do: Read **Firmware loaded on the board**, **What doesn't work**, **Quick start (Linux)**, **iceyprog.py**, and **4. Other hardware facts worth knowing**. Everything in this lesson comes from there.
```

```resource
title: iCE40 UltraPlus Family Data Sheet
url: https://www.latticesemi.com/view_document?document_id=51968
source: Lattice Semiconductor
time: 15 min
do: Read **General Description** and **Features**, and look at the UP5K column of the family table. Find the number of logic cells, block RAMs, SPRAM blocks and DSPs. You'll use every one of them in this course.
```

```resource
title: iCE40 Technology Library: SB_HFOSC
url: https://www.latticesemi.com/view_document?document_id=52206
source: Lattice Semiconductor
time: 10 min
do: Go to section **7.4.1 SB_HFOSC** (page 154). Read the ports, the `CLKHF_DIV` parameter and the Verilog instantiation. You'll write one at the end of this lesson.
```

## What's on the board

| | Port name | Notes |
|---|---|---|
| LED1 | `LED` | active high |
| Button SW2 | `BTN` | active low, 10 kΩ pull-up |
| RGB LED | `RGB0` red, `RGB1` **blue**, `RGB2` **green** | active low (lesson 12) |
| LED2 | none | lit while the FPGA is **not** configured, so it goes out when your design loads |
| SW3 (RESET) | none | wipes the FPGA, so the design has to be loaded again |
| Header J1 | `P1` … `P9` | spare pins, plus GND, 3.3 V and 5 V |

The full list is in [`firmware/icey.pcf`](https://github.com/darshg321/Icey/blob/main/firmware/icey.pcf).

Two things are different from most boards:

- **No clock crystal for the FPGA.** You use the iCE40's internal oscillator, `SB_HFOSC`: 48 MHz ±10%, divided down to 12 MHz in this course.
- **Rev 1 can't boot from its flash.** Loading over USB works every time, but the design is gone after power-off. Load it again after every power-up.

## Set up (Linux, 5 minutes)

```sh
git clone --recurse-submodules https://github.com/darshg321/Icey
cd Icey
firmware/tools/setup.sh
```

This makes a Python environment in `~/.local/share/icey/venv` with Yosys, nextpnr, icepack and `pyftdi`. It also installs a udev rule (it asks for your password) so your user can open the board's USB chip. **Unplug the board and plug it back in afterwards.** Use the USB-C port marked PROGRAMMER; the other one is for keyboards.

Check it can see the board:

```sh
~/.local/share/icey/venv/bin/python firmware/tools/iceyprog.py id
```

It should print the flash ID, `ef 40 18`. If it can't open the device, replug the board.

Don't use the `iceprog` that comes with other FPGA toolchains. It expects a different FTDI pin layout and can't load Icey. The README explains why.

## Build

Press **build for Icey**. The chip view shows where your design was placed on the iCE40. Then load it, either way:

- **Download .bin**, then `~/.local/share/icey/venv/bin/python firmware/tools/iceyprog.py sram ~/Downloads/first-light.bin` (the file is named after the exercise). When it works it prints `CDONE = 1` and LED2 goes out. This is the tested route.
- **Upload to Icey (USB)** in Chrome or Edge, which runs the same steps over WebUSB. It hasn't been tried on a real board yet, so if it fails, use `iceyprog.py`.

@exercise first-light

So far **build for Icey** has added the oscillator for you whenever your design had a `clk` input. Now write it yourself from the Technology Library page. The simulator can't run Lattice primitives, so this exercise is checked on the real build.

@exercise hfosc

```predict
Q: HFOSC is 48 MHz ±10%. If your chip's oscillator runs 5% fast, how long does your "1 second" blink really take?
A: About 0.95 s. Every timing in your design scales with the oscillator. That's fine for an LED, but a serial port only tolerates a few percent of error (lesson 15).
```

```reflect
What exactly happens, step by step, between pressing **build for Icey** and LED2 going out?
```
