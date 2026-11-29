---
title: Counting ones, and a model that matches the chip
part: 2
blurb: Reduction and popcount on Icey, and the integer-only Python model every test compares against.
---

```recall
Q: Why does the receiver sample in the middle of a bit?
A: Check yourself against [fpga4fun: RS-232 receiver](https://www.fpga4fun.com/SerialInterface4.html).
From: Day 9

Q: How many nonzero weights does your network have, and what's its accuracy?
A: Compare with `docs/results.md`.
From: Day 9
```

## Verilog · 30 minutes

```resource
title: Reduction operators
url: https://hdlbits.01xz.net/wiki/reduction
source: HDLBits
time: 4 min
do: Solve it.
```

```resource
title: Population count (3-bit)
url: https://hdlbits.01xz.net/wiki/popcount3
source: HDLBits
time: 4 min
do: Solve it.
```

```resource
title: Population count (255-bit)
url: https://hdlbits.01xz.net/wiki/popcount255
source: HDLBits
time: 8 min
do: Solve it with a `for` loop inside an `always` block. Then think about what hardware the loop became.
```


**Icey build: popcount over UART.** Icey receives a byte and replies with how many 1s it has. Your Python script checks all 256.

**Done when:** 256 out of 256.

## Chip · 30 minutes

```resource
title: FINN, section 3
url: https://arxiv.org/abs/1612.07119
source: Umuroglu et al.
time: 8 min
do: How binarized dot products turn into popcounts on an FPGA. Compare with your Countless layer 2.
```

**Write `train/model.py`:** Countless's forward pass using only integers, with no floats and no PyTorch. It reads the weights file, takes 64 bits, and returns the digit. Write down every rule the hardware must copy exactly:

- the sign of a hidden sum that's exactly 0
- which digit wins when two scores tie in the argmax
- the bit order of pixels in the 8 input bytes

Put the rules in `docs/spec.md`.

**Check:** run it on your whole test set. Its accuracy must equal what training reported for the ternary network. If it doesn't, a rule differs between them, so find it.

**Done when:** the integer model's accuracy matches the training script's exactly.

## What you learned

- Reduction operators (`&`, `|`, `^`) fold a whole vector into one bit.
- A `for` loop in an `always` block doesn't run. It unrolls into hardware, and a popcount becomes an adder tree.
- With ±1 inputs and ±1 weights, a dot product becomes a count of agreements, which is how FINN uses popcounts.
- `train/model.py` is an integer-only copy of the network, and every hardware test compares against it.
- The hardware has to copy three rules exactly: the sign of a sum of 0, how argmax ties break, and the pixel bit order.
- If the integer model's accuracy differs from training's, one of those rules differs between them.
