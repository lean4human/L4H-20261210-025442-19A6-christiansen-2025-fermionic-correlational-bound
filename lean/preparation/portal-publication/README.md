# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Christiansen’s Conjecture 3 on the fermionic two-body correlational bound

## Original statement

    Let $\mathfrak h$ be a separable complex Hilbert space. Let $\Phi\in\bigwedge^2\mathfrak h$ be a unit vector given in canonical form $\Phi=\sum_k\lambda_k\,u_k\wedge v_k$. Prove that there is a universal constant $C>0$ such that for every even integer $N\ge 2$ with $N\lambda_{\max}^2\le 1$, the following upper bound holds for its two-body reduced density operator.
    
    $$
    \sup_{\Psi\in\bigwedge^N\mathfrak h,\ \|\Psi\|=1}
    \langle\Phi,\gamma_2^\Psi\Phi\rangle
    \le N\left(1-\frac{N-2}{2}\sum_k\lambda_k^4
              +C(N\lambda_{\max}^2)^2\right).
    $$
    
    Equivalently, the right-hand side bounds the expectation for every unit fermionic $N$-particle state $\Psi$.

## Source or original work

    Martin Ravn Christiansen, A Correlational Bound for Eigenvalues of Fermionic 2-Body Operators, arXiv:2505.21167v1 (2025). §1.1, “A Conjecture for the Highly Correlated Regime,” Conjecture 3, printed and PDF p. 4.

## Definitions and assumptions

    The modes $(u_k,v_k)_k$ form a mutually orthonormal family, $u\wedge v=(u\otimes v-v\otimes u)/\sqrt{2}$, $\lambda_k\ge 0$, $\sum_k\lambda_k^2=1$, and $\lambda_{\max}=\max_k\lambda_k$. The operator is defined by equation (1.1), with $\operatorname{Tr}\gamma_2^\Psi=N(N-1)$. The Lean target uses a countable Slater basis in which the canonical pairs occupy modes $(2k,2k+1)$. The remaining modes can be represented in pairs with zero coefficient. Equation (2.4) gives the expectation as $2\|B\Psi\|^2$, where $B=\sum_k\lambda_kc(v_k)c(u_k)$.

## Source attribution

Authors: Martin Ravn Christiansen

Location: arXiv:2505.21167v1, §1.1, “A Conjecture for the Highly Correlated Regime,” Conjecture 3, printed and PDF p. 4.

Christiansen posed Conjecture 3 and proved the companion lower bound in Theorem 2. TrureTuring proves the conjectured upper bound with C = 5/8 in SourceCorrelationalBound.result at the cited revision. Its CompletedCorrelationalBound.completed_result and the two CanonicalRdmAndPadding identities supply the same estimate in occupation coordinates.

Previous manuscript commit: `e24058e60aef2cbbd9964ccb7f602f420317f224`

## 中文题面

设 $\mathfrak h$ 是可分复希尔伯特空间，$\Phi\in\bigwedge^2\mathfrak h$ 是以规范形式 $\Phi=\sum_k\lambda_k\,u_k\wedge v_k$ 给出的单位向量。证明存在统一常数 $C>0$，使得对每个满足 $N\lambda_{\max}^2\le 1$ 的偶整数 $N\ge 2$，下式给出二体约化密度算子 $\gamma_2^\Psi$ 的期望上界。

$$
\sup_{\Psi\in\bigwedge^N\mathfrak h,\ \|\Psi\|=1}
\langle\Phi,\gamma_2^\Psi\Phi\rangle
\le N\left(1-\frac{N-2}{2}\sum_k\lambda_k^4
          +C(N\lambda_{\max}^2)^2\right).
$$

等价地，对每个单位范数的 $N$ 粒子费米态 $\Psi$，其期望值都以上式右端为上界。
