# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Forward differences of part multiplicities for one and primes in elementary symmetric partitions

## Original statement

    Under the assumptions below, the following equality holds.
    
    $$\Delta^{k-1}\!\left(j\mapsto m_p(\mathrm{ImP}_k(j))\right)(n)=m_p(\mathcal{P}(n)).$$

## Source or original work

    Cristina Ballantine, George Beck, Mircea Merca, and Bruce E. Sagan. Elementary symmetric partitions, arXiv 2409.11268 version 3, 2024. Section Five, Conjecture Eighteen, sixth identity.

## Definitions and assumptions

    Let $n,k,p$ be integers with $n\ge 0$, $k\ge 2$, and $p=1$ or $p$ prime.
    
    An integer partition is a weakly decreasing finite sequence of positive integers. Write $\mathcal{P}(j)$ for the set of partitions whose parts sum to $j$, with the empty partition as the only member of $\mathcal{P}(0)$. Write $\mathcal{P}_k(j)$ for the partitions in $\mathcal{P}(j)$ with at least $k$ parts.
    
    For $\lambda=(\lambda_1,\ldots,\lambda_\ell)\in\mathcal{P}_k(j)$, form $\mathrm{pre}_k(\lambda)$ by taking the product $\lambda_{i_1}\cdots\lambda_{i_k}$ for each $1\le i_1<\cdots<i_k\le\ell$ and sorting the products into weakly decreasing order. Every choice of indices contributes a part, even when products coincide. Let $\mathrm{ImP}_k(j)=\{\mathrm{pre}_k(\lambda):\lambda\in\mathcal{P}_k(j)\}$. Each distinct output partition occurs once in this set.
    
    Let $m_p(\mu)$ count the parts equal to $p$ in a partition $\mu$. For a finite set $S$ of partitions, set $m_p(S)=\sum_{\mu\in S}m_p(\mu)$. For an integer-valued sequence $f$ on the nonnegative integers, put $(\Delta f)(j)=f(j+1)-f(j)$. The superscript denotes iteration with $k$ and $p$ fixed.
