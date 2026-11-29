---
title: What the tools actually did
part: 2
blurb: Synthesis, lookup tables, carry chains, placement, routing, timing and bitstreams.
---

Between **build for Icey** and LED2 going out there are four programs: Yosys, nextpnr, icepack and the loader. Today you find out what each one does, and you make two designs whose shape on the chip you can predict.

```recall
Q: What does `SB_HFOSC` with `CLKHF_DIV("0b10")` give you?
A: The internal 48 MHz oscillator divided by 4: 12 MHz, ±10%.
From: Lesson 10 · [iCE40 Technology Library, 7.4.1](https://www.latticesemi.com/view_document?document_id=52206)

Q: What does LED2 tell you?
A: It's lit while the FPGA is not configured, so it goes out when a design loads.
From: Lesson 10 · [Icey firmware README](https://github.com/darshg321/Icey/blob/main/firmware/README.md)
```

@widget toolflow

## Read

```resource
title: What is Yosys
url: https://yosyshq.readthedocs.io/projects/yosys/en/latest/introduction.html
source: YosysHQ
time: 10 min
do: Read **What you can do with Yosys**, including **Things you can't do**. Synthesis turns your Verilog into the cells of one particular chip.
```

```resource
title: Synthesis starter
url: https://yosyshq.readthedocs.io/projects/yosys/en/latest/getting_started/example_synth.html
source: YosysHQ
time: 25 min
do: Follow the example of `synth_ice40` running on a small design, one step at a time. Look at what each pass changes. Skim the parts on `show` if you don't want to install anything yet.
```

```resource
title: LOGIC Tile Documentation
url: https://prjicestorm.readthedocs.io/en/latest/logic_tile.html
source: Project IceStorm
time: 15 min
do: Read **Logic Block**: each logic cell is a 4-input LUT, carry logic and a flip-flop, eight to a tile. Skim the wire sections to see how much of the chip is routing.
```

```resource
title: Project IceStorm
url: https://prjicestorm.readthedocs.io/en/latest/overview.html
source: Project IceStorm
time: 10 min
do: Read **What is Project IceStorm?** and **What are the IceStorm Tools?** The iCE40 bitstream format was worked out by people outside Lattice. That's why an open toolchain for this chip exists at all.
```

@widget lut

## Build

A 4-input LUT is a 16-entry truth table, so it can hold *any* function of four inputs.

@exercise prime

```predict
Q: A 16-bit counter written with `+`. About how many logic cells will it use on the iCE40, and why?
A: About 16, one per bit. Each bit's LUT does the add for that bit, and the carry goes up the dedicated carry chain (`SB_CARRY`) instead of through more LUTs.
```

@exercise carry

In the chip view, find the column of cells with their carry enabled, and the red critical path. Click a cell to see its LUT contents.

## Placement, routing, timing

nextpnr places each cell somewhere on the chip, routes every connection through the switch matrix, then adds up the delays. The slowest path from one flip-flop to the next sets **Max frequency**. If that number is below your clock, the design may still work on your desk and fail on someone else's chip, or when it gets warm. Lesson 19 is about fixing that.

```resource
title: nextpnr README
url: https://github.com/YosysHQ/nextpnr
source: YosysHQ
time: 5 min
do: Read the introduction and the iCE40 section. You'll run it by hand in lesson 13.
```

```reflect
Your prime detector and a 4-input AND gate use the same amount of hardware. Why?
```

```sidequest
heading: More practice
hint: Optional.

title: Minimizing FPGA Resource Utilization
link: https://zipcpu.com/blog/2017/06/12/minimizing-luts.html
time: 20 min
why: How the way you write Verilog changes the number of LUTs it takes.

title: Bitstream File Format
link: https://prjicestorm.readthedocs.io/en/latest/format.html
time: 15 min
why: What's actually in the 104 KB file you load onto Icey.
```
