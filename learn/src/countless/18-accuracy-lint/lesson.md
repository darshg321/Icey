---
title: A better network, the same flow
part: 3
blurb: Lint your Verilog properly, and spend the area you have on accuracy.
---

```recall
Q: What can a gate-level test catch that RTL simulation can't?
A: Check yourself against [Tiny Tapeout: Testing](https://tinytapeout.com/hdl/testing/).
From: Day 17

Q: Which files change between the RTL and gate-level test runs?
A: Compare the source lists in your Day 17 runner.
From: Day 17
```

## Verilog · 30 minutes

```resource
title: Verilator: warnings
url: https://verilator.org/guide/latest/warnings.html
source: Verilator
time: 10 min
do: Run `verilator --lint-only -Wall` on your `src/` and look up each warning here. Fix each one or explain it in a comment.
```

```resource
title: Nonblocking Assignments in Verilog Synthesis, Coding Styles That Kill!
url: https://rfsoc.mit.edu/6S965/_static/F24/lectures/CummingsSNUG2000SJ_NBA.pdf
source: Clifford Cummings
time: 15 min
do: Read the guidelines section, then check every `always` block in Countless against them.
```


**Done when:** lint is clean and you understand every line Verilator complained about.

## Chip · 30 minutes

```resource
title: Transforming and augmenting images
url: https://pytorch.org/vision/stable/transforms.html
source: PyTorch
time: 8 min
do: Try small shifts of each training digit. Measure whether they help before keeping them.
```


**Retrain within budget:** try one change, such as shifted copies of the training digits, longer training, or a different zero threshold, using your measured Day 15 area as the initial budget. If accuracy goes up, regenerate the Verilog and rerun **everything**: the full-network test, RTL and gate-level simulation, the Icey bit-exact test, and the ASIC layout and timing checks. Keep the change only if it improves accuracy and fits the measured area and timing targets. Otherwise keep the old weights and write down what you tried.

**Done when:** `docs/results.md` has before and after numbers, and every check passes on whichever weights you keep.

## What you learned

- `verilator --lint-only -Wall` finds width mismatches, unused signals and other quiet bugs.
- Nonblocking `<=` in clocked blocks and blocking `=` in combinational ones keep simulation and hardware in agreement.
- Shifted copies of the training digits can raise accuracy without costing area.
- Every retrain means regenerating the Verilog and rerunning every check, which is why changes get expensive near the freeze.
