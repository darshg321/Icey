---
title: Talking to other chips
part: 4
blurb: SPI, the bus that connects Icey's FPGA to its flash, its SD card and its USB host chip. Read the flash's ID from your own logic.
---

SPI is how most chips talk to each other on a board: a clock, a wire each way, and a chip select. Today you write an SPI controller and ask Icey's flash chip for its ID.

```recall
Q: What does a `generate for` loop make?
A: Copies of hardware, one per iteration, all working at the same time. Nothing loops at run time.
From: Lesson 20 · [ChipVerify: generate](https://chipverify.com/verilog/verilog-generate-block)
```

## Read

```resource
title: Serial Peripheral Interface (SPI)
url: https://learn.sparkfun.com/tutorials/serial-peripheral-interface-spi/all
source: SparkFun
time: 15 min
do: Read from **What's Wrong with Serial Ports?** to **Chip Select (CS)**. Then work out why SPI needs no baud rate.
```

```resource
title: SPI
url: https://www.fpga4fun.com/SPI1.html
source: Jean Nicolle, fpga4fun
time: 15 min
do: Read **What is SPI?** and the next page, **A simple implementation**. Theirs is the peripheral side; yours is the controller. Both are an 8-bit shift register.
```

```resource
title: W25Q128JV datasheet
url: https://www.winbond.com/resource-files/W25Q128JV%20RevI%2008232021%20Plus.pdf
source: Winbond
time: 15 min
do: Read section **8.2.27 Read JEDEC ID (9Fh)** and its timing figure. Then look up which SPI modes the chip supports and how fast SCK may go.
```

## On Icey

- The flash is on `FLASH_SCK`, `FLASH_CS`, `FLASH_MOSI`, `FLASH_MISO`: the same wires the programmer uses. It lets go of them once the FPGA is configured.
- Rev 1 can't *boot* from this flash because the boot logic needs two data lines the other way round. From your own logic, the pin names in `icey.pcf` are already correct. Bring-up read the ID this way and got `ef 40 18`.
- In the browser, the board has a virtual W25Q128 that answers like the real one and shows the last command it got.

## Build

@exercise spi-byte

```predict
Q: SPI mode 0: SCK idles low, data is sampled on the rising edge. When must the controller change MOSI?
A: On the falling edge (or before the first rising edge), so the data is stable when the peripheral samples it.
```

For the ID, you'll need nibbles printed as hex characters. A Verilog `function` is a tidy way to write that once; see [ChipVerify: functions](https://chipverify.com/verilog/verilog-functions).

@exercise jedec

On the board: build, load, open the serial terminal and press SW2.

```sidequest
heading: Further
hint: Optional. Both of these are on Icey, and both have working designs in `firmware/examples`.

title: Quad SPI (flashtest)
link: https://github.com/darshg321/Icey/blob/main/firmware/README.md
time: 30 min
why: The flash can move 4 bits per clock using WP and HOLD as data lines. `examples/flashtest` measured 5.97 MB/s against 1.50 MB/s single-bit. Find the quad read command (6Bh) in the datasheet and compare.

title: SD card and USB host (hwtest)
link: https://github.com/darshg321/Icey/blob/main/firmware/README.md
time: 30 min
why: The microSD slot and the MAX3421E share a second SPI bus (`SD_SCK`, `SD_MOSI`, `SD_MISO`, chip selects `SD_CS` and `USB_CS`). `examples/hwtest` bridges it to Python so you can explore the protocols before building them in hardware.
```
