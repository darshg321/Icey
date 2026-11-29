---
title: Adders, and the digits
part: 1
blurb: Adders from gates and modules, one on Icey's pins, and the dataset loaded by your own code.
---

```recall
Q: Why does SW2 go through two flip-flops before your logic uses it?
A: Check yourself against [ZipCPU: CDC](https://zipcpu.com/blog/2017/10/20/cdc.html).
From: Day 5

Q: What does a sign neuron output when its sum is exactly 0? Did you decide?
A: Your Day 5 paper working. If you didn't decide, add it to `docs/spec.md` now.
From: Day 5
```

## Verilog · 30 minutes

```resource
title: Full adder
url: https://hdlbits.01xz.net/wiki/fadd
source: HDLBits
time: 4 min
do: Solve it. This is the `addf` cell you found on Day 2.
```

```resource
title: Adder module
url: https://hdlbits.01xz.net/wiki/module_add
source: HDLBits
time: 7 min
do: Solve it.
```

```resource
title: Adder-subtractor
url: https://hdlbits.01xz.net/wiki/module_addsub
source: HDLBits
time: 6 min
do: Solve it. A −1 weight is a subtraction. Notice how little extra it costs.
```


**Icey build: an adder on the header.** Take two 3-bit numbers from P1–P6 (jumpers to GND or 3V3 as on Day 3). Show their 4-bit sum on LED1 and the RGB LED, with LED1 as the carry. Use a full-adder module you wrote, instantiated three times.

**Done when:** 3 + 5, 7 + 7 and 0 + 0 all show what you worked out first.

## Chip · 30 minutes

```resource
title: load_digits
url: https://scikit-learn.org/stable/modules/generated/sklearn.datasets.load_digits.html
source: scikit-learn
time: 5 min
do: The 8×8 handwritten digits Countless was sized on: 1,797 images, values 0–16.
```

```resource
title: Optical Recognition of Handwritten Digits
url: https://archive.ics.uci.edu/dataset/80/optical+recognition+of+handwritten+digits
source: Alpaydin & Kaynak, UCI
time: 5 min
do: Where the dataset came from and how the 8×8 images were made. Your Icey and page demos must prepare images the same way.
```

```resource
title: Learn the Basics: Tensors
url: https://pytorch.org/tutorials/beginner/basics/tensorqs_tutorial.html
source: PyTorch
time: 8 min
do: Enough to hold the dataset as tensors.
```


**Write (in `train/` in the countless repo):** a script that loads the digits, thresholds them to black and white (pick the threshold and say why in `docs/spec.md`), splits off a fixed test set with a fixed seed, and prints three digits as ASCII art.

**Done when:** the ASCII digits are readable, and the same seed always gives the same split.

## What you learned

- A full adder adds three bits into a sum and a carry, and chaining full adders makes a ripple-carry adder.
- Instantiating your own modules is how bigger hardware is built out of smaller pieces.
- Subtraction is adding the inverted input with a carry-in of 1, so a −1 weight costs very little more than a +1.
- The scikit-learn digits are 1,797 8×8 images with values 0–16, and every demo has to prepare images the same way.
- A fixed threshold to black and white and a split with a fixed seed make the data pipeline repeatable.
