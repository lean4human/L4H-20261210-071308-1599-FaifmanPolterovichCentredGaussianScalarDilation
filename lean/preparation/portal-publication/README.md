# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Gaussian log-concavity under centred scalar dilation (Faifman–Polterovich, Question 5.3)

## Original statement

    Let $\gamma_n$ be the standard Gaussian probability measure on $\mathbb{R}^n$. For every dimension $n$ and every convex body $K\subseteq\mathbb{R}^n$ whose Lebesgue barycenter is the origin, is the function $t\mapsto\gamma_n(e^tK)$ log-concave on $\mathbb{R}$?

## Source or original work

    Dmitry Faifman and Iosif Polterovich, The Faber–Krahn position of convex bodies and Gaussian measure inequalities, arXiv:2607.21539v2 (5 August 2026), DOI 10.48550/arXiv.2607.21539. §5.2, Question 5.3, first clause, printed and PDF p. 38.

## Definitions and assumptions

    A convex body is a compact convex set with nonempty interior. The Lebesgue barycenter condition is $\int_K x\,dx=0$, equivalently $\int_K x_i\,dx=0$ for every coordinate $i$, since $K$ has positive finite volume.
    
    The dilation is $e^tK=\{e^tx:x\in K\}$. It has nonempty interior, so its Gaussian measure is positive. Log-concavity means that $t\mapsto\log(\gamma_n(e^tK))$ is concave on $\mathbb{R}$.
