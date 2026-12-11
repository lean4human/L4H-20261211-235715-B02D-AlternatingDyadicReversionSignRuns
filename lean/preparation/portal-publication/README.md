# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Sign runs in OEIS A389537

## Original statement

    Let $A(x)=\sum_{n\ge 1} a(n)x^n$ be the unique formal power series over $\mathbb{Z}$ with $a(1)=1$ satisfying $A(A(x)-x)=A(x)^2$.
    
    In the tail beginning at index eight, does every index $n>7$ belong to a run of exactly nine or ten consecutive coefficients that are all strictly positive or all strictly negative? The coefficient immediately after the run must have the opposite sign. If the run starts after index eight, the coefficient immediately before the run must also have the opposite sign.

## Source or original work

    Paul D. Hanna, entry A389537 in The On-Line Encyclopedia of Integer Sequences, 2025. The second item in the Comments section, with the defining identities in the first and fifth items of the Formula section and the normalization in the Example section.

## Definitions and assumptions

    Composition is formal substitution. Equivalently, $A$ is the compositional inverse of $R(x)=\sum_{k\ge 0}(-1)^k x^{2^k}$.
