---
title: Always blocks, and the chip's pins
part: 1
blurb: Choices in hardware, the first test of Icey's header pins, and Countless's pin plan.
---

```recall
Q: What does `[3:0]` mean in `wire [3:0] a;`, and what does `a[0]` pick?
A: Check yourself against [HDLBits: Vectors in more detail](https://hdlbits.01xz.net/wiki/vector1).
From: Day 2

Q: What is a standard cell?
A: Check yourself against [SiliWiz](https://tinytapeout.com/siliwiz/introduction/).
From: Day 2
```

## Verilog · 30 minutes

```resource
title: Always blocks (combinational)
url: https://hdlbits.01xz.net/wiki/alwaysblock1
source: HDLBits
time: 5 min
do: Solve it.
```

```resource
title: If statement
url: https://hdlbits.01xz.net/wiki/always_if
source: HDLBits
time: 5 min
do: Solve it.
```

```resource
title: Case statement
url: https://hdlbits.01xz.net/wiki/always_case
source: HDLBits
time: 6 min
do: Solve it.
```

```resource
title: Avoiding latches
url: https://hdlbits.01xz.net/wiki/always_nolatches
source: HDLBits
time: 6 min
do: Why every output needs a value on every path. A latch on the chip is a bug that simulation may hide.
```


**Icey build: a colour decoder.** Use jumper wires on header pins P1, P2 and P3 as a 3-bit input, each wired to GND (0) or 3V3 (header pin 11, 1). **Never to VBUS (pin 12), which is 5 V and will damage the iCE40.** Write a `case` that maps each of the 8 values to a colour on the RGB LED. The header hasn't been tested on this board yet, so you're also checking that P1–P3 work.

**Done when:** all 8 jumper combinations give the colour your table says.

## Chip · 30 minutes

**Design the interface (10 minutes):** in `docs/spec.md`, make a port table with signal name, direction, width and purpose. Use `clk`, active-high `reset`, `start`, and `pixels[15:0]` as inputs; use `digit[3:0]` and `valid` as outputs. These are logical ports, not package pin numbers.

**Draw a timing sketch:** define which cycle samples the first 16 pixels, how the next three chunks follow, and when the host can start another image. Decide what happens after reset or an unexpected start. You’ll use this sketch to write the controller and tests on Day 13.


## What you learned

- Combinational `always` blocks with `if` and `case` describe choices, and they become multiplexers.
- If an output isn't assigned on every path, synthesis makes a latch, so give every output a default.
- Icey's header pins take 3.3 V at most. Jumper them to GND or 3V3, never to VBUS (5 V).
- A port table defines the interface; a timing sketch defines how the host uses it.
