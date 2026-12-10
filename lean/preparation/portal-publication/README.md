# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Kagey’s OEIS A334595 conjecture on unit values of the XOR-triangle boundary

## Original statement

    For each positive integer $n$, take its binary expansion without leading zeros, ordered from the most significant bit to the least significant bit, as the top row of an inverted triangle. Form each successive row by taking the XOR of each adjacent pair in the preceding row. Continue until a single bit remains. Read the rightmost bit of every row from the upper-right corner down to the apex, retaining every bit, and interpret this word as a binary integer $a(n)$ (OEIS A334595).
    
    Prove that for every $n\ge 1$,
    $$a(n)=1\iff \exists k\in\mathbb{N},\quad n=2^k,$$
    where $\mathbb{N}$ includes zero.

## Source or original work

    Peter Kagey, OEIS A334595 (entry dated May 7, 2020). OEIS A334595, revision 18, COMMENTS, fourth comment: “Conjecture: a(n) = 1 if and only if n is a power of two.” OFFSET, the first comment and EXAMPLE specify the index range and the triangle convention.

## Definitions and assumptions

    The OEIS offset is 1. The top row has exactly the length of the unpadded expansion of $n$. The first bit in the right-edge word is the most significant bit. For example, $n=19$ has top row $10011_2$ and right-edge word $10100_2$, so $a(19)=20$.
