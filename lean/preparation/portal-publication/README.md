# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Mathar’s three-step recurrence conjecture for OEIS A372991

## Original statement

    Prove that the sequence defined below satisfies Mathar’s conjectured recurrence.
    
    $$a(n)-2n(2n-1)a(n-3)=0\qquad(n\ge 3).$$
    
    This polynomial-coefficient recurrence implies that the ordinary generating series is D-finite, as stated in the OEIS entry.

## Source or original work

    OEIS A372991. Clark Kimberling supplied the sequence definition on 15 July 2024. R. J. Mathar stated the conjecture in FORMULA on 16 July 2024.

## Definitions and assumptions

    Let $a\colon\mathbb{N}\to\mathbb{Q}$ be defined by $a(0)=a(1)=1$ and the following quotient recurrence.
    
    $$a(n)=\frac{(2n)!}{a(n-1)a(n-2)}\qquad(n\ge 2).$$
    
    The factorial is taken in the natural numbers and the quotient is formed in the rationals.
