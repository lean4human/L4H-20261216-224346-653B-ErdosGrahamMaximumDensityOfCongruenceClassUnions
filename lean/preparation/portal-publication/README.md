# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Erdős Problem 278 on the maximum coverage density for prescribed moduli

## Original statement

    What is the largest covered density obtainable by choosing one residue class for each of the prescribed moduli?
    
    The following formula specifies a value from the moduli. Use every coordinate $(p,k)$ with $p$ prime, $p\mid L$ and $0\le k<v_p(L)$, where $v_p(L)$ is the exponent of $p$ in $L$. Start with the family $\mathcal{R}=\{\varnothing\}$ of sets of unordered pairs of indices. At coordinate $(p,k)$, let
    $$I_{p,k}=\{i\in I:p^{k+1}\mid n_i\}.$$
    For every partition $\Pi$ of $I_{p,k}$ into at most $p$ blocks, let $E(\Pi)$ be the set of pairs of indices in different blocks of $\Pi$. Replace $\mathcal{R}$ by the family of all $H\cup E(\Pi)$ with $H$ in the current $\mathcal{R}$ and $\Pi$ ranging over those partitions. Carry out this update at every coordinate, in any order.
    
    For the final family, set
    $$
    M=\max_{H\in\mathcal{R}}\ 
    \sum_{\substack{\varnothing\ne S\subseteq I\\
                     \forall\{i,j\}\in H,\ \{i,j\}\not\subseteq S}}
     \frac{(-1)^{|S|+1}}{\operatorname{lcm}_{i\in S} n_i}.
    $$
    Is $M$ the exact maximum? The assertion is that $D_L(a)\le M$ holds for every residue choice $a$, and $D_L(a)=M$ holds for some residue choice $a$.

## Source or original work

    Paul Erdős and Ronald L. Graham, Old and New Problems and Results in Combinatorial Number Theory, Monographies de L’Enseignement Mathématique 28 (1980), Section 3, printed page 28. Erdős Problems, Problem 278

## Definitions and assumptions

    Let $I=\{1,\ldots,r\}$ and let $n_1<\cdots<n_r$ be distinct positive integers. Choose any positive integer $L$ divisible by every $n_i$. For a tuple $a=(a_i)_{i\in I}$ of arbitrary integers, let
    $$
    D_L(a)=\frac{1}{L}\left|\left\{x\in\{0,\ldots,L-1\}:\exists i\in I,\ x\equiv a_i\pmod{n_i}\right\}\right|.
    $$
    The union of the congruence classes is periodic modulo $L$, so this fraction is its natural density.
