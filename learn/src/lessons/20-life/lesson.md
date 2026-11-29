---
title: 128 cells per clock
part: 4
blurb: Conway's Game of Life as hardware. Generate loops, massive parallelism, and why an FPGA can beat a PC whose clock is a hundred times faster.
---

A processor works out one cell at a time. An FPGA can compute as many cells at once as you have logic for. Today you write the Life rule, put 64 copies of it side by side with a `generate` loop, and then look at how Icey's showcase runs a 128 × 128 grid at 2.9 billion cell updates a second.

```recall
Q: You add pipeline stages to a design's colour path. What else must you change?
A: Delay everything that has to stay lined up with it (here, hsync and vsync) by the same number of clocks.
From: Lesson 19 · [ZipCPU: Strategies for pipelining](https://zipcpu.com/blog/2017/08/14/strategies-for-pipelining.html)
```

## Read

```resource
title: Conway's Game of Life
url: https://en.wikipedia.org/wiki/Conway%27s_Game_of_Life
source: Wikipedia
time: 10 min
do: Read **Rules** and the start of **Pattern taxonomy**. Find the glider: it's the pattern the 8 × 8 board starts with.
```

```resource
title: Popcount255
url: https://hdlbits.01xz.net/wiki/popcount255
source: HDLBits
time: 10 min
do: Solve it. Counting live neighbours is a popcount of 8 bits.
```

```resource
title: Generate blocks
url: https://chipverify.com/verilog/verilog-generate-block
source: ChipVerify
time: 15 min
do: Read **When are Generate Blocks Evaluated?**, **Generate for loop** and **Generate Loop vs Procedural for Loop**. A `generate` loop is not a loop that runs: it stamps out copies of hardware.
```

```resource
title: Adder100i
url: https://hdlbits.01xz.net/wiki/adder100i
source: HDLBits
time: 15 min
do: Solve it with a `generate` loop of 100 instances.
```

```resource
title: Conwaylife
url: https://hdlbits.01xz.net/wiki/conwaylife
source: HDLBits
time: 30 min
do: Solve it: 16 × 16 Life on a torus, the same wrap-around as the second build. Watch the edge cases.
```

## Build

@exercise rule

```predict
Q: 64 cells on an 8 × 8 board, each with its own rule circuit. How many clocks does one generation take?
A: One. Every cell's next state is computed at the same time, and they all load on the same edge.
```

@exercise board8

## On Icey: the full-size version

A 128 × 128 grid would need 16,384 rule circuits, far more than the UP5K's 5,280 logic cells. `firmware/examples/icestudio/life.ice` builds **one row** of 128 rules instead, keeps the grid in block RAM, and streams rows through, double-buffered: about 134 clocks per generation at 24 MHz. On the board that measured 178,540 generations a second, 17 times faster than NumPy on the PC driving it, and 19,889 generations matched NumPy cell for cell.

Read **Game of Life** in the [firmware README](https://github.com/darshg321/Icey/blob/main/firmware/README.md), then run it:

```sh
./firmware/life-demo.sh            # in the terminal
./firmware/life-demo.sh --vga      # on a monitor too (add --purevga for a plain VGA monitor)
```

Open `life.ice` in Icestudio and find the UART, the block RAM, the state machine and the generate loop.

```resource
title: Life on Screen
url: https://projectf.io/posts/life-on-screen/
source: Will Green, Project F
time: 20 min
do: Optional. A different way to put Life on VGA, with a framebuffer.
```

```reflect
The 128-cell row trades parallelism for area. What would change if the chip were twice as big?
```
