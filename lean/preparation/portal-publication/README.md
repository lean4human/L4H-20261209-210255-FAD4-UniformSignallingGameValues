# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Classical, Quantum and No-Signalling Values of the Uniform Signalling Game

## Original statement

    Let $X_1$ and $X_2$ be finite nonempty question sets with $|X_1|=m$ and $|X_2|=n$. Alice receives $x\in X_1$ and Bob receives $y\in X_2$, with $(x,y)$ drawn uniformly from $X_1\times X_2$. Alice answers $a\in X_2$ and Bob answers $b\in X_1$. They win precisely if $a=y$ and $b=x$. Is it true that for every such $m,n$ the classical, finite-dimensional quantum and no-signalling values of this game all equal $1/\max(m,n)$? The target asserts both that every strategy in each class has winning probability at most $1/\max(m,n)$ and that each class has an attaining strategy.

## Source or original work

    Akshay Seshadri, Felix Leditzky, Vikesh Siddhu and Graeme Smith, On the separation of correlation-assisted sum capacities of multiple access channels, arXiv:2205.13538v3 (2023). DOI 10.1109/TIT.2023.3274434. §3.2.1, p. 23 (PDF p. 23), paragraph beginning “In fact, we verify through numerical simulations”, ending with “Thus, we expect … for the signalling game.” The game is defined on p. 22, and Eq. (46) and the following paragraphs on p. 23 give the classical value.

## Definitions and assumptions

    For a conditional distribution $p(a,b\mid x,y)$ the winning probability is $\frac{1}{mn}\sum_{x\in X_1}\sum_{y\in X_2}p(y,x\mid x,y)$. For the classical optimum it suffices to use deterministic local functions $f_A:X_1\to X_2$ and $f_B:X_2\to X_1$, as in §2.2. A quantum strategy uses a shared finite-dimensional bipartite density matrix $\rho$ and a local POVM for each question. If the effects for answers $a,b$ are $A_a^x,B_b^y$, then $p(a,b\mid x,y)=\operatorname{Re}\operatorname{Tr}(\rho(A_a^x\otimes B_b^y))$. A no-signalling strategy is a nonnegative conditional distribution, normalized for every question pair, in which Alice's answer marginal is independent of $y$ and Bob's answer marginal is independent of $x$.
