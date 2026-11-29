---
title: Making choices, and a hex display
part: 1
blurb: Multiplexers, if and case, the always block, and the latch that appears when you forget an else.
---

Logic that picks between options: a multiplexer, a 7-segment decoder, and a bug every Verilog writer meets once.

```recall
Q: What does `full_adder fa1(.a(a[1]), .b(b[1]), .cin(c1), .sum(total[1]), .cout(c2));` make?
A: One instance (a copy) of the `full_adder` module called `fa1`, with each port connected by name.
From: Lesson 4 · [HDLBits: Module_name](https://hdlbits.01xz.net/wiki/module_name)
```

## Read

```resource
title: 2-to-1 multiplexer
url: https://hdlbits.01xz.net/wiki/mux2to1v
source: HDLBits
time: 5 min
do: Solve it with the `?:` operator.
```

```resource
title: Always blocks (combinational)
url: https://hdlbits.01xz.net/wiki/alwaysblock1
source: HDLBits
time: 10 min
do: Read all of it. Note which kind of variable can go on the left inside an `always` block, and why the name `reg` is misleading.
```

```resource
title: If statement and If statement latches
url: https://hdlbits.01xz.net/wiki/always_if
source: HDLBits
time: 15 min
do: Solve **Always_if**, then read **Always_if2** slowly. It's about the latch you'll meet in the third build.
```

```resource
title: Case statement
url: https://hdlbits.01xz.net/wiki/always_case
source: HDLBits
time: 10 min
do: Solve it. Then do **Always_nolatches** (a few pages on), which shows the usual way to avoid latches: give every output a default first.
```

```resource
title: Seven-segment display
url: https://en.wikipedia.org/wiki/Seven-segment_display
source: Wikipedia
time: 5 min
do: Look at the segment-naming diagram (a to g) and the hex digit images. You'll draw A, b, C, d, E and F.
```

## Build

On the practice board, `seg[0]` is bar a and `seg[6]` is bar g, and 1 lights a bar.

@exercise pick

@exercise hex7

Run the next one as it is first, and read the warning in the status bar and the Log tab before you change anything.

@exercise latch

@exercise calc

```reflect
Why does leaving one case without an assignment make memory (a latch), when all you wrote was "combinational" logic?
```

```sidequest
heading: More practice
hint: Optional.

title: Mux256to1
link: https://hdlbits.01xz.net/wiki/mux256to1
time: 5 min
why: A 256-input mux in one line, by indexing a vector with a signal.

title: Always_casez
link: https://hdlbits.01xz.net/wiki/always_casez
time: 10 min
why: Priority encoders with don't-care bits.
```
