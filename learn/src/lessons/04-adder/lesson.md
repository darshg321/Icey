---
title: Teaching gates to count
part: 1
blurb: An adder from gates, then a bigger one from copies of the first. Modules inside modules, and what + really costs.
---

You'll build a one-bit full adder, chain four of them into a 4-bit adder, and then compare that with what `+` gives you.

```recall
Q: How do you join two 4-bit signals `hi` and `lo` into one 8-bit signal?
A: `{hi, lo}`. The first one listed becomes the most significant bits.
From: Lesson 3 · [HDLBits: Vector3](https://hdlbits.01xz.net/wiki/vector3)

Q: What does `^sw` give for an 8-bit `sw`?
A: 1 if an odd number of bits are 1 (parity).
From: Lesson 3 · [HDLBits: Reduction](https://hdlbits.01xz.net/wiki/reduction)
```

## Read

```resource
title: Half adder and Full adder
url: https://hdlbits.01xz.net/wiki/hadd
source: HDLBits
time: 10 min
do: Solve **Hadd**, then **Fadd** (Next at the top).
```

```resource
title: Adder (electronics)
url: https://en.wikipedia.org/wiki/Adder_(electronics)
source: Wikipedia
time: 10 min
do: Read **Half adder**, **Full adder** and **Ripple-carry adder**. Look at the full adder's truth table until the carry-out expression makes sense.
```

```resource
title: Modules
url: https://hdlbits.01xz.net/wiki/module
source: HDLBits
time: 15 min
do: Read all of it: instances, and connecting ports by position and by name. Then solve **Module**, **Module_pos** and **Module_name**.
```

```resource
title: Adder3
url: https://hdlbits.01xz.net/wiki/adder3
source: HDLBits
time: 10 min
do: Solve it. It's the second build below in a different shape.
```

## Build

@exercise full-adder

@exercise ripple

```predict
Q: Build the ripple adder above and the `+` version below, then compare the cell counts in the Gates tab or with **build for Icey**. Which do you think will be smaller on the iCE40?
A: The `+` version. Yosys maps `+` onto the iCE40's dedicated carry chain (`SB_CARRY`), which your hand-built gates don't use. You'll see the carry chain in lesson 11.
```

@exercise plus

```sidequest
heading: More practice
hint: Optional.

title: Module_fadd
link: https://hdlbits.01xz.net/wiki/module_fadd
time: 15 min
why: A 32-bit adder made from instances of a 16-bit one.

title: Signed overflow
link: https://hdlbits.01xz.net/wiki/exams/ece241_2014_q1c
time: 15 min
why: Two's complement, and how to tell when an 8-bit signed add went wrong.
```
