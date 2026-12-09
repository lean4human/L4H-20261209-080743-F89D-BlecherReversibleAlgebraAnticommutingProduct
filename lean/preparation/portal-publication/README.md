# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Blecher’s Example 5.5 question on nonzero anticommuting products in reversible operator algebras

## Original statement

    Must every noncommutative reversible operator algebra $A$ contain $x,y\in A$ such that $xy=-yx$ and $xy\ne0$? In Example 5.5, Blecher asks for an example where every anticommuting pair has zero product. The Lean target expresses the universal assertion for complex matrix algebras whose reversed product has a completely isometric representation in finite matrices.

## Source or original work

    David P. Blecher, Commutativity of operator algebras, arXiv:2509.17673v2 (21 November 2025). §5, Example 5.5, p. 14, “It would be interesting to find an example with no such anticommuting pair.”

## Definitions and assumptions

    An operator algebra is reversible if its reversed multiplication, with the same matrix norms, is again an operator algebra. Noncommutativity means that some $x,y\in A$ satisfy $xy\ne yx$. The Lean target uses a complex linear subspace $A\subseteq M_n(\mathbb C)$ closed under multiplication. It asks for a complex linear map $\rho$ into some $M_m(\mathbb C)$, $m\ge1$, with $\rho(yx)=\rho(x)\rho(y)$ on $A$ and $\|[\rho(X_{ij})]\|_{\mathrm{op}}=\|[X_{ij}]\|_{\mathrm{op}}$ for every matrix $X$ over $A$, where the norms are the Euclidean operator norms of the block matrices. The unit is optional.
