---
title: The write-up: what and why
part: 4
blurb: Start the write-up from your own spec and notes, in your own words.
---

```recall
Q: What does the chip do, in one sentence, with numbers?
A: Compare with `docs/spec.md`.
From: Day 2

Q: Why are zero weights free, and what does a −1 cost?
A: Check against your Day 5 paper working.
From: Day 5
```

## Verilog · 30 minutes

**Code review.** Read every line of `src/` and `icey/` as if someone else had written it. Could you explain it to a reviewer? Remove debug leftovers, name things clearly, and comment the reason for every non-obvious choice (bit order, tie rules, pipeline stage). Make sure the generated files say they're generated, and from what.

## Chip · 30 minutes



```resource
title: BLAKE2s Hashing Accelerator: A Solo Tapeout Journey
url: https://essenceia.github.io/projects/blake2s_hashing_accelerator_a_solo_tapeout_journey/
source: Essenceia
time: 12 min
do: A strong write-up by one person. Note how it's structured and how it explains decisions.
```


**Draft:** the first half of the write-up. Cover the idea (every weight in the wiring), why ternary makes it cheap, the architecture, the pin plan, and how you trained the network. Use your own diagrams.

## What you learned

- Code review means reading your own code as a stranger would, and commenting the reason behind each non-obvious choice.
- A good write-up explains the decisions, not just the results.
- The first half covers the idea, why ternary makes it cheap, the architecture, the pin plan and the training.
