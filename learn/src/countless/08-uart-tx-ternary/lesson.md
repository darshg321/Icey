---
title: Sending bytes, and weights of −1, 0, +1
part: 2
blurb: A UART transmitter from Icey to your laptop, and training that ends in ternary weights.
---

```recall
Q: How many bits does a sum of 64 inputs, each −1, 0 or +1, need?
A: Your Day 7 working. Check against [Project F: Numbers in Verilog](https://projectf.io/posts/numbers-in-verilog/).
From: Day 7

Q: What's your float baseline accuracy?
A: Compare with `docs/results.md`.
From: Day 7
```

## Verilog · 30 minutes

```resource
title: Serial interface
url: https://www.fpga4fun.com/SerialInterface.html
source: Jean Nicolle, fpga4fun
time: 5 min
do: How RS-232/UART framing works: idle high, start bit, 8 data bits LSB first, stop bit.
```

```resource
title: RS-232 transmitter
url: https://www.fpga4fun.com/SerialInterface3.html
source: Jean Nicolle, fpga4fun
time: 8 min
do: Building the transmitter and its baud tick.
```


**Icey build: Icey says hello.** Write a UART transmitter at 115200 baud from the 48 MHz clock, working out the divider by hand. Send a short message once a second on `TX`, and read it on your laptop (`screen /dev/ttyUSB1 115200` or similar).

**Done when:** the message arrives clean, with no garbage characters, for a minute.

## Chip · 30 minutes

```resource
title: Ternary Weight Networks
url: https://arxiv.org/abs/1605.04711
source: Li & Liu
time: 12 min
do: Section 2: how weights get pushed to −1, 0, +1 with a threshold. The threshold sets how many weights become 0, which sets Countless's area.
```

```resource
title: Estimating or Propagating Gradients Through Stochastic Neurons
url: https://arxiv.org/abs/1308.3432
source: Bengio, Léonard & Courville
time: 6 min
do: Read the abstract and find the straight-through estimator: how you train through a rounding step that has no gradient.
```


**Write:** the ternary version of your training script. Keep float weights for training, ternarise them on the forward pass, and pass gradients straight through. Print the share of zeros and the test accuracy each epoch.

**Done when:** training runs and the zero share and accuracy are both printed.

## What you learned

- A UART line idles high, and each byte is a start bit, 8 data bits LSB first, then a stop bit.
- The baud divider is the clock over the baud rate: 48 MHz ÷ 115200 is about 417 clocks a bit.
- Ternary weight networks push weights to −1, 0 or +1 with a threshold, and the threshold decides how many become 0.
- The straight-through estimator trains through rounding: round on the forward pass, and let the gradient through unchanged on the backward pass.
- The share of zero weights sets the chip's area, so accuracy and area trade against each other.
