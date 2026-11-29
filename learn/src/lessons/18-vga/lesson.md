---
title: Racing the beam
part: 3
blurb: Driving a VGA monitor from logic, pixel by pixel, with no framebuffer and no processor. Sync timing, a PLL, and a bouncing square.
---

Icey has a VGA connector. Today you generate the timing a monitor needs, draw colour bars, and make a square bounce around the screen. Each pixel is computed while the beam is drawing it, with no memory holding the picture.

```recall
Q: Why must a block RAM's read be inside a clocked block?
A: Block RAM has a registered read port: the data arrives on the clock after the address. An asynchronous read can only be built from flip-flops and logic.
From: Lesson 17 · [Yosys: Memory handling](https://yosyshq.readthedocs.io/projects/yosys/en/latest/using_yosys/synthesis/memory.html)
```

## Read

```resource
title: Beginning FPGA Graphics
url: https://projectf.io/posts/fpga-graphics/
source: Will Green, Project F
time: 30 min
do: Read **Space and Time**, **Display Timings**, **Driving a Display**, **Pixel Clock** and **Display Signals**, then **Drawing Graphics** up to **12-bit Colour**. Their `sx` and `sy` are this lesson's `h` and `v`. Skip the board-specific parts.
```

@widget vgatiming

```resource
title: Racing the Beam
url: https://projectf.io/posts/racing-the-beam/
source: Will Green, Project F
time: 20 min
do: Read **Five Effects**, then **Raster Bars** and **Bounce**. Bounce is the second build, done their way.
```

```resource
title: iCE40 sysCLOCK PLL Design and User Guide
url: https://www.latticesemi.com/view_document?document_id=47778
source: Lattice Semiconductor
time: 10 min
do: Skim the overview and the `SB_PLL40_CORE` ports. The divider values below come from `icepll`, which does the arithmetic in this guide for you.
```

## On Icey

- **Colour:** `VGA_R[2:0]` and `VGA_G[2:0]` are 3 bits each, `VGA_B[1:0]` is 2: 256 colours from a resistor DAC. Sync outputs are `HSYNC` and `VSYNC`.
- **Pixel clock:** **build for Icey** in this lesson wraps your design in a PLL that makes 25.125 MHz from the 48 MHz oscillator (`icepll -i 48 -o 25.175` gives these settings). That's 0.2% off the standard 25.175 MHz, and it works on a VGA monitor. The clock block in `firmware/examples/icestudio/vga_demo.ice` shows the code.
- **VGA-to-HDMI adapters** can't lock onto that oscillator-based clock and show black. With an adapter, use the FTDI-clocked builds in `firmware/` (`./firmware/life-demo.sh --patterns`). The README's **What doesn't work** table explains why.

```predict
Q: hsync is low during the sync part of each line. From Project F's timing table, which values of `h` is that?
A: 640 + 16 = 656 up to 656 + 96 − 1 = 751. vsync is low for `v` = 490 and 491. Both are active low.
```

## Build

Write the two counters and the sync signals yourself from the timing table. Register all the outputs, so sync and colour change on the same clock edge with no glitches. The monitor needs a full frame (420,000 clocks) before it shows anything, so give the virtual monitor a few seconds.

@exercise vga-timing

@exercise bounce

On a real monitor: build for Icey, load it, and plug in a VGA cable.

```reflect
Everything outside the visible 640 × 480 must be black. Why does the monitor care?
```

```sidequest
heading: More practice
hint: Optional.

title: FPGA Pong
link: https://projectf.io/posts/fpga-pong/
time: 60 min
why: The bouncing square, plus paddles and SW2 as a controller.

title: VGA Playground
link: https://vga-playground.com/
time: 15 min
why: Tiny Tapeout's in-browser VGA simulator. Paste in your design and see it straight away.
```
