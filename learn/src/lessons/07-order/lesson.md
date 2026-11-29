---
title: = or <=: the light chaser
part: 1
blurb: Blocking and non-blocking assignment, shift registers, parameters, and a scanning light.
---

Why clocked blocks use `<=`, and what goes wrong when they don't. Then shift registers, and a light that sweeps back and forth.

```recall
Q: Counting from 0 to 5,999,999 and wrapping: how many clocks is one full cycle?
A: 6,000,000. Counting to N − 1 gives a period of N.
From: Lesson 6 · [fpga4fun: Modulus counters](https://www.fpga4fun.com/Counters2.html)

Q: Why use an enable tick instead of a slow clock made from a counter bit?
A: A clock made from logic is a second clock domain, slightly out of step with the first. One clock everywhere, with enables, avoids crossing between them.
From: Lesson 6 · [HDLBits: Countslow](https://hdlbits.01xz.net/wiki/countslow)
```

## Read

```resource
title: Blocking vs. non-blocking (Alwaysblock2, again)
url: https://hdlbits.01xz.net/wiki/alwaysblock2
source: HDLBits
time: 5 min
do: Re-read the section on blocking and non-blocking assignments. The first build below is that bug.
```

```resource
title: Verilog HDL tips and tricks
url: https://www.fpga4fun.com/VerilogTips.html
source: Jean Nicolle, fpga4fun
time: 10 min
do: Read it all. Several of these come up in the next few lessons.
```

```resource
title: Shift registers
url: https://hdlbits.01xz.net/wiki/shift4
source: HDLBits
time: 20 min
do: Solve **Shift4** and **Rotate100**. Write the shift as a concatenation, like `q <= {q[2:0], in};`.
```

```resource
title: Parameters (ChipVerify)
url: https://chipverify.com/verilog/verilog-parameters
source: ChipVerify
time: 10 min
do: Read **Module Parameters**, **Overriding Parameters** and **Local Parameters**. `parameter` and `localparam` give names to the numbers in your designs. The tests in later lessons override parameters to make long delays short.
```

## Build

@exercise swap

```predict
Q: After the fix, `x <= y; y <= x;` in one clocked block. What happens on each clock edge?
A: They swap. Every `<=` on the right side reads the value from *before* the edge, so both see the old values.
```

@exercise shift

@exercise scanner

```sidequest
heading: More practice
hint: Optional.

title: Shift18
link: https://hdlbits.01xz.net/wiki/shift18
time: 20 min
why: Arithmetic shifts, left and right, by 1 or 8.

title: Exams/m2014_q4k
link: https://hdlbits.01xz.net/wiki/exams/m2014_q4k
time: 10 min
why: A shift register drawn as four flip-flops, to connect the picture with the code.
```
