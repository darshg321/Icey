---
title: Eight wires at once
part: 1
blurb: Buses, binary numbers, slicing and joining bits, and the reduction operators.
---

A signal can be many bits wide. Today you slice buses apart, join them back together, and summarise a whole bus with a single operator.

```recall
Q: What's the difference between `a & b` and `a && b`?
A: `&` works bit by bit and gives a result as wide as its inputs. `&&` treats each side as true or false and gives one bit.
From: Lesson 2 · [HDLBits: AND gate](https://hdlbits.01xz.net/wiki/andgate)
```

## Read

```resource
title: Numbers in Verilog
url: https://projectf.io/posts/numbers-in-verilog/
source: Will Green, Project F
time: 15 min
do: Read up to **Signed Numbers**. You need binary, hex and the `8'b1010_0101` literal syntax. Signed numbers come back in lesson 19.
```

@widget binary

```resource
title: Vectors
url: https://hdlbits.01xz.net/wiki/vector0
source: HDLBits
time: 25 min
do: Do **Vector0** through **Vector5** in order (use Next at the top of each page). Vector3 (concatenation) and Vector4 (replication) are the ones you'll use most.
```

```resource
title: Vector reversal
url: https://hdlbits.01xz.net/wiki/vectorr
source: HDLBits
time: 5 min
do: Solve it. It's close to the first build below, so try it without a loop.
```

```resource
title: Reduction operators
url: https://hdlbits.01xz.net/wiki/reduction
source: HDLBits
time: 5 min
do: Solve it. Unary `&`, `|` and `^` cover all three outputs of the second build.
```

## Build

@exercise mirror

@exercise reduce

```predict
Q: `wire [3:0] a = 4'b1111; wire [7:0] b = a + 1;` What is `b`?
A: 16 (`8'b0001_0000`). The result is as wide as `b`, so the carry has somewhere to go. Assign it to a 4-bit wire instead and you get 0. Widths matter.
```

```reflect
In `led[7:0]`, which bit is the "first" one, and why does that matter for `{a, b}`?
```

```sidequest
heading: More practice
hint: Optional.

title: Vectorgates
link: https://hdlbits.01xz.net/wiki/vectorgates
time: 10 min
why: Bitwise versus logical operators on whole buses.

title: Gates4
link: https://hdlbits.01xz.net/wiki/gates4
time: 5 min
why: Reductions again, as a 4-input AND/OR/XOR.
```
