# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Joshi–Rust Conjecture 4.24 on the longest monochromatic arithmetic progressions in the Fibonacci word

## Original statement

    Let \(f=(f_i)_{i\ge 0}=010010100100101\cdots\) be the zero-indexed infinite Fibonacci word, the fixed point obtained by iterating \(0\mapsto 01,\ 1\mapsto 0\) on \(0\). For each positive integer \(d\), let \(A(d)\) be the maximum positive length \(\ell\) for which some starting index \(i\ge 0\) satisfies
    \[
    f_i=f_{i+d}=\cdots=f_{i+(\ell-1)d}.
    \]
    Both letters are allowed. With \(\tau=(1+\sqrt{5})/2\), the conjecture asserts that for every integer \(d\ge 1\),
    \[
    \frac{A(d)-1}{d}<\frac{\sqrt{5}}{\tau}.
    \]

## Source or original work

    Joshi and Rust, arXiv:2501.05830v2, §4.3.2, p. 20, Conjecture 4.24. The definitions are on p. 3 and the rotation formula is Proposition 4.1 on p. 13.

## Definitions and assumptions

    The difference \(d\) is any positive integer, including \(1\). The Lean target uses Proposition 4.1 to read the word at \(\{(i+1)\tau\}\). The Boolean value true denotes the paper's letter \(0\), read when \(\{(i+1)\tau\}>2-\tau=\tau^{-2}\). The boundary is never reached. The set of admissible lengths at each positive difference has an attained maximum.
