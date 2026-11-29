---
title: A button you can trust, and what a neuron computes
part: 1
blurb: Synchronising and debouncing SW2, and the arithmetic Countless does for every digit.
---

```recall
Q: What does a reset do to a flip-flop, and when does a synchronous one take effect?
A: Check yourself against [HDLBits: DFF with reset](https://hdlbits.01xz.net/wiki/dff8r).
From: Day 4

Q: In a cocotb test, what does `await` wait for?
A: Check yourself against [cocotb: First Steps](https://docs.cocotb.org/en/stable/first_steps.html).
From: Day 4
```

## Verilog · 30 minutes

```resource
title: Some Simple Clock-Domain Crossing Solutions
url: https://zipcpu.com/blog/2017/10/20/cdc.html
source: Dan Gisselquist, ZipCPU
time: 8 min
do: Why a signal from outside the chip needs two flip-flops before you use it. Icey's UART input will need this on Day 9.
```

```resource
title: Debouncing
url: https://www.fpga4fun.com/Debouncer.html
source: Jean Nicolle, fpga4fun
time: 7 min
do: Why one press looks like many, and one way to fix it.
```

```resource
title: Edge detection
url: https://hdlbits.01xz.net/wiki/edgedetect
source: HDLBits
time: 5 min
do: Solve it. A press is the clock cycle the input changes, not the whole time it's held.
```


**Icey build: a press counter.** Synchronise SW2, debounce it, detect the press edge, and count presses on a 3-bit counter shown on the RGB LED.

**Done when:** ten slow presses and ten fast presses each move the colour exactly ten steps.

## Chip · 30 minutes

```resource
title: But what is a neural network?
url: https://www.youtube.com/watch?v=aircAruvnKk
source: Grant Sanderson, 3Blue1Brown
time: 19 min
do: The same handwritten-digit problem Countless solves, drawn out.
```

```resource
title: Neural Networks and Deep Learning, chapter 1
url: http://neuralnetworksanddeeplearning.com/chap1.html
source: Michael Nielsen
time: 6 min
do: Read **Perceptrons** only. A perceptron with a sign output is exactly a Countless hidden neuron.
```


**On paper:** take a 3×3 "image" of 0s and 1s and nine weights from {−1, 0, +1}. Work out the neuron's sum and its sign by hand. Then count how many adder inputs that neuron would need in hardware.

## What you learned

- A signal from outside goes through two flip-flops before you use it, so a metastable value can't spread into the design.
- A mechanical button bounces, so one press looks like many until it's debounced.
- Edge detection turns "held" into a one-clock pulse that means "just pressed".
- A neuron is a weighted sum followed by a decision. A perceptron with a sign output is exactly a Countless hidden neuron.
- With 0/1 pixels and −1/0/+1 weights there's no multiplying left: +1 adds the pixel, −1 subtracts it, and 0 costs nothing.
