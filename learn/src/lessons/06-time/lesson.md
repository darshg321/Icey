---
title: Clocks, flip-flops, and a blinking light
part: 1
blurb: Circuits that remember. The clock, the flip-flop, counters, and one second out of twelve million ticks.
---

Everything so far had no memory: change an input and the output follows. Today you add flip-flops and a clock, make a counter, blink an LED at exactly 1 Hz, and build a stopwatch.

```recall
Q: An `always @(*)` block with a `case` that doesn't assign the output for some values. What do you get?
A: A latch. Give the output a default before the `case`, or assign it in every branch.
From: Lesson 5 · [HDLBits: Always_if2](https://hdlbits.01xz.net/wiki/always_if2)
```

## Read

```resource
title: Always blocks (clocked)
url: https://hdlbits.01xz.net/wiki/alwaysblock2
source: HDLBits
time: 10 min
do: Read all of it. For now, the rule: in `always @(posedge clk)` use `<=`. Lesson 7 is about why.
```

@widget dff

```resource
title: D flip-flops
url: https://hdlbits.01xz.net/wiki/dff
source: HDLBits
time: 25 min
do: Solve **Dff**, **Dff8**, **Dff8r** (synchronous reset) and **Dff16e** (byte enables). Use Next to step through them, and skip any in between that you like.
```

```resource
title: Counters
url: https://hdlbits.01xz.net/wiki/count15
source: HDLBits
time: 20 min
do: Solve **Count15**, **Count10** and **Countslow**. Countslow, a counter that only moves when an enable is high, is the pattern for the stopwatch.
```

```resource
title: The art of counting
url: https://www.fpga4fun.com/Counters.html
source: Jean Nicolle, fpga4fun
time: 10 min
do: Read this page and **Modulus counters** (next page). How many bits a counter needs, and how to count to a number that isn't a power of two.
```

## On Icey

Icey has no clock pin. Its clock comes from the oscillator inside the iCE40, which all the course designs run at **12 MHz**. In the browser you get it as an input called `clk`, and **build for Icey** adds the oscillator for you. Lesson 10 shows how that works.

```predict
Q: A 28-bit counter at 12 MHz. Roughly how often does bit 23 change?
A: Bit *n* flips every 2ⁿ clocks. 2²³ ≈ 8.4 million clocks, which is about 0.7 s at 12 MHz.
```

## Build

@exercise counter

For the next one, work out two things before you type. How many bits does the counter need, and does it count to N or to N − 1?

@exercise blink

For the stopwatch, use one clock everywhere. Make a one-clock-wide *tick* every tenth of a second and use it as an enable, as in Countslow. Don't make a slow clock with `always @(posedge count[20])`: that creates a second clock domain, and lesson 8 shows why that's trouble.

@exercise stopwatch

```reflect
In your stopwatch, what's the difference between the 12 MHz clock and your tenth-of-a-second tick?
```

```sidequest
heading: More practice
hint: Optional.

title: 1-12 counter
link: https://hdlbits.01xz.net/wiki/exams/ece241_2014_q7a
time: 15 min
why: A counter built from a given counter module, with load and enable.

title: 12-hour clock
link: https://hdlbits.01xz.net/wiki/count_clock
time: 40 min
why: Hours, minutes, seconds and AM/PM, all in BCD. A bigger stopwatch.
```
