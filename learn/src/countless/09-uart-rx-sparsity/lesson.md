---
title: Receiving bytes, and a network that fits
part: 2
blurb: Bytes into Icey, and the second checkpoint: a sparse ternary network to take into layout.
---

```recall
Q: What does a UART line look like when idle, and which bit goes first?
A: Check yourself against [fpga4fun: Serial interface](https://www.fpga4fun.com/SerialInterface.html).
From: Day 8

Q: What does the straight-through estimator do?
A: Check yourself against [Bengio et al.](https://arxiv.org/abs/1308.3432).
From: Day 8
```
**Checkpoint: a sparse ternary network with recorded accuracy and nonzero count.**

## Verilog · 30 minutes

```resource
title: RS-232 receiver
url: https://www.fpga4fun.com/SerialInterface4.html
source: Jean Nicolle, fpga4fun
time: 8 min
do: How oversampling finds the middle of each bit.
```

```resource
title: short introduction
url: https://pyserial.readthedocs.io/en/latest/shortintro.html
source: pySerial
time: 5 min
do: Opening a port and reading and writing bytes from Python. Every Countless test on Icey goes through this.
```


**Icey build: echo plus one.** Receive a byte on `RX` (synchronised, Day 5) and send back the byte plus one. Write a Python script that sends all 256 values and checks every reply.

**Done when:** 256 out of 256 replies are right, three runs in a row.

## Chip · 30 minutes

```resource
title: Binarized Neural Networks
url: https://arxiv.org/abs/1602.02830
source: Hubara, Courbariaux et al.
time: 10 min
do: Section 1: sign activations and how they train. Countless's hidden layer outputs just the sign of each sum.
```

```resource
title: confusion_matrix
url: https://scikit-learn.org/stable/modules/generated/sklearn.metrics.confusion_matrix.html
source: scikit-learn
time: 4 min
do: Which digits get mistaken for which.
```


**Train:** make the hidden layer output its sign (±1), then try a few zero thresholds and record accuracy versus nonzero count. Use about 950 nonzero weights as a starting point, not a guaranteed area limit. Save the trained weights to a plain file (one integer per weight) that you'll feed to the generator. Print the confusion table and add it and the accuracy to `docs/results.md`.

**Done when:** a weights file exists, with its accuracy and nonzero count recorded. Compare with your Day 7 guess.

## What you learned

- A UART receiver synchronises `RX`, oversamples it, and reads each bit in the middle.
- pySerial opens a port and sends and reads bytes, and every test on Icey goes through it.
- Sign activations (±1 hidden outputs) train the same way as binarized networks.
- Nonzero count is a rough proxy for cost. Use synthesis and layout on Day 15 to see what actually fits.
- A confusion table shows which digits get mistaken for which.
