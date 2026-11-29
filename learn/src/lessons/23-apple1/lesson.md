---
title: An Apple I, gate for gate
part: 4
blurb: Rebuild the computer that started Apple, from its memory map to its quirks, and run the original 1976 monitor program on it.
---

The Apple I was a 6502, some RAM, a keyboard and display interface, and a 256-byte monitor program. Today you rebuild its architecture on Icey around a proven 6502 core and run Steve Wozniak's monitor, byte for byte.

```recall
Q: What are the four parts of a CPU's datapath in Icey-8?
A: The accumulator, the program counter, the ALU, and the memory, plus the muxes routing data between them.
From: Lesson 22 · [Ben Eater: CPU control logic](https://eater.net/8bit/control)
```

## Read

```resource
title: Apple I
url: https://en.wikipedia.org/wiki/Apple_I
source: Wikipedia
time: 10 min
do: Read **History** and **Hardware**, including **Memory map** and **Video and Input**. What was on the board, and what you had to supply yourself.
```

```resource
title: Apple 1 Block Diagram
url: https://www.sbprojects.net/projects/apple1/a1block.php
source: San Bergmans, SB-Projects
time: 15 min
do: Read it all, then **The Video Terminal** (linked from it). This is the hardware you're replacing: the PIA, the address decoding, and the terminal on the serial port.
```

```resource
title: The Woz Monitor
url: https://www.sbprojects.net/projects/apple1/wozmon.php
source: San Bergmans, SB-Projects
time: 20 min
do: Read **Using The Woz Monitor** and **The Woz Monitor In More Detail**. Find the loop that waits for a key, and the routine that waits for the display.
```

```resource
title: Apple-1 Operation Manual (1976)
url: https://archive.org/details/Apple-1_Operation_Manual_1976_Apple_a
source: Apple Computer, via the Internet Archive
time: 20 min
do: Read the monitor section. The **6502 Hex Monitor Listing** at the back is the 256 bytes you'll load into your ROM. The first program in the manual is the one to try first.
```

```resource
title: verilog-6502
url: https://github.com/Arlet/verilog-6502
source: Arlet Ottens
time: 5 min
do: Read the README. The core expects `DI` on the clock *after* the address, like a block RAM. That's the detail your read mux depends on.
```

```resource
title: 6502 Instruction Set
url: https://www.masswerk.at/6502/6502_instruction_set.html
source: Norbert Landsteiner, mass:werk
time: reference
do: Keep it open. You'll need it to hand-assemble a program into the monitor.
```

## This build

| address | Apple I | here |
|---|---|---|
| `$0000`– | 4 KB RAM | 8 KB of block RAM, `$0000`–`$1FFF` |
| `$D010`–`$D013` | 6821 PIA: keyboard and display | a `pia` module, wired to the serial port |
| `$FF00`–`$FFFF` | 256-byte ROM | 256 bytes of block RAM, filled at build time |

The PIA registers, as the Woz Monitor uses them:

| address | name | read | write |
|---|---|---|---|
| `$D010` | KBD | the key, bit 7 set; reading clears "key waiting" | |
| `$D011` | KBDCR | bit 7: a key is waiting | control |
| `$D012` | DSP | bit 7: display busy | a character |
| `$D013` | DSPCR | | control |

On a real 6821, control-register bit 2 chooses between the data register and a hidden direction register. The monitor's first write to `DSP` is `$7F`, which sets the direction register and prints nothing. Your PIA must do the same: send a `DSP` write to the display only once `DSPCR` bit 2 is set.

The system runs at 12 MHz. Drive the core's `RDY` high on one clock in twelve, so the 6502 runs at the original 1 MHz.

## Build

@exercise decode

@exercise pia

```predict
Q: The CPU reads from ROM at `$FF00`, then from RAM at `$0010` on the next cycle. The data for the ROM read arrives one clock later. Which address should your data mux look at to choose between ROM and RAM?
A: The one from the clock before, so register the select signals. Using the current address gives the CPU the right data from the wrong chip.
```

The starter gives you the PIA, the UART modules and a `display` and `keyboard` that behave like the original terminal. Wire up the rest: reset (at power-up, and while SW2 is held), the clock enable, the core, decoder, RAM, ROM and the delayed read mux. The tests load their own small 6502 programs into your ROM.

@exercise apple1

## Load the Woz Monitor

Paste the hex listing from the manual here (the first line is `FF00: D8 58 A0 7F 8C 12 D0 A9`), or choose a `wozmon.bin`, to get an `initial` block for your ROM:

@widget romtool {"name":"rom","size":256}

Put it in your `rom`, press Run, and you should get the monitor's `\` prompt. Try the manual's first program, and use SW2 as RESET.

On the board: build for Icey, load it, and open the serial terminal at 115200. In the browser the 6502 runs as fast as the simulator allows. On the board it runs at 1 MHz.

```sidequest
heading: Taking it further
hint: Optional, and big.

title: Integer BASIC
link: https://www.sbprojects.net/projects/apple1/a1basic.php
time: an evening
why: Woz's BASIC was a 4 KB ROM at `$E000`. Add a fourth region to your decoder, load it the same way, and type `E000R`.

title: The real display, on VGA
link: https://www.sbprojects.net/projects/apple1/terminal.php
time: a weekend
why: 40 × 24 upper-case characters: a character RAM, a font ROM and two counters, using lessons 17 and 18.
```
