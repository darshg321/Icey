---
title: The write-up: results, honestly
part: 4
blurb: Accuracy, area, timing and speed, with a fair comparison to a GPU.
---

```recall
Q: What's your accuracy, your utilisation, your clock and your measured speed?
A: Compare with `docs/results.md`.
From: Days 15–19
```

## Verilog · 30 minutes

**Write `docs/info.md`:** make a short design reference someone can use without reading the RTL. Include the port table, reset behavior, bit order, timing diagram, and how to run the simulation and Icey tests. Cross-check it against `docs/spec.md` and the actual waveforms.

## Chip · 30 minutes

```resource
title: timeit
url: https://docs.python.org/3/library/timeit.html
source: Python
time: 5 min
do: For timing the batch-1 PyTorch run yourself.
```

```resource
title: Efficient Processing of Deep Neural Networks: A Tutorial and Survey
url: https://arxiv.org/abs/1703.09039
source: Sze, Chen, Yang & Emer
time: 8 min
do: Skim section IV on throughput and latency, so your comparison uses the right words.
```


**Measure and write:** time your own float network on your laptop for one image at a time and for a big batch. Write the results section: accuracy with the confusion table, area, timing, Icey speed, and the CPU/GPU comparison. State what your measurements actually show. Separate single-image latency from batched throughput, note what overhead was counted, and label Icey measurements separately from ASIC timing estimates. Include what you tried that didn't work.

## What you learned

- `docs/info.md` is a reference for the chip’s interface and tests.
- Throughput and latency are different; compare like measurements and state their limits.
- An honest results section includes what didn't work.
