---
title: State machines, and the chip's top module
part: 2
blurb: A byte-collecting state machine on Icey, and the Countless top module with its 4-clock load.
---

```recall
Q: How does your argmax settle a tie, and where's it written down?
A: Compare with `docs/spec.md` and your Day 12 test.
From: Day 12

Q: How many mismatches did the full-network test find?
A: It should be zero. Rerun it.
From: Day 12
```

## Verilog · 30 minutes

```resource
title: Simple FSM 1
url: https://hdlbits.01xz.net/wiki/fsm1
source: HDLBits
time: 6 min
do: Solve it.
```

```resource
title: Simple FSM 3
url: https://hdlbits.01xz.net/wiki/fsm3
source: HDLBits
time: 7 min
do: Solve it.
```

```resource
title: Learning Verilog for FPGAs: finite state machines
url: https://zipcpu.com/tutorial/lsn-03-fsm.pdf
source: Dan Gisselquist, ZipCPU
time: 8 min
do: Skim. Note how he keeps state and outputs separate.
```


**Icey build: an 8-byte collector.** An FSM collects 8 bytes from UART, which is exactly one Countless image, then sends back their XOR. It returns to idle cleanly if a byte goes missing. Look ahead to Day 14 to see why.

**Done when:** 1,000 random 8-byte messages all come back right.

## Chip · 30 minutes

```resource
title: Writing Testbenches
url: https://docs.cocotb.org/en/stable/writing_testbenches.html
source: cocotb
time: 6 min
do: Check how to drive and sample top-level ports at the right point in each clock cycle.
```

**Write `src/countless_top.v`:** `countless_top` implements the Day 3 interface and timing sketch. It takes 16 pixels a clock for 4 clocks, registers the image, runs `countless_net`, and drives a registered digit with a one-clock valid strobe. Reset clears any partial image and pending result.

**Test:** use your Day 4 runner with `countless_top` as the top module and include the generated `countless_net.v` in the sources. Drive the Day 3 interface and check 100 test images against `model.py`.

**Done when:** the RTL test passes locally.


## What you learned

- A finite state machine is a state register plus next-state logic and output logic, kept separate.
- An FSM that collects bytes should go back to idle cleanly if the input stops partway.
- `countless_top` loads 16 pixels a clock for 4 clocks and reports a registered digit with a one-clock valid strobe.
- The cocotb test checks the same interface the Icey rig will drive.
