---
title: Icey says hello
part: 3
blurb: A serial transmitter from scratch, so your designs can talk back. Baud rates, framing, and a message ROM.
---

A UART sends bytes one bit at a time down a single wire. Today you write a transmitter and make Icey print a message on your computer once a second. You'll reuse this transmitter in nearly every project after this.

```recall
Q: What makes a testbench "self-checking"?
A: It works out the expected answer itself, compares it with the design's output, and reports mismatches. You don't have to read waveforms.
From: Lesson 14 · [HDLBits: Tb/tff](https://hdlbits.01xz.net/wiki/tb/tff)
```

## Read

```resource
title: Serial Communication
url: https://learn.sparkfun.com/tutorials/serial-communication/all
source: SparkFun
time: 15 min
do: Read **Rules of Serial** (baud rate, framing, start and stop bits) and **Wiring and Hardware**. Skip the rest.
```

@widget uartframe

```resource
title: Serial interface (RS-232)
url: https://www.fpga4fun.com/SerialInterface1.html
source: Jean Nicolle, fpga4fun
time: 20 min
do: Read part 1 (how it works), part 2 (baud generator) and part 3 (transmitter). Use **Next** at the bottom of each page. Their design and yours will look different, and that's fine.
```

```resource
title: Serial receiver FSM
url: https://hdlbits.01xz.net/wiki/fsm_serial
source: HDLBits
time: 15 min
do: Solve it. It's the receiving side of the same frame. Doing it now makes the transmitter easier to reason about, and lesson 16's receiver too.
```

## On Icey

- `TX` (pin 47) goes to the FT2232H's second channel, which your computer sees as a serial port, usually `/dev/ttyUSB1`. `RX` is pin 46.
- At 12 MHz, `CLKS_PER_BIT = 104` gives 115,385 baud, 0.2% off 115,200. A UART tolerates a few percent of error between the two ends, and the internal oscillator is ±10%. It has worked at 115,200 on every board so far, but this is where its accuracy matters.

```predict
Q: How many clocks does one byte take at `CLKS_PER_BIT = 104`, counting start and stop bits?
A: 10 bits × 104 = 1,040 clocks, about 87 µs at 12 MHz.
```

## Build

@exercise uart-tx

@exercise hello

## On the board

Build for Icey, load it, then open the port:

```sh
~/.local/share/icey/venv/bin/pyserial-miniterm /dev/ttyUSB1 115200
```

Ctrl+] quits. If you can't open the port, add yourself to `dialout` (`sudo usermod -aG dialout $USER`, then log out and in). In Chrome or Edge you can use the terminal on this page instead: **connect a real Icey** in the board panel.

```reflect
Why does the line sit at 1 when nothing is being sent, and why does every byte start with a 0?
```
