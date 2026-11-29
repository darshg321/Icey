---
title: Listening, and a reaction timer
part: 3
blurb: A serial receiver, random numbers from a shift register, binary to decimal, and a game that measures your reflexes.
---

Now the other direction: Icey receives bytes from your computer. Then you add a random number generator and a binary-to-decimal converter, and put them all into a reaction-time game.

```recall
Q: What does a UART frame look like, in order?
A: A start bit (0), 8 data bits least significant first, a stop bit (1). The line idles at 1.
From: Lesson 15 · [fpga4fun: Serial interface 1](https://www.fpga4fun.com/SerialInterface1.html)

Q: Why does every input from outside the chip need two flip-flops first?
A: It isn't synchronised to your clock, so the first flip-flop can go metastable. The second gives it a clock period to settle.
From: Lesson 8 · [ZipCPU: CDC](https://zipcpu.com/blog/2017/10/20/cdc.html)
```

## Read

```resource
title: Serial interface 4: RS-232 receiver
url: https://www.fpga4fun.com/SerialInterface4.html
source: Jean Nicolle, fpga4fun
time: 15 min
do: Read it all. The receiver has to find the middle of each bit. Note where theirs samples, and how it would cope with a clock a few percent off.
```

```resource
title: Serial receiver and datapath
url: https://hdlbits.01xz.net/wiki/fsm_serialdata
source: HDLBits
time: 20 min
do: Solve it. It's lesson 15's FSM extended to output the byte.
```

```resource
title: Linear-feedback shift register
url: https://en.wikipedia.org/wiki/Linear-feedback_shift_register
source: Wikipedia
time: 10 min
do: Read the introduction and **Fibonacci LFSRs**. The 16-bit example with taps 16, 14, 13, 11 is the one in the second build.
```

```resource
title: Lfsr5
url: https://hdlbits.01xz.net/wiki/lfsr5
source: HDLBits
time: 10 min
do: Solve it. It's the other kind, a Galois LFSR.
```

```resource
title: Double dabble
url: https://en.wikipedia.org/wiki/Double_dabble
source: Wikipedia
time: 15 min
do: Read **Algorithm** and work the example for 243 on paper before you write any Verilog. The Verilog version is a `for` loop in a combinational block, and Yosys unrolls it into logic.
```

## Build

The receiver tests send real bytes, a short glitch that must be ignored, and a byte with a bad stop bit that must be dropped.

@exercise uart-rx

On the board: build it, load it, and type in the serial terminal. Every key should come back.

@exercise lfsr

@exercise bcd

```predict
Q: The LFSR in the second build has 16 bits. How many clocks before its sequence repeats?
A: 2¹⁶ − 1 = 65,535. It visits every value except 0, which it can never leave.
```

**Project: the reaction timer.**

1. Press SW2 to start. The LED is off.
2. After 1 s plus `lfsr[10:0]` ms, the LED comes on.
3. Press SW2 again. Icey sends your time, like `247 ms\r\n`, with no leading zeros.
4. Press before the LED comes on and it sends `too soon!\r\n`.

The starter gives you working copies of the debouncer, `uart_tx` and `bcd`. The state machine and the message feeder are yours. Draw the state machine first. The tests use `MS = 20` and `DB_BITS = 4`, so keep those parameter names.

@exercise reaction

```reflect
Your measured time includes the debouncer and the synchroniser. How much do they add, in milliseconds?
```

```sidequest
heading: More practice
hint: Optional.

title: Fsm_hdlc
link: https://hdlbits.01xz.net/wiki/fsm_hdlc
time: 25 min
why: Bit stuffing: another serial protocol trick.

title: Lfsr32
link: https://hdlbits.01xz.net/wiki/lfsr32
time: 10 min
why: The same idea at 32 bits.
```
