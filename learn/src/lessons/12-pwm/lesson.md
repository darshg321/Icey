---
title: A breathing light, in Icestudio
part: 2
blurb: Dimming an LED that can only be on or off, gamma, Icey's RGB LED, and building a design out of blocks in Icestudio.
---

An LED pin is either on or off, but switch it fast enough and your eye sees brightness. Today you dim an LED, make Icey's RGB LED breathe, build a mood lamp, and then rebuild it as a block diagram in Icestudio.

```recall
Q: Why can any function of four inputs fit in one iCE40 logic cell?
A: A logic cell has a 4-input LUT, which is a 16-entry truth table, and 4 inputs have only 16 combinations.
From: Lesson 11 · [IceStorm: LOGIC Tile](https://prjicestorm.readthedocs.io/en/latest/logic_tile.html)
```

## Read

```resource
title: Pulse Width Modulation
url: https://learn.sparkfun.com/tutorials/pulse-width-modulation/all
source: SparkFun
time: 8 min
do: Read **Duty Cycle** and **Examples**. PWM in one sentence: on for some fraction of every period.
```

```resource
title: PWM, sigma-delta and one-bit DAC
url: https://www.fpga4fun.com/PWM_DAC.html
source: Jean Nicolle, fpga4fun
time: 10 min
do: Read the PWM part. The whole PWM generator is a counter and one comparison.
```

```resource
title: LED Tricks: Gamma Correction
url: https://learn.adafruit.com/led-tricks-gamma-correction/the-issue
source: Phillip Burgess, Adafruit
time: 10 min
do: Read **The Issue** and **The Quick Fix**. Why a linear ramp looks wrong to your eye. Squaring the level is a cheap approximation of their table.
```

## On Icey

The RGB LED is common-anode on 5 V, with its three cathodes on the iCE40's LED driver pins. **0 lights a colour.** The colour order is not what you'd guess: `RGB0` is red, `RGB1` is **blue**, `RGB2` is **green**. A plain output pin works, which is what the exercises use. The chip also has a current-limited driver, `SB_RGBA_DRV`, which you can try on the board:

```resource
title: iCE40 LED Driver User Guide
url: https://www.latticesemi.com/view_document?document_id=50668
source: Lattice Semiconductor
time: 10 min
do: Optional. Read the overview and the `SB_RGBA_DRV` ports and parameters. The same block appears in the Technology Library, section 7.4.3.
```

## Build

@exercise pwm

```predict
Q: Your PWM counter is 8 bits, at 12 MHz. How many times a second does the LED switch on and off? Will you see flicker?
A: 12,000,000 / 256 ≈ 47,000 times a second. That's far above the roughly 100 Hz where flicker becomes visible.
```

@exercise breathe

@exercise mood

On the real board, **build for Icey** and load it. Check the colours come in the right order.

## Now in Icestudio

Icestudio is a graphical front end to the same tools. You draw blocks and wires, and each block can hold Verilog. The Icey repository has a fork with an Icey board. It needs Node.js 24 or newer, and the first `npm install` is a few hundred MB:

```sh
cd firmware/icestudio
npm install
npm start
```

Choose **Select → Board → UP5K → Icey**, open `firmware/examples/icestudio/blink.ice`, and press **Upload** to check it works. Then read:

```resource
title: Icestudio User Guide
url: https://icestudio.readthedocs.io/en/latest/source/userguide.html
source: FPGAwars
time: 15 min
do: Read **Blocks menu** and **Design**. Then, on the [Blocks](https://icestudio.readthedocs.io/en/latest/source/blocks.html) page, read **Input block**, **Output block** and **Code block**.
```

Rebuild the mood lamp there as three code blocks: a clock block (copy it from `blink.ice`, since Icey has no board clock), a debouncer, and the lamp, wired to an Input block on `BTN` and three Output blocks on `RGB0`, `RGB1`, `RGB2`. Upload it.

```reflect
What's better about the block diagram than the text, and what's worse?
```
