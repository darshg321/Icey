---
title: A CPU of your own
part: 4
blurb: Design a small processor from nothing: an instruction set, an ALU, a datapath and a state machine to drive it. Then program it.
---

A processor is a circuit whose job is set by numbers in memory. Today you build one: Icey-8, an 8-bit CPU with thirteen instructions. The instruction set is fixed below; how you build the hardware for it is up to you.

```recall
Q: In SPI mode 0, on which SCK edge does each side sample, and on which does it change its output?
A: Sample on the rising edge, change on the falling edge.
From: Lesson 21 · [SparkFun: SPI](https://learn.sparkfun.com/tutorials/serial-peripheral-interface-spi/all)

Q: A block RAM read: when does the data arrive?
A: On the clock after the address is presented.
From: Lesson 17 · [Yosys: Memory handling](https://yosyshq.readthedocs.io/projects/yosys/en/latest/using_yosys/synthesis/memory.html)
```

## Read

```resource
title: CPU control logic
url: https://eater.net/8bit/control
source: Ben Eater
time: 60 min
do: Watch the videos. He builds the same kind of CPU from TTL chips on breadboards: fetch, then a few steps per instruction, each step setting which register drives the bus. Your state machine does the same job.
```

```resource
title: From Blinker to RISC-V
url: https://github.com/BrunoLevy/learn-fpga/blob/master/FemtoRV/TUTORIALS/FROM_BLINKER_TO_RISCV/README.md
source: Bruno Levy
time: 60 min
do: Read **Step 3** to **Step 6**: a ROM, an instruction decoder, the state machine and the ALU, in Verilog, written for iCE40 boards like Icey. His ISA is RISC-V, yours is below, but the structure is the same.
```

```resource
title: The ALU (Module_addsub)
url: https://hdlbits.01xz.net/wiki/module_addsub
source: HDLBits
time: 15 min
do: Solve it. Subtraction is addition with the second input inverted and a carry in of 1. That's also where the borrow flag comes from.
```

## The Icey-8 instruction set

One 8-bit accumulator `A`, an 8-bit program counter `PC`, flags `Z` (last result was zero) and `C` (carry out of an add, or borrow from a subtract), and 256 bytes of memory shared by program and data. Every instruction is two bytes: opcode, then operand.

| opcode | name | does |
|---|---|---|
| 0 | `LDI n` | A = n |
| 1 | `LDA m` | A = mem[m] |
| 2 | `STA m` | mem[m] = A |
| 3 | `ADD m` | A = A + mem[m], sets C |
| 4 | `SUB m` | A = A − mem[m], sets C on borrow |
| 5, 6, 7 | `AND`, `OR`, `XOR m` | A = A op mem[m] |
| 8 | `JMP a` | PC = a |
| 9 | `JZ a` | if Z, PC = a |
| 10 | `JC a` | if C, PC = a |
| 11 | `OUT` | send A to the output port |
| 12 | `IN` | A = the input port |
| 15 | `HLT` | stop |

Instructions that change A also set Z. The memory has to be a block RAM, so reads take a clock. Plan your states around that.

## Build

@exercise alu

```predict
Q: With memory that takes a clock to read, what's the fewest clocks an instruction like `ADD m` can take, from fetching its opcode to updating A?
A: Four is a natural answer: address the opcode, receive it, receive the operand while addressing `mem[operand]`, then use the data. A cleverer design can overlap steps. Count yours.
```

Before you write the CPU, draw the datapath (registers, ALU, memory, and the muxes between them) and the state machine that drives it. The tests load their own programs into `mem` and check what comes out of `OUT`, so the memory must be called `mem`.

This assembler turns Icey-8 assembly into an `initial` block for `mem`. The program in it, which is also in the starter, shows labels, `.org` and `.byte`.

@widget asm8

@exercise cpu

Build it for Icey and look at the cell count. Then write your own program in the assembler: a counter on the LEDs, or something that reads the switches with `IN`.

```reflect
Fibonacci up to 233 takes Icey-8 hundreds of clocks. A circuit built only for Fibonacci could make one number a clock. What did you get in exchange for that slowness?
```

```sidequest
heading: More practice
hint: Optional.

title: nand2tetris Project 5: Computer Architecture
link: https://www.nand2tetris.org/project05
time: 2 h
why: A different 16-bit CPU from the Nand to Tetris course, built from the gates you made earlier in it.
```
