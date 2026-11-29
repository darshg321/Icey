---
title: State machines and a combination lock
part: 1
blurb: The pattern behind every controller you'll write. A traffic light first, then a lock with a secret code.
---

A finite state machine is a register that holds "where we are" and logic that decides where to go next. Today you write a traffic light, then a lock.

```recall
Q: What are the three stages between a raw button and a clean "pressed" pulse?
A: A two-flip-flop synchroniser, a debouncer, and an edge detector.
From: Lesson 8 · [fpga4fun: Debouncer](https://www.fpga4fun.com/Debouncer.html)
```

## Read

```resource
title: Finite-state machine
url: https://en.wikipedia.org/wiki/Finite-state_machine
source: Wikipedia
time: 10 min
do: Read the introduction and **Example: coin-operated turnstile**. States, transitions and outputs.
```

```resource
title: Simple FSM 1 (asynchronous reset)
url: https://hdlbits.01xz.net/wiki/fsm1
source: HDLBits
time: 15 min
do: Read the hint on the three parts of a state machine (state register, next-state logic, output logic), then solve **Fsm1** and **Fsm1s**.
```

```resource
title: Fsm3comb, Fsm3, Fsm3s
url: https://hdlbits.01xz.net/wiki/fsm3comb
source: HDLBits
time: 25 min
do: Solve all three. They're the same machine, written one piece at a time.
```

```resource
title: Lemmings1
url: https://hdlbits.01xz.net/wiki/lemmings1
source: HDLBits
time: 15 min
do: Solve it. A state machine described in words, like today's lock.
```

## Build

Before you write either one, draw it: a circle per state, an arrow per transition, labelled with what causes it.

@widget fsm {"states":["GREEN","YELLOW","RED"],"edges":[["GREEN","YELLOW","5 s"],["YELLOW","RED","1 s"],["RED","GREEN","4 s"]]}

@exercise traffic

The practice board has four buttons, 0 to 3. The starter already has four of your lesson 8 debouncers, giving you `press[i]`.

@exercise lock

```predict
Q: The lock is in its "seen 2, 0" state and you press 2. Should that be "wrong, start again" or "seen 2"?
A: By the spec it's a wrong press: back to the start, with the red flash. Many real locks treat it as a fresh "seen 2" instead, so 2-0-2-0-3-1 still opens. The tests accept either, but your diagram should show the one you chose.
```

```reflect
Where in your lock does the "where we are" live, and where does "where we go next" get decided?
```

```sidequest
heading: More practice
hint: Optional. HDLBits has dozens of FSM problems; these are good next ones.

title: Fsm_ps2
link: https://hdlbits.01xz.net/wiki/fsm_ps2
time: 20 min
why: Finding message boundaries in a byte stream.

title: Sequence recogniser (Mealy)
link: https://hdlbits.01xz.net/wiki/exams/ece241_2013_q8
time: 20 min
why: Recognising "101" with a Mealy machine, where outputs depend on the input as well as the state.
```
