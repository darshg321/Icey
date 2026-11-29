---
title: Testbenches
part: 3
blurb: Testing hardware with more Verilog. Icarus Verilog, waveforms in GTKWave, and testbenches that check themselves.
---

Every exercise so far came with tests. From here the projects get bigger and you write your own. On your own machine that means a *testbench*: a Verilog module with no ports that drives your design's inputs and checks its outputs, run in a simulator.

```recall
Q: What do the four commands in an Icey build do, in order?
A: Yosys synthesises to iCE40 cells (`synth_ice40`), nextpnr places and routes them, icepack writes the bitstream, and `iceyprog.py sram` loads it.
From: Lesson 13 · [common.mk](https://github.com/darshg321/Icey/blob/main/firmware/examples/common.mk)
```

## Read

```resource
title: Getting Started With Icarus Verilog
url: https://steveicarus.github.io/iverilog/usage/getting_started.html
source: Icarus Verilog
time: 10 min
do: Install it (`sudo apt install iverilog gtkwave` on Debian or Ubuntu, `brew install icarus-verilog` on macOS, or use the OSS CAD Suite), then work through the example.
```

```resource
title: Testbenches on HDLBits
url: https://hdlbits.01xz.net/wiki/tb/clock
source: HDLBits
time: 30 min
do: Solve **Tb/clock**, **Tb/tb1**, **Tb/and**, **Tb/tb2** and **Tb/tff** in order. `initial`, `#` delays, `@(posedge clk)` and `$display` are all here.
```

```resource
title: Launching GTKWave
url: https://gtkwave.github.io/gtkwave/quickstart/launching.html
source: GTKWave
time: 10 min
do: Read **Launching GTKWave** and **Displaying Waveforms**. You'll open the `.vcd` file your testbench writes with `$dumpfile` and `$dumpvars`.
```

```resource
title: Verilog, Formal Verification and Verilator Beginner's Tutorial
url: https://zipcpu.com/tutorial/
source: Dan Gisselquist, ZipCPU
time: 10 min
do: Read the introduction and look at the lesson list. It's a whole second course, built around simulation and formal checks. Lesson 24 comes back to it.
```

## Build

1. Put your PWM dimmer from lesson 12 in `pwm.v`. Write `pwm_tb.v` that tries **every** duty value from 0 to 255 and counts how many clocks out of 256 the output is high. It should print one line per failure and a total at the end. Run it with `iverilog` and `vvp`, and look at one duty value in GTKWave.
2. Break `pwm.v` on purpose (`<=` instead of `<`, say) and check your testbench catches it. A test that can't fail proves nothing.
3. Add a `test` target to your lesson 13 Makefile.

**Project: find the bug.** This debouncer works when you press the button cleanly. Write a testbench that shows it failing, then fix it.

```verilog
module debounce(input clk, input btn, output reg stable = 1);
  reg [15:0] timer = 0;
  reg [1:0] sync = 2'b11;
  always @(posedge clk) begin
    sync <= {sync[0], btn};
    if (sync[1] != stable) timer <= timer + 1;
    if (&timer) begin
      stable <= sync[1];
      timer <= 0;
    end
  end
endmodule
```

Try at least three inputs: a clean press held for 10 ms, a press that bounces for 3 ms, and a run of 1 ms glitches with 1 ms gaps lasting 20 ms. Use a loop and `$random` for the bounce. Print what you expected and what you got for each.

```predict
Q: Lesson 8's tests tried one glitch shorter than the debounce time. Would this buggy design have passed them?
A: Yes. One glitch can't fill the timer. A test suite only proves what it tries.
```

```reflect
What did your testbench check that the lesson 8 tests didn't?
```
