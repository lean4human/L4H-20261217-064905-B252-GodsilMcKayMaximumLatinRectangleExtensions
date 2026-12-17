# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Godsil–McKay Conjecture D on Latin rectangles with the most one-row extensions

## Original statement

    For every pair of positive integers $t,n$, let $R$ be any $t\times(tn)$ Latin rectangle and let $E(R)$ count the ways to append one labelled row. Conjecture D asserts that $R$ maximizes $E$ among all labelled Latin rectangles of these dimensions if and only if its column–symbol incidence graph $G(R)$ is the disjoint union of $n$ copies of $K_{t,t}$, up to graph isomorphism. Thus the condition concerns the graph of each maximizer. A rectangle with the prescribed graph can be constructed by placing a cyclic Latin square of order $t$ in each of the $n$ column blocks, using a separate set of $t$ symbols in each block.

## Source or original work

    C. D. Godsil and B. D. McKay, Asymptotic Enumeration of Latin Rectangles, Journal of Combinatorial Theory, Series B 48 (1990), 19–44. DOI 10.1016/0095-8956(90)90128-M. Printed page 43, PDF page 25, Conjecture D. The definition of extension is on printed page 20 and in Lemma 2.1 on printed page 21.

## Definitions and assumptions

    Rows, columns and symbols have fixed labels. Write $C$ for the set of $tn$ columns and $A$ for the set of $tn$ symbols. Each of the $t$ rows uses all symbols exactly once, and each column has distinct entries. An extra row is an injective map $f\colon C\to A$ such that $f(c)\ne R(i,c)$ for every original row $i$ and column $c$. The graph $G(R)$ has vertex classes $C$ and $A$, with an edge from $c$ to $a$ precisely when $a$ occurs in column $c$. The required graph consists of $n$ complete bipartite components, each with $t$ columns and $t$ symbols. Equivalently, the columns and the symbols admit partitions into $n$ corresponding blocks of size $t$, and a column is adjacent to a symbol exactly when their block indices agree.
