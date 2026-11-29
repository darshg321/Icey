---
title: Gates, and a burglar alarm
part: 1
blurb: AND, OR, XOR and NOT, internal wires, and turning a sentence into logic.
---

Today you turn plain-English rules into gates: an alarm, a two-way light switch, and a majority vote.

```recall
Q: SW2 reads 0 while pressed. What's the name for a signal like that, and why is the button wired that way?
A: Active low. A pull-up resistor holds the pin at 1, and the button connects it to ground.
From: Lesson 1 · [SparkFun: Pull-up resistors](https://learn.sparkfun.com/tutorials/pull-up-resistors/all)
```

## Read

```resource
title: AND gate
url: https://hdlbits.01xz.net/wiki/andgate
source: HDLBits
time: 5 min
do: Solve it. Read the note on bitwise (`&`) versus logical (`&&`) operators closely.
```

```resource
title: NOR gate
url: https://hdlbits.01xz.net/wiki/norgate
source: HDLBits
time: 3 min
do: Solve it.
```

```resource
title: XNOR gate
url: https://hdlbits.01xz.net/wiki/xnorgate
source: HDLBits
time: 3 min
do: Solve it. Watch out for the operator that looks right but isn't.
```

```resource
title: Declaring wires
url: https://hdlbits.01xz.net/wiki/wire_decl
source: HDLBits
time: 8 min
do: Read all of it, then solve it. Internal `wire`s are how you name the pieces of a bigger expression.
```

```resource
title: Truth tables
url: https://hdlbits.01xz.net/wiki/truthtable1
source: HDLBits
time: 10 min
do: Solve it. It shows how to go from a table of 1s and 0s to an expression, which is today's whole skill.
```

@widget gate-play

## Build

The switches, extra LEDs and 7-segment displays in Part 1 are on a practice board in the browser, not on Icey. Icey has one button and two LEDs you can use, so the bigger I/O stays virtual until later lessons.

@exercise alarm

For the next two, write out the truth table before you write any Verilog.

@exercise stairs

@exercise majority

```predict
Q: Spacecraft sometimes build three copies of a circuit and feed their outputs through the majority function you just wrote. What does that protect against?
A: One copy giving a wrong answer, from a radiation-flipped bit for example. The other two outvote it. It's called triple modular redundancy.
```

```sidequest
heading: More practice
hint: Optional. More of HDLBits' "Basics" and "Vectors" sections.

title: 7458 chip
link: https://hdlbits.01xz.net/wiki/7458
time: 15 min
why: A real 1970s logic chip in Verilog: several gates, internal wires, four outputs.

title: Kmap1
link: https://hdlbits.01xz.net/wiki/kmap1
time: 10 min
why: Karnaugh maps, a quick way to simplify a truth table by hand.
```
