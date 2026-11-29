---
title: Leaving the GUI
part: 3
blurb: The same four tools from a terminal, a Makefile that drives them, and how to read what they tell you.
---

Icestudio and this site both wrap the same four commands. Today you run them yourself, so you can use any editor, keep projects in git, and build designs of any size. Do this lesson on your own machine. There's no exercise in the browser.

```recall
Q: What's the colour order of Icey's RGB pins, and what level lights them?
A: `RGB0` red, `RGB1` blue, `RGB2` green. 0 lights them (active low).
From: Lesson 12 · [Icey firmware README](https://github.com/darshg321/Icey/blob/main/firmware/README.md)
```

## Read

```resource
title: Scripting in Yosys
url: https://yosyshq.readthedocs.io/projects/yosys/en/latest/getting_started/scripting_intro.html
source: YosysHQ
time: 15 min
do: Read it all. You'll be running `yosys -p '...'` with one command, `synth_ice40`, which is itself a script of passes.
```

```resource
title: synth_ice40
url: https://yosyshq.readthedocs.io/projects/yosys/en/latest/cmd/index_techlibs_ice40.html
source: YosysHQ
time: 5 min
do: Open `synth_ice40` and read its options, especially `-top`, `-json` and `-dsp`.
```

```resource
title: nextpnr README
url: https://github.com/YosysHQ/nextpnr
source: YosysHQ
time: 10 min
do: Read **nextpnr-ice40**: the options for the chip (`--up5k --package sg48`), the pin file (`--pcf`) and the output (`--asc`).
```

```resource
title: Icey's shared Makefile
url: https://github.com/darshg321/Icey/blob/main/firmware/examples/common.mk
source: Icey repository
time: 10 min
do: Read every line. This is the whole Icey build, and every example folder uses it. Work out which tool each rule runs and what each flag means from the two pages above.
```

## On Icey

`firmware/tools/setup.sh` (lesson 10) already installed the tools as `yowasp-yosys`, `yowasp-nextpnr-ice40` and `yowasp-icepack` in `~/.local/share/icey/venv`. Activate it with `source ~/.local/share/icey/venv/bin/activate`. Native packages or the [OSS CAD Suite](https://github.com/YosysHQ/oss-cad-suite-build) work too, without the `yowasp-` prefix. Always load with `firmware/tools/iceyprog.py sram`, never `iceprog`.

## Build

1. Make a folder with your mood lamp from lesson 12 in `top.v`. Put the `SB_HFOSC` in it yourself: nobody adds it for you now.
2. Run synthesis, place-and-route, packing and loading by hand, one command at a time, working out each command line from the pages above and `icey.pcf`.
3. In nextpnr's output, find the **utilisation** table and the **Max frequency** line for your clock.
4. Write your own Makefile for the folder, using `common.mk` as a model, so that `make prog` does everything and only reruns what changed.
5. Split the design into one module per file (`debounce.v`, `top.v`, ...) and check the Makefile still finds them all. Put the folder in git, without the build outputs.

```predict
Q: You name a port `led` instead of `LED`. Does the build fail?
A: No. `icey.pcf` uses `-nowarn`, and nextpnr puts an unconstrained port on any free pin. The design builds and loads fine and does nothing. Look for the unconstrained-IO warning in the log every time.
```

**Done when:** `make prog` builds and loads your mood lamp from a clean folder.

```reflect
Which warnings in Yosys's and nextpnr's output would you check after every build, and why?
```
