# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Dekking’s conjecture on negative prefixes in base phi

## Original statement

    Let $w=w_1\cdots w_m$ be a nonempty binary word and let $R_{\cdot w}$ be the increasing occurrence sequence of integers $N\ge 2$ whose negative-position digits satisfy $d_{-j}(N)=w_j$ for every $1\le j\le m$. Suppose that $R_{\cdot w}$ has at least one term.
    
    Prove that there are Lucas numbers $a,b$ for which $R_{\cdot w}$ is a sequence in one of the families $V_F(a,b)$, $V_G(a,b)$ or $V_H(a,b)$, or the increasing union of the term sets of three sequences drawn from these families with that pair of gap values. Each component has its own choice of family and integer first term.

## Source or original work

    F. Michel Dekking, The structure of base phi expansions, arXiv:2305.08349v1 (15 May 2023), Section 7.2, page 22, the unnumbered Conjecture following Proposition 7.8.

## Definitions and assumptions

    Write $\phi=(1+\sqrt 5)/2$. The canonical base-phi digits of $N$ are the finitely supported digits $(d_i(N))_{i\in\mathbb Z}$ in $\{0,1\}$ with $d_i(N)d_{i+1}(N)=0$ and $N=\sum_{i\in\mathbb Z}d_i(N)\phi^i$. Read digits outside the support as zero.
    
    The Lucas numbers are defined by $L_0=2$, $L_1=1$ and $L_{k+2}=L_{k+1}+L_k$. On the alphabet with letters $a,b$, let $x_F$ be the Fibonacci word obtained by iterating $a\mapsto ab$, $b\mapsto a$ from $a$. Equivalently, its $n$th letter for $n\ge1$ is $a$ when $\lfloor(n+1)\phi\rfloor-\lfloor n\phi\rfloor=2$ and is $b$ otherwise. Put $x_G=bx_F$ and $x_H=ax_F$. For $T\in\{F,G,H\}$, the family $V_T(a,b)$ consists of the sequences with an arbitrary integer first term and successive differences equal to $x_T$, interpreting its letters as the integer gaps $a,b$.
