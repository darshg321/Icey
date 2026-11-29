---
title: Verilog written by your program
part: 2
blurb: Parameters and generate loops, a tiny generated neuron on Icey, and Countless's weights-to-Verilog generator.
---

```recall
Q: What hardware does a `for` loop in an `always` block become?
A: Check yourself against [HDLBits: Population count](https://hdlbits.01xz.net/wiki/popcount255).
From: Day 10

Q: What's your tie-break rule for the argmax?
A: Compare with `docs/spec.md`.
From: Day 10
```

## Verilog · 30 minutes

```resource
title: Verilog Parameters
url: https://www.chipverify.com/verilog/verilog-parameters
source: ChipVerify
time: 6 min
do: Making a module's widths configurable.
```

```resource
title: Verilog generate block
url: https://www.chipverify.com/verilog/verilog-generate-block
source: ChipVerify
time: 8 min
do: `generate` for loops and `genvar`.
```

```resource
title: Generate loops: a 100-bit adder
url: https://hdlbits.01xz.net/wiki/adder100i
source: HDLBits
time: 8 min
do: Solve it with `generate`.
```


**Icey build: a generated neuron.** Write a tiny Python script that takes eight weights from {−1, 0, +1} and writes a Verilog module for one sign neuron over 8 input bits. Icey feeds it a byte from UART and sends the 1-bit answer back. Your test script checks all 256 inputs against the same neuron computed in Python.

**Done when:** 256 out of 256, and changing a weight only means re-running the script.


## Chip · 30 minutes

```resource
title: tiny-asic-1_58bit-matrix-mul
url: https://github.com/rejunity/tiny-asic-1_58bit-matrix-mul
source: rejunity
time: 8 min
do: Read the README. Another ternary design built a different way (weights streamed in, not wired in). Note one thing you'll do differently.
```

**Write `train/gen_verilog.py`:** weights file in, `src/countless_l1.v` out. Each hidden neuron is a sum of the pixels with +1 weights minus the sum of the pixels with −1 weights, then its sign. Zero weights produce nothing. Put a header comment saying the file is generated, and which weights file and script made it.

**Check:** simulate `countless_l1` in Icarus with a small cocotb test that feeds 20 test images and compares all 64 hidden bits with `model.py`.

**Done when:** all 64 hidden bits match on 20 images.

## What you learned

- `parameter`s make a module's widths configurable.
- `generate` loops with a `genvar` build repeated hardware when it's synthesised. Nothing loops while the chip runs.
- A program can write Verilog, so changing a weight means rerunning a script instead of editing by hand.
- Each layer-1 neuron is the sum of its +1 pixels minus the sum of its −1 pixels, then its sign, and zero weights make no hardware.
- rejunity's ternary design streams its weights in, and Countless wires them into the logic instead.
- A generated file should say it's generated, and from which weights file and script.
