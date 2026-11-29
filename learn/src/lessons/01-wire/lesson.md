---
title: A button, an LED, and a wire
part: 1
blurb: What an FPGA is, your first module, and why Icey's LED comes on backwards.
---

**How this course works.** The teaching comes from the linked pages, which other people wrote and which explain things better than a summary could. Read each one in full and solve its problems. This page then gives you something to build for Icey, and the tests in the workbench tell you what's wrong without telling you how to fix it. Nothing needs installing until lesson 10. Up to then everything runs in this page, on a simulated copy of the board.

## Read

```resource
title: FPGAs 1 – What are they?
url: https://www.fpga4fun.com/FPGAinfo1.html
source: Jean Nicolle, fpga4fun
time: 5 min
do: Read this page and the next one (**How do they work?**). Find out what an FPGA is made of and what "configuring" it means.
```

```resource
title: Getting Started
url: https://hdlbits.01xz.net/wiki/step_one
source: HDLBits
time: 5 min
do: Make a free account so your answers are saved, then solve it. This is what a `module` and its ports look like.
```

```resource
title: Simple wire
url: https://hdlbits.01xz.net/wiki/wire
source: HDLBits
time: 8 min
do: Read all of it. Pay attention to what `assign` means and what it doesn't. Solve it.
```

```resource
title: Inverter
url: https://hdlbits.01xz.net/wiki/notgate
source: HDLBits
time: 3 min
do: Solve it. You need `~` today.
```

```resource
title: Pull-up resistors
url: https://learn.sparkfun.com/tutorials/pull-up-resistors/all
source: SparkFun
time: 8 min
do: Read **What is a Pull-up Resistor?**. Icey's button SW2 is wired exactly like the first diagram.
```

## On Icey

- Button **SW2** is the port `BTN`. It has a 10 kΩ pull-up to 3.3 V and connects to ground when pressed. That makes it **active low**: it reads 0 while pressed.
- **LED1** is the port `LED`. It's active high: 1 is on.
- Top-level port names have to match the board's pin file, [`firmware/icey.pcf`](https://github.com/darshg321/Icey/blob/main/firmware/icey.pcf). Open it and find these two.

```predict
Q: With `assign LED = BTN;`, what does LED1 do when you press and release SW2?
A: It's on while the button is up and goes off while you hold it down, because the pin reads 1 at rest.
```

## Build

Press **Run** (or Ctrl+Enter). Yosys turns your Verilog into gates, and the virtual board runs those gates. Hold the button on the board, or hold the space bar.

@exercise wire

@exercise not-gate

Once it passes, open the **Gates** tab. That's the netlist Yosys built, the same one the simulator is running. Compare it with what you wrote.

```reflect
`assign LED = ~BTN;` is not a line that runs over and over. What is it?
```

```sidequest
heading: More practice
hint: Optional. The rest of HDLBits' "Basics" section.

title: Four wires
link: https://hdlbits.01xz.net/wiki/wire4
time: 5 min
why: Several `assign`s at once, and why their order doesn't matter.
```
