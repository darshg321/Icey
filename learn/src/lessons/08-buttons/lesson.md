---
title: Buttons lie
part: 1
blurb: Count button presses, and find out why that's harder than it sounds. Edges, bounce, debouncing and metastability.
---

Count how many times SW2 has been pressed. You'll write it in a few minutes, and then the virtual board, whose button bounces like a real one, will show you it doesn't work.

```recall
Q: In a clocked block, `x <= y; y <= x;`. What happens?
A: They swap, because every right-hand side is read before any register changes.
From: Lesson 7 · [HDLBits: Alwaysblock2](https://hdlbits.01xz.net/wiki/alwaysblock2)
```

## Read

```resource
title: Edge detection
url: https://hdlbits.01xz.net/wiki/edgedetect
source: HDLBits
time: 10 min
do: Solve it. A press is the one clock where the input changes, not the whole time it's held. Then try **Edgedetect2**.
```

```resource
title: A Guide to Debouncing
url: https://www.ganssle.com/debouncing.htm
source: Jack Ganssle
time: 20 min
do: Read it all. He measured real switches: look at how long they bounced and how much that varied. Then pick a debounce time for SW2.
```

@widget bounce

```resource
title: Debouncer
url: https://www.fpga4fun.com/Debouncer.html
source: Jean Nicolle, fpga4fun
time: 10 min
do: Read it all. It has both of today's ideas, a two-flip-flop synchroniser and a counter-based debouncer, in one small module.
```

```resource
title: Metastability
url: https://en.wikipedia.org/wiki/Metastability_(electronics)
source: Wikipedia
time: 8 min
do: Read the introduction and **Synchronous circuits**. A gate-level simulator only knows 0 and 1, so the simulator can't show you this one. The synchroniser is still required.
```

```resource
title: Some Simple Clock-Domain Crossing Solutions
url: https://zipcpu.com/blog/2017/10/20/cdc.html
source: Dan Gisselquist, ZipCPU
time: 15 min
do: Read up to the end of the two flip-flop synchroniser. A button is a signal from another clock domain, one with no clock at all.
```

## Build

@exercise edge

Run it on the virtual board and press the button ten times. Then do it properly. SW2 is active low, so check which edge counts as a press.

@exercise debounce

```predict
Q: Your debouncer waits 5 ms. A person can press a button about 10 times a second. Is 5 ms too long?
A: No. 10 presses a second is 100 ms per press, so 5 ms is short beside it. Debounce too long and fast presses get lost; too short and bounces get through. Ganssle's measurements are how you choose.
```

```reflect
Every input from outside the chip goes through two flip-flops first. Why two, and why doesn't the simulator need them?
```

```sidequest
heading: More practice
hint: Optional.

title: Edgecapture
link: https://hdlbits.01xz.net/wiki/edgecapture
time: 15 min
why: Catching a falling edge on 32 bits and holding it until reset.

title: How to eliminate button bounces with digital logic
link: https://zipcpu.com/blog/2017/08/04/debouncing.html
time: 25 min
why: A longer look at debouncers, with measurements from a real board.
```
