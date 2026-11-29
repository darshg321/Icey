---
title: Verifying it like a chip company
part: 4
blurb: Why silicon gets tested more than anything else, reference models, proofs instead of tests, and how a design like yours becomes a real chip.
---

A bug in an FPGA design costs you a rebuild. A bug in a manufactured chip is permanent. Today you use the two formal techniques chip companies rely on: an equivalence check, and an induction proof of assertions. Both run in this page.

```recall
Q: Why did your Apple I's read mux have to look at the address from one clock earlier?
A: The RAM and ROM return data on the clock after the address, so the data arriving now belongs to the previous address.
From: Lesson 23 · [Arlet's verilog-6502 README](https://github.com/Arlet/verilog-6502)
```

## Read

```resource
title: Pentium FDIV bug
url: https://en.wikipedia.org/wiki/Pentium_FDIV_bug
source: Wikipedia
time: 8 min
do: Read **Description** and **Discovery and response**. Five missing table entries, found after the chips had shipped.
```

```resource
title: Formal equivalence checking
url: https://en.wikipedia.org/wiki/Formal_equivalence_checking
source: Wikipedia
time: 8 min
do: Read the introduction and **Methods**. You'll prove a "clever" design equals a simple one for every input, without trying them all.
```

```resource
title: My first experience with Formal Methods
url: https://zipcpu.com/blog/2017/10/19/formal-intro.html
source: Dan Gisselquist, ZipCPU
time: 25 min
do: Read it all. It's a FIFO, the same as the second build, and the bugs he found in code he thought was finished.
```

```resource
title: An Exercise in using Formal Induction
url: https://zipcpu.com/blog/2018/03/10/induction-exercise.html
source: Dan Gisselquist, ZipCPU
time: 20 min
do: Read it all. Induction starts from *any* state where your assertions hold, including ones your design can never reach. Read how he deals with that.
```

```predict
Q: Your FIFO's assertions say `count <= 4` and nothing about the pointers. The induction step fails from a state where `wp - rp` doesn't equal `count`. Is that a bug in the design?
A: Not necessarily. That state may be unreachable. The prover is saying your assertions don't describe everything that's true. Add the invariant that ties the pointers to the count.
```

## Build

@exercise equiv

@exercise fifo

## On your own machine

The browser uses Yosys's built-in SAT solver. For bigger designs use SymbiYosys (`sby`), which is in the OSS CAD Suite:

```resource
title: SBY: Getting started
url: https://yosyshq.readthedocs.io/projects/sby/en/latest/quickstart.html
source: YosysHQ
time: 30 min
do: Work through it, including the **Exercise**. It's a FIFO again, and you can bring your own from this lesson.
```

## From Verilog to a chip

The ASIC flow mirrors the FPGA one: synthesis to standard cells instead of LUTs, place and route on a die, then checks that the layout can be manufactured. Tiny Tapeout puts hundreds of small designs on one shared chip.

```resource
title: Making ASICs
url: https://tinytapeout.com/making_asics/
source: Tiny Tapeout
time: 15 min
do: Read it all. Then read their [Digital Design Guide](https://tinytapeout.com/digital_design/).
```

Three habits change for an ASIC, and you can start them now. Every register that matters gets a real reset, because `reg x = 0` only works because an FPGA bitstream sets every flip-flop. There's no block RAM to infer. And verification happens before manufacture, because afterwards it's too late. The **Make a chip** path on this site takes a design all the way to a Tiny Tapeout submission.

```reflect
Your random test passed and the equivalence check failed. What does each one actually tell you?
```

```sidequest
heading: More practice
hint: Optional.

title: Formal Verification Courseware
link: https://zipcpu.com/tutorial/formal.html
time: days
why: Dan Gisselquist's full formal course, with slides and exercises.
```
