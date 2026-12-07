# Icey

<img src="assets/DEMO.gif" alt="Icey running Conway's Game of Life on a monitor" width="720">

<img src="assets/BUILD.png" alt="Close-up of the assembled Icey FPGA board" height="468">

an Uno-sized FPGA iCE40-UP5K board for learning!

*conway's game of life running on icey, 128 cells computed every clock! videos: [through an HDMI adapter](assets/DEMO.mp4), [on a VGA monitor](assets/DEMO_PUREVGA.mp4)*

it features:
- integrated VGA connector with display out
- integrated USB peripheral support (such as keyboards!)
- programming with usb C via JTAG or UART
- QSPI flash
- micro SD card
- header pins broken out for extra features
- LEDs
- buttons

Huge thanks to PCBWay
(https://www.pcbway.com/project/shareproject/Icey_An_FPGA_Learning_Board_0f9a8eaf.html,
https://www.pcbway.com/orderonline.aspx) for sponsoring the board! It's
excellent quality, i would highly recommend using them for any manufacturing and
assembly services, they were very helpful with picking out the specific parts
and making sure it was what I wanted before production!

# Firmware

tools, examples and bring-up notes are in [`firmware/`](firmware/README.md). to run the demo:

```sh
git clone --recurse-submodules https://github.com/darshg321/Icey && cd Icey
./firmware/life-demo.sh             # in the terminal: Life, USB keyboard, microSD, typing test
./firmware/life-demo.sh --vga       # all of that on a monitor too, plus effects
./firmware/life-demo.sh --patterns  # just patterns on a monitor
```

the VGA demos are set up for a VGA-to-HDMI adapter by default (the pixel clock comes
from the USB chip's crystal, so keep the board plugged in). on a plain VGA cable and
monitor, add `--purevga` and the board runs on its own.

# PCB

![3d pcb](assets/RENDER.png)

![pcb](assets/PCB.png)

# Schematic

![schematic](assets/SCHEMATIC.png)

## Headers

| Pin | Net | FPGA |
|---|---|---|
| 1 | `IOT_42b` | `31` |
| 2 | `IOT_43a` | `32` |
| 3 | `IOT_44b` | `34` |
| 4 | `IOT_46b_G0` | `35` |
| 5 | `IOT_48b` | `36` |
| 6 | `IOT_45a_G1` | `37` |
| 7 | `IOT_50b` | `38` |
| 8 | `IOT_51a` | `42` |
| 9 | `IOT_49a` | `43` |
| 10 | GND | — |
| 11 | +3V3 | — |
| 12 | VBUS (+5V) | — |

### Configuration SPI

| Pin | Net | | Pin | Net |
|---|---|---|---|---|
| 1 | `CS` | | 5 | `FLASH_WP` |
| 2 | `SCK` | | 6 | `FLASH_HOLD` |
| 3 | `MOSI` | | 7 | **+3V3** |
| 4 | `MISO` | | 8 | **GND** |

# BOM

| Item     | Qty | Price (USD)  |
|----------|-----|--------------|
| PCB      | 5   | 7.00         |
| Assembly | 2   | 106.51       |


### Contact
email me at darshg321 (@) gmail.com :)

### this project is open source certified at https://certification.oshwa.org/ca000078.html
