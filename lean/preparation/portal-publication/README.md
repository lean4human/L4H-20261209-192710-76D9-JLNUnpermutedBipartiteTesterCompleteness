# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Jivulescu–Lancien–Nechita’s bipartite tester-completeness question without index permutations

## Original statement

    Is it true that for every finite-dimensional bipartite entangled quantum state $\rho$ on $\mathbb C^{d_1}\otimes\mathbb C^{d_2}$ there exist finite output dimensions $n_1,n_2$ and complex testers $\mathcal E_i:S_1^{d_i}\to\ell_2^{n_i}$ for $i=1,2$ such that
    
    $$\bigl\|(\mathcal E_1\otimes\mathcal E_2)(\rho)\bigr\|_{\ell_2^{n_1}\otimes_\pi\ell_2^{n_2}}>1?$$
    
    The maps act on the original two matrix factors of $\rho$ without any permutation of its indices. This is the two-party case of the completeness question in Section 13.

## Source or original work

    Maria Anastasia Jivulescu, Cécilia Lancien and Ion Nechita, Multipartite Entanglement Detection Via Projective Tensor Norms, arXiv:2010.06365v1 (2020). Journal version: Annales Henri Poincaré 23 (2022), 3791–3838, DOI 10.1007/s00023-022-01187-9. arXiv:2010.06365v1, Section 13, printed and PDF p. 35, paragraph beginning “The main question that remains unanswered at this point is whether our family of entanglement criteria is complete,” specifically the two-party case. Section 11, pp. 28–29, distinguishes completeness with an index permutation.

## Definitions and assumptions

    The local dimensions are finite. The state is a positive semidefinite matrix $\rho$ of trace $1$ and is entangled when it lies outside the real convex hull of products $\rho_1\otimes\rho_2$ of local density matrices. Write $S_1^d=(M_d(\mathbb C),\|\cdot\|_1)$, with $\|X\|_1=\operatorname{Tr}\sqrt{X^*X}$, and $\ell_2^n=(\mathbb C^n,\|\cdot\|_2)$. A complex tester is a complex-linear map $\mathcal E:S_1^d\to\ell_2^n$ of operator norm exactly $1$. In finite dimension this means $\|\mathcal E(X)\|_2\le\|X\|_1$ for all $X$ and equality for some nonzero $X$. The output uses the complex projective tensor norm
    
    $$\|z\|_\pi=\inf\left\{\sum_k\|a_k\|_2\|b_k\|_2:z=\sum_k a_k\otimes b_k\right\},$$
    
    where the decompositions are finite. These definitions agree with Definition 2.1, the Schatten 1-norm in Section 2, and Definition 3.1 of the paper.

## Source attribution

Authors: Maria Anastasia Jivulescu, Cécilia Lancien, Ion Nechita

Location: arXiv:2010.06365v1, Section 13, printed and PDF p. 35, paragraph beginning “The main question that remains unanswered at this point is whether our family of entanglement criteria is complete,” specifically the two-party case. Section 11, pp. 28–29, distinguishes completeness with an index permutation.

Jivulescu, Lancien and Nechita posed the unpermuted completeness question in Section 13 after proving a permutation-assisted bipartite result in Theorem 11.1. Trureturing later refuted the two-party case at the fixed revision linked in the prior-solution reference, using an entangled Werner state of two three-level systems that every pair of complex testers misses. This counterexample also refutes the universal question over all party counts.

Previous manuscript commit: `7c5afb910fa02b1ca60f778add6bb1575e1638ef`

## 中文题面

对任意有限维双体量子系统 $\mathbb C^{d_1}\otimes\mathbb C^{d_2}$ 上的纠缠态 $\rho$，是否都存在有限输出维数 $n_1,n_2$ 及复线性纠缠测试器 $\mathcal E_i:S_1^{d_i}\to\ell_2^{n_i}$（$i=1,2$），使得

$$\bigl\|(\mathcal E_1\otimes\mathcal E_2)(\rho)\bigr\|_{\ell_2^{n_1}\otimes_\pi\ell_2^{n_2}}>1?$$

两个测试器直接作用于 $\rho$ 的原始两个矩阵因子，无任何预先的指标置换。本题是第 13 节完备性问题的双体情形。
