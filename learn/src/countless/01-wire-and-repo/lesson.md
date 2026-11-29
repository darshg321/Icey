---
title: A wire, a board, and a repo
part: 1
blurb: Your first Verilog, Icey obeying a button, and a local workspace for your chip.
---

This track builds one chip: **Countless**, a handwritten-digit reader with every ternary weight wired into the logic. An 8×8 black-and-white digit goes in at 16 pixels a clock, through a 64 → 64 → 10 network, and a 4-bit answer comes out. The goal is to design the chip, check it bit-for-bit against a software model on Icey, and turn the same RTL into a timed ASIC layout. You’ll finish with design files and test results, not a fabricated chip.

**How this track teaches.** All the teaching comes from people: the pages linked each day were written by humans who know the subject. These lessons only say what to read and what to build, and they contain no design code. Write the design, tests and training script yourself so you can explain the choices and debug them later. If a page stays blank beside the lesson, use the ↗ button to open it in a new tab.

**Every day looks the same.**

- **Verilog · 30 minutes**: read and solve, then a small **Icey build**. Each build is a piece Countless needs later, made first in miniature on the real board.
- **Chip · 30 minutes**: Countless itself. That means the spec, training, RTL generation, verification, physical layout, timing and documentation.

**The pace.** Work through the 26 sessions at your own pace. The time boxes are suggestions; tool setup and long runs can spill over. These are the checkpoints:

| Day | Checkpoint |
|---|---|
| 7 | Float network trained on your own data pipeline |
| 9 | Ternary network trained; accuracy and nonzero count recorded |
| 12 | Whole network in Verilog matches your Python model on every test digit |
| 14 | First digits classified on Icey |
| 17 | Layout generated, timing checked, gate-level regression passing |
| 24 | Design frozen |
| 25 | Design package checked and archived |

If a session runs long, finish its checkpoint before moving on. Day 26 is for catching up or planning another experiment.

## Verilog · 30 minutes

```resource
title: Getting Started
url: https://hdlbits.01xz.net/wiki/step_one
source: HDLBits
time: 3 min
do: What a `module` and its ports look like. Solve it.
```

```resource
title: Simple wire
url: https://hdlbits.01xz.net/wiki/wire
source: HDLBits
time: 8 min
do: Read all of it, especially what `assign` means. This is the idea that separates Verilog from programming.
```

```resource
title: Inverter
url: https://hdlbits.01xz.net/wiki/notgate
source: HDLBits
time: 3 min
do: Solve it.
```

```resource
title: From Blinker to RISC-V: Step 1, your first blinky
url: https://github.com/BrunoLevy/learn-fpga/blob/master/FemtoRV/TUTORIALS/FROM_BLINKER_TO_RISCV/README.md
source: Bruno Levy
time: 7 min
do: Read **Prerequisites** and **Step 1** only. He uses iCE40 boards and the same open toolchain Icey uses (Yosys, nextpnr, icepack).
```


**Icey build: the button lights the LED.** Make a folder outside the countless repo for the daily builds, say `icey-days/01-wire/`. Write a `top` with an input `BTN` and an output `LED`, and make the LED come on while SW2 is held. The pin names come from `firmware/icey.pcf`. Read the comments there: SW2 is active low.

**Tools (5 minutes, once):** install the toolchain system-wide from apt. `pyftdi` and `cocotb` aren't packaged for apt, so they come from pip:

```sh
sudo apt install yosys nextpnr-ice40 fpga-icestorm iverilog verilator gtkwave python3-pip python3-serial python3-numpy python3-pytest
sudo pip install --break-system-packages pyftdi cocotb
```

Build and load it with the real tools, one step at a time, so you can see what each one does:

```sh
yosys -p 'synth_ice40 -top top -json top.json' top.v
nextpnr-ice40 --up5k --package sg48 --json top.json --pcf ~/coding/icey/firmware/icey.pcf --asc top.asc
icepack top.asc top.bin
python3 ~/coding/icey/firmware/tools/iceyprog.py sram top.bin
```

Yosys synthesises your Verilog into iCE40 cells (`top.json`). nextpnr places and routes them onto the UP5K using the pin file (`top.asc`). icepack packs that into a bitstream (`top.bin`). `iceyprog.py` loads the bitstream into the FPGA over USB. Icey needs its own loader because its FTDI wiring differs from the boards `iceprog` expects. The load goes into SRAM, so it's lost when the power goes off. Every Icey build in this track uses these four commands, with your own file names.

**Done when:** holding SW2 lights LED1, and letting go turns it off.

## Chip · 30 minutes

```resource
title: Making ASICs
url: https://tinytapeout.com/making_asics/
source: Tiny Tapeout
time: 8 min
do: Read the overview from RTL through layout. This project stops at design and verification.
```

```resource
title: OpenROAD Flow Tutorial
url: https://openroad-flow-scripts.readthedocs.io/en/latest/tutorials/FlowTutorial.html
source: OpenROAD
time: 10 min
do: Read the setup and example design sections. Use this local RTL-to-GDS flow on Day 15.
```

**Set up the project:** make a local `countless/` repository. Keep RTL in `src/`, simulation tests in `test/`, the Icey test rig in `icey/`, and design notes in `docs/`. Use OpenROAD Flow Scripts (ORFS) with its `sky130hd` platform as the reference ASIC flow. Follow the tutorial to install it and run a supplied example before Day 15. Record the tool and platform versions so you can reproduce the layout later. No hosted repository is needed.

**Done when:** LED1 obeys SW2, and your local Countless workspace is ready.

## What you learned

- A Verilog `module` describes hardware through its ports, and `assign` makes a permanent connection, not a step that runs once.
- SW2 on Icey is active low, so the LED needs the button's value inverted.
- An Icey build is four steps: `yosys` synthesises to `.json`, `nextpnr-ice40` places and routes to `.asc`, `icepack` makes the `.bin`, and `iceyprog.py sram` loads it over USB.
- The FPGA and ASIC builds use the same Countless RTL but different tool flows and constraints.
