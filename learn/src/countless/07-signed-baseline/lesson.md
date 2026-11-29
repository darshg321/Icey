---
title: Signed numbers, and a float baseline
part: 1
blurb: Two's complement on Icey, and the first checkpoint: a trained network to beat.
---

```recall
Q: How does an adder-subtractor turn A + B into A − B?
A: Check yourself against [HDLBits: Adder-subtractor](https://hdlbits.01xz.net/wiki/module_addsub).
From: Day 6

Q: What seed and split does your training script use?
A: Compare with your `train/` script.
From: Day 6
```
**Checkpoint: a float network trained on your own pipeline.**

## Verilog · 30 minutes

```resource
title: Numbers in Verilog
url: https://projectf.io/posts/numbers-in-verilog/
source: Will Green, Project F
time: 12 min
do: Signed vs unsigned, sign extension, and what `$signed` really changes. Neuron sums are signed.
```

```resource
title: Signed addition overflow
url: https://hdlbits.01xz.net/wiki/exams/ece241_2014_q1c
source: HDLBits
time: 6 min
do: Solve it. Then work out the widest a layer-1 sum can get with 64 inputs, and how many bits that needs.
```


**Icey build: signed numbers on the header.** Change the Day 6 adder so the inputs are signed 3-bit numbers (−4 to +3). LED1 lights on overflow and the RGB LED shows the 3-bit result.

**Done when:** 3 + 1 lights the overflow LED and −1 + −1 doesn't.

## Chip · 30 minutes

```resource
title: Learn the Basics: Build the Neural Network
url: https://pytorch.org/tutorials/beginner/basics/buildmodel_tutorial.html
source: PyTorch
time: 8 min
do: `nn.Module`, `nn.Linear`.
```

```resource
title: Learn the Basics: Optimizing Model Parameters
url: https://pytorch.org/tutorials/beginner/basics/optimization_tutorial.html
source: PyTorch
time: 10 min
do: The training loop: loss, optimiser, epochs.
```


**Train:** a normal float 64 → 64 → 10 network on your black-and-white digits. Record its test accuracy in `docs/results.md`. That's the ceiling a ternary chip version chases. Write down what you expect before you train, then see if it agrees.

**Done when:** you have one accuracy number you can reproduce by running one command.

## What you learned

- Verilog numbers are unsigned unless declared `signed`, and sign extension and `$signed` decide how the bits are read.
- Signed overflow is when adding two numbers with the same sign gives a result with the other sign.
- A sum of 64 inputs that are each −1, 0 or +1 runs from −64 to +64, so it needs 8 signed bits.
- In PyTorch a network is an `nn.Module` made of `nn.Linear` layers, trained by a loop of loss, backward pass and optimiser step.
- The float 64 → 64 → 10 network's accuracy, written in `docs/results.md`, is the ceiling the ternary version chases.
