# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Kurkov’s weighted ballot conjecture for OEIS A107667

## Original statement

    Let $T\colon\mathbb N^2\to\mathbb N$ be Hanna’s lower triangular matrix, with row and column indices starting at zero. The diagonal and the left shift of the matrix square give the following entrywise rules.
    
    $$
    \begin{aligned}
    T(a,b)&=0 &&(a<b),\\
    T(a,a)&=a+1,\\
    T(a,b)&=\sum_{j=b+1}^{a}T(a,j)\,T(j,b+1) &&(b<a).
    \end{aligned}
    $$
    
    Let $P\colon\mathbb N^3\to\mathbb N$ be Kurkov’s table. For each $m\in\mathbb N$ it satisfies the following rules.
    
    $$
    \begin{aligned}
    P(r,1,m)&=1 &&(r\ge 1),\\
    P(r,k,m)&=P(r-1,k,m)+(r+m)P(r,k-1,m) &&(1<k<r),\\
    P(r,r,m)&=(r+m)P(r,r-1,m) &&(r\ge 2).
    \end{aligned}
    $$
    
    Prove that for every $n,m\in\mathbb N$ the identity holds.
    
    $$
    T(n+m,m)=(n+m+1)P(n+1,n+1,m).
    $$

## Source or original work

    Mikhail Kurkov, conjecture dated June 2, 2026 in the Formula field of Paul D. Hanna’s OEIS entry A107667, revision twenty-five. The Name field defines the matrix.

## Definitions and assumptions

    The natural numbers include zero. The recurrence for $P$ constrains only the range $r\ge k\ge 1$. In particular, $P(1,1,m)=1$ comes from the first-column rule. The conjecture uses the three-argument table from Kurkov’s Formula entry. The two-argument conjugating matrix appears in an earlier Formula entry.
