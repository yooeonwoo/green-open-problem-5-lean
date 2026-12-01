# Gowers's Quasirandom Group Bound for $\mathrm{SL}_2(\mathbb{F}_p)$ (Green's Open Problem 5) in Lean 4

A standalone, sorry-free Lean 4 (`v4.35.0-rc2` / Mathlib `v4.35.0-rc2`) formalization of **W. T. Gowers's (2008) theorem** on product-free subsets of $\mathrm{SL}_2(\mathbb{F}_p)$ (`Green5.green_5.variants.gowers_sl_two` from [`FormalConjectures/GreensOpenProblems/5.lean`](https://github.com/google-deepmind/formal-conjectures/blob/main/FormalConjectures/GreensOpenProblems/5.lean)):

> There exists $C > 0$ such that for every prime $p$ and every product-free subset $S \subseteq \mathrm{SL}_2(\mathbb{F}_p)$,
> $$|S| \le C \, |\mathrm{SL}_2(\mathbb{F}_p)|^{8/9}.$$

The compared `Challenge` declaration asserts this existential statement; the internal proof establishes it with the explicit witness $C = 3$.

## Proof Overview

1. **Frobenius (1901) minimum representation dimension**: Using elementary transvections and Fourier projectors for the order-$p$ unipotent element $U(1) = \begin{pmatrix} 1 & 1 \\ 0 & 1 \end{pmatrix}$, any nontrivial complex representation of $\mathrm{SL}_2(\mathbb{F}_p)$ (odd prime $p$) has a nontrivial eigenvalue $\zeta^{k_0}$ of $\rho(U(1))$, whose conjugates under the diagonal torus $T(a)$ yield at least $(p - 1)/2$ distinct eigenvalues and hence $\dim_{\mathbb{C}} V \ge (p - 1)/2$.
2. **Gowers (2008) spectral mixing bound**: Applying `Matrix.IsHermitian.eigenvectorBasis` to the projected Cayley operator $H' = Q R^* R Q$ on $(\mathbb{C}\mathbf{1})^\perp$, left-regular invariance of the top eigenspace gives $d \lambda_{\max} \le n |S|$, while product-freeness ($0 = \langle \mathbf{1}_S, R \mathbf{1}_S \rangle$) gives $|S|^6 / n^2 \le \lambda_{\max} |S|^2$, hence $d |S|^3 \le n^3$. Combined with $n = |\mathrm{SL}_2(\mathbb{F}_p)| \le p^3$, this yields $|S| \le 3 n^{8/9}$ for all primes $p$.

## Verification

- `lake build`
- `lake env leanchecker Solution`
- Standard Lean axioms only: `propext`, `Classical.choice`, `Quot.sound` (zero `sorry`, zero `native_decide`).

## References

- W. T. Gowers, *Quasirandom groups*, Combin. Probab. Comput. **17**(3) (2008), 363–387, [doi:10.1017/S0963548307008826](https://doi.org/10.1017/S0963548307008826).
- B. Green, *100 Open Problems* (2024), Problem 5.

## License

Apache License 2.0. Statement definitions adapted from `google-deepmind/formal-conjectures` (Copyright The Formal Conjectures Authors).

## Development & Verification
- **Production:** Under human maintainer direction (`Eonwoo Yoo`), the AI coding agent (`AI-assisted Lean 4 formalization (gemini-4-neon)`) drafted the original Lean 4 proof modules and packaging from the cited mathematical sources and pinned upstream statements.
- **Self-assessment:** The maintainer (`Eonwoo Yoo`) audited statement and definition fidelity, Mathlib-only source originality, `0 sorry` outside `Challenge.lean`, standard axioms (`propext`, `Classical.choice`, `Quot.sound`), and independent verification via `lake build`, `leanchecker`, and Palomar Comparator (Lean, NanoDa, and con-ron). No independent human domain-expert mathematical referee has reviewed the proof.
