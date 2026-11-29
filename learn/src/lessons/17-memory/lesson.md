---
title: Memory
part: 3
blurb: Block RAM, what makes the tools use it, filling it at power-up, and a line editor that reverses what you type.
---

The iCE40UP5K has 30 blocks of 4-kilobit RAM, and four much bigger single-port RAMs. Yosys only uses them if you describe a memory the way they work. Today you write one that does, check it landed in block RAM, and use it to reverse lines of text from the serial port.

```recall
Q: How many clocks does a UART receiver wait after the start bit's falling edge before it samples the first data bit?
A: About 1.5 bit periods: half a bit to reach the middle of the start bit, then one more to reach the middle of bit 0.
From: Lesson 16 · [fpga4fun: Serial interface 4](https://www.fpga4fun.com/SerialInterface4.html)
```

## Read

```resource
title: Verilog Vectors and Arrays
url: https://projectf.io/posts/verilog-vectors-arrays/
source: Will Green, Project F
time: 15 min
do: Read **What is a Vector?**, **Slicing Vectors** and **Arrays**. `reg [7:0] mem [0:255];` is 256 bytes, not one 2048-bit vector.
```

```resource
title: Memory handling
url: https://yosyshq.readthedocs.io/projects/yosys/en/latest/using_yosys/synthesis/memory.html
source: YosysHQ
time: 15 min
do: Read the introduction, then in **Supported memory patterns** compare **Asynchronous-read single-port RAM** with **Synchronous single-port RAM with read-first behavior**. Work out why a read inside `always @(posedge clk)` can map to block RAM and a read in an `assign` can't.
```

```resource
title: Initialize Memory in Verilog
url: https://projectf.io/posts/initialize-memory-in-verilog/
source: Will Green, Project F
time: 10 min
do: Read **Verilog Syntax**, **Memory File Syntax** and **Yosys**. `$readmemh` fills a memory at synthesis time, so the bitstream already holds the data. In the browser there's only one file, so these exercises use `initial` instead.
```

```resource
title: Memory Usage Guide for iCE40 Devices
url: https://www.latticesemi.com/view_document?document_id=47775
source: Lattice Semiconductor
time: 10 min
do: Read the overview of the `SB_RAM40_4K` block: 4 Kbit, and the widths and depths it can be configured as. Then work out how many blocks 8 KB of RAM needs.
```

```predict
Q: Your 256 × 8-bit RAM is 2 Kbit. How many of the UP5K's 30 block RAMs will it use?
A: One. Each block holds 4 Kbit, so half of it goes unused.
```

## Build

@exercise ram

Build it for Icey and find the block RAM in the chip view. Then move the read into an `assign` and build again, and compare the logic cell count.

@exercise reverse

On the board, type a line in the serial terminal and press Enter.

```reflect
Why does a block RAM's read take a clock, and what did that change about the state machine in your line editor?
```

```sidequest
heading: More practice
hint: Optional.

title: SPRAM on iCE40 FPGA
link: https://projectf.io/posts/spram-ice40-fpga/
time: 20 min
why: The UP5K's four 256 Kbit single-port RAMs: 128 KB in all, which is a lot more than the block RAMs.
```
