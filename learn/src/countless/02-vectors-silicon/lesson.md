---
title: Vectors, and what a gate is made of
part: 1
blurb: Buses of wires, the RGB LED as a 3-bit number, and the transistors under a standard cell.
---

```recall
Q: What does `assign` describe?
A: Check yourself against [HDLBits: Simple wire](https://hdlbits.01xz.net/wiki/wire).
From: Day 1

Q: Why did the button need inverting on Icey?
A: Check the SW2 comment in `firmware/icey.pcf`.
From: Day 1
```

## Verilog · 30 minutes

```resource
title: Vectors
url: https://hdlbits.01xz.net/wiki/vector0
source: HDLBits
time: 5 min
do: Solve it.
```

```resource
title: Vectors in more detail
url: https://hdlbits.01xz.net/wiki/vector1
source: HDLBits
time: 6 min
do: Pay attention to declaration order (`[7:0]` vs `[0:7]`). Your pixel order on the chip will depend on it.
```

```resource
title: Vector part select
url: https://hdlbits.01xz.net/wiki/vector2
source: HDLBits
time: 5 min
do: Solve it.
```

```resource
title: Vector concatenation
url: https://hdlbits.01xz.net/wiki/vector3
source: HDLBits
time: 5 min
do: Solve it. Concatenation is how 16 pins become one 16-bit chunk of an image.
```


**Icey build: a colour as a number.** Treat the three RGB pins as one 3-bit vector `rgb[2:0]`. Check `icey.pcf` to see which pin is red and that they're active low. Show one colour while SW2 is up and a different one while it's held, using a concatenation on the left of `assign`.

**Done when:** you can predict, before loading, the colour you'll see for a value you pick.

## Chip · 30 minutes

```resource
title: Introduction to SiliWiz
url: https://tinytapeout.com/siliwiz/introduction/
source: Tiny Tapeout
time: 15 min
do: Work through the first lessons in the browser, up to building an inverter from two transistors. Every gate Countless uses is built like this.
```

```resource
title: GF180MCU standard cells (7-track)
url: https://gf180mcu-pdk.readthedocs.io/en/latest/digital/standard_cells/gf180mcu_fd_sc_mcu7t5v0/index.html
source: GlobalFoundries / Google open PDK
time: 8 min
do: Skim the list of cells. Find a full adder (`addf`) and open its page. Your network will be built mostly from these.
```


**Write (7 minutes):** start `docs/spec.md` in the countless repo, in your own words. In one paragraph, say what Countless does, and list the numbers you're aiming for: 64 → 64 → 10, ternary weights, black-and-white pixels, and a 16-bit input bus. This file grows into the write-up.

## What you learned

- A vector is a bundle of wires, and `[7:0]` vs `[0:7]` decides which end is bit 0.
- Part selects pick bits out of a vector, and `{}` concatenation joins wires into one, on either side of `assign`.
- The RGB LED is three active-low pins, so a colour is just a 3-bit number.
- Every gate on the chip is a standard cell built from transistors, like the two-transistor inverter in SiliWiz.
- The GF180 cell library has a full adder (`addf`), and most of the network will be built from it.
- `docs/spec.md` holds the targets: 64 → 64 → 10, ternary weights, black-and-white pixels and 16 pixels per clock.
