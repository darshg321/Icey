---
title: Picking the biggest, and the whole network in Verilog
part: 2
blurb: Comparators and argmax, and the third checkpoint: Verilog that matches Python on every test digit.
---

```recall
Q: What does `generate` produce: hardware, or a loop that runs?
A: Check yourself against [ChipVerify: generate](https://www.chipverify.com/verilog/verilog-generate-block).
From: Day 11

Q: Does `countless_l1` match `model.py`?
A: Rerun your Day 11 test.
From: Day 11
```
**Checkpoint: the whole network matches your Python model on every test digit.**

## Verilog · 30 minutes

```resource
title: Conditional ternary operator
url: https://hdlbits.01xz.net/wiki/conditional
source: HDLBits
time: 6 min
do: Solve it: the minimum of four numbers. An argmax is the same shape, but it carries the index along too.
```

```resource
title: Priority encoder with casez
url: https://hdlbits.01xz.net/wiki/always_casez
source: HDLBits
time: 6 min
do: Solve it. Priority is how ties get settled.
```

```resource
title: Finding bugs: add/subtract
url: https://hdlbits.01xz.net/wiki/bugs_addsubz
source: HDLBits
time: 6 min
do: Solve it.
```


**Icey build: argmax of four.** Icey receives four signed bytes and replies with the index of the largest, using your Day 10 tie rule. The test script tries random sets and every kind of tie.

**Done when:** 1,000 random cases and all your tie cases match Python.

## Chip · 30 minutes

**Extend the generator:** layer 2 (10 scores from the 64 hidden bits) and the argmax, giving a combinational `countless_net` with 64 bits in and 4 bits out.

**Test:** a cocotb test that runs **every** image in your test set through `countless_net` and compares it with `model.py`. Print the number of mismatches and the accuracy.

**Done when:** 0 mismatches. Commit, and note the commit in `docs/results.md`. Everything from here on is checked against it.

## What you learned

- The conditional operator `? :` picks between values, and a tree of them finds a minimum or maximum.
- An argmax is a comparator tree that carries each winner's index along with its value.
- A priority encoder settles ties by position, which is one way to build the tie rule.
- Layer 2 turns the 64 hidden bits into 10 scores, and the argmax turns those into a 4-bit digit.
- The commit with zero mismatches against `model.py` on every test image is the reference from here on.
