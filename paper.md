---
title: "Asymptotic Dirichlet Pólya Inequality for Strictly Convex Domains in All Dimensions via Exterior Scattering and Vaaler Minorants"
description: "An independent, self-contained exterior-scattering and Vaaler-minorant proof of the all-dimension (d >= 2) one-sided two-term Weyl upper bound N_D <= W_d - (1/3) B_d + o(k^{d-1}) and asymptotic Dirichlet Pólya inequality for smooth strictly convex domains without periodic-billiard hypotheses, with a standalone Lean 4 conditional algebraic assembly."
author: "Michaël Perreault"
date: "2026-12-26"
format: "article"
mainfont: "Latin Modern Roman"
mainfontoptions: "SmallCapsFont=Latin Modern Roman Caps"
sansfont: "Latin Modern Sans"
monofont: "Latin Modern Mono"
greekfont: "cmunrm.otf"
greekfontoptions: "BoldFont=cmunbx.otf,ItalicFont=cmunti.otf,BoldItalicFont=cmunbi.otf"
toc: false
header_footer_policy: "all"
footer: "© 2026 Michaël Perreault · CC BY 4.0"
pageof: true
date_footer: "YYYY-MM-DD"
header_title: "Asymptotic Dirichlet Pólya in all dimensions"
---

Michaël Perreault, ORCID 0009-0003-0017-7658, Independent researcher.

**Abstract.** Let $d \ge 2$ and let $\Omega \subset \mathbb{R}^d$ be a bounded open strictly convex domain with $C^\infty$ boundary $\partial\Omega$ having positive definite second fundamental form. Without any periodic-billiard hypothesis, symmetry, or real-analyticity, this paper gives an independent exterior-scattering and Vaaler-minorant proof of the unconditional bound
$$N_D(\Omega, k^2) \le W_d(\Omega, k^2) - \frac{1}{3}\, B_d(\Omega, k^2) + o(k^{d-1}) \qquad (k \to \infty),$$
yielding $N_D(\Omega, k^2) < W_d(\Omega, k^2)$ for $k \ge K_0(\Omega)$. Stronger unconditional bounds ($1/2$ in all $d \ge 2$ and $3/5$ in $d = 2$) for all smooth domains were already proved by Filonov and Safarov [FS10] (with [Vor94] and [GK12]); here we give a self-contained exterior proof combining inside-outside spectral duality (uniform forbidden-arc form comparison and resolvent-power trace smoothness [Yaf07]), the degree-2 Vaaler minorant (mean $1/3$), two-term exterior scattering-phase asymptotics, $p = 1, 2$ double-normal measure-zero geometry, and coherent-state trace asymptotics ([GRI19, Proposition 3.3] on transverse rays, time reversal $S^* = J S J$, dominated convergence, and a compact-lift exterior tail). A C++17 unit-ball calculation ($d = 2, \dots, 6$) and a standalone Lean 4 package (`PolyaConvexAllDim`, zero `sorry`) accompany the paper. Version 1.1 repairs the proofs of Theorem 1 and Lemma 3 and updates the literature positioning to credit [FS10] and [GK12]; see the Version history.

**Keywords.** Pólya's conjecture; Dirichlet Laplacian; Weyl asymptotics; strictly convex domains; inside-outside duality; spectral shift function; exterior scattering matrix; Vaaler trigonometric minorant; coherent states; Lean 4.

*Version 1.1, 2026-12-26. DOI: [doi:10.5281/zenodo.25422489](https://doi.org/10.5281/zenodo.25422489). This work is licensed under CC BY 4.0; the accompanying code is MIT-licensed.*

# Introduction {#sec.intro}

Let $d \ge 2$ and let $\Omega \subset \mathbb{R}^d$ be a bounded open domain with $C^\infty$ boundary $\partial\Omega$. Denote by $|\Omega| = \mathrm{Vol}_d(\Omega)$ its $d$-dimensional volume, by $|\partial\Omega| = \mathrm{Vol}_{d-1}(\partial\Omega)$ its boundary $(d-1)$-area, by $\omega_n := \pi^{n/2}/\Gamma(n/2 + 1)$ the volume of the unit ball $\mathbb{B}^n \subset \mathbb{R}^n$, and by
$$N_D(\Omega, k^2) := \#\big\{ j \ge 1 : \lambda_j^D(\Omega) \le k^2 \big\}$$
the eigenvalue counting function of the interior Dirichlet Laplacian $-\Delta_D^\Omega$, counted with multiplicity. Weyl's law [Wey11] states that $N_D(\Omega, k^2) \sim W_d(\Omega, k^2)$ as $k \to \infty$, where the Weyl volume and boundary terms are
$$W_d(\Omega, k^2) := \frac{\omega_d |\Omega|}{(2\pi)^d}\, k^d, \qquad B_d(\Omega, k^2) := \frac{\omega_{d-1} |\partial\Omega|}{4(2\pi)^{d-1}}\, k^{d-1}.$$
Pólya conjectured in 1954 [Pol54] that $N_D(\Omega, k^2) \le W_d(\Omega, k^2)$ holds for every bounded domain $\Omega$ and every $k > 0$, proving it for plane-tiling domains [Pol61]. Under Ivrii's non-periodicity hypothesis that the set of periodic interior billiard trajectories in $\Omega$ has Liouville measure zero, the full two-term Weyl asymptotic $N_D(\Omega, k^2) = W_d(\Omega, k^2) - B_d(\Omega, k^2) + o(k^{d-1})$ holds [Ivr80, Mel80], which immediately implies $N_D(\Omega, k^2) < W_d(\Omega, k^2)$ for all sufficiently large $k$. Although proving Ivrii's full zero-measure billiard hypothesis for all periods remains open for general smooth strictly convex domains in $\mathbb{R}^d$ (3-periodic trajectories have Liouville measure zero in every $d \ge 2$ [Ryc89, Sto91, Woj94, Vor94] and 4-periodic trajectories have measure zero in $d = 2$ [GK12], while all $p \ge 5$ in $d = 2$ and $p \ge 4$ in $d \ge 3$ remain unresolved), Filonov and Safarov [FS10, Theorem 1.4 and proof of Theorem 2.1 at (2.3)] already established unconditional one-sided and two-sided asymptotic Pólya bounds without periodic-billiard assumptions: for every bounded smooth Euclidean domain $\Omega \subset \mathbb{R}^d$ ($d \ge 2$), combining [FS10] with [Vor94] yields $|N_b(\Omega, k^2) - W_d(\Omega, k^2) - s_b B_d(\Omega, k^2)| \le \frac{1}{2} B_d(\Omega, k^2) + o(k^{d-1})$ ($b \in \{D, N\}$, $s_D = -1$, $s_N = +1$, so $N_D \le W_d - \frac{1}{2} B_d + o(k^{d-1})$), and in $d = 2$, Glutsyuk and Kudryashov [GK12, Theorem 2] further remove 4-reflection cycles to tighten this to $|N_b - W_2 - s_b B_2| \le \frac{2}{5} B_2 + o(k)$ (giving $N_D \le W_2 - \frac{3}{5} B_2 + o(k)$).

The main result of this paper provides an independent, self-contained exterior-scattering and Vaaler-minorant proof for smooth strictly convex domains that bypasses interior periodic-billiard dynamics for $p \ge 3$ completely by working on the **exterior** domain $\Omega^c := \mathbb{R}^d \setminus \overline{\Omega}$, where strict convexity guarantees that every exterior billiard trajectory reflects at most once and escapes to infinity.

```{=latex}
\renewcommand{\thetheorem}{A}
\begin{theorem}[unconditional all-dimension one-sided two-term Weyl bound]\label{thm:A}
```

*Let $d \ge 2$, and let $\Omega \subset \mathbb{R}^d$ be any bounded open strictly convex domain whose boundary $\partial\Omega$ is $C^\infty$ and has strictly positive definite second fundamental form at every point. Without any assumption on periodic interior billiard trajectories, symmetry, separability, or real-analyticity,*
$$N_D(\Omega, k^2) \le W_d(\Omega, k^2) - \frac{1}{3}\, B_d(\Omega, k^2) + o(k^{d-1}) \qquad \text{as } k \to \infty.$$
*In particular, there exists a finite (non-effective) threshold $K_0(\Omega) < \infty$ such that the strict Dirichlet Pólya inequality holds for all $k \ge K_0(\Omega)$:*
$$N_D(\Omega, k^2) < W_d(\Omega, k^2) = \frac{\omega_d |\Omega|}{(2\pi)^d}\, k^d \qquad \text{for all } k \ge K_0(\Omega).$$

```{=latex}
\end{theorem}
\renewcommand{\thetheorem}{\arabic{theorem}}
\setcounter{theorem}{0}
```

<!-- statement
id: thm-A
label: PROVED
-->

Theorem A is strictly **non-effective** and carries an $o(k^{d-1})$ remainder: no quantitative remainder rate sharper than $o(k^{d-1})$, no explicit formula for $K_0(\Omega)$, and no all-$k$ Pólya inequality are claimed. Its proof combines five links:

1. **Inside-outside spectral duality (Section 2, Theorem 1):** For every smooth bounded domain $\Omega \subset \mathbb{R}^d$ ($d \ge 2$) with connected exterior and every $k > 0$ with $k^2 \notin \sigma(H_{\mathrm{int}}^D)$,
   $$s_{\mathrm{ext}}^D(\Omega, k^2) - N_D(\Omega, k^2) = \sum_{m=1}^\infty \left\{\frac{-\theta_m(k)}{2\pi}\right\},$$
   where $\{e^{i\theta_m(k)}\}_{m=1}^\infty$ are the eigenvalues of the exterior Dirichlet scattering matrix $S(k)$ and $\{x\} := x - \lfloor x \rfloor \in [0, 1)$. Section 2 gives a self-contained proof in all $d \ge 2$ via the monotone delta-shell homotopy $H^{(r)} = -\Delta + r^{-1}\delta_{\partial\Omega}$ ($r \in [0, \infty]$), boundary conjugation by $\Lambda^{1/2} = (1 - \Delta_{\partial\Omega})^{1/4}$, uniform forbidden-arc form comparison $H(k) + L C(k) \ge 0$ (yielding $\cot(a/2) \ge -L$, so no turn disappears at $2\pi$), holomorphic functional calculus for the trace-norm continuous normalized phase sum $F$, $L^1$-continuity of the spectral shift function $\xi$ via [Yaf07, Theorem 2.6 and Corollary 2.7] at resolvent power $m > d + 2$, and smoothness of $\xi^{(m)}$ via the boundary trace of $\partial_z^{m-1}(M_r^{-1} M_r')$.
2. **Global degree-2 Vaaler minorant (Section 3, Theorem 2 and Corollary 1):** An elementary analytic proof of the trigonometric minorant $P(x) \le \{x\}$ with $P(0) = 0$ and mean $a_1 + a_2 = 1/3$ yields, for every $k > 0$ (including interior Dirichlet eigenvalues by right limits of the trace inequality, without asserting continuity of $F$ across interior eigenvalues),
   $$\begin{aligned}
   N_D(\Omega, k^2) \le s_{\mathrm{ext}}^D(\Omega, k^2) &- a_1\,\mathrm{Re}\,\mathrm{Tr}(I - S(k)) - a_2\,\mathrm{Re}\,\mathrm{Tr}(I - S(k)^2) \\
   &- b_1\,\mathrm{Im}\,\mathrm{Tr}(S(k) - I) - b_2\,\mathrm{Im}\,\mathrm{Tr}(S(k)^2 - I).
   \end{aligned}$$
3. **Classical exterior scattering-phase asymptotics (Section 4, Theorem 3):** Because $\Omega$ is strictly convex, $\Omega^c$ is non-trapping, and classical scattering theory yields $s_{\mathrm{ext}}^D(\Omega, k^2) = W_d(\Omega, k^2) + B_d(\Omega, k^2) + o(k^{d-1})$ unconditionally in every dimension $d \ge 2$ (odd and even, including $d = 2$).
4. **Classical scattering geometry for $p = 1, 2$ (Section 5, Lemmas 1 and 2):** The classical scattering map $\kappa$ is an exact symplectomorphism of the interacting shadow region $\mathcal{I} \subset T^* S^{d-1}$ of Liouville volume $\mathrm{Vol}_{2d-2}(\mathcal{I}) = \omega_{d-1}|\partial\Omega|$ (so $(k/(2\pi))^{d-1}\mathrm{Vol}_{2d-2}(\mathcal{I}) = 4 B_d$). An elementary Euclidean double-normal argument shows that $\mathcal{P}'_1 = \emptyset$ and that every $2$-periodic point in $\mathcal{P}'_2$ lies on the $(d-1)$-dimensional graph $\Gamma_{\mathrm{back}}$ of double normals, giving $\mathrm{Vol}_{2d-2}(\mathcal{P}'_1) = \mathrm{Vol}_{2d-2}(\mathcal{P}'_2) = 0$ in every $d \ge 2$.
5. **Coherent-state trace asymptotics (Section 5, Lemma 3):** Invoking [GRI19, Proposition 3.3] exclusively pointwise on individual transverse rays (without invoking Proposition 4.1 or its periodic-orbit hypothesis (2.6)) and using time reversal $S(k)^* = J S(k) J$ to avoid operator iteration completely for $p = 2$, an explicitly normalized rotational-cap coherent-state frame combines unitarity and dominated convergence on bounded impact sets (deleting tangent rays and $\mathcal{P}'_2$ of measure zero) with angular integration by parts, a compact cutoff lift, and the non-trapping exterior resolvent on missing lines to prove $\mathrm{Tr}(I - S(k)^p) = 4 B_d(\Omega, k^2) + o(k^{d-1})$ for $p = 1, 2$, and hence $\mathrm{Tr}\, Q_D(k) = \frac{4}{3} B_d(\Omega, k^2) + o(k^{d-1})$.

Combining these five links flips the positive exterior boundary term $+B_d$ into a strict negative interior deficit:
$$W_d + B_d - 4(a_1 + a_2) B_d + o(k^{d-1}) = W_d + \Big(1 - \frac{4}{3}\Big) B_d + o(k^{d-1}) = W_d - \frac{1}{3}\, B_d + o(k^{d-1}).$$

Why does degree $N = 2$ sit at the exact unconditional threshold? For any trigonometric minorant $P_N(x) \le \{x\}$ of degree $N$ with $P_N(0) = 0$, the maximal mean is $\bar{P}_N = \frac{N}{2(N+1)}$ [Vaa85, Theorem 18], yielding the boundary coefficient $1 - 4\bar{P}_N = -\frac{N-1}{N+1}$. At $N = 1$, the boundary term cancels to $0 \cdot B_d + o(k^{d-1})$, leaving the sign of the remainder uncontrolled. At $N = 2$, the coefficient becomes $-1/3 < 0$, while the trace asymptotic requires $\mathrm{Vol}_{2d-2}(\mathcal{P}'_p) = 0$ only for $p = 1, 2$, which holds unconditionally by elementary Euclidean geometry in all $d \ge 2$. At $N = 3$, although 3-periodic billiard trajectories have measure zero in all $d \ge 2$ [Ryc89, Sto91, Woj94, Vor94], sharpening $-B_d/3$ to $-B_d/2$ via $P_3$ would additionally require controlling the $p = 3$ scattering trace $\mathrm{Tr}(I - S(k)^3)$ and $\mathrm{Vol}_{2d-2}(\mathcal{P}'_3) = 0$, which Theorem A neither requires nor proves; at $N \ge 4$ in $d \ge 3$ (and $N \ge 5$ in $d = 2$), the corresponding periodic-orbit measure-zero statements remain open. Equally important, the method produces a one-sided upper bound without proving the full two-term Weyl law because a continuous minorant can satisfy $P(0) = 0$ (making $\textstyle\sum_m P(-\theta_m/(2\pi))$ converge absolutely via $S(k) - I \in \mathfrak{S}_1$), whereas any continuous majorant $Q(x) \ge \{x\}$ must satisfy $Q(0) \ge \lim_{x \to 1^-} \{x\} = 1$, causing $\textstyle\sum_m Q(-\theta_m/(2\pi))$ to diverge since infinitely many eigenphases accumulate at $0^-$.

\begin{figure}[H]
\centering
\includegraphics[width=0.96\linewidth]{figures/fig1_vaaler_minorant.pdf}
\caption{(a) The degree-2 Vaaler minorant $P_2(x) \le \{x\}$ (red) touching the sawtooth $\{x\}$ (navy) at $x \in \{0, 1/3, 2/3\}$ with mean $1/3$, compared with the degree-1 minorant $P_1(x)$ (dashed teal, mean $1/4$) and the non-negative gap shaded in amber. (b) Boundary coefficient $1 - 4\bar{P}_N = -(N-1)/(N+1)$ against minorant degree $N$, highlighting $N = 2$ as the lowest degree that achieves a strict negative deficit ($-1/3$) using only elementary $p = 1, 2$ geometry across all $d \ge 2$.}
\end{figure}

Figure 1 summarizes both the analytic geometry of $P_2$ and the role of degree $N = 2$. In panel (a), the three contact points $0, 1/3, 2/3$ pin down the exact degree-2 polynomial and lift its mean from $1/4$ (at $N = 1$) to $1/3$. In panel (b), that lift moves the assembled boundary coefficient from $0$ into the strictly negative region at $-1/3$, below which every further step requires periodic-orbit trace control for $p \ge 3$.

## Positioning against classical and recent literature {#sec.positioning}

Theorem A is distinct from three neighboring bodies of work.

First, classical exterior scattering asymptotics [MR78, MR79, PP82, Mel88, Rob94, Rob96, Chr98, GMWZ24] establish $s_{\mathrm{ext}}^D = W_d + B_d + o(k^{d-1})$, whose second term has a **plus** sign (opposite to Dirichlet Pólya). Gell-Redman and Ingremeau [GRI19, Proposition 4.1 and Section 5] establish the coherent-state trace framework for $\mathrm{Tr}(S(k)^p - I)$ under Ivrii's billiard hypothesis for all periods $p \ge 1$ and run the scattering-phase implication in the reverse direction, combining that equidistribution with Ivrii's interior two-term Weyl law $N_D = W_d - B_d + o(k^{d-1})$ to re-derive $s_{\mathrm{ext}}^D = W_d + B_d + o(k^{d-1})$. Theorem A reverses this arrow: by pairing the unconditional exterior expansion of $s_{\mathrm{ext}}^D$ with the degree-2 Vaaler minorant, only [GRI19, Proposition 3.3] on individual transverse rays is needed (without invoking [GRI19, Proposition 4.1] or its periodic-orbit hypothesis), time reversal $S^* = J S J$ reduces $p = 2$ to single-bounce propagation without iteration, and Lemma 2 discharges the $p = 1, 2$ periodic-ray null sets unconditionally in all $d \ge 2$.

Second, Safarov [Saf88] and Safarov and Vassiliev [SV97, Chapter 1, Theorems 1.6.1 and 1.8.5, Section 1.8] establish two-term asymptotics without Ivrii's non-periodicity condition of the form
$$W_d(k) - B_d(k) + Q_-(k)\, k^{d-1} - o(k^{d-1}) \le N_D(\Omega, k^2) \le W_d(k) - B_d(k) + Q_+(k)\, k^{d-1} + o(k^{d-1}),$$
where $Q_\pm(k)$ are bounded oscillating functionals determined by the Liouville measure and primitive periods of the set of absolutely periodic interior billiard trajectories. On manifolds with boundary where that periodic set has large measure at short periods, $Q_+(k) k^{d-1}$ can cancel $-B_d(k)$ (for instance on the round Dirichlet hemisphere $S_+^d$, where all geodesics are $2\pi$-periodic and eigenvalue clusters produce jumps of size $\sim 2 B_d(k)$ up to $N_D = \binom{\ell + d - 1}{d}$, matching $W_d(S_+^d, \ell(\ell + d - 1)) = [\ell(\ell + d - 1)]^{d/2}/d!$ through order $\ell^{d-1}$ so that $\limsup (N_D - W_d)/B_d = 0$, eliminating the $-B_d$ deficit). On bounded smooth Euclidean domains $\Omega \subset \mathbb{R}^d$ ($d \ge 2$), however, Filonov and Safarov [FS10, Theorem 1.4 and proof of Theorem 2.1 at (2.3)] proved that bounding the correction $Q_b$ does **not** require excluding periodic families of all lengths: decomposing the unit cosphere section into primitive $j$-reflection periodic sets $M_j$ yields $\sup_\lambda |Q_b(\lambda)| \le \frac{\pi}{(2\pi)^d} \sum_{j \ge 1} |M_j|/j$. Because no interior straight line closes without reflection ($j = 1$) and $2$-reflection cycles lie in the null normal-incidence section ($j = 2$), elementary exclusions alone already bound $|Q_b| \le \frac{2}{3} B_d$ (giving $c = 1/3$); using [Vor94] to remove $M_3$ yields the published Filonov-Safarov bound $|N_b - W_d - s_b B_d| \le \frac{1}{2} B_d + o(k^{d-1})$ (so $N_D \le W_d - \frac{1}{2} B_d + o(k^{d-1})$ and $N_N \ge W_d + \frac{1}{2} B_d + o(k^{d-1})$) unconditionally for all bounded smooth domains in every $d \ge 2$. In $d = 2$, Glutsyuk and Kudryashov [GK12, Theorem 2] remove $M_4$ for piecewise $C^4$ boundaries, sharpening the planar bound to $|N_b - W_2 - s_b B_2| \le \frac{2}{5} B_2 + o(k)$, i.e. $N_D \le W_2 - \frac{3}{5} B_2 + o(k)$ and $N_N \ge W_2 + \frac{3}{5} B_2 + o(k)$. Theorem A makes no priority claim over [FS10] or [GK12]; rather, it gives an independent, self-contained exterior-scattering and Vaaler-minorant proof of $N_D \le W_d - \frac{1}{3} B_d + o(k^{d-1})$ for strictly convex domains without invoking interior wave parametrices or [Vor94]. Similarly, Safarov's parameter-uniform Fourier-Tauberian bound [Saf01, Section 3, eqs. (3.11), (3.16), (3.18)] yields $N_D(\Omega, k^2) \le W_d(\Omega, k^2) + C k^{d-1}\ln k$, with a positive remainder above $W_d$ rather than a negative boundary deficit.

Third, other progress on Dirichlet Pólya's conjecture includes the all-dimension Euclidean ball theorem of Filonov, Levitin, Polterovich and Sher [FLPS23] (incorporating Filonov's preprint [Fil22] and circular sectors), Frank and Larson's Riesz-mean inequalities for $\gamma < 1$ on general convex domains [FL24] (which do not directly yield $\gamma = 0$ spectral counting bounds), Tang and Wang's strict planar theorem for simply connected domains via two-dimensional conformal exhaustion [TW26] (strictly $d = 2$), and the unrefereed December 2026 Zenodo preprints of Wu and Peng [WP26a, WP26b, WP26c], dated 15 and 17 December 2026, which treat compact flat and hyperbolic manifolds as well as convex bodies in dimensions $d = 2, 3$ via half-wave billiard propagation and slab comparisons. These preprints [WP26a, WP26b, WP26c] are cited neutrally; they use a different method restricted to $d = 2, 3$ for convex bodies, and no priority claim is made over them in $d = 2, 3$.

# Link 1: Exact inside-outside spectral duality in all dimensions {#sec.duality}

Let $d \ge 2$ and let $\Omega \subset \mathbb{R}^d$ be a bounded open domain with $C^\infty$ boundary $\partial\Omega$ and connected exterior $\Omega^c := \mathbb{R}^d \setminus \overline{\Omega}$. Throughout this paper, all $L^2$ inner products $\langle u, v \rangle$ are antilinear in the first slot and linear in the second. Inside-outside spectral duality was introduced by Doron and Smilansky [DS92], proved for planar billiards by Eckmann and Pillet [EP95, EP97], and placed in the boundary-triplet and Birman-Schwinger framework by Behrndt, Malamud and Neidhardt [BMN08], Pushnitski [Pus11], Behrndt, Exner and Lotoreichik [BEL14], and Behrndt, Grubb, Langer and Lotoreichik [BGLL15]. This section gives a self-contained proof in every dimension $d \ge 2$ that closes the essential-spectrum phase lift via a uniform forbidden-arc form comparison and fixes the integer ambiguity directly from resolvent-power trace smoothness [Yaf07].

Let $H_0 := -\Delta$ on $L^2(\mathbb{R}^d)$ with domain $H^2(\mathbb{R}^d)$. For each coupling parameter $r \in (0, \infty)$ (writing $\alpha = r^{-1} \in (0, \infty)$), define the self-adjoint delta-shell operator $H^{(r)} := -\Delta + r^{-1} \delta_{\partial\Omega}$ on $L^2(\mathbb{R}^d)$ through the closed, non-negative, densely defined quadratic form
$$q^{(r)}(u) := \int_{\mathbb{R}^d} |\nabla u(x)|^2\, dx + r^{-1} \int_{\partial\Omega} |\gamma u(y)|^2\, dS(y), \qquad \mathrm{Dom}(q^{(r)}) = H^1(\mathbb{R}^d),$$
where $\gamma: H^1(\mathbb{R}^d) \to H^{1/2}(\partial\Omega) \hookrightarrow L^2(\partial\Omega)$ is the boundary trace map. At the free endpoint $r = \infty$ ($\alpha = 0$), $H^{(\infty)} := H_0$; at the decoupled Dirichlet endpoint $r = 0$ ($\alpha = \infty$), the monotone form limit is
$$H^{(0)} := H_\infty := H_{\mathrm{int}}^D \oplus H_{\mathrm{ext}}^D \quad \text{on } L^2(\Omega) \oplus L^2(\Omega^c), \qquad \mathrm{Dom}(q^{(0)}) = H_0^1(\Omega) \oplus H_0^1(\Omega^c).$$

Working in the Gelfand triple $H^{1/2}(\partial\Omega) \hookrightarrow L^2(\partial\Omega) \hookrightarrow H^{-1/2}(\partial\Omega)$, extend the $L^2(\partial\Omega)$ inner product to the duality pairing $\langle \cdot, \cdot \rangle$ between $H^{1/2}(\partial\Omega)$ and $H^{-1/2}(\partial\Omega)$. Let $\Lambda := (1 - \Delta_{\partial\Omega})^{1/2}$ on $L^2(\partial\Omega)$ be the positive elliptic self-adjoint pseudodifferential operator of order $1$ associated with the induced boundary Laplacian $\Delta_{\partial\Omega}$; its square root $\Lambda^{1/2}$ gives unitary isomorphisms $H^{1/2}(\partial\Omega) \to L^2(\partial\Omega)$ and $L^2(\partial\Omega) \to H^{-1/2}(\partial\Omega)$ for the canonical Sobolev norms. For $z \in \mathbb{C} \setminus [0, \infty)$, put $R_0(z) := (H_0 - z)^{-1}$, $R_r(z) := (H^{(r)} - z)^{-1}$, and $\mathcal{V}(z) := \gamma R_0(z)\gamma^*: H^{-1/2}(\partial\Omega) \to H^{1/2}(\partial\Omega)$. For $k > 0$, let $R_0(k^2 + i0) := \lim_{\varepsilon \downarrow 0} R_0(k^2 + i\varepsilon)$ be the outgoing free resolvent, let $\mathcal{V}_k := \gamma R_0(k^2 + i0)\gamma^* = \mathcal{A}_k + i \mathcal{B}_k$ with $\mathcal{A}_k := \mathrm{Re}\,\mathcal{V}_k$ and $\mathcal{B}_k := \mathrm{Im}\,\mathcal{V}_k$, and let $\Gamma_0(k): H^{-1/2}(\partial\Omega) \to L^2(S^{d-1})$ be the far-field restriction map
$$(\Gamma_0(k) w)(\omega) := \frac{k^{(d-2)/2}}{\sqrt{2}\,(2\pi)^{(d-1)/2}} \int_{\partial\Omega} e^{-i k \omega \cdot y}\, w(y)\, dS(y).$$
Because the outgoing free resolvent has imaginary part $\mathrm{Im}\,R_0(k^2 + i0)(x, y) = \pi (2\pi)^{-d} \int_{\mathbb{R}^d} e^{i\xi\cdot(x-y)}\,\delta(|\xi|^2 - k^2)\,d\xi = \frac{k^{d-2}}{4(2\pi)^{d-1}} \int_{S^{d-1}} e^{i k \omega \cdot (x - y)}\,d\omega$, this normalization satisfies $\mathcal{B}_k = \mathrm{Im}\,\mathcal{V}_k = \frac{1}{2}\, \Gamma_0(k)^* \Gamma_0(k) \ge 0$ (see [Yaf10, BEL14]).

Conjugate the layer operator $\mathcal{V}_k + r I$ on both sides by $\Lambda^{1/2}$ so that every coupling $r \in [0, \infty)$ acts on the single Hilbert space $L^2(\partial\Omega)$. Define the scaled operators
$$G(k) := \frac{1}{\sqrt{2}}\,\Lambda^{1/2}\Gamma_0(k)^*: L^2(S^{d-1}) \to L^2(\partial\Omega), \qquad G(k)^* = \frac{1}{\sqrt{2}}\,\Gamma_0(k)\Lambda^{1/2}: L^2(\partial\Omega) \to L^2(S^{d-1}),$$
$$H(k) := \Lambda^{1/2}\mathcal{A}_k\Lambda^{1/2}, \qquad C(k) := \Lambda^{1/2}\mathcal{B}_k\Lambda^{1/2} = G(k) G(k)^* \ge 0,$$
$$M_r(k) := \Lambda^{1/2}(\mathcal{V}_k + r I)\Lambda^{1/2} = H(k) + r\Lambda + i C(k) \qquad (r \in [0, \infty)),$$
where $H(k)$ is bounded self-adjoint on $L^2(\partial\Omega)$, $r\Lambda \ge 0$ is self-adjoint with domain $H^1(\partial\Omega)$ (form domain $H^{1/2}(\partial\Omega)$) for $r > 0$ and $0$ for $r = 0$, and $C(k) = G(k) G(k)^*$ is smoothing (hence trace class) and non-negative on $L^2(\partial\Omega)$, with $G(k)$ and $G(k)^*$ trace class and depending real-analytically on $k > 0$. At negative energy $z = -1$, the single-layer operator $\mathcal{V}(-1) = \gamma R_0(-1)\gamma^*$ is strictly coercive on $H^{-1/2}(\partial\Omega)$ (its unscaled principal symbol is $\frac{1}{2|\xi'|}$ by integration in the normal frequency, and $\langle \mathcal{V}(-1) w, w \rangle = \|R_0(-1)\gamma^* w\|_{H^1(\mathbb{R}^d)}^2$), so
$$H_i := \Lambda^{1/2}\mathcal{V}(-1)\Lambda^{1/2} \ge c_0 I \quad \text{on } L^2(\partial\Omega)$$
for some constant $c_0 = c_0(\Omega) > 0$. By the first resolvent identity $R_0(k^2 + i0) - R_0(-1) = (k^2 + 1) R_0(k^2 + i0) R_0(-1)$, the change of spectral parameter gains two elliptic orders in the bulk and hence two boundary orders on $\partial\Omega$: $\mathcal{V}_k - \mathcal{V}(-1)$ is a classical pseudodifferential operator of order $-3$ on $\partial\Omega$, so
$$P(k) := \Lambda^{1/2}\big(\mathcal{V}_k - \mathcal{V}(-1)\big)\Lambda^{1/2} = -K(k) + i C(k)$$
defines a norm-continuous (in fact real-analytic) family of compact (order $-2$) operators on $L^2(\partial\Omega)$ for $k > 0$, with $K(k) = K(k)^* \in \mathfrak{S}_\infty(L^2(\partial\Omega))$ and
$$H(k) = H_i - K(k) \ge c_0 I - K(k), \qquad M_r(k) = (H_i + r\Lambda) + P(k).$$

By the stationary Lippmann-Schwinger / Krein resolvent formula, for every $r \in (0, \infty)$ and $k > 0$ (and at $r = 0$ for every $k > 0$ with $k^2 \notin \sigma(H_{\mathrm{int}}^D)$, where $M_0(k)$ is boundedly invertible by Step 1 below), the unitary scattering matrix $S^{(r)}(k)$ of the pair $(H^{(r)}, H_0)$ on $L^2(S^{d-1})$ is
$$S^{(r)}(k) = I - i\,\Gamma_0(k)\big(\mathcal{V}_k + r I\big)^{-1}\Gamma_0(k)^* = I - 2i\, G(k)^* M_r(k)^{-1} G(k),$$
with $S^{(\infty)}(k) = I$ and $S(k) := S^{(0)}(k)$ the exterior Dirichlet scattering matrix. Unitarity follows directly from $M_r(k) - M_r(k)^* = 2i C(k) = 2i G(k) G(k)^*$, and $S(k) - I \in \mathfrak{S}_1(L^2(S^{d-1}))$ extends real-analytically in trace norm to all $k > 0$ because the outgoing exterior Dirichlet problem has no real poles.

Viewing $L^2(\Omega^c) \subset L^2(\mathbb{R}^d)$ by extension by $0$ on $\Omega$, identify $f(H_{\mathrm{ext}}^D)$ with $0 \oplus f(H_{\mathrm{ext}}^D)$ on $L^2(\Omega) \oplus L^2(\Omega^c) = L^2(\mathbb{R}^d)$ for bounded Borel functions $f$ vanishing at $+\infty$. By [JK78, BGR82] (see also [GMWZ24, eq. (1.2)]), $(0 \oplus e^{-t H_{\mathrm{ext}}^D}) - e^{-t H_0} \in \mathfrak{S}_1(L^2(\mathbb{R}^d))$ for every $t > 0$, and the exterior Dirichlet scattering phase $s_{\mathrm{ext}}^D(\Omega, \lambda)$ (normalized to $0$ on $(-\infty, 0)$) is uniquely characterized by
$$\mathrm{Tr}\big((0 \oplus e^{-t H_{\mathrm{ext}}^D}) - e^{-t H_0}\big) = -\int_0^\infty t e^{-t\lambda}\, s_{\mathrm{ext}}^D(\Omega, \lambda)\, d\lambda \qquad (\forall\, t > 0), \qquad \lim_{\lambda \to 0^+} s_{\mathrm{ext}}^D(\Omega, \lambda) = 0,$$
and satisfies the Birman-Krein determinant identity $\det S(k) = e^{-2\pi i\, s_{\mathrm{ext}}^D(\Omega, k^2)}$ for all $k > 0$.

```{=latex}
\begin{theorem}[exact inside-outside duality in all dimensions]\label{thm:duality}
```

*Let $d \ge 2$ and let $\Omega \subset \mathbb{R}^d$ be a bounded $C^\infty$ domain with connected exterior $\Omega^c$. For every $k > 0$ such that $k^2 \notin \sigma(H_{\mathrm{int}}^D)$, denote the eigenvalues of $S(k)$ (counted with multiplicity) by $\{e^{i\theta_m(k)}\}_{m=1}^\infty$. Then $1 \notin \sigma_p(S(k))$, the eigenvalues accumulate at $1$ exclusively from the lower half-plane ($\theta_m(k) \to 0^-$), and the absolutely convergent identity*
$$s_{\mathrm{ext}}^D(\Omega, k^2) - N_D(\Omega, k^2) = \sum_{m=1}^\infty \left\{\frac{-\theta_m(k)}{2\pi}\right\}$$
*holds, where $\{x\} := x - \lfloor x \rfloor \in [0, 1)$.*

```{=latex}
\end{theorem}
```

<!-- statement
id: thm-duality
label: PROVED
-->

```{=latex}
\begin{proof}
```

Fix any compact interval $J = [a, b] \subset (0, \infty)$ such that $J^2 := [a^2, b^2]$ is disjoint from $\sigma(H_{\mathrm{int}}^D)$. The identity is proved for every $k \in \mathrm{int}(J)$ in five steps; since $\sigma(H_{\mathrm{int}}^D)$ is discrete, every $k > 0$ with $k^2 \notin \sigma(H_{\mathrm{int}}^D)$ lies in $\mathrm{int}(J)$ for some such $J$.

**Step 1 (Injectivity of $C(k)$, invertibility of $M_r(k)$, and $1 \notin \sigma_p(S^{(r)}(k))$ on $J \times [0, \infty)$).**
First, $\ker C(k) = \{0\}$ on $L^2(\partial\Omega)$ for every $k \in J$. Indeed, if $u \in L^2(\partial\Omega)$ satisfies $C(k) u = 0$, then $G(k)^* u = 0$, so $w := \Lambda^{1/2} u \in H^{-1/2}(\partial\Omega)$ satisfies $\Gamma_0(k) w = 0$. The outgoing single-layer potential $v := R_0(k^2 + i0)\gamma^* w$ therefore has vanishing far-field pattern in $\Omega^c$. By Rellich's uniqueness theorem (since $\Omega^c$ is connected), $v \equiv 0$ in $\Omega^c$. By continuity of the single-layer trace across $\partial\Omega$, $v|_{\partial\Omega} = 0$, so $v|_\Omega$ solves $(\Delta + k^2)v = 0$ in $\Omega$ with zero Dirichlet trace. Since $k^2 \notin \sigma(H_{\mathrm{int}}^D)$, $v \equiv 0$ in $\Omega$ as well; the normal-derivative jump relation then yields $w = [\partial_\nu v]_{\partial\Omega} = 0$, hence $u = \Lambda^{-1/2} w = 0$.

Second, set $A_r := H_i + r\Lambda \ge c_0 I$ on $L^2(\partial\Omega)$ for $r \in [0, \infty)$ (with domain $H^1(\partial\Omega)$ for $r > 0$ and $L^2(\partial\Omega)$ for $r = 0$, and $A_\infty^{-1} := 0$). Factoring $M_r(k) = A_r(I + A_r^{-1} P(k))$, the operator $A_r^{-1} P(k)$ is compact on $L^2(\partial\Omega)$, so $I + A_r^{-1} P(k)$ is Fredholm of index $0$. If $(I + A_r^{-1} P(k)) u = 0$, then $u = -A_r^{-1} P(k) u \in \mathrm{Dom}(A_r)$ and $M_r(k) u = 0$. Taking the imaginary part of $\langle u, M_r(k) u \rangle$ (antilinear first slot) gives $\langle u, C(k) u \rangle = 0$, so $u = 0$ by $\ker C(k) = \{0\}$. Hence $I + A_r^{-1} P(k)$ and $M_r(k)$ are boundedly invertible for every $(k, r) \in J \times [0, \infty)$.

Third, suppose $S^{(r)}(k) g = g$ for some $g \in L^2(S^{d-1})$ and $(k, r) \in J \times [0, \infty)$. Put $\psi := M_r(k)^{-1} G(k) g \in \mathrm{Dom}(M_r(k))$. Since $\langle M_r(k)\psi, \psi \rangle = \langle (H(k) + r\Lambda)\psi, \psi \rangle - i\langle C(k)\psi, \psi \rangle$ (by antilinearity in the first slot),
$$0 = \mathrm{Re}\langle g, (I - S^{(r)}(k)) g \rangle = \mathrm{Re}\big(2i\,\langle M_r(k)\psi, \psi \rangle\big) = 2\,\langle C(k)\psi, \psi \rangle = 2\,\|G(k)^*\psi\|_{L^2(S^{d-1})}^2,$$
whence $\psi = 0$ by $\ker C(k) = \{0\}$. Therefore $G(k) g = M_r(k)\psi = 0$, so $\Gamma_0(k)^* g = 0$. The Herglotz wave function
$$v_g(x) := \frac{k^{(d-2)/2}}{\sqrt{2}\,(2\pi)^{(d-1)/2}} \int_{S^{d-1}} e^{i k x \cdot \omega}\, g(\omega)\, d\omega$$
solves $(\Delta + k^2) v_g = 0$ in $\mathbb{R}^d$ and vanishes on $\partial\Omega$. Since $k^2 \notin \sigma(H_{\mathrm{int}}^D)$, $v_g \equiv 0$ in $\Omega$; by real-analyticity of $v_g$ and unique continuation, $v_g \equiv 0$ in $\mathbb{R}^d$, and Fourier inversion of the surface distribution $g(\omega)\,d\omega$ forces $g = 0$. Thus $1 \notin \sigma_p(S^{(r)}(k))$ on $J \times [0, \infty)$.

**Step 2 (Uniform forbidden arc via form comparison $H(k) + L C(k) \ge 0$ and trace-norm continuous normalized lift $F$).**
There exists a finite constant $L = L(\Omega, J) > 0$, uniform over $k \in J$, such that
$$H(k) + L\, C(k) \ge 0 \quad \text{on } L^2(\partial\Omega) \qquad \forall\, k \in J.$$
Suppose for contradiction that there exist $L_n \to \infty$, $k_n \in J$, and unit vectors $u_n \in L^2(\partial\Omega)$ ($\|u_n\|_{L^2} = 1$) with $\langle u_n, (H(k_n) + L_n C(k_n)) u_n \rangle < 0$. Passing to a subsequence with $k_n \to k_* \in J$ and $u_n \rightharpoonup u$ weakly in $L^2(\partial\Omega)$, uniform boundedness of $H(k)$ on $J$ gives $0 \le L_n \langle u_n, C(k_n) u_n \rangle < -\langle u_n, H(k_n) u_n \rangle \le M_J$, so $\langle u_n, C(k_n) u_n \rangle \to 0$. Because $k \mapsto C(k)$ is norm-continuous into compact operators, $\|C(k_n) - C(k_*)\| \to 0$ and $C(k_*) u_n \to C(k_*) u$ strongly, whence $\langle u, C(k_*) u \rangle = 0$. By Step 1, $\ker C(k_*) = \{0\}$, so $u = 0$. Likewise $K(k_*) \in \mathfrak{S}_\infty(L^2(\partial\Omega))$ and $\|K(k_n) - K(k_*)\| \to 0$ imply $K(k_n) u_n \to 0$ strongly. Substituting into $H(k_n) \ge c_0 I - K(k_n)$ yields
$$0 > \langle u_n, (H(k_n) + L_n C(k_n)) u_n \rangle \ge \langle u_n, H(k_n) u_n \rangle \ge c_0 - \langle u_n, K(k_n) u_n \rangle = c_0 - o(1),$$
a contradiction.

Now let $(k, r) \in J \times [0, \infty)$ (including $r = 0$) and let $s = e^{-i a} \in \sigma(S^{(r)}(k)) \setminus \{1\}$ with $a \in (0, 2\pi)$ and normalized eigenvector $g \in L^2(S^{d-1})$. Put $\psi := M_r(k)^{-1} G(k) g \in \mathrm{Dom}(M_r(k))$. Since $(s - 1) g = -2i G(k)^*\psi \neq 0$, we have $\psi \neq 0$ and
$$g = \frac{-2i}{e^{-ia} - 1}\, G(k)^*\psi = \frac{e^{ia/2}}{\sin(a/2)}\, G(k)^*\psi = \big(\cot(a/2) + i\big) G(k)^*\psi.$$
Multiplying on the left by $G(k)$ and comparing with $G(k) g = M_r(k)\psi = (H(k) + r\Lambda + i C(k))\psi$ cancels $i C(k)\psi$ and yields
$$(H(k) + r\Lambda)\psi = \cot(a/2)\, C(k)\psi.$$
Pairing with $\psi$, using $r\langle \psi, \Lambda\psi \rangle = r\|\Lambda^{1/2}\psi\|_{L^2}^2 \ge 0$ (zero at $r = 0$) and $H(k) + L C(k) \ge 0$, gives
$$\big(\cot(a/2) + L\big)\langle \psi, C(k)\psi \rangle = \langle \psi, (H(k) + L C(k))\psi \rangle + r\|\Lambda^{1/2}\psi\|_{L^2}^2 \ge 0.$$
Since $\psi \neq 0$ and $\ker C(k) = \{0\}$, $\langle \psi, C(k)\psi \rangle > 0$, so $\cot(a/2) \ge -L$. Setting $\gamma_0(J) := 2\,\mathrm{arccot}(L) \in (0, \pi)$, it follows uniformly across all $(k, r) \in J \times [0, \infty]$ that
$$\sigma\big(S^{(r)}(k)\big) \subset K_J := \big\{ e^{-ia} : a \in [0, 2\pi - \gamma_0(J)] \big\}.$$
In particular, no eigenvalue turn can disappear at the upper endpoint $a = 2\pi$, and $a \le C_J |e^{-ia} - 1|$ on $K_J$.

Next establish joint $\mathfrak{S}_1$-continuity of $(k, r) \mapsto S^{(r)}(k) - I$ on $J \times [0, \infty]$. The positive self-adjoint inverse $A_r^{-1} = (H_i + r\Lambda)^{-1}$ satisfies $\|A_r^{-1}\| \le c_0^{-1}$ uniformly on $[0, \infty]$, is operator-norm continuous on $(0, \infty)$ (by $A_r^{-1} - A_{r_0}^{-1} = (r_0 - r) A_r^{-1}\Lambda A_{r_0}^{-1}$), vanishes in operator norm as $r \to \infty$ (since $r\|u\|_{L^2}^2 \le r\|\Lambda^{1/2} u\|_{L^2}^2 \le \langle u, A_r u \rangle$ yields $\|A_r^{-1}\| \le r^{-1}$), and converges strongly to $A_0^{-1} = H_i^{-1}$ as $r \to 0^+$ (for any $f$ in the dense subspace $H^1(\partial\Omega)$, $H_i^{-1} f \in H^1(\partial\Omega)$ by ellipticity of $H_i$, so $\|(A_r^{-1} - H_i^{-1}) f\|_{L^2} = r\|A_r^{-1}\Lambda H_i^{-1} f\|_{L^2} \to 0$). Because $P(k) \in \mathfrak{S}_\infty(L^2(\partial\Omega))$ is norm-continuous on $J$ and $A_r^{-1}$ is self-adjoint and strongly continuous on $[0, \infty]$, the product $(k, r) \mapsto A_r^{-1} P(k)$ is operator-norm continuous on the compact rectangle $J \times [0, \infty]$. By Step 1 invertibility (with $I + A_\infty^{-1} P(k) = I$), $(I + A_r^{-1} P(k))^{-1}$ is operator-norm continuous on $J \times [0, \infty]$. Since $G(k) \in \mathfrak{S}_1(L^2(S^{d-1}), L^2(\partial\Omega))$ is trace-norm continuous on $J$, strong continuity of $A_r^{-1}$ implies trace-norm continuity of $A_r^{-1} G(k)$ on $J \times [0, \infty]$ (via singular-value truncation of $G(k)$). Multiplying on the left by $-2i G(k)^*(I + A_r^{-1} P(k))^{-1}$ proves joint $\mathfrak{S}_1$-continuity of $(k, r) \mapsto S^{(r)}(k) - I$ on $J \times [0, \infty]$, with $S^{(\infty)}(k) - I = 0$.

Fix a smooth closed positively oriented contour $\Gamma_J$ surrounding $K_J$ inside the slit plane $\mathbb{C} \setminus \{t e^{i\gamma_0(J)/2} : t \ge 0\}$, and let $\mathrm{Log}_J(z)$ be the holomorphic branch of $\log z$ on that slit plane normalized by $\mathrm{Log}_J(1) = 0$ (so $\mathrm{Log}_J(e^{-ia}) = -ia$ for $a \in [0, 2\pi - \gamma_0(J)]$). For every unitary $U$ with $\sigma(U) \subset K_J$ and $U - I \in \mathfrak{S}_1$, define
$$L_J(U) := \frac{i}{2\pi}\,\mathrm{Log}_J(U) = \frac{1}{4\pi^2} \oint_{\Gamma_J} \mathrm{Log}_J(z)\big((z - U)^{-1} - (z - I)^{-1}\big)\, dz \in \mathfrak{S}_1(L^2(S^{d-1})).$$
By the resolvent identity $(z - U)^{-1} - (z - V)^{-1} = (z - U)^{-1}(U - V)(z - V)^{-1}$, $\|L_J(U) - L_J(V)\|_{\mathfrak{S}_1} \le C(\Gamma_J)\|U - V\|_{\mathfrak{S}_1}$. Hence
$$F(\lambda, r) := \mathrm{Tr}\big(L_J(S^{(r)}(\sqrt{\lambda}))\big) = \sum_{m=1}^\infty \frac{a_m(r, \sqrt{\lambda})}{2\pi}$$
converges absolutely, is jointly continuous on $J^2 \times [0, \infty]$ with $F(\lambda, \infty) = 0$, satisfies $\det S^{(r)}(\sqrt{\lambda}) = e^{-2\pi i\, F(\lambda, r)}$, and at $r = 0$ equals $\sum_{m=1}^\infty \{-\theta_m(\sqrt{\lambda})/(2\pi)\}$ (since $1 \notin \sigma_p(S(k))$ and $0 < a_m \le 2\pi - \gamma_0(J) < 2\pi$).

**Step 3 (Resolvent-power $\mathfrak{S}_1$-continuity and $L^1(J^2)$-continuity of $\xi$ via [Yaf07]).**
Fix an integer $m > d + 2$ (so $2m > 2d + 4 > d - 1$). For $z \in \mathbb{C} \setminus [0, \infty)$, let $K_+(z) := R_0(z)\gamma^*\Lambda^{1/2}$, $K_-(z) := \Lambda^{1/2}\gamma R_0(z)$, and $M_r(z) := \Lambda^{1/2}(\mathcal{V}(z) + r I)\Lambda^{1/2}$. By Krein's resolvent formula,
$$R_r(z) - R_0(z) = -K_+(z)\, M_r(z)^{-1}\, K_-(z), \qquad M_r(-1) = A_r = H_i + r\Lambda.$$
Differentiating $(m-1)$ times at $z = -1$ (using $R_r(-1)^m = \frac{1}{(m-1)!}\partial_z^{m-1} R_r(-1)$ and $K_+(-1) = K_-(-1)^*$) expresses $(H^{(r)} + 1)^{-m} - (H_0 + 1)^{-m}$ as a finite linear combination of words
$$W(r) = \big(\partial_z^p K_-(-1)\big)^* A_r^{-1} \big(\partial_z^{j_1} M_r(-1)\big) A_r^{-1} \cdots \big(\partial_z^{j_\ell} M_r(-1)\big) A_r^{-1} \big(\partial_z^{r'} K_-(-1)\big)$$
with $p + (j_1 + \dots + j_\ell) + r' = m - 1$ and $j_s \ge 1$. For every $j \ge 1$, $\partial_z^j M_r(-1) = \Lambda^{1/2}(\partial_z^j \mathcal{V}(-1))\Lambda^{1/2}$ is independent of $r$ and is a classical pseudodifferential operator of order $+1 - (2j + 1) = -2j$ on the $(d-1)$-manifold $\partial\Omega$, so its singular values satisfy $s_n(\partial_z^j M_r(-1)) = O(n^{-2j/(d-1)})$. Likewise $\partial_z^p K_-(-1)$ has gramian $(p!)^2\,\Lambda^{1/2}\gamma R_0(-1)^{2p+2}\gamma^*\Lambda^{1/2}$ of order $+1 - (4p + 3) = -(4p + 2)$, so $s_n(\partial_z^p K_-(-1)) = O(n^{-(2p+1)/(d-1)})$. Setting $p_0 := \frac{2m}{2p+1}$, $p_s := \frac{2m}{2j_s}$ ($1 \le s \le \ell$), and $p_{\ell+1} := \frac{2m}{2r'+1}$, every exponent lies in $(1, \infty)$ and satisfies $\frac{2m}{d-1} > 1$, so every compact factor belongs to its respective Schatten class $\mathfrak{S}_{p_i}$, with $\frac{1}{p_0} + \sum_{s=1}^\ell \frac{1}{p_s} + \frac{1}{p_{\ell+1}} = \frac{(2p+1) + 2\sum j_s + (2r'+1)}{2m} = 1$. Hence $(H^{(r)} + 1)^{-m} - (H_0 + 1)^{-m} \in \mathfrak{S}_1(L^2(\mathbb{R}^d))$ for all $r \in [0, \infty]$. Moreover, telescoping $W(r) - W(r_0)$ places each factor $A_r^{-1} - A_{r_0}^{-1}$ adjacent to a compact factor $T_i \in \mathfrak{S}_{p_i}$; since $A_r^{-1} \to A_{r_0}^{-1}$ strongly on $[0, \infty]$ with $\|A_r^{-1}\| \le c_0^{-1}$, singular-value truncation yields $\|(A_r^{-1} - A_{r_0}^{-1}) T_i\|_{\mathfrak{S}_{p_i}} \to 0$, and Hölder's inequality for Schatten ideals proves that
$$r \longmapsto (H^{(r)} + 1)^{-m} - (H_0 + 1)^{-m}$$
is continuous from $[0, \infty]$ into $\mathfrak{S}_1(L^2(\mathbb{R}^d))$, vanishing at $r = \infty$.

Let $\varphi(\lambda) := -(\lambda + 1)^{-m}$ on $[0, \infty)$ (a strictly increasing diffeomorphism onto $[-1, 0)$) and put $T_r := \varphi(H^{(r)}) = -(H^{(r)} + 1)^{-m}$. Applying Yafaev [Yaf07, Theorem 2.6 and Corollary 2.7] (see also [BK62, BY93, Yaf92]) to the decoupling path $(H^{(r)}, H_0)$ with $T_r - T_\infty \in \mathfrak{S}_1$ shows that the spectral shift function $\xi(\lambda; H^{(r)}, H_0)$ (normalized to $0$ on $(-\infty, 0)$) satisfies $\int_0^\infty |\xi(\lambda; H^{(r)}, H_0)|(\lambda + 1)^{-m-1}\, d\lambda < \infty$, the invariance identity $\xi(\lambda; H^{(r)}, H_0) = \xi(\varphi(\lambda); T_r, T_\infty)$ a.e. on $(0, \infty)$, and the resolvent-power trace formula
$$\mathrm{Tr}_{L^2(\mathbb{R}^d)}\big(R_r(z)^m - R_0(z)^m\big) = -m \int_0^\infty \xi(\lambda; H^{(r)}, H_0)\, (\lambda - z)^{-m-1}\, d\lambda \qquad (\mathrm{Im}\, z \neq 0).$$
For any $r_1, r_2 \in [0, \infty]$, split the self-adjoint trace-class difference $T_{r_1} - T_{r_2} = V_+ - V_-$ into positive and negative parts $V_\pm \ge 0$ with $\mathrm{Tr}(V_+) + \mathrm{Tr}(V_-) = \|T_{r_1} - T_{r_2}\|_{\mathfrak{S}_1}$. Since $-I \le T_r \le 0$ for all $r \in [0, \infty]$, $\|V_+\| \le \|T_{r_1} - T_{r_2}\| \le 1$, so the intermediate operator $T_{r_2} + V_+ = T_{r_1} + V_-$ has spectrum contained in $[-1, 1]$. By additivity $\xi(\cdot; T_{r_1}, T_\infty) - \xi(\cdot; T_{r_2}, T_\infty) = \xi(\cdot; T_{r_1}, T_{r_2}) = \xi(\cdot; T_{r_2} + V_+, T_{r_2}) - \xi(\cdot; T_{r_2} + V_+, T_{r_1})$ with both terms non-negative (as $T_{r_2} + V_+ \ge T_{r_2}$ and $T_{r_2} + V_+ = T_{r_1} + V_- \ge T_{r_1}$), applying Krein's trace formula to a smooth compactly supported function equal to the identity on $[-1, 1]$ gives $\int_{-1}^0 |\xi(\mu; T_{r_1}, T_{r_2})|\, d\mu \le \int_{-1}^1 |\xi(\mu; T_{r_1}, T_{r_2})|\, d\mu \le \mathrm{Tr}(V_+) + \mathrm{Tr}(V_-) = \|T_{r_1} - T_{r_2}\|_{\mathfrak{S}_1}$. Changing variables back via $\mu = \varphi(\lambda)$ yields
$$m \int_0^\infty \big|\xi(\lambda; H^{(r_1)}, H_0) - \xi(\lambda; H^{(r_2)}, H_0)\big|\, (\lambda + 1)^{-m-1}\, d\lambda \le \|(H^{(r_1)} + 1)^{-m} - (H^{(r_2)} + 1)^{-m}\|_{\mathfrak{S}_1} \xrightarrow{r_1 \to r_2} 0,$$
so $r \mapsto \xi(\cdot; H^{(r)}, H_0)$ is continuous from $[0, \infty]$ into $L^1(J^2)$.

**Step 4 (Smoothness of $\xi(\cdot; H^{(r)}, H_0)$ on $\mathrm{int}(J^2)$ and vanishing of the integer ambiguity).**
Fix $r \in [0, \infty)$ and $z \in \mathbb{C}_+$ with $\mathrm{Re}\, z \in J^2$. Differentiate Krein's formula $(m - 1)$ times before cycling the trace:
$$R_r(z)^m - R_0(z)^m = -\frac{1}{(m-1)!} \sum_{p+q+r' = m-1} \frac{(m-1)!}{p!\, q!\, r'!}\, K_+^{(p)}(z)\, \big(\partial_z^q M_r(z)^{-1}\big)\, K_-^{(r')}(z).$$
By the same Sobolev-Schatten factorization as at $z = -1$, each summand has total order $-2m < -(d-1)$ and is trace class before cycling. Because $K_-(z) K_+(z) = \Lambda^{1/2}\gamma R_0(z)^2\gamma^*\Lambda^{1/2} = M_r'(z)$ and more generally $K_-^{(r')}(z) K_+^{(p)}(z) = \frac{p!\, r'!}{(p + r' + 1)!}\, M_r^{(p + r' + 1)}(z)$, cycling $K_+^{(p)}(z)$ to the right of $K_-^{(r')}(z)$ and summing over $p + r' = s$ (where $\sum_{p+r'=s} \frac{1}{p!\, r'!} \frac{p!\, r'!}{(s+1)!} = \frac{1}{s!}$) yields
$$\mathrm{Tr}_{L^2(\mathbb{R}^d)}\big(R_r(z)^m - R_0(z)^m\big) = -\frac{1}{(m-1)!}\, \mathrm{Tr}_{L^2(\partial\Omega)}\Big(\partial_z^{m-1}\big(M_r(z)^{-1} M_r'(z)\big)\Big).$$
Here the undifferentiated product $M_r(z)^{-1} M_r'(z)$ is never traced alone; every term of $\partial_z^{m-1}(M_r(z)^{-1} M_r'(z))$ is a product of $M_r(z)^{-1}$ and derivatives $M_r^{(j_s)}(z)$ ($j_s \ge 1$) with $\sum j_s = m$, hence of total boundary order $-2m < -(d-1)$. On a compact collar of $\partial\Omega$, the outgoing free resolvent kernel $R_0(z)(x, y)$ continues holomorphically across $J^2 + i0$, so each $M_r^{(j)}(z)$ ($j \ge 1$) continues smoothly across $J^2 + i0$ into $\mathfrak{S}_{m/j}(L^2(\partial\Omega))$. By Step 1 invertibility of $M_r(\lambda + i0)$ on $J^2$ and the factorization $M_r(z)^{-1} = (I + A_r^{-1} P(z))^{-1} A_r^{-1}$, $M_r(z)^{-1}$ continues smoothly in operator norm across $J^2 + i0$. Consequently $\Phi_r(z) := \mathrm{Tr}_{L^2(\mathbb{R}^d)}(R_r(z)^m - R_0(z)^m)$ has $C^\infty$ upper boundary values $\Phi_r(\lambda + i0)$ on $J^2$.

Comparing with [Yaf07, Corollary 2.7] from Step 3 gives
$$\Phi_r(z) = -m \int_0^\infty \xi(t; H^{(r)}, H_0)\, (t - z)^{-m-1}\, dt.$$
Given any test function $\psi \in C_c^\infty(\mathrm{int}(J^2))$, fix a smooth compactly supported cutoff $\eta \in C_c^\infty((0, \infty))$ equal to $1$ on an open neighborhood $U \subset (0, \infty)$ of $\mathrm{supp}\,\psi$ (or of $J^2$) and split $\xi = \eta\xi + (1 - \eta)\xi$. Because $\int_0^\infty |(1 - \eta(t))\xi(t; H^{(r)}, H_0)|(t + 1)^{-m-1}\, dt < \infty$ and $(1 - \eta)\xi$ vanishes on $U$, the complementary integral
$$H_\eta(z) := -m \int_0^\infty (1 - \eta(t))\xi(t; H^{(r)}, H_0)\, (t - z)^{-m-1}\, dt$$
extends holomorphically across $U$ with real boundary values on $\mathbb{R} \cap U$. Meanwhile $\eta\xi \in L^1((0, \infty))$ is compactly supported, so differentiating only the cutoff Cauchy integral via $\partial_z^m((t - z)^{-1}) = m!(t - z)^{-m-1}$ gives
$$\Phi_r(z) = -\frac{1}{(m-1)!}\, \partial_z^m \int_0^\infty \eta(t)\xi(t; H^{(r)}, H_0)\, (t - z)^{-1}\, dt + H_\eta(z).$$
Taking imaginary boundary values as $\mathrm{Im}\, z \downarrow 0$ in $\mathcal{D}'(\mathrm{int}(J^2))$ (using $\mathrm{Im}((t - \lambda - i\varepsilon)^{-1}) \to \pi\delta(t - \lambda)$, $\mathrm{Im}\,H_\eta(\lambda + i0) = 0$ on $U$, and $\eta \equiv 1$ near $\mathrm{supp}\,\psi$) gives
$$-\frac{\pi}{(m-1)!}\, \xi^{(m)}(\lambda; H^{(r)}, H_0) = \mathrm{Im}\,\Phi_r(\lambda + i0) \in C^\infty(\mathrm{int}(J^2)).$$
Integrating $m$ times in distributions shows that $\xi(\cdot; H^{(r)}, H_0)$ has a $C^\infty$ representative on $\mathrm{int}(J^2)$ for every fixed $r \in [0, \infty)$.

Now set $n(\lambda, r) := \xi(\lambda; H^{(r)}, H_0) - F(\lambda, r)$ on $\mathrm{int}(J^2) \times [0, \infty]$. By the Birman-Krein determinant formula $\det S^{(r)}(\sqrt{\lambda}) = e^{-2\pi i\,\xi(\lambda; H^{(r)}, H_0)}$ a.e. and $\det S^{(r)}(\sqrt{\lambda}) = e^{-2\pi i\, F(\lambda, r)}$ everywhere, $n(\lambda, r) \in \mathbb{Z}$ for a.e. $\lambda \in \mathrm{int}(J^2)$. Because both $\xi(\cdot; H^{(r)}, H_0)$ and $F(\cdot, r)$ are continuous on $\mathrm{int}(J^2)$, $n(\cdot, r)$ is constant on $\mathrm{int}(J^2)$: $n(\lambda, r) \equiv n_J(r) \in \mathbb{Z}$. By $L^1(J^2)$-continuity of $\xi(\cdot; H^{(r)}, H_0)$ (Step 3) and $C(J^2)$-continuity of $F(\cdot, r)$ (Step 2),
$$|J^2|\,|n_J(r_1) - n_J(r_2)| = \|n(\cdot, r_1) - n(\cdot, r_2)\|_{L^1(J^2)} \xrightarrow{r_1 \to r_2} 0.$$
Thus $r \mapsto n_J(r) \in \mathbb{Z}$ is continuous on the connected interval $[0, \infty]$, hence $n_J(r) = n_J(\infty) = 0$ for all $r \in [0, \infty]$. Setting $r = 0$ yields $\xi(\lambda; H_\infty, H_0) = F(\lambda, 0) = \sum_{m=1}^\infty \{-\theta_m(\sqrt{\lambda})/(2\pi)\}$ for all $\lambda \in \mathrm{int}(J^2)$.

**Step 5 (Zero extension, interior-trace subtraction, smoothness of $s_{\mathrm{ext}}^D$ across $\sigma(H_{\mathrm{int}}^D)$, and identification via normalized Laplace trace).**
On $L^2(\mathbb{R}^d) = L^2(\Omega) \oplus L^2(\Omega^c)$, extend exterior test operators by $0$ on $L^2(\Omega)$. For $f(\lambda) = e^{-t\lambda}$ ($t > 0$), $f(H_\infty) - f(H_0) = (f(H_{\mathrm{int}}^D) \oplus 0) + ((0 \oplus f(H_{\mathrm{ext}}^D)) - f(H_0)) \in \mathfrak{S}_1(L^2(\mathbb{R}^d))$. Subtracting the interior trace $\mathrm{Tr}(f(H_{\mathrm{int}}^D)) = \sum_j f(\lambda_j^D) = -\int_0^\infty N_D(\Omega, \lambda) f'(\lambda)\, d\lambda$ from $\mathrm{Tr}(f(H_\infty) - f(H_0)) = +\int_0^\infty \xi(\lambda; H_\infty, H_0) f'(\lambda)\, d\lambda$ yields
$$\mathrm{Tr}\big((0 \oplus e^{-t H_{\mathrm{ext}}^D}) - e^{-t H_0}\big) = -\int_0^\infty t e^{-t\lambda}\,\big(\xi(\lambda; H_\infty, H_0) + N_D(\Omega, \lambda)\big)\, d\lambda \qquad (\forall\, t > 0).$$
Comparing with the normalized exterior heat-trace identity before Theorem 1 gives, by uniqueness of the Laplace transform, $s_{\mathrm{ext}}^D(\Omega, \lambda) = \xi(\lambda; H_\infty, H_0) + N_D(\Omega, \lambda)$ a.e. on $(0, \infty)$. Moreover, since $(H_{\mathrm{int}}^D - z)^{-m} \in \mathfrak{S}_1(L^2(\Omega))$ (as $2m > d$), subtracting the entire interior resolvent-power trace $\mathrm{Tr}_{L^2(\Omega)}((H_{\mathrm{int}}^D - z)^{-m}) = \sum_j (\lambda_j^D - z)^{-m}$ from $\Phi_0(z) := \mathrm{Tr}_{L^2(\mathbb{R}^d)}(R_0^{\mathrm{dec}}(z)^m - R_0(z)^m)$ (where $R_0^{\mathrm{dec}} := R_{r=0}$) yields the exterior resolvent-power trace $\Phi_{\mathrm{ext}}(z) := \mathrm{Tr}_{L^2(\mathbb{R}^d)}((0 \oplus (H_{\mathrm{ext}}^D - z)^{-m}) - R_0(z)^m)$. To prove smoothness of $\Phi_{\mathrm{ext}}(z)$ across any interior Dirichlet eigenvalue $\lambda_0 = k_0^2 \in \sigma(H_{\mathrm{int}}^D)$ of multiplicity $\mu_0$, invoke the boundary trace formula from Step 4 at $r = 0$,
$$\Phi_0(z) = -\frac{1}{(m-1)!}\, \mathrm{Tr}_{L^2(\partial\Omega)}\Big(\partial_z^{m-1}\big(M_0(z)^{-1} M_0'(z)\big)\Big),$$
where $M_0(z)$ and its $z$-derivatives continue holomorphically from $\mathbb{C}_+$ into a neighborhood of $\lambda_0$ with $M := M_0(\lambda_0 + i0) = H(k_0) + i C(k_0)$ Fredholm of index $0$. By positivity $C(k_0) \ge 0$, $M u = 0$ implies $\langle u, C(k_0) u \rangle = 0$, hence $C(k_0) u = 0$ and $M^* u = 0$ (and symmetrically), so $K := \ker M = \ker M^* = (\mathrm{Ran}\,M)^\perp$. For each $u \in K$, the outgoing single-layer potential $v_u := R_0(\lambda_0 + i0)\gamma^*\Lambda^{1/2} u$ has vanishing trace ($\Lambda^{1/2}\gamma v_u = M u = 0$) and vanishing far-field pattern ($C(k_0) u = 0$), so Rellich uniqueness gives $v_u \equiv 0$ in $\Omega^c$; by the normal-derivative jump relation (and conversely extending any $\psi \in \mathcal{E}_{\lambda_0} := \ker(H_{\mathrm{int}}^D - \lambda_0)$ by $0$ on $\Omega^c$ so $(H_0 - \lambda_0)\tilde{\psi} = \gamma^*\Lambda^{1/2} u$), $u \mapsto v_u|_\Omega$ maps $K$ bijectively onto $\mathcal{E}_{\lambda_0}$, whence $\dim K = \mu_0$. Because $v_u$ vanishes in $\Omega^c$, $(H_0 - \lambda_0) v_u = \gamma^*\Lambda^{1/2} u$ with $\mathrm{supp}\,v_u \subset \overline{\Omega}$; applying $(H_0 - \lambda_0) R_0(z) = I + (z - \lambda_0) R_0(z)$ twice to $M_0'(z) = \Lambda^{1/2}\gamma R_0(z)^2 \gamma^*\Lambda^{1/2}$ and taking $z \to \lambda_0 + i0$ gives
$$\langle u_1, M_0'(\lambda_0 + i0) u_2 \rangle_{L^2(\partial\Omega)} = \langle v_{u_1}, v_{u_2} \rangle_{L^2(\Omega)} \qquad (\forall\, u_1, u_2 \in K),$$
so the compression $G_{\mathrm{int}} := P_K M_0'(\lambda_0 + i0) P_K$ onto $K$ is the positive definite Gram matrix of these interior eigenfunctions. Since $P_{K^\perp} M P_{K^\perp}$ is invertible on $K^\perp$ and the off-diagonal blocks of $M_0(z)$ are $O(|z - \lambda_0|)$, block elimination (with Schur complement $S_K(z) = (z - \lambda_0) G_{\mathrm{int}} + O(|z - \lambda_0|^2)$) shows that $M_0(z)^{-1}$ has a simple pole at $z = \lambda_0$:
$$M_0(z)^{-1} = (z - \lambda_0)^{-1} Q + B(z), \qquad Q := P_K G_{\mathrm{int}}^{-1} P_K,$$
with $B(z)$ holomorphic in operator norm near $\lambda_0$. Here $Q M_0'(\lambda_0 + i0)$ has rank $\mu_0$ and trace $\mathrm{Tr}_K(G_{\mathrm{int}}^{-1} G_{\mathrm{int}}) = \mu_0$. Substituting $M_0(z)^{-1} = (z - \lambda_0)^{-1} Q + B(z)$ into $\partial_z^{m-1}(M_0(z)^{-1} M_0'(z))$, the all-$B$ term is holomorphic in $\mathfrak{S}_1(L^2(\partial\Omega))$ near $\lambda_0$ by Step 4's Schatten-Hölder factorization, while the remaining terms have rank bounded by $O(\mu_0)$ and singular part $\partial_z^{m-1}\big((z - \lambda_0)^{-1} Q M_0'(\lambda_0 + i0)\big)$. Differentiating as in Step 4 yields
$$\Phi_0(z) = -\frac{1}{(m-1)!}\, \partial_z^{m-1}\!\big((z - \lambda_0)^{-1}\big)\,\mu_0 + H_0^{\mathrm{reg}}(z) = \mu_0(\lambda_0 - z)^{-m} + H_0^{\mathrm{reg}}(z)$$
with $H_0^{\mathrm{reg}}(z)$ holomorphic near $\lambda_0$. Subtracting $\mathrm{Tr}_{L^2(\Omega)}((H_{\mathrm{int}}^D - z)^{-m}) = \mu_0(\lambda_0 - z)^{-m} + \sum_{\lambda_j^D \neq \lambda_0} (\lambda_j^D - z)^{-m}$ cancels the pole and leaves $\Phi_{\mathrm{ext}}(z)$ holomorphic across $\lambda_0$ (hence smooth up to $\lambda_0 + i0$). Taking imaginary boundary values in distributions as in Step 4 shows that $s_{\mathrm{ext}}^D(\Omega, \lambda)$ extends to a $C^\infty$ function across all $\lambda > 0$ (agreeing with $\xi(\lambda; H_\infty, H_0) + N_D(\Omega, \lambda)$ a.e. and in $\mathcal{D}'((0, \infty))$); taking the right-continuous representative $\xi(\lambda; H_\infty, H_0) := s_{\mathrm{ext}}^D(\Omega, \lambda) - N_D(\Omega, \lambda)$ at eigenvalues fixes the pointwise value everywhere on $(0, \infty)$ (matching the $C^\infty$ representative from Step 4 on $(0, \infty) \setminus \sigma(H_{\mathrm{int}}^D)$). Combining this with Step 4 at $r = 0$ proves the theorem at every $k \in \mathrm{int}(J)$, hence for all $k > 0$ with $k^2 \notin \sigma(H_{\mathrm{int}}^D)$.

```{=latex}
\end{proof}
```

# Link 2: Elementary proof of the degree-2 Vaaler minorant {#sec.vaaler}

The extremal trigonometric minorants of the sawtooth function $\{x\}$ are classical [Vaa85, Theorem 18]. At degree $N = 2$, the minorant admits a self-contained elementary analytic proof using only the Intermediate Value Theorem and root counting for degree-4 trigonometric polynomials.

```{=latex}
\begin{theorem}[global degree-2 Vaaler trigonometric minorant]\label{thm:vaaler}
```

*Define the constants*
$$a_1 := \frac{2}{9}, \qquad a_2 := \frac{1}{9}, \qquad b_1 := \frac{1}{3\pi} + \frac{2}{9\sqrt{3}}, \qquad b_2 := \frac{1}{3\pi} - \frac{1}{9\sqrt{3}},$$
*and the 1-periodic trigonometric polynomial*
$$P(x) := a_1\big(1 - \cos(2\pi x)\big) + a_2\big(1 - \cos(4\pi x)\big) - b_1 \sin(2\pi x) - b_2 \sin(4\pi x).$$
*Then $P(0) = 0$, $\int_0^1 P(x)\, dx = a_1 + a_2 = \frac{1}{3}$, and $P(x) \le \{x\}$ for every $x \in \mathbb{R}$, with equality if and only if $x \in \{0, \frac{1}{3}, \frac{2}{3}\} \pmod{1}$.*

```{=latex}
\end{theorem}
```

<!-- statement
id: thm-vaaler
label: PROVED
-->

```{=latex}
\begin{proof}
```

Set $t := 2\pi x \in [0, 2\pi)$ and $g(t) := \frac{t}{2\pi} - P(\frac{t}{2\pi}) = \frac{t}{2\pi} - \frac{1}{3} + a_1 \cos t + a_2 \cos 2t + b_1 \sin t + b_2 \sin 2t$. Direct evaluation at $t = 0, \frac{2\pi}{3}, \frac{4\pi}{3}$ yields:

1. $g(0) = 0$, $g(\frac{2\pi}{3}) = 0$, $g(\frac{4\pi}{3}) = 0$, and $\lim_{t \to 2\pi^-} g(t) = 1$;
2. $g'(t) = \frac{1}{2\pi} - a_1 \sin t - 2 a_2 \sin 2t + b_1 \cos t + 2 b_2 \cos 2t$ satisfies $g'(0) = g'(2\pi) = \frac{3}{2\pi} > 0$ and $g'(\frac{2\pi}{3}) = g'(\frac{4\pi}{3}) = 0$;
3. $g''(t) = -a_1 \cos t - 4 a_2 \cos 2t - b_1 \sin t - 4 b_2 \sin 2t$ satisfies $g''(\frac{2\pi}{3}) = \frac{\sqrt{3}}{2\pi} > 0$ and $g''(\frac{4\pi}{3}) = \frac{2}{3} - \frac{\sqrt{3}}{2\pi} > 0$ (since $4\pi > 12 > 3\sqrt{3}$).

Because $g'(\frac{2\pi}{3}) = 0$ and $g''(\frac{2\pi}{3}) > 0$, one has $g'(\frac{2\pi}{3}^-) < 0 < g'(\frac{2\pi}{3}^+)$. Since $g'(0) > 0$, the Intermediate Value Theorem gives a zero $c_1 \in (0, \frac{2\pi}{3})$ of $g'$. Likewise $g'(\frac{4\pi}{3}) = 0$ and $g''(\frac{4\pi}{3}) > 0$ give $g'(\frac{4\pi}{3}^-) < 0$, which together with $g'(\frac{2\pi}{3}^+) > 0$ produces a zero $c_2 \in (\frac{2\pi}{3}, \frac{4\pi}{3})$ of $g'$. Now $e^{2it} g'(t)$ is a nonzero polynomial of degree $4$ in $z = e^{it}$, so $g'$ has at most $4$ zeros in $[0, 2\pi)$ counted with multiplicity. Four distinct zeros have been exhibited: $0 < c_1 < \frac{2\pi}{3} < c_2 < \frac{4\pi}{3} < 2\pi$. Hence $g'$ has no other zeros in $[0, 2\pi)$ and alternates strictly in sign across the five subintervals: positive on $[0, c_1)$, negative on $(c_1, \frac{2\pi}{3})$, positive on $(\frac{2\pi}{3}, c_2)$, negative on $(c_2, \frac{4\pi}{3})$, and positive on $(\frac{4\pi}{3}, 2\pi)$. Because $g(0) = g(\frac{2\pi}{3}) = g(\frac{4\pi}{3}) = 0$, it follows that $g(t) \ge 0$ on $[0, 2\pi)$ with equality only at $\{0, \frac{2\pi}{3}, \frac{4\pi}{3}\}$.

```{=latex}
\end{proof}
```

Applying Theorem 2 term-by-term to the eigenphase sum in Theorem 1 converts inside-outside duality into an unconditional all-$k$ scattering-trace upper bound on $N_D(\Omega, k^2)$.

```{=latex}
\begin{corollary}[unconditional all-$k$ scattering-trace upper bound]\label{cor:stbs}
```

*For every smooth bounded domain $\Omega \subset \mathbb{R}^d$ ($d \ge 2$) with connected exterior and every $k > 0$ (including interior Dirichlet eigenvalues $k^2 \in \sigma(H_{\mathrm{int}}^D)$), define the trace-class Vaaler scattering operator*
$$Q_D(k) := a_1\,\mathrm{Re}(I - S(k)) + a_2\,\mathrm{Re}(I - S(k)^2) + b_1\,\mathrm{Im}(S(k) - I) + b_2\,\mathrm{Im}(S(k)^2 - I),$$
*where $\mathrm{Re}\,A := \frac{1}{2}(A + A^*)$ and $\mathrm{Im}\,A := \frac{1}{2i}(A - A^*)$. Then*
$$\begin{aligned}
N_D(\Omega, k^2) &\le s_{\mathrm{ext}}^D(\Omega, k^2) - \mathrm{Tr}\,Q_D(k) \\
&= s_{\mathrm{ext}}^D(\Omega, k^2) - a_1\,\mathrm{Re}\,\mathrm{Tr}(I - S(k)) - a_2\,\mathrm{Re}\,\mathrm{Tr}(I - S(k)^2) \\
&\quad - b_1\,\mathrm{Im}\,\mathrm{Tr}(S(k) - I) - b_2\,\mathrm{Im}\,\mathrm{Tr}(S(k)^2 - I).
\end{aligned}$$

```{=latex}
\end{corollary}
```

<!-- statement
id: cor-stbs
label: PROVED
-->

```{=latex}
\begin{proof}
```

First suppose $k^2 \notin \sigma(H_{\mathrm{int}}^D)$. Setting $x_m := -\theta_m(k)/(2\pi)$ in Theorem 2 gives
$$P(x_m) = a_1(1 - \cos\theta_m) + a_2(1 - \cos 2\theta_m) + b_1\sin\theta_m + b_2\sin 2\theta_m \le \left\{\frac{-\theta_m(k)}{2\pi}\right\}.$$
Because $S(k) - I \in \mathfrak{S}_1(L^2(S^{d-1}))$ and $S(k)^2 - I = (S(k) + I)(S(k) - I) \in \mathfrak{S}_1(L^2(S^{d-1}))$, and $\mathrm{Im}(e^{ip\theta_m} - 1) = \sin(p\theta_m)$, each of the four spectral sums converges absolutely to the corresponding trace in $\mathrm{Tr}\,Q_D(k)$. Summing over $m \ge 1$ and substituting Theorem 1 proves $N_D(\Omega, k^2) \le s_{\mathrm{ext}}^D(\Omega, k^2) - \mathrm{Tr}\,Q_D(k)$ whenever $k^2 \notin \sigma(H_{\mathrm{int}}^D)$.

For arbitrary $k_0 > 0$ (possibly with $k_0^2 \in \sigma(H_{\mathrm{int}}^D)$), choose a sequence $k_n \downarrow k_0$ with $k_n^2 \notin \sigma(H_{\mathrm{int}}^D)$. The counting function $N_D(\Omega, k^2)$ is right-continuous, so $N_D(\Omega, k_0^2) = \lim_{n \to \infty} N_D(\Omega, k_n^2)$. Meanwhile $s_{\mathrm{ext}}^D(\Omega, k^2)$ is $C^\infty$ across all $k > 0$ (Step 5 of Theorem 1) and $k \mapsto S(k) - I$ is continuous in $\mathfrak{S}_1(L^2(S^{d-1}))$ across all $k > 0$, so $\mathrm{Tr}\,Q_D(k_n) \to \mathrm{Tr}\,Q_D(k_0)$. Passing to the right limit $k_n \downarrow k_0$ yields the inequality for all $k > 0$ (without asserting continuity of the discontinuous fractional-phase sum $F$ across interior eigenvalues).

```{=latex}
\end{proof}
```

# Link 3: Classical exterior scattering-phase asymptotics across all dimensions {#sec.phase}

Every smooth strictly convex obstacle $\Omega \subset \mathbb{R}^d$ is strictly non-trapping: every exterior broken bicharacteristic reflects off $\partial\Omega$ at most once and escapes to infinity in uniformly bounded time, so the set of periodic exterior billiard trajectories is empty. Classical obstacle scattering theory therefore supplies the exact two-term exterior scattering-phase asymptotic unconditionally in every dimension $d \ge 2$.

```{=latex}
\begin{theorem}[classical two-term exterior scattering-phase asymptotic; known]\label{thm:phase}
```

*Let $d \ge 2$ and let $\Omega \subset \mathbb{R}^d$ be a bounded $C^\infty$ strictly convex obstacle. Then as $k \to \infty$,*
$$s_{\mathrm{ext}}^D(\Omega, k^2) = W_d(\Omega, k^2) + B_d(\Omega, k^2) + o(k^{d-1}).$$

```{=latex}
\end{theorem}
```

<!-- statement
id: thm-phase
label: PROVED
-->

Because the classical literature splits naturally between $d \ge 3$ and $d = 2$ (due to the logarithmic resolvent branch at $k = 0$ in even dimensions) and uses two opposite sign conventions for the scattering phase, Table 1 records the primary sources, hypotheses, asymptotic statements, and Birman-Krein sign normalizations across every dimension $d \ge 2$.

| Dimension | Primary Sources | Hypotheses and Asymptotic Statement | Sign Reconciliation |
|---|---|---|---|
| $d \ge 3$ (odd and even) | Petkov-Popov [PP82, Theorem 1, eq. (0.2), pp. 114-115]; precursors Majda-Ralston [MR78, MR79] (convex); Melrose [Mel88] (odd $d \ge 3$, general) | Smooth bounded non-trapping Dirichlet obstacle in $d \ge 3$. [PP82, Theorem 1, eq. (0.2)] proves $s_+(k) = W_d + B_d$ $+ O(k^{d-2})$ for all $d \ge 3$ (odd and even). | [PP82, p. 114] defines $e^{-2\pi i s_+} = \det S_+$, matching $\det S = e^{-2\pi i s_{\mathrm{ext}}^D}$ directly: $s_{\mathrm{ext}}^D = s_+$. |
| $d = 2$ (and all $d \ge 2$) | Robert [Rob94, Rob96]; Christiansen [Chr98]; McGillivray [McG13]; Strohmaier-Waters [SW20]; GMWZ [GMWZ24, Section 1, eqs. (1.1), (1.4)-(1.5)] | Smooth non-trapping obstacle in all $d \ge 2$ with $\lim_{k \to 0^+} s_{\mathrm{ext}}^D = 0$ ([McG13, SW20]). Robert [Rob94, Rob96] lifts the odd-dimension restriction to all $d \ge 2$ (see [GMWZ24, Section 1, eqs. (1.4)-(1.5)]): $\sigma(k) = -W_2 - B_2$ $+ o(k)$ in $d = 2$. | [GMWZ24, eq. (1.1)] sets $\sigma = \frac{1}{2\pi i}\log\det S$ with $\sigma(0) = 0$, so $s_{\mathrm{ext}}^D = -\sigma(k)$ gives $W_2 + B_2 + o(k)$. |

: Primary sources, hypotheses, and Birman-Krein sign normalizations for the two-term exterior Dirichlet scattering-phase asymptotic across all dimensions $d \ge 2$.

```{=latex}
\begin{proof}[Primary sources and sign normalization]
```

Under the standing convention $\det S(k) = e^{-2\pi i\, s_{\mathrm{ext}}^D(\Omega, k^2)}$ with $\lim_{k \to 0^+} s_{\mathrm{ext}}^D(\Omega, k^2) = 0$, the exterior domain $\Omega^c$ of any smooth strictly convex obstacle $\Omega \subset \mathbb{R}^d$ is non-trapping (every exterior ray reflects at most once and escapes to infinity) and has empty exterior periodic-billiard set.

For all dimensions $d \ge 3$ (both odd and even), Petkov and Popov [PP82, Theorem 1, eq. (0.2), pp. 114-115] define the Dirichlet scattering phase $s_+(k)$ by the identical determinant relation $e^{-2\pi i s_+(k)} = \det S_+(k)$ and prove for every smooth bounded non-trapping obstacle in $\mathbb{R}^d$ ($d \ge 3$) that
$$\begin{aligned}
s_+(k) &= \frac{(4\pi)^{-d/2}}{\Gamma(d/2 + 1)}\,|\Omega|\, k^d + \frac{(4\pi)^{-(d-1)/2}}{4\,\Gamma((d-1)/2 + 1)}\,|\partial\Omega|\, k^{d-1} + O(k^{d-2}) \\
&= W_d(\Omega, k^2) + B_d(\Omega, k^2) + O(k^{d-2})
\end{aligned}$$
(using $(4\pi)^{-n/2}/\Gamma(n/2+1) = \omega_n/(2\pi)^n$; this generalizes the strictly convex results of Majda and Ralston [MR78, MR79], while Melrose [Mel88] extends the two-term law to general smooth obstacles in odd $d \ge 3$ under measure-zero periodic orbits). Because both conventions satisfy $e^{-2\pi i s_+} = \det S = e^{-2\pi i s_{\mathrm{ext}}^D}$ with smooth continuation from $k \to 0^+$, $s_{\mathrm{ext}}^D(\Omega, k^2) = s_+(k) = W_d(\Omega, k^2) + B_d(\Omega, k^2) + O(k^{d-2})$ in all $d \ge 3$.

For $d = 2$ (and uniformly across all $d \ge 2$), Robert [Rob94, Rob96] lifts the odd-dimension restriction via a trace perturbation formula valid for all $d \ge 2$ (see also Christiansen [Chr98] for general compactly supported perturbations of $-\Delta$ on $\mathbb{R}^d$, and the review in Galkowski, Marchand, Wang and Zworski [GMWZ24, Section 1, eqs. (1.1), (1.4)-(1.5)]), establishing under the opposite sign convention $\sigma(k) := \frac{1}{2\pi i}\log\det S(k)$ with $\sigma(0) = 0$ that $\sigma(k) = -W_d(\Omega, k^2) - B_d(\Omega, k^2) + o(k^{d-1})$, and in particular $\sigma(k) = -\frac{|\Omega|}{4\pi}k^2 - \frac{|\partial\Omega|}{4\pi}k + o(k)$ in $d = 2$. In even dimensions $d \ge 2$, the free resolvent has a logarithmic branch point at $k = 0$, so the low-energy normalization $\lim_{k \to 0^+} s_{\mathrm{ext}}^D(\Omega, k^2) = 0$ exhibits logarithmic behavior as $k \to 0^+$ (see [McG13, SW20]). Because the high-energy Weyl asymptotic evaluates the spectral shift through a smooth spectral cutoff supported away from $k = 0$, the low-energy branch contributes at most a fixed $O(1)$ additive constant absorbed into $o(k^{d-1})$. Reversing the sign from $\sigma(k)$ gives $s_{\mathrm{ext}}^D(\Omega, k^2) = -\sigma(k) = W_d(\Omega, k^2) + B_d(\Omega, k^2) + o(k^{d-1})$ uniformly for all $d \ge 2$.

```{=latex}
\end{proof}
```

Notice that the second term $+B_d(\Omega, k^2)$ enters Theorem 3 with a positive sign; the task of Section 5 is to prove that the degree-2 Vaaler trace subtraction removes $\frac{4}{3} B_d(\Omega, k^2)$ unconditionally.

# Links 4 and 5: Scattering geometry and trace asymptotics for $p = 1, 2$ {#sec.traces}

Identify the cotangent bundle $T^* S^{d-1}$ with $\{(\omega, \eta) \in S^{d-1} \times \mathbb{R}^d : \omega \cdot \eta = 0\}$ (here $\omega \in S^{d-1}$ denotes a unit direction, distinct from the unit-ball volume $\omega_n$), equipped with its canonical tautological 1-form $\vartheta_{\mathrm{can}} := \eta \cdot d\omega$, canonical symplectic 2-form $\varpi_{\mathrm{can}} := d\vartheta_{\mathrm{can}}$, and $(2d-2)$-dimensional Liouville measure $d\omega\, d\eta$ (round surface measure on $S^{d-1}$ times $(d-1)$-dimensional Lebesgue measure on $\omega^\perp$). Each $(\omega, \eta) \in T^* S^{d-1}$ parametrizes the directed straight line $L(\omega, \eta) := \{\eta + t\omega : t \in \mathbb{R}\}$.

Define the **interacting region** of incoming rays hitting $\Omega$ transversely:
$$\mathcal{I} := \big\{ (\omega, \eta) \in T^* S^{d-1} : L(\omega, \eta) \cap \Omega \neq \emptyset \big\} = \big\{ (\omega, \eta) \in T^* S^{d-1} : \eta \in \mathrm{int}(\pi_\omega \Omega) \big\},$$
where $\pi_\omega: \mathbb{R}^d \to \omega^\perp$ is orthogonal projection. Its boundary $\partial\mathcal{I}$ is the **glancing set** (lines tangent to $\partial\Omega$ at a single point), and $\mathcal{P}_1 := T^* S^{d-1} \setminus \mathcal{I}$ consists of non-interacting and glancing rays. For $(\omega, \eta) \in \mathcal{I}$, strict convexity ensures that $L(\omega, \eta)$ intersects $\partial\Omega$ in two distinct points $y_-(\omega, \eta)$ (entry, $\omega \cdot \nu_{y_-} < 0$) and $y_+(\omega, \eta)$ (exit, $\omega \cdot \nu_{y_+} > 0$), where $\nu_y$ is the outward unit normal. The **classical scattering map** $\kappa: T^* S^{d-1} \to T^* S^{d-1}$ equals the identity on $\mathcal{P}_1$, and on $\mathcal{I}$ is specular exterior reflection at $y_- = y_-(\omega, \eta)$:
$$\kappa(\omega, \eta) := (\omega', \eta'), \qquad \omega' := \omega - 2(\omega \cdot \nu_{y_-})\nu_{y_-}, \qquad \eta' := \pi_{(\omega')^\perp}(y_-).$$

\begin{figure}[H]
\centering
\includegraphics[width=0.92\linewidth]{figures/fig2_exterior_scattering.pdf}
\caption{Geometric contrast underlying Theorem A. (a) Inside a smooth strictly convex domain $\Omega$, billiard trajectories stay trapped and can form $p \ge 3$ periodic sets obstructing direct two-term asymptotics for $N_D$. (b) On the exterior $\Omega^c$, every incoming ray reflects at most once under $\kappa$ and escapes to infinity; missing rays decay rapidly by angular integration by parts and the non-trapping resolvent, the glancing region (shaded in amber) is a measure-zero set controlled by unitarity and dominated convergence, and $2$-periodic rays lie on the $(d-1)$-dimensional double-normal graph $\Gamma_{\mathrm{back}}$.}
\end{figure}

Figure 2 illustrates the phase-space decomposition of $T^* S^{d-1}$ used below. Lemma 1 establishes the exact symplectic and measure properties of $\kappa$ on $\mathcal{I}$, and Lemma 2 proves by elementary Euclidean geometry that the $p = 1$ and $p = 2$ periodic sets $\mathcal{P}'_p := \{(\omega, \eta) \in \mathcal{I} : \kappa^p(\omega, \eta) = (\omega, \eta)\}$ have Liouville measure zero in every dimension $d \ge 2$.

```{=latex}
\begin{lemma}[exact symplectomorphism and Cauchy surface area formula]\label{lem:symp}
```

*Let $d \ge 2$ and let $\Omega \subset \mathbb{R}^d$ be a bounded $C^\infty$ strictly convex domain with positive definite second fundamental form. Then:*
*(1) $\kappa$ restricts to a smooth exact symplectomorphism of $\mathcal{I}$ onto itself ($\kappa^* \varpi_{\mathrm{can}} = \varpi_{\mathrm{can}}$), preserving the $(2d-2)$-dimensional Liouville measure $d\omega\, d\eta$ on $\mathcal{I}$.*
*(2) $\mathrm{Vol}_{2d-2}(\mathcal{I}) = \omega_{d-1} |\partial\Omega|$, and hence*
$$\left(\frac{k}{2\pi}\right)^{d-1} \mathrm{Vol}_{2d-2}(\mathcal{I}) = 4\, B_d(\Omega, k^2).$$

```{=latex}
\end{lemma}
```

<!-- statement
id: lem-symp
label: PROVED
-->

```{=latex}
\begin{proof}
```

(1) For $(\omega, \eta) \in \mathcal{I}$, the reflected line $L(\omega', \eta')$ passes through $y := y_-(\omega, \eta)$ with $\omega' \cdot \nu_y = -\omega \cdot \nu_y > 0$, so by strict convexity it enters $\Omega$ and intersects $\partial\Omega$ transversely at a unique second point; thus $\kappa(\mathcal{I}) \subset \mathcal{I}$, and time-reversal $(\omega, \eta) \mapsto (-\omega, \eta)$ shows $\kappa$ is a $C^\infty$ diffeomorphism of $\mathcal{I}$ onto itself (see also [MT85, Mel95, PS92]). Because $y = \eta + (y\cdot\omega)\omega = \eta' + (y\cdot\omega')\omega'$ and $\omega \cdot d\omega = \omega' \cdot d\omega' = 0$ on $S^{d-1}$, one has $\eta \cdot d\omega = y \cdot d\omega$ and $\eta' \cdot d\omega' = y \cdot d\omega'$. Subtracting gives
$$\kappa^*\vartheta_{\mathrm{can}} - \vartheta_{\mathrm{can}} = y \cdot d(\omega' - \omega) = d\big(y \cdot (\omega' - \omega)\big) - (\omega' - \omega) \cdot dy.$$
Since $\omega' - \omega = -2(\omega \cdot \nu_y)\nu_y$ is normal to $\partial\Omega$ at $y$ while $dy \in T_y \partial\Omega$ is tangent to $\partial\Omega$, $(\omega' - \omega)\cdot dy \equiv 0$. Hence $\kappa^*\vartheta_{\mathrm{can}} - \vartheta_{\mathrm{can}}$ is exact, and taking the exterior derivative yields $\kappa^*\varpi_{\mathrm{can}} = \varpi_{\mathrm{can}}$.

(2) For each fixed $\omega \in S^{d-1}$, the shadow $\pi_\omega \Omega \subset \omega^\perp$ is covered twice by $\pi_\omega(\partial\Omega)$ with Jacobian $|\nu_y \cdot \omega|$, so $\mathrm{Vol}_{d-1}(\pi_\omega\Omega) = \frac{1}{2}\int_{\partial\Omega} |\nu_y \cdot \omega|\, dS(y)$. Integrating over $\omega \in S^{d-1}$ by Fubini's theorem and using $\int_{S^{d-1}} |\nu \cdot \omega|\, d\omega = 2\int_{\{\omega_1 > 0\}} \omega_1\, d\omega = 2\omega_{d-1}$ gives $\mathrm{Vol}_{2d-2}(\mathcal{I}) = \omega_{d-1}|\partial\Omega|$, whence $(k/(2\pi))^{d-1}\mathrm{Vol}_{2d-2}(\mathcal{I}) = 4 B_d(\Omega, k^2)$.

```{=latex}
\end{proof}
```

Next, Lemma 2 shows that the $p = 1$ and $p = 2$ periodic sets of $\kappa$ inside $\mathcal{I}$ have $(2d-2)$-dimensional Liouville measure zero in every dimension $d \ge 2$ without invoking any dynamical hypothesis.

```{=latex}
\begin{lemma}[double-normal characterization of $\mathcal{P}'_1$ and $\mathcal{P}'_2$]\label{lem:p1p2}
```

*Let $d \ge 2$ and let $\Omega \subset \mathbb{R}^d$ be a bounded $C^\infty$ strictly convex domain with positive definite second fundamental form. Then:*
*(1) $\mathcal{P}'_1 = \emptyset$.*
*(2) Every $(\omega, \eta) \in \mathcal{P}'_2$ corresponds to a double-normal chord $[y_1, y_2]$ of $\partial\Omega$ with $\nu_{y_1} = -\omega$, $\nu_{y_2} = +\omega$, and $y_1 - y_2 \parallel \omega$. Consequently, $\mathcal{P}'_2$ is contained in the smooth $(d-1)$-dimensional graph*
$$\Gamma_{\mathrm{back}} := \Big\{ \big(\omega,\, \pi_{\omega^\perp}(\nu^{-1}(-\omega))\big) : \omega \in S^{d-1} \Big\} \subset T^* S^{d-1},$$
*where $\nu: \partial\Omega \to S^{d-1}$ is the Gauss diffeomorphism.*
*(3) Because $\dim \Gamma_{\mathrm{back}} = d - 1 < 2d - 2 = \dim T^* S^{d-1}$ for every $d \ge 2$,*
$$\mathrm{Vol}_{2d-2}(\mathcal{P}'_1) = 0 \qquad \text{and} \qquad \mathrm{Vol}_{2d-2}(\mathcal{P}'_2) = 0.$$

```{=latex}
\end{lemma}
```

<!-- statement
id: lem-p1p2
label: PROVED
-->

```{=latex}
\begin{proof}
```

(1) On $\mathcal{I}$, $\omega \cdot \nu_{y_-} < 0$, so $\omega' = \omega - 2(\omega \cdot \nu_{y_-})\nu_{y_-} \neq \omega$; thus $\mathcal{P}'_1 = \emptyset$.

(2) Suppose $(\omega, \eta) \in \mathcal{P}'_2$, and set $(\omega', \eta') := \kappa(\omega, \eta) \in \mathcal{I}$, $y_1 := y_-(\omega, \eta)$, and $y_2 := y_-(\omega', \eta')$. The line $L(\omega', \eta')$ passes through both $y_1$ (exit, $\omega' \cdot \nu_{y_1} > 0$) and $y_2$ (entry, $\omega' \cdot \nu_{y_2} < 0$), so $y_1 \neq y_2$ and $y_1 - y_2 \parallel \omega'$. Since $\kappa(\omega', \eta') = (\omega, \eta)$, the outgoing line $\{y_2 + t\omega\}$ equals $L(\omega, \eta) = \{y_1 + t\omega\}$, so $y_1 - y_2 \parallel \omega$ as well. Hence $\omega' = \pm\omega$, and by (1) necessarily $\omega' = -\omega$. Substituting $\omega' = -\omega$ into $\omega' = \omega - 2(\omega \cdot \nu_{y_1})\nu_{y_1}$ with $\omega \cdot \nu_{y_1} < 0$ yields $\nu_{y_1} = -\omega$ (and $\nu_{y_2} = +\omega$). Because $\partial\Omega$ has positive definite second fundamental form, the Gauss map $\nu: \partial\Omega \to S^{d-1}$ is a $C^\infty$ diffeomorphism, so $y_1 = \nu^{-1}(-\omega)$ and $\eta = \pi_{\omega^\perp}(\nu^{-1}(-\omega))$, i.e. $(\omega, \eta) \in \Gamma_{\mathrm{back}}$.

(3) $\Gamma_{\mathrm{back}}$ is a compact smooth $(d-1)$-dimensional submanifold of the $(2d-2)$-dimensional manifold $T^* S^{d-1}$. Since $(2d - 2) - (d - 1) = d - 1 \ge 1$ for all $d \ge 2$, $\mathrm{Vol}_{2d-2}(\mathcal{P}'_2) \le \mathrm{Vol}_{2d-2}(\Gamma_{\mathrm{back}}) = 0$.

```{=latex}
\end{proof}
```

Lemma 3 proves the unconditional trace asymptotics for $I - S(k)$ and $I - S(k)^2$ (and hence for the signed degree-2 Vaaler operator $Q_D(k)$) using only **Proposition 3.3** of Gell-Redman and Ingremeau [GRI19] on individual transverse rays, without invoking [GRI19, Proposition 4.1] or its global periodic-orbit hypothesis (2.6). For $p = 2$, time reversal $S(k)^* = J S(k) J$ avoids operator iteration completely, comparing $S(k)\phi_z$ with $S(k)^*\phi_z = J S(k)\phi_{\tau(z)}$ by applying Proposition 3.3 twice. Pointwise convergence on $\mathcal{I} \setminus \mathcal{P}'_p$ and $B_R \setminus \overline{\mathcal{I}}$, combined with unitarity and dominated convergence on bounded impact sets plus a self-contained angular integration-by-parts and compact-lift exterior tail estimate, eliminates all uniformity and glancing-collar machinery (see Appendix A for remarks on the normalization and sign conventions of [GRI19]).

```{=latex}
\begin{lemma}[unconditional trace asymptotics for $I - S(k)$, $I - S(k)^2$, and $Q_D(k)$]\label{lem:traces}
```

*Let $d \ge 2$ and let $\Omega \subset \mathbb{R}^d$ be a bounded $C^\infty$ strictly convex obstacle with positive definite second fundamental form. Then for both $p = 1$ and $p = 2$,*
$$\mathrm{Tr}\big(I - S(k)^p\big) = 4\, B_d(\Omega, k^2) + o(k^{d-1}) \qquad \text{as } k \to \infty.$$
*Consequently,*
$$\mathrm{Re}\,\mathrm{Tr}(I - S(k)) = 4 B_d(\Omega, k^2) + o(k^{d-1}), \qquad \mathrm{Re}\,\mathrm{Tr}(I - S(k)^2) = 4 B_d(\Omega, k^2) + o(k^{d-1}),$$
$$\mathrm{Im}\,\mathrm{Tr}(S(k) - I) = o(k^{d-1}), \qquad \mathrm{Im}\,\mathrm{Tr}(S(k)^2 - I) = o(k^{d-1}),$$
*and the trace of the degree-2 Vaaler scattering operator $Q_D(k)$ from Corollary 1 satisfies*
$$\mathrm{Tr}\,Q_D(k) = \frac{4}{3}\, B_d(\Omega, k^2) + o(k^{d-1}) \qquad \text{as } k \to \infty.$$

```{=latex}
\end{lemma}
```

<!-- statement
id: lem-traces
label: PROVED
-->

```{=latex}
\begin{proof}
```

**Step 0 (Unit packets with rotational cap amplitude, explicit frame constant, and trace formula).**
Fix a smooth cutoff $\chi: [0, \infty) \to [0, 1]$ with $\chi \equiv 1$ on $[0, 1/4]$ and $\mathrm{supp}\,\chi \subset [0, 1/2]$. For each $k \ge 16$ and $z = (\omega_0, \eta_0) \in T^* S^{d-1}$ (so $\omega_0 \in S^{d-1}$ and $\eta_0 \in \omega_0^\perp$), define the real-valued rotational cap amplitude and unit coherent state on $S^{d-1}$ by
$$b_k(\omega; \omega_0) := \widetilde{A}_k\, \chi\big(k^{1/4}|\omega - \omega_0|\big)\, e^{-\frac{k}{2}|\omega - \omega_0|^2}, \qquad \phi_z(\omega; k) := b_k(\omega; \omega_0)\, e^{-i k \eta_0 \cdot \omega},$$
where the scalar normalization constant $\widetilde{A}_k > 0$ (independent of $\omega_0$ by $O(d)$-invariance) is chosen so that $\|b_k(\cdot; \omega_0)\|_{L^2(S^{d-1})} = 1$ identically; thus $\|\phi_z(\cdot; k)\|_{L^2(S^{d-1})} = 1$ for every $z \in T^* S^{d-1}$ and $k \ge 16$. Since $\eta_0 \cdot \omega_0 = 0$, the angular phase satisfies $-k\eta_0\cdot\omega = -k\eta_0\cdot(\omega - \omega_0)$. On $\mathrm{supp}\,b_k(\cdot; \omega_0)$, $|\omega - \omega_0| \le \frac{1}{2}k^{-1/4} \le \frac{1}{4}$, so $\omega\cdot\omega_0 = 1 - \frac{1}{2}|\omega - \omega_0|^2 \ge \frac{31}{32} > 0$, and orthogonal projection $x' := \pi_{\omega_0^\perp}(\omega')$ maps the open hemisphere $\{\omega'\cdot\omega_0 > 0\}$ diffeomorphically onto the unit ball $\mathbb{B}^{d-1} \subset \omega_0^\perp$ with $d\omega' = dx'/(\omega'\cdot\omega_0)$ and $|\omega' - \omega_0|^2 = |x'|^2 + \frac{1}{4}|x'|^4 + O(|x'|^6)$. Substituting $x' = k^{-1/2} u$ yields $\widetilde{A}_k = (k/\pi)^{(d-1)/4}(1 + O(k^{-1}))$.

To compute the exact frame constant directly (rather than copying [GRI19, Lemma 3.2]), take any $f \in C^\infty(S^{d-1})$ and fix $\omega_0 \in S^{d-1}$. Writing $x := \pi_{\omega_0^\perp}(\omega)$ and $x' := \pi_{\omega_0^\perp}(\omega')$, Fourier inversion in $\eta_0 \in \omega_0^\perp \cong \mathbb{R}^{d-1}$ gives
$$\begin{aligned}
\int_{\omega_0^\perp} \phi_{\omega_0, \eta_0}(\omega)\, &\langle \phi_{\omega_0, \eta_0}, f \rangle_{L^2(S^{d-1})}\, d\eta_0 \\
&= b_k(\omega; \omega_0) \int_{\omega_0^\perp} e^{-ik\eta_0\cdot x} \left(\int_{\mathbb{B}^{d-1}} e^{ik\eta_0\cdot x'}\,\frac{b_k(\omega'(x'); \omega_0)\, f(\omega'(x'))}{\omega'(x')\cdot\omega_0}\, dx'\right) d\eta_0 \\
&= \left(\frac{2\pi}{k}\right)^{d-1} \frac{|b_k(\omega; \omega_0)|^2}{|\omega\cdot\omega_0|}\, f(\omega).
\end{aligned}$$
Integrating over $\omega_0 \in S^{d-1}$, by $O(d)$-invariance of $b_k(\omega; \omega_0) = b_k(\omega_0; \omega)$, the denominator integral
$$I_k := \int_{S^{d-1}} \frac{|b_k(\omega; \omega_0)|^2}{|\omega\cdot\omega_0|}\, d\omega_0 = 1 + O(k^{-1})$$
is strictly independent of $\omega \in S^{d-1}$ (since $|\omega\cdot\omega_0|^{-1} = 1 + \frac{1}{2}|\omega - \omega_0|^2 + O(|\omega - \omega_0|^4)$ and $\int_{S^{d-1}} |b_k|^2\, d\omega_0 = 1$). Setting
$$c_k := \left(\frac{k}{2\pi}\right)^{d-1} \frac{1}{I_k} = \left(\frac{k}{2\pi}\right)^{d-1}\!\big(1 + O(k^{-1})\big)$$
yields the exact operator resolution of the identity $f = c_k \int_{T^* S^{d-1}} \phi_z\,\langle \phi_z, f \rangle_{L^2(S^{d-1})}\, dz$ on $L^2(S^{d-1})$. For any trace-class operator $T \in \mathfrak{S}_1(L^2(S^{d-1}))$ with singular-value decomposition $T = \sum_{n=1}^\infty s_n |u_n\rangle\langle v_n|$ ($\sum_n s_n = \|T\|_{\mathfrak{S}_1} < \infty$), Cauchy-Schwarz and the resolution of the identity give $c_k \int_{T^* S^{d-1}} |\langle \phi_z, u_n \rangle \langle v_n, \phi_z \rangle|\, dz \le \|u_n\|_{L^2}\|v_n\|_{L^2} = 1$; Fubini-Tonelli then gives
$$\mathrm{Tr}(T) = c_k \int_{T^* S^{d-1}} \langle \phi_z,\, T\phi_z \rangle_{L^2(S^{d-1})}\, dz.$$

**Step 1 (Missing-line angular integration by parts, compact cutoff lift, and integrable exterior tail).**
Fix $R > \max_{y \in \overline{\Omega}} |y|$ so that $\overline{\Omega} \subset B(0, R)$, and set $U_R := \{x \in \mathbb{R}^d : |x| \le R + 1\}$. For any $z = (\omega_0, \eta_0) \in T^* S^{d-1}$, let
$$u_{\mathrm{in}}(x) := \int_{S^{d-1}} b_k(\omega; \omega_0)\, e^{i k \varphi(\omega; x)}\, d\omega, \qquad \varphi(\omega; x) := (x - \eta_0)\cdot\omega$$
be the incoming Herglotz wave packet, and let $u_{\mathrm{sc}}$ be the unique outgoing solution to $(-\Delta - k^2) u_{\mathrm{sc}} = 0$ in $\Omega^c$ with Dirichlet data $u_{\mathrm{sc}}|_{\partial\Omega} = -u_{\mathrm{in}}|_{\partial\Omega}$.

First consider the unbounded tail region $\{z = (\omega_0, \eta_0) \in T^* S^{d-1} : |\eta_0| > 2R + 2\}$. For every $x \in U_R$ and every $\omega \in \mathrm{supp}\,b_k(\cdot; \omega_0)$ ($k \ge 16$), we have $|x| \le R + 1 < \frac{1}{2}|\eta_0|$ and $|\eta_0\cdot\omega| = |\eta_0\cdot(\omega - \omega_0)| \le \frac{1}{4}|\eta_0|$, hence $|\pi_{\omega^\perp}(\eta_0)| \ge \frac{\sqrt{15}}{4}|\eta_0| > \frac{3}{4}|\eta_0|$. The purely real tangential phase gradient on $S^{d-1}$ therefore satisfies
$$\big|\nabla_{S^{d-1}}\varphi(\omega; x)\big| = \big|\pi_{\omega^\perp}(x - \eta_0)\big| \ge \left(\frac{3}{4} - \frac{1}{2}\right)|\eta_0| = \frac{1}{4}|\eta_0|$$
uniformly on $\{|\eta_0| > 2R + 2\} \times U_R \times \mathrm{supp}\,b_k$. Introduce the smooth first-order operator
$$L := \frac{1}{i k |\nabla_{S^{d-1}}\varphi|^2}\,\nabla_{S^{d-1}}\varphi \cdot \nabla_{S^{d-1}}, \qquad L\big(e^{ik\varphi}\big) = e^{ik\varphi}.$$
Every tangential derivative hitting $b_k(\omega; \omega_0) = \widetilde{A}_k\chi(k^{1/4}|\omega - \omega_0|) e^{-\frac{k}{2}|\omega - \omega_0|^2}$ brings down at most $O(k^{1/2})$ after absorbing powers of $k^{1/2}|\omega - \omega_0|$ into the Gaussian via $(k^{1/2}|\omega - \omega_0|)^j e^{-\frac{k}{2}|\omega - \omega_0|^2} \le C_j e^{-\frac{k}{4}|\omega - \omega_0|^2}$, while every tangential derivative of $\nabla_{S^{d-1}}\varphi / |\nabla_{S^{d-1}}\varphi|^2$ is bounded by $C_j |\eta_0|^{-1}$ (as $|\nabla_{S^{d-1}}^j\varphi| \le C_j(|x| + |\eta_0|) \le 2 C_j |\eta_0|$). Thus each angular integration by parts using $L^T$ gains a factor $k^{-1/2}/|\eta_0|$, up to fixed polynomial prefactors in $k$ from $\widetilde{A}_k$ and $x$-differentiation of $e^{ik(x-\eta_0)\cdot\omega}$. Integrating by parts $M$ times yields, for every multi-index $\beta$ and every integer $M \ge 1$,
$$\sup_{x \in U_R} \big|\partial_x^\beta u_{\mathrm{in}}(x)\big| \le C_{M, \beta, R}\, k^{(d-1)/4 + |\beta| - M/2}\, |\eta_0|^{-M} \qquad \forall\, |\eta_0| > 2R + 2.$$

To transfer this collar bound to $(S(k) - I)\phi_z$, fix a smooth cutoff $\psi_0 \in C_c^\infty(\mathbb{R}^d)$ with $\psi_0 \equiv 1$ on $B(0, R + 1/2)$ (containing $\overline{\Omega}$) and $\mathrm{supp}\,\psi_0 \subset U_R$, and define the lifted field $w := u_{\mathrm{sc}} + \psi_0 u_{\mathrm{in}}$ on $\Omega^c$. Then $w$ is outgoing, satisfies the homogeneous Dirichlet condition $w|_{\partial\Omega} = 0$, and solves $(-\Delta - k^2) w = F$ in $\Omega^c$ with compactly supported source
$$F := -[\Delta, \psi_0] u_{\mathrm{in}} = -(\Delta\psi_0) u_{\mathrm{in}} - 2\nabla\psi_0\cdot\nabla u_{\mathrm{in}} \in C_c^\infty\big(\{R + 1/2 \le |x| \le R + 1\}\big),$$
so $w = R_{\mathrm{ext}}^D(k^2 + i0) F$ and $\|F\|_{L^2(\Omega^c)} \le C_{M, R}\, k^{(d-1)/4 + 1 - M/2}|\eta_0|^{-M}$. Because $\Omega$ is strictly convex (hence exterior non-trapping), the outgoing exterior Dirichlet resolvent satisfies the standard non-trapping cutoff bound [Mor75, MRS77] (see also Galkowski, Spence and Wunsch [GSW20, Theorem 1] together with local energy estimates): for $\chi_{\mathrm{ann}} \in C_c^\infty(\mathbb{R}^d)$ equal to $1$ on $B(0, R + 3)$ and $k \ge 16$,
$$\|\chi_{\mathrm{ann}} w\|_{H^1(\Omega^c)} = \big\|\chi_{\mathrm{ann}} R_{\mathrm{ext}}^D(k^2 + i0) F\big\|_{H^1(\Omega^c)} \le C(\Omega)\, \|F\|_{L^2(\Omega^c)}.$$
Now pick a smooth cutoff $\chi_2 \in C^\infty(\mathbb{R}^d)$ with $\chi_2 \equiv 0$ on $B(0, R + 1)$ and $\chi_2 \equiv 1$ outside $B(0, R + 2)$, and set $v := \chi_2 u_{\mathrm{sc}} = \chi_2 w$ on $\mathbb{R}^d$ (extended by $0$ on $B(0, R + 1)$). Then $v$ is outgoing on $\mathbb{R}^d$ and solves $(-\Delta - k^2) v = G := -[\Delta, \chi_2] w \in C_c^\infty(\{R + 1 \le |x| \le R + 2\})$, with $\|G\|_{L^2(\mathbb{R}^d)} \le C'(\Omega)\|\chi_{\mathrm{ann}} w\|_{H^1(\Omega^c)} \le C''(\Omega)\|F\|_{L^2(\Omega^c)}$. First assume $k^2 \notin \sigma(H_{\mathrm{int}}^D)$, so that $\mathcal{V}_k: H^{-1/2}(\partial\Omega) \to H^{1/2}(\partial\Omega)$ is boundedly invertible (Theorem 1, Step 1). Writing $u_{\mathrm{sc}} = R_0(k^2 + i0)(\gamma^*\rho)$ on $\Omega^c$ with $\rho := -\mathcal{V}_k^{-1}\gamma u_{\mathrm{in}} \in H^{-1/2}(\partial\Omega)$, the difference $\widetilde{u} := v - R_0(k^2 + i0)(\gamma^*\rho)$ vanishes identically for $|x| > R + 2$ and satisfies $(-\Delta - k^2)\widetilde{u} = G - \gamma^*\rho$ in $\mathcal{D}'(\mathbb{R}^d)$. Pairing against the plane wave $e^{-ik\theta\cdot x}$ gives $\int_{\mathbb{R}^d} e^{-ik\theta\cdot x} G(x)\, dx = \int_{\partial\Omega} e^{-ik\theta\cdot y}\rho(y)\, dS(y)$ identically for every $\theta \in S^{d-1}$. By the stationary scattering representation from Section 2 (equivalently [HR76, p. 381]), since $\gamma u_{\mathrm{in}} = \Gamma_0(k)^*\phi_z / c_d(k)$ with $c_d(k) = k^{(d-2)/2}/(\sqrt{2}(2\pi)^{(d-1)/2})$ (here $u_{\mathrm{in}} = v_{\phi_z}/c_d(k)$ in terms of the Herglotz wave function $v_f$ from Theorem 1, Step 1), for $k^2 \notin \sigma(H_{\mathrm{int}}^D)$ we have $((S(k) - I)\phi_z)(\theta) = i c_d(k)(\Gamma_0(k)\rho)(\theta)$ and hence the free annular far-field formula
$$\big((S(k) - I)\phi_z\big)(\theta) = \frac{i\, k^{d-2}}{2(2\pi)^{d-1}} \int_{\mathbb{R}^d} e^{-i k \theta \cdot x}\, G(x)\, dx.$$
Because $\mathcal{V}_k^{-1}$ does not appear in this identity, it extends to interior Dirichlet eigenvalues $k^2 \in \sigma(H_{\mathrm{int}}^D)$ by continuity at each fixed packet: freezing any angular profile $f \in L^2(S^{d-1})$ (such as $f = \phi_z(\cdot; k_0)$ at a target frequency $k_0 > 0$) while varying $k$ near $k_0$, the volume incoming Herglotz wave $v_f / c_d(k)$ has boundary trace $\gamma(v_f / c_d(k)) = \Gamma_0(k)^* f / c_d(k)$, and both $S(k)f$ in $L^2(S^{d-1})$ (Section 2) and the outgoing exterior solution $w = R_{\mathrm{ext}}^D(k^2 + i0)(-[\Delta, \psi_0](v_f / c_d(k)))$ in $H^1_{\mathrm{loc}}(\Omega^c)$ (hence $G = -[\Delta, \chi_2] w$ in $L^2(\mathbb{R}^d)$) depend continuously on $k > 0$, as the outgoing exterior Dirichlet problem has no real poles. Since $\{k > 0 : k^2 \notin \sigma(H_{\mathrm{int}}^D)\}$ is dense in $(0, \infty)$, the annular far-field formula holds at every $k \ge 16$.
By Cauchy-Schwarz and the bounds above, every fixed $k$-power is absorbed by choosing $M$ sufficiently large: for every integer $N \ge 1$,
$$\big\|(S(k) - I)\phi_z\big\|_{L^2(S^{d-1})} \le C_{N, \Omega}\, k^{-N} |\eta_0|^{-N} \qquad \forall\, z = (\omega_0, \eta_0) \text{ with } |\eta_0| > 2R + 2.$$
Telescoping $I - S(k)^p = \big(\sum_{j=0}^{p-1} S(k)^j\big)(I - S(k))$ with $\big\|\sum_{j=0}^{p-1} S(k)^j\big\| \le p$ yields $|\langle \phi_z, (I - S(k)^p)\phi_z \rangle| \le p\, C_{N, \Omega}\, k^{-N} |\eta_0|^{-N}$ for $p = 1, 2$. Taking $N \ge d + 1$ gives an integrable tail (for $I - S(k)^p$ and hence also for the signed Vaaler polynomial $Q_D(k)$):
$$c_k \int_{|\eta_0| > 2R + 2} \big|\langle \phi_z,\, (I - S(k)^p)\phi_z \rangle\big|\, dz = O_N\big(k^{d - 1 - N}\big) = O(k^{-\infty}) \qquad (p = 1, 2).$$

Moreover, for any individual bounded missing ray $z = (\omega_0, \eta_0) \in B_R \setminus \overline{\mathcal{I}}$, where $B_R := \{(\omega_0, \eta_0) \in T^* S^{d-1} : |\eta_0| \le 2R + 2\}$, the closed line $L(\omega_0, \eta_0)$ is disjoint from $\overline{\Omega}$, so $\delta_z := \mathrm{dist}(L(\omega_0, \eta_0), \overline{\Omega}) > 0$. Repeating the exact same argument on the collar $U_z := \{x \in \mathbb{R}^d : \mathrm{dist}(x, \overline{\Omega}) \le \delta_z / 2\}$ (where $|\pi_{\omega_0^\perp}(x) - \eta_0| \ge \delta_z / 2$, hence $|\nabla_{S^{d-1}}\varphi(\omega; x)| \ge \delta_z / 4$ on $\mathrm{supp}\,b_k$ for all sufficiently large $k$) with a cutoff $\psi_z \in C_c^\infty(U_z)$ equal to $1$ near $\overline{\Omega}$ yields $\|(S(k) - I)\phi_z\|_{L^2(S^{d-1})} = O_z(k^{-\infty})$, and hence
$$\lim_{k \to \infty} \langle \phi_z,\, (I - S(k)^p)\phi_z \rangle = 0 \qquad \forall\, z \in B_R \setminus \overline{\mathcal{I}},\; p \in \{1, 2\}.$$

**Step 2 (Pointwise transverse-ray convergence via [GRI19, Proposition 3.3] and time reversal $S^* = J S J$).**
Define the antiunitary time-reversal involution $J: L^2(S^{d-1}) \to L^2(S^{d-1})$ by $(J f)(\omega) := \overline{f(-\omega)}$ (so $J^2 = I$ and $\langle J u, J v \rangle = \langle v, u \rangle$). Denoting pointwise complex conjugation on boundary densities by $(\mathcal{C} w)(y) := \overline{w(y)}$, direct substitution into $\Gamma_0(k)$ gives $J\Gamma_0(k) = \Gamma_0(k)\mathcal{C}$ and $\Gamma_0(k)^* J = \mathcal{C}\Gamma_0(k)^*$. For $k > 0$ with $k^2 \notin \sigma(H_{\mathrm{int}}^D)$, $\mathcal{V}_k$ is boundedly invertible; because the outgoing free Green's function is symmetric in $(x, y)$ with complex conjugate equal to the incoming Green's function, $\mathcal{C}\mathcal{V}_k\mathcal{C} = \mathcal{V}_k^*$ and hence $\mathcal{C}\mathcal{V}_k^{-1}\mathcal{C} = (\mathcal{V}_k^{-1})^*$. Substituting into $S(k) = I - i\Gamma_0(k)\mathcal{V}_k^{-1}\Gamma_0(k)^*$ (using antilinearity $J(-i) = +i J$) yields the exact time-reversal reciprocity identity
$$S(k)^* = J S(k) J$$
off $\sigma(H_{\mathrm{int}}^D)$. Since $k \mapsto S(k)$ is continuous in operator norm (with $S(k) - I$ real-analytic in $\mathfrak{S}_1$ and $S(k)$ itself real-analytic in operator norm) across all $k > 0$ and $\{k > 0 : k^2 \notin \sigma(H_{\mathrm{int}}^D)\}$ is dense in $(0, \infty)$, the identity $S(k)^* = J S(k) J$ extends by continuity to every $k > 0$ without invoking $\mathcal{V}_k^{-1}$.
On unit packets, because $b_k(-\omega; \omega_0) = b_k(\omega; -\omega_0)$ is real-valued,
$$(J\phi_{\omega_0, \eta_0})(\omega) = b_k(-\omega; \omega_0)\,\overline{e^{-ik\eta_0\cdot(-\omega)}} = b_k(\omega; -\omega_0)\, e^{-ik\eta_0\cdot\omega} = \phi_{-\omega_0, \eta_0}(\omega) = \phi_{\tau(z)}(\omega),$$
where $\tau(\omega, \eta) := (-\omega, \eta)$ is the classical line-reversal involution on $T^* S^{d-1}$. For every $z \in \mathcal{I}$, the reversed line $\tau(z)$ also intersects $\Omega$ transversely (entering at $y_+(z)$ and exiting at $y_-(z)$), and reversing the reflected ray at $y_-(z)$ recovers the reversed incoming ray, so $\tau(\mathcal{I}) = \mathcal{I}$ and $\kappa^{-1}(z) = (\tau\circ\kappa\circ\tau)(z)$.

Fix any transverse ray $z = (\omega_0, \eta_0) \in \mathcal{I}$ and write $(\omega_1, \eta_1) := \kappa(z) \in \mathcal{I}$. Since $z \in \mathcal{I}$ has strictly positive distance from $\partial\mathcal{I}$, [GRI19, Proposition 3.3] (quoted in Appendix A) applies directly at $z$: here $\phi_z = \rho_k\, \phi_z^{\mathrm{GRI}} + O_{L^2(S^{d-1})}(k^{-\infty})$, where $\rho_k := \widetilde{A}_k / A_k^{\mathrm{GRI}} = 2^{(d-1)/4}(1 + O(k^{-1}))$ is an $O(1)$ scalar normalization ratio (independent of $\theta$) and only replacing the shrinking $k^{-1/4}$-scale cutoff already used in [GRI19] by $\chi(k^{1/4}|\omega - \omega_0|)$ alters the packet by $O(k^{-\infty})$ in $L^2(S^{d-1})$ (as $e^{-\frac{k}{2}|\omega - \omega_0|^2} \le e^{-c k^{1/2}}$ off the inner cap), which unitarity of $S(k)$ preserves in $L^2(S^{d-1})$. Multiplying both terms in [GRI19, Proposition 3.3] by the bounded $O(1)$ ratio $\rho_k$ (absorbing the $O(k^{-\infty})$ cutoff difference into $A_2$, while $\rho_k a_1^{\mathrm{GRI}}$ remains in $k^{(d-1)/4} S_0(S^{d-1})$) gives
$$S(k)\phi_z(\theta) = A_1(\theta; z, k) + A_2(\theta; z, k), \qquad \|A_2(\cdot; z, k)\|_{L^2(S^{d-1})} = O_z(k^{-1/3}) = o(1),$$
with $A_1(\theta; z, k) = a_1(\theta; z) e^{ik\Phi_1(\theta; z)}$, $a_1 \in k^{(d-1)/4} S_0(S^{d-1})$, and $\Phi_1(\cdot; z) \in C^\infty(S^{d-1}; \mathbb{C})$ satisfying $\mathrm{Im}\,\Phi_1(\theta; z) \ge 0$ with unique zero at $\theta = \omega_1$, $\mathrm{Im}\,\partial_\theta^2\Phi_1(\omega_1; z) > 0$, and tangential gradient $\nabla_{S^{d-1}}\Phi_1(\omega_1; z) = -\eta_1$ (in the $-k\eta\cdot\omega$ packet phase convention; see Appendix A).

For $p = 1$, Lemma 2(1) gives $\omega_1 \neq \omega_0$. Hence the continuous non-negative imaginary part $\mathrm{Im}\,\Phi_1(\theta; z) + \frac{1}{2}|\theta - \omega_0|^2$ of the phase in $\langle \phi_z, A_1(\cdot; z, k) \rangle$ is strictly positive everywhere on the compact sphere $S^{d-1}$, giving $|\langle \phi_z, A_1(\cdot; z, k) \rangle| = O_z(k^{-\infty})$. Together with $|\langle \phi_z, A_2(\cdot; z, k) \rangle| \le \|A_2\|_{L^2} = o(1)$, this yields $\langle \phi_z, S(k)\phi_z \rangle \to 0$ and thus $\langle \phi_z, (I - S(k))\phi_z \rangle \to 1$ for every $z \in \mathcal{I}$.

For $p = 2$, assume $z \in \mathcal{I} \setminus \mathcal{P}'_2$ and rewrite the inner product without iterating $S(k)$:
$$\langle \phi_z,\, S(k)^2\phi_z \rangle = \langle S(k)^*\phi_z,\, S(k)\phi_z \rangle = \big\langle J S(k)\phi_{\tau(z)},\, S(k)\phi_z \big\rangle.$$
Applying [GRI19, Proposition 3.3] a second time at the transverse ray $\tau(z) \in \mathcal{I}$ (with image $\kappa(\tau(z)) = (\widetilde{\omega}_1, \widetilde{\eta}_1)$) gives $S(k)\phi_{\tau(z)} = A_1(\cdot; \tau(z), k) + A_2(\cdot; \tau(z), k)$ with $\|A_2(\cdot; \tau(z), k)\|_{L^2} = O_z(k^{-1/3}) = o(1)$. Applying $J$ sets $\widetilde{A}_j := J A_j(\cdot; \tau(z), k)$, so $\|\widetilde{A}_2\|_{L^2} = \|A_2(\cdot; \tau(z), k)\|_{L^2} = o(1)$ and
$$\widetilde{A}_1(\theta; z, k) = \overline{a_1(-\theta; \tau(z))}\, e^{i k \widetilde{\Phi}(\theta; z)}, \qquad \widetilde{\Phi}(\theta; z) := -\overline{\Phi_1(-\theta; \tau(z))}.$$
Its imaginary part $\mathrm{Im}\,\widetilde{\Phi}(\theta; z) = +\mathrm{Im}\,\Phi_1(-\theta; \tau(z)) \ge 0$ vanishes uniquely at $\theta = -\widetilde{\omega}_1 =: \omega_{-1}$ with positive definite Hessian, and by the chain rule (since $\theta \mapsto -\theta$ reverses tangent vectors) its tangential gradient at $\omega_{-1}$ is $\nabla_{S^{d-1}}\widetilde{\Phi}(\omega_{-1}; z) = -\widetilde{\eta}_1 =: -\eta_{-1}$, where $(\omega_{-1}, \eta_{-1}) = \tau(\kappa(\tau(z))) = \kappa^{-1}(z)$. Because $\|S(k)\phi_z\|_{L^2} = 1$ and $\|\widetilde{A}_1\|_{L^2} = O(1)$, we have
$$\langle S(k)^*\phi_z,\, S(k)\phi_z \rangle = \langle \widetilde{A}_1,\, A_1 \rangle + o(1) = \int_{S^{d-1}} a_1(-\theta; \tau(z))\, a_1(\theta; z)\, e^{ik\Psi_2(\theta; z)}\, d\theta + o(1),$$
with phase $\Psi_2(\theta; z) := \Phi_1(\theta; z) - \overline{\widetilde{\Phi}(\theta; z)}$ satisfying $\mathrm{Im}\,\Psi_2(\theta; z) = \mathrm{Im}\,\Phi_1(\theta; z) + \mathrm{Im}\,\widetilde{\Phi}(\theta; z) \ge 0$. Since $z \notin \mathcal{P}'_2$, $\kappa(z) \neq \kappa^{-1}(z)$, leaving two cases:

- If $\omega_1 \neq \omega_{-1}$, the continuous sum $\mathrm{Im}\,\Psi_2 = \mathrm{Im}\,\Phi_1 + \mathrm{Im}\,\widetilde{\Phi}$ is strictly positive everywhere on $S^{d-1}$, so $|\langle \widetilde{A}_1, A_1 \rangle| = O_z(k^{-\infty})$.
- If $\omega_1 = \omega_{-1}$ and $\eta_1 \neq \eta_{-1}$, then at $\omega_1$ we have $\mathrm{Im}\,\Psi_2(\omega_1) = 0$, $\nabla_{S^{d-1}}\mathrm{Im}\,\Psi_2(\omega_1) = 0$, and $\nabla_{S^{d-1}}\mathrm{Re}\,\Psi_2(\omega_1) = (-\eta_1) - (-\eta_{-1}) = \eta_{-1} - \eta_1 \neq 0$. Choose a smooth cutoff $\rho \in C^\infty(S^{d-1})$ supported in a small neighborhood $U$ of $\omega_1$ with $\rho \equiv 1$ near $\omega_1$ such that on $\overline{U}$, $|\nabla_{S^{d-1}}\mathrm{Re}\,\Psi_2| \ge \frac{1}{2}|\eta_{-1} - \eta_1|$ and $|\nabla_{S^{d-1}}\mathrm{Im}\,\Psi_2| \le \frac{1}{4}|\eta_{-1} - \eta_1|$. On $S^{d-1} \setminus \mathrm{supp}\,\rho$, $\mathrm{Im}\,\Psi_2$ has a strictly positive minimum, giving $O_z(k^{-\infty})$. On $U$, the complex gradient satisfies $\mathrm{Re}\big(\sum_j (\partial_j\Psi_2)^2\big) = |\nabla\mathrm{Re}\,\Psi_2|^2 - |\nabla\mathrm{Im}\,\Psi_2|^2 \ge \frac{3}{16}|\eta_{-1} - \eta_1|^2 > 0$ while $|e^{ik\Psi_2}| = e^{-k\,\mathrm{Im}\,\Psi_2} \le 1$; repeated integration by parts with $\big(ik\sum_j (\partial_j\Psi_2)^2\big)^{-1}\sum_j (\partial_j\Psi_2)\partial_j$ gives $O_z(k^{-\infty})$ (matching [GRI19, Lemma A.1]).

Thus $\langle \phi_z, S(k)^2\phi_z \rangle \to 0$ and $\langle \phi_z, (I - S(k)^2)\phi_z \rangle \to 1$ for every $z \in \mathcal{I} \setminus \mathcal{P}'_2$. (Alternatively, [GRI19, Corollary 4.2] applies on transverse rays for $p = 2$, while the time-reversal comparison above avoids iteration completely.)

**Step 3 (Dominated convergence on bounded impact sets and conclusion).**
Because $S(k)$ is unitary and $\|\phi_z\|_{L^2(S^{d-1})} = 1$, we have the uniform bound
$$\big|\langle \phi_z,\, (I - S(k)^p)\phi_z \rangle\big| \le \|I - S(k)^p\|\,\|\phi_z\|_{L^2}^2 \le 2 \qquad \forall\, z \in B_R,\; \forall\, k \ge 16.$$
The compact set $B_R = \{(\omega_0, \eta_0) \in T^* S^{d-1} : |\eta_0| \le 2R + 2\}$ has finite Liouville volume and contains $\overline{\mathcal{I}}$. Its glancing subset $\partial\mathcal{I}$ (the smooth image of the $(2d-3)$-dimensional unit tangent bundle $S(T\partial\Omega)$ under $(y, \omega) \mapsto (\omega, \pi_{\omega^\perp}(y))$) has $\mathrm{Vol}_{2d-2}(\partial\mathcal{I}) = 0$, and Lemma 2 gives $\mathrm{Vol}_{2d-2}(\mathcal{P}'_1) = \mathrm{Vol}_{2d-2}(\mathcal{P}'_2) = 0$. By Steps 1 and 2, for both $p = 1$ and $p = 2$,
$$\lim_{k \to \infty} \langle \phi_z,\, (I - S(k)^p)\phi_z \rangle = \mathbf{1}_{\mathcal{I}}(z) \qquad \text{for a.e. } z \in B_R.$$
By Lebesgue's Dominated Convergence Theorem on $B_R$ and Lemma 1(2),
$$\lim_{k \to \infty} \int_{B_R} \langle \phi_z,\, (I - S(k)^p)\phi_z \rangle\, dz = \mathrm{Vol}_{2d-2}(\mathcal{I}) = \omega_{d-1}|\partial\Omega|.$$
Combining this with the $O(k^{-\infty})$ tail over $\{|\eta_0| > 2R + 2\}$ from Step 1 and the exact trace formula and frame constant $c_k = (k/(2\pi))^{d-1}(1 + O(k^{-1}))$ from Step 0 gives
$$\mathrm{Tr}\big(I - S(k)^p\big) = \left(\frac{k}{2\pi}\right)^{d-1}\!\big(1 + O(k^{-1})\big)\big(\omega_{d-1}|\partial\Omega| + o(1)\big) = 4 B_d(\Omega, k^2) + o(k^{d-1})$$
for both $p = 1$ and $p = 2$. Taking real and imaginary parts (using $\mathrm{Im}\,\mathrm{Tr}(I - S(k)^p) = -\mathrm{Im}\,\mathrm{Tr}(S(k)^p - I)$ and $4 B_d(\Omega, k^2) \in \mathbb{R}$) and substituting $a_1 + a_2 = 1/3$ into Corollary 1 yields $\mathrm{Tr}\,Q_D(k) = 4(a_1 + a_2) B_d(\Omega, k^2) + o(k^{d-1}) = \frac{4}{3} B_d(\Omega, k^2) + o(k^{d-1})$.

```{=latex}
\end{proof}
```

# Proof of Theorem A and Lean 4 conditional algebraic assembly {#sec.assembly}

Combining Theorem 3, Corollary 1, and Lemma 3 proves Theorem A; the accompanying Lean 4 package then checks this conditional algebraic assembly mechanically.

```{=latex}
\begin{proof}[Proof of Theorem~\ref{thm:A}]
```

Let $d \ge 2$ and let $\Omega \subset \mathbb{R}^d$ be a bounded open strictly convex domain with $C^\infty$ boundary having strictly positive definite second fundamental form. By Corollary 1, for every $k > 0$,
$$\begin{aligned}
N_D(\Omega, k^2) \le s_{\mathrm{ext}}^D(\Omega, k^2) &- a_1\,\mathrm{Re}\,\mathrm{Tr}(I - S(k)) - a_2\,\mathrm{Re}\,\mathrm{Tr}(I - S(k)^2) \\
&- b_1\,\mathrm{Im}\,\mathrm{Tr}(S(k) - I) - b_2\,\mathrm{Im}\,\mathrm{Tr}(S(k)^2 - I),
\end{aligned}$$
where $a_1 = 2/9$ and $a_2 = 1/9$. Substituting Theorem 3 for $s_{\mathrm{ext}}^D(\Omega, k^2)$ and Lemma 3 for all four trace terms yields, as $k \to \infty$,
$$\begin{aligned}
N_D(\Omega, k^2) &\le \big(W_d(\Omega, k^2) + B_d(\Omega, k^2) + o(k^{d-1})\big) - \big(4(a_1 + a_2) B_d(\Omega, k^2) + o(k^{d-1})\big) \\
&= W_d(\Omega, k^2) + \big(1 - 4(a_1 + a_2)\big)\, B_d(\Omega, k^2) + o(k^{d-1}) \\
&= W_d(\Omega, k^2) - \frac{1}{3}\, B_d(\Omega, k^2) + o(k^{d-1}),
\end{aligned}$$
since $1 - 4(\frac{2}{9} + \frac{1}{9}) = 1 - \frac{4}{3} = -\frac{1}{3}$. Because $B_d(\Omega, k^2) = b_0 k^{d-1}$ has strictly positive coefficient $b_0 := \omega_{d-1}|\partial\Omega|/(4(2\pi)^{d-1}) > 0$, applying the definition of $o(k^{d-1})$ with $\varepsilon = b_0/6 > 0$ produces a finite threshold $K_0(\Omega) < \infty$ such that
$$N_D(\Omega, k^2) \le W_d(\Omega, k^2) - \frac{1}{6}\, B_d(\Omega, k^2) < W_d(\Omega, k^2) \qquad \text{for all } k \ge K_0(\Omega).$$

```{=latex}
\end{proof}
```

## Machine-checked conditional algebraic assembly in Lean 4 {#sec.lean}

The algebraic assembly of Theorem A is machine-checked in a standalone zero-Mathlib Lean 4 (`v4.36.0`) package (`PolyaConvexAllDim`, 2,110 lines across four implementation modules plus a root import file, [dMU21]; exact file paths appear in the Code and data section, and build commands appear in the repository README). This formalization certifies only the conditional algebraic assembly from the five unformalized analytic inputs; it does not formalize inside-outside duality (Theorem 1), the unconditional real-analytic proof of the Vaaler gap (Theorem 2), the exterior scattering-phase asymptotic (Theorem 3), or the coherent-state trace asymptotics (Lemma 3), all of which are proved analytically in Sections 2 to 5 above.

Specifically, the four implementation modules verify:

- **Ordered-field arithmetic and exact rationals** (849 lines): a standalone ordered-field abstraction with natural-number powers and a constructive exact-rational model requiring zero external libraries.
- **Degree-2 Vaaler algebra** (689 lines): exact rational constants $a_1 = 2/9$ and $a_2 = 1/9$, the boundary-surplus cancellation $1 - 4(a_1 + a_2) = -1/3$, touch-node derivative vanishing at $2\pi/3$ and $4\pi/3$, the algebraic derivative factorization, and a conditional global minorant theorem parameterized by an uninstantiated real-analytic environment structure (whereas the unconditional real-analytic proof is Theorem 2 in Section 3).
- **Scattering-trace algebraic reduction** (188 lines): a finite-mode abstraction of the eigenphase sum, the exact remainder decomposition, and the algebraic budget reduction for the degree-2 Vaaler bound.
- **Conditional all-dimension assembly** (347 lines): the epsilon-threshold definition of $o(k^{d-1})$, the hypothesis bundle parameterized by an abstract integer exponent $d \ge 2$ with arbitrary coefficients $b_1, b_2$, the conditional proofs of both parts of Theorem A, and a constructive exact-rational satisfiability witness confirming that the hypothesis bundle is jointly consistent for every $d \ge 2$.

A clean build completes with zero warnings, zero `sorry`, and zero `native_decide`; all 9 exported theorems depend solely on standard Lean 4 kernel axioms (`propext`, `Classical.choice`, `Quot.sound`), and the independent external kernel checker `leanchecker` exits with status `0`.

# Numerical constants-and-sign sanity check on unit balls {#sec.numerics}

On the unit ball $\mathbb{B}^d \subset \mathbb{R}^d$, the exterior Dirichlet scattering matrix is diagonal on spherical harmonics of degree $\ell \ge 0$ (multiplicity $m_2(0) = 1$, $m_2(\ell) = 2$ for $\ell \ge 1$, and $m_d(\ell) = \frac{(2\ell + d - 2)(\ell + d - 3)!}{\ell!(d-2)!}$ for $d \ge 3$) with exact eigenvalue $s_\ell(k) = (Y_\nu(k) + i J_\nu(k))/(Y_\nu(k) - i J_\nu(k))$ at order $\nu = \ell + \frac{d-2}{2}$. By Legendre's duplication formula, $B_d(\mathbb{B}^d, k^2) = k^{d-1}/(2(d-1)!)$ and $W_d(\mathbb{B}^d, k^2) = \omega_d^2 k^d / (2\pi)^d$.

The accompanying C++17 program (standard library only; Bessel Wronskian maximum relative error $1.771 \times 10^{-15}$ at $k = 200$) provides a double-precision constants-and-sign sanity check on unit balls, not an interval certificate and not evidence for general non-spherical convex domains. Because the Euclidean ball already satisfies Ivrii's billiard condition (so the full two-term Weyl law $N_D = W_d - B_d + o(k^{d-1})$ holds there independently), and because the program evaluates $s_{\mathrm{ext}}^D$ as the sum over spherical-harmonic degrees $\ell \ge 0$ of $m_d(\ell)(n_\ell(k) + \{-\theta_\ell(k)/(2\pi)\})$ where $n_\ell(k)$ counts positive zeros of $J_\nu$ in $(0, k]$, inside-outside duality (Theorem 1) is built in by construction and $U_2 \ge N_D$ reflects the pointwise Vaaler minorant (Theorem 2). The substantive checks in Table 2 are the normalized limits $\mathrm{Re}\,\mathrm{Tr}(I - S^p)/B_d \to 4$, $\mathrm{Im}\,\mathrm{Tr}(S^p - I)/B_d \to 0$, $(s_{\mathrm{ext}}^D - W_d)/B_d \to +1$, and $(U_2 - W_d)/B_d \to -1/3$, together with $U_2 < W_d$ at every tested $(d, k)$. Consecutive positive zeros of $J_\nu(t)$ have spacing exceeding $3.11$ for all $\nu \ge 0$ (specifically $j_{0,2} - j_{0,1} \approx 3.1153$, and $\ge \pi$ for all $\nu \ge 1/2$ by Sturm comparison, with equality $= \pi$ at $\nu = 1/2$ where $j_{1/2, n} = n\pi$, and $> \pi$ for $\nu > 1/2$), so stepping by $\Delta t = 0.5$ from $\max(\nu, 10^{-6})$ detects every zero once.

\begin{figure}[H]
\centering
\includegraphics[width=0.84\linewidth]{figures/fig3_ball_convergence.pdf}
\caption{Unit-ball $\mathbb{B}^d$ ($d = 2, \dots, 6$, $k = 40, \dots, 640$) sanity check. (a) $(U_2 - W_d)/B_d$ below $0$, approaching $-1/3$ (monotone for $d \ge 3$; $d = 2$ oscillates, reaching $-0.35490$ at $k = 80$). (b) $\mathrm{Re}\,\mathrm{Tr}(I - S)/B_d$ (solid) and $\mathrm{Re}\,\mathrm{Tr}(I - S^2)/B_d$ (dashed) approaching $+4$ ($d = 2$ quadratic trace oscillates between $3.928$ and $4.432$).}
\end{figure}

The numerical behavior across all five dimensions tested is displayed in Figure 3. Every curve in the left panel stays strictly below the volume ceiling and approaches the predicted negative boundary deficit as the wavenumber increases from forty to six hundred forty: the approach is monotone in three through six dimensions, whereas the planar curve exhibits finite-frequency oscillation around the limit (dipping to $-0.35490$ at $k = 80$ and ending at $-0.31918$ at $k = 640$). In the right panel, both normalized real traces approach four monotonically in three and higher dimensions, while the planar quadratic trace oscillates between $3.92826$ and $4.43209$.

Table 2 records all 25 rows verbatim from the archived output, using $U_2$ for the right-hand side of Corollary 1, $R_p := \mathrm{Re}\,\mathrm{Tr}(I - S^p)/B_d$, $I_p := \mathrm{Im}\,\mathrm{Tr}(S^p - I)/B_d$, $\Delta_s := (s_{\mathrm{ext}}^D - W_d)/B_d$, $\Delta_U := (U_2 - W_d)/B_d$, and $\Delta_N := (N_D - W_d)/B_d$.

| $d$ | $k$ | $W_d$ | $B_d$ | $R_1$ | $R_2$ | $I_1$ | $I_2$ | $\Delta_s$ | $\Delta_U$ | $\Delta_N$ |
|---:|--------:|----------------------:|----------------------:|------------------:|------------------:|----------------------:|----------------------:|----------------------:|----------------------:|----------------------:|
| 2 | 40 | 4.00e+02 | 2.00e+01 | 4.16998 | 3.92826 | $-0.29562$ | $-0.44835$ | $+1.00832$ | $-0.26671$ | $-1.00000$ |
| 2 | 80 | 1.60e+03 | 4.00e+01 | 4.10717 | 4.43209 | $-0.18609$ | $-0.05903$ | $+1.00416$ | $-0.35490$ | $-0.92500$ |
| 2 | 160 | 6.40e+03 | 8.00e+01 | 4.06755 | 4.30264 | $-0.11718$ | $-0.11571$ | $+1.00208$ | $-0.34757$ | $-0.93750$ |
| 2 | 320 | 2.56e+04 | 1.60e+02 | 4.04257 | 4.14381 | $-0.07380$ | $-0.17689$ | $+1.00104$ | $-0.33301$ | $-0.97500$ |
| 2 | 640 | 1.02e+05 | 3.20e+02 | 4.02682 | 3.95009 | $-0.04648$ | $-0.07517$ | $+1.00052$ | $-0.31918$ | $-0.95937$ |
| 3 | 40 | 4.53e+03 | 4.00e+02 | 4.33039 | 4.55218 | $-0.60821$ | $-0.46055$ | $+1.02127$ | $-0.28494$ | $-0.94268$ |
| 3 | 80 | 3.62e+04 | 1.60e+03 | 4.21051 | 4.32739 | $-0.37893$ | $-0.33639$ | $+1.01062$ | $-0.30293$ | $-1.00787$ |
| 3 | 160 | 2.90e+05 | 6.40e+03 | 4.13357 | 4.20260 | $-0.23703$ | $-0.20291$ | $+1.00531$ | $-0.31614$ | $-1.08918$ |
| 3 | 320 | 2.32e+06 | 2.56e+04 | 4.08452 | 4.12731 | $-0.14866$ | $-0.12055$ | $+1.00265$ | $-0.32370$ | $-1.01527$ |
| 3 | 640 | 1.85e+07 | 1.02e+05 | 4.05340 | 4.08514 | $-0.09338$ | $-0.07342$ | $+1.00133$ | $-0.32836$ | $-1.01725$ |
| 4 | 40 | 4.00e+04 | 5.33e+03 | 4.48084 | 4.82633 | $-0.93780$ | $-0.81346$ | $+1.03782$ | $-0.24023$ | $-0.92719$ |
| 4 | 80 | 6.40e+05 | 4.27e+04 | 4.30992 | 4.51137 | $-0.57850$ | $-0.48523$ | $+1.01883$ | $-0.28423$ | $-0.82830$ |
| 4 | 160 | 1.02e+07 | 3.41e+05 | 4.19803 | 4.32046 | $-0.35956$ | $-0.29824$ | $+1.00940$ | $-0.30676$ | $-0.93120$ |
| 4 | 320 | 1.64e+08 | 2.73e+06 | 4.12586 | 4.20117 | $-0.22458$ | $-0.18511$ | $+1.00469$ | $-0.31856$ | $-0.95776$ |
| 4 | 640 | 2.62e+09 | 2.18e+07 | 4.07973 | 4.12624 | $-0.14071$ | $-0.11558$ | $+1.00235$ | $-0.32490$ | $-0.96853$ |
| 5 | 40 | 2.90e+05 | 5.33e+04 | 4.62102 | 5.11081 | $-1.28444$ | $-1.13686$ | $+1.05752$ | $-0.18847$ | $-0.88321$ |
| 5 | 80 | 9.27e+06 | 8.53e+05 | 4.40532 | 4.68949 | $-0.78483$ | $-0.67366$ | $+1.02853$ | $-0.25926$ | $-1.00896$ |
| 5 | 160 | 2.97e+08 | 1.37e+07 | 4.26092 | 4.42970 | $-0.48477$ | $-0.40793$ | $+1.01421$ | $-0.29411$ | $-1.07694$ |
| 5 | 320 | 9.49e+09 | 2.18e+08 | 4.16658 | 4.26886 | $-0.30156$ | $-0.25058$ | $+1.00709$ | $-0.31194$ | $-1.01427$ |
| 5 | 640 | 3.04e+11 | 3.50e+09 | 4.10582 | 4.16865 | $-0.18845$ | $-0.15535$ | $+1.00354$ | $-0.32136$ | $-1.00758$ |
| 6 | 40 | 1.78e+06 | 4.27e+05 | 4.75060 | 5.40859 | $-1.64821$ | $-1.50158$ | $+1.08016$ | $-0.12714$ | $-0.89832$ |
| 6 | 80 | 1.14e+08 | 1.37e+07 | 4.49662 | 4.86905 | $-0.99791$ | $-0.87197$ | $+1.03957$ | $-0.23019$ | $-0.77989$ |
| 6 | 160 | 7.28e+09 | 4.37e+08 | 4.32221 | 4.54013 | $-0.61265$ | $-0.52131$ | $+1.01966$ | $-0.27981$ | $-0.95824$ |
| 6 | 320 | 4.66e+11 | 1.40e+10 | 4.20668 | 4.33731 | $-0.37960$ | $-0.31765$ | $+1.00980$ | $-0.30464$ | $-0.95050$ |
| 6 | 640 | 2.98e+13 | 4.47e+11 | 4.13166 | 4.21131 | $-0.23662$ | $-0.19592$ | $+1.00489$ | $-0.31750$ | $-0.97059$ |

: Unit-ball $\mathbb{B}^d$ ($d = 2, \dots, 6$, $k = 40, \dots, 640$) constants-and-sign sanity check across 25 test points, showing $N_D \le U_2 < W_d$ and normalized convergence to the asymptotic constants of Theorem A.

Every row in Table 2 confirms that the interior Dirichlet eigenvalue count remains bounded above by the degree-two Vaaler scattering bound, which in turn stays strictly below the Weyl volume term across all twenty-five test points. As the wavenumber grows, the exterior phase surplus approaches one, both imaginary scattering traces vanish relative to the boundary term, and the normalized Vaaler deficit converges to minus one third, matching the signs and constants of Theorem A in every dimension tested.

# Concluding remarks and scope boundary {#sec.concluding}

Theorem A establishes that for every bounded open strictly convex domain $\Omega \subset \mathbb{R}^d$ ($d \ge 2$) with $C^\infty$ boundary and strictly positive definite second fundamental form, without any periodic-billiard hypothesis,
$$N_D(\Omega, k^2) \le W_d(\Omega, k^2) - \frac{1}{3}\, B_d(\Omega, k^2) + o(k^{d-1}) \qquad (k \to \infty),$$
and consequently $N_D(\Omega, k^2) < W_d(\Omega, k^2)$ for all $k \ge K_0(\Omega)$. Three boundaries of what is proved should be stated plainly: (i) no effective formula or explicit upper bound for $K_0(\Omega)$ is obtained; (ii) no remainder rate sharper than $o(k^{d-1})$ is obtained; and (iii) Pólya's full conjecture $N_D(\Omega, k^2) \le W_d(\Omega, k^2)$ for all $k > 0$, including low and intermediate frequencies, remains open for general strictly convex domains.

# Prior art {#sec.prior-art}

Filonov and Safarov [FS10, Theorem 1.4 and proof of Theorem 2.1 at (2.3)] (with [Vor94]) already established the stronger unconditional asymptotic bounds $|N_b(\Omega, k^2) - W_d(\Omega, k^2) - s_b B_d(\Omega, k^2)| \le \frac{1}{2} B_d(\Omega, k^2) + o(k^{d-1})$ ($b \in \{D, N\}$, $s_D = -1$, $s_N = +1$, giving $N_D \le W_d - \frac{1}{2} B_d + o(k^{d-1})$) for all bounded smooth Euclidean domains in every dimension $d \ge 2$ without periodic-billiard assumptions, and combining with Glutsyuk and Kudryashov [GK12, Theorem 2] sharpens the planar bound to $|N_b - W_2 - s_b B_2| \le \frac{2}{5} B_2 + o(k)$ (giving $N_D \le W_2 - \frac{3}{5} B_2 + o(k)$). Accordingly, no priority claim is made here for the unconditional asymptotic Dirichlet Pólya inequality. A search of arXiv, OpenAlex, Crossref, Zenodo, GitHub, and Hexagon (hexagonmath.org) on 19 December 2026 and the Lean Zulip archive (to 25 October 2026) found no earlier proof combining inside-outside scattering duality with the degree-2 Vaaler minorant and the $p = 1, 2$ double-normal measure-zero reduction of the [GRI19, Proposition 3.3] transverse-ray framework, nor a Lean formalization of that algebraic assembly. Foundational results include Weyl's law [Wey11], Pólya's conjecture and plane-tiling theorem [Pol54, Pol61], the conditional two-term Weyl law of Ivrii and Melrose [Ivr80, Mel80], the one-sided Fourier-Tauberian theory of Safarov and Vassiliev [Saf88, SV97, Saf01] and its unconditional Euclidean Pólya deduction by Filonov and Safarov [FS10], inside-outside duality, spectral shift trace formulas, and delta-shell scattering [DS92, EP95, EP97, Yaf07, BMN08, Pus11, BEL14, BGLL15], classical exterior scattering-phase asymptotics [MR78, MR79, PP82, Mel88, Rob94, Rob96, Chr98, McG13, SW20, GMWZ24], Melrose-Taylor microlocal scattering and coherent-state trace asymptotics [HR76, MT85, Mel95, GRI19], periodic-billiard measure-zero results [Ryc89, Sto91, Woj94, Vor94, GK12], Vaaler's extremal trigonometric functions [Vaa85], and recent Dirichlet Pólya results [FLPS23, FL24, TW26, WP26a, WP26b, WP26c].

# Code and data {#sec.code}

\begingroup\raggedright

The code and data are archived at https://github.com/mik-tf/polya-strictly-convex-all-dimensions (DOI: 10.5281/zenodo.25422489).

The repository contains:

- `code/`: the C++17 unit-ball sanity-check program `ball_all_dim_verify.cpp`, its runner `run_ball_verify.py`, the algebraic and digest crosscheck `crosscheck_results.py`, and the figure generator `make_figures.py`.
- `results/`: the 25-point unit-ball verification table `ball_all_dim_verify.txt`, its digest manifest `SHA256SUMS.txt`, and `crosscheck_results.txt`.
- `lean/`: the standalone zero-Mathlib Lean 4 (`v4.36.0`) package `PolyaConvexAllDim` (2,110 lines across `PolyaConvexAllDim.lean` and the four modules under `lean/PolyaSTBS/`, zero `sorry`, zero `native_decide`) together with `AxiomsCheck.lean`, `axioms_check.txt`, and `leanchecker.txt`.
- `intro/`: a plain-language companion introduction with figures.

\endgroup

# Appendix A: Coherent-state statements from [GRI19] {#sec.appendix .unnumbered}

Lemma 3 invokes **Proposition 3.3** of J. Gell-Redman and M. Ingremeau [GRI19] (`arXiv:1704.00966` and *Comm. PDE* 44(1), 1-19) exclusively pointwise on individual transverse rays $z \in \mathcal{I}$, and uses time reversal $S(k)^* = J S(k) J$ to avoid operator iteration completely for $p = 2$. Neither Proposition 4.1 of [GRI19] nor its global periodic-orbit hypothesis (2.6) is used anywhere in this paper; Corollary 4.2 of [GRI19] (which likewise uses no periodic-orbit hypothesis) is recorded below only as an alternative direct iteration on transverse rays. Under the standing hypothesis of [GRI19, Section 1], $\Omega \subset \mathbb{R}^d$ ($d \ge 2$) is a bounded open strictly convex domain with $C^\infty$ boundary of strictly positive curvature (a smooth closed curve of strictly positive curvature in $d = 2$, and strictly positive sectional curvature in $d \ge 3$; equivalently, strictly positive definite second fundamental form in all $d \ge 2$).

## Verbatim statements from [GRI19] {#sec.appendix-quotes .unnumbered}

### Proposition 3.3 of [GRI19] (Section 3.4) {#sec.app-prop33 .unnumbered}

> *Let $(\omega_0, \eta_0) \in T^* S^{d-1} \setminus G_{\varepsilon_0}$. Let us write $(\omega_1, \eta_1) := \kappa(\omega_0, \eta_0)$. We have*
> $$S_k \phi_{\omega_0, \eta_0}(\theta) = A_1(\theta; \omega_0, \eta_0, k) + A_2(\theta; \omega_0, \eta_0, k), \qquad \|A_2(\cdot; \omega_0, \eta_0, k)\|_{L^2(S^{d-1})} = O(k^{-1/3}),$$
> $$A_1(\theta; \omega_0, \eta_0, k) = a_1(\theta; \omega_0, \eta_0) e^{i k \Phi_1(\theta; \omega_0, \eta_0)},$$
> *where $a_1 \in k^{(d-1)/4} S_0$, $\Phi_1(\cdot; \omega_0, \eta_0) \in C^\infty(S^{d-1}; \mathbb{C})$ has a non-negative imaginary part vanishing only at $\omega_1$, $\partial\Phi_1(\omega_1; \omega_0, \eta_0) = \eta_1$, and $\partial^2 \Phi_1(\omega_1; \omega_0, \eta_0)$ has a positive definite imaginary part.*

### Corollary 4.2 of [GRI19] (Section 4) {#sec.app-cor42 .unnumbered}

> *Let $p \in \mathbb{N}$, let $(\omega_0, \eta_0) \in T^* S^{d-1} \setminus G_{\varepsilon_0}$. Let us write $(\omega_p, \eta_p) := \kappa^p(\omega_0, \eta_0)$. We have*
> $$S_k^p \phi_{\omega_0, \eta_0}(\theta) = A_{1,p}(\theta; \omega_0, \eta_0, k) + A_{2,p}(\theta; \omega_0, \eta_0, k),$$
> *where for all $\varepsilon > 0$, $\|A_{2,p}(\cdot; \omega_0, \eta_0, k)\|_{L^2(S^{d-1})} = O_\varepsilon(k^{-1/3 + \varepsilon})$, and $A_{1,p}(\theta; \omega_0, \eta_0, k)$ is such that $\langle \phi_{\omega, \eta}, A_{1,p}(\cdot; \omega_0, \eta_0, k)\rangle = O(k^{-\infty})$ for all $(\omega, \eta) \in T^* S^{d-1}$ satisfying $\mathrm{d}((\omega, \eta), (\omega_p, \eta_p)) > k^{-1/2 + \varepsilon}$ for some $\varepsilon > 0$.*

Because Lemma 3 relies only on pointwise convergence at each $z \in \mathcal{I} \setminus \mathcal{P}'_p$ followed by Lebesgue's Dominated Convergence Theorem on the bounded impact set $B_R$ (with unitarity supplying the uniform bound $|\langle \phi_z, (I - S(k)^p)\phi_z \rangle| \le 2$), no uniformity in $z$ of the implied constants in Proposition 3.3 is required.

## Remarks on normalization and sign conventions in [GRI19] {#sec.appendix-slips .unnumbered}

To assist readers comparing the self-contained derivation in Lemma 3 (Steps 0 and 2) with the preprint `arXiv:1704.00966`, three normalization and sign details in [GRI19] are recorded below.

First, regarding the Gaussian normalization and frame constant in [GRI19, Section 3.3, Lemma 3.2]: defining the coherent state with prefactor $A_k^{\mathrm{GRI}} := (k/(2\pi))^{(d-1)/4}$ and semiclassical parameter $h := k^{-1}$, Lemma 3.2 of `arXiv:1704.00966` states that $\|\phi_z^{\mathrm{GRI}}\|_{L^2} = 1 + O(k^{-\infty})$ and $c_k^{\mathrm{GRI}} = 2^{-(d-1)/2}(k/(2\pi))^{d-1} + O(k^{d-3/2})$. Recomputing the frame directly via Fourier inversion in $\eta_0$ with projection Jacobian $1/|\omega\cdot\omega_0|$ (Lemma 3 Step 0) shows that $\|\phi_z^{\mathrm{GRI}}\|_{L^2}^2 = 2^{-(d-1)/2}(1 + O(k^{-1}))$ and $c_k^{\mathrm{GRI}} = 2^{+(d-1)/2}(k/(2\pi))^{d-1}(1 + O(k^{-1}))$. The trace-density product is scaling-invariant:
$$c_k^{\mathrm{GRI}} \|\phi_z^{\mathrm{GRI}}\|_{L^2}^2 = \left(\frac{k}{2\pi}\right)^{d-1}\!\big(1 + O(k^{-1})\big),$$
matching the exact unit-packet frame $c_k = (k/(2\pi))^{d-1} / I_k = (k/(2\pi))^{d-1}(1 + O(k^{-1}))$ proved in Step 0.

Second, regarding the impact-gradient sign in Proposition 3.3: with incoming Herglotz kernel $e^{ik x\cdot\omega}$ and angular packet phase $-k\eta_0\cdot\omega$ (so that $u_{\mathrm{in}}$ is stationary along $L(\omega_0, \eta_0) = \{\eta_0 + t\omega_0\}$), the initial tangential phase gradient at $\omega_0$ is $-\eta_0$, and the reflected phase $\Phi_1(\theta; z)$ satisfies $\nabla_{S^{d-1}}\Phi_1(\omega_1; z) = -\eta_1$ (the $+\eta_1$ sign printed in Proposition 3.3 corresponds to the opposite covector sign convention $\eta \mapsto -\eta$). In Step 2 of Lemma 3, time reversal $J$ preserves whichever sign convention is fixed, giving $\nabla_{S^{d-1}}\mathrm{Re}\,\Psi_2(\omega_1) = \mp(\eta_1 - \eta_{-1}) \neq 0$ whenever $\omega_1 = \omega_{-1}$ and $\eta_1 \neq \eta_{-1}$.

Third, regarding the sign factor in [GRI19, Section 4, Proposition 4.1, eq. (4.1)], which states verbatim:

> *Suppose that (2.6) [measure-zero interior periodic trajectories] holds. Let $p \in \mathbb{Z}$. We have*
> $$\mathrm{Tr}\big[S_k^p - \mathrm{Id}\big] = (-1)^p \mathrm{Vol}(\partial\Omega) \omega_{d-1} \left(\frac{k}{2\pi}\right)^{d-1} + o(k^{d-1}).$$

For any unitary operator $S$ on $L^2(S^{d-1})$ with $S - I \in \mathfrak{S}_1$ and eigenvalues $\{e^{i\theta_m}\}$, every $p \in \mathbb{Z}$ satisfies
$$\mathrm{Re}\,\mathrm{Tr}(S^p - I) = \sum_{m=1}^\infty (\cos(p\theta_m) - 1) \le 0.$$
Hence $\mathrm{Re}\,\mathrm{Tr}(S_k^p - I) \le 0$ for every $p \in \mathbb{Z}$ by unitarity alone, which rules out the positive sign $+4 B_d > 0$ at even $p$ in the printed $(-1)^p$ factor above. For $p = 1$ and $p = 2$, Lemma 3 establishes unconditionally that $\mathrm{Tr}(I - S(k)^p) = +4 B_d(\Omega, k^2) + o(k^{d-1})$ (equivalently, $\mathrm{Tr}(S(k)^p - I) = -4 B_d(\Omega, k^2) + o(k^{d-1})$).

# Use of AI {#sec.ai .unnumbered}

Claude (Anthropic) and Gemini (Google) were used in December 2026, under the author's direction, for derivations, C++17 and Lean 4 code, checks, figures, literature search and drafting.

# References {#sec.references .unnumbered}

\setlength{\parskip}{0.18\baselineskip}

[BEL14] J. Behrndt, P. Exner, V. Lotoreichik, "Schrödinger operators with $\delta$ and $\delta'$-interactions on Lipschitz surfaces and chromatic numbers of associated partitions", Rev. Math. Phys. 26 (2014), 1450015. https://doi.org/10.1142/S0129055X14500159

[BGLL15] J. Behrndt, G. Grubb, M. Langer, V. Lotoreichik, "Spectral asymptotics for resolvent differences of elliptic operators with $\delta$ and $\delta'$-interactions on hypersurfaces", J. Spectr. Theory 5 (2015), 697-729. https://doi.org/10.4171/JST/111

[BGR82] C. Bardos, J.-C. Guillot, J. Ralston, "La relation de Poisson pour l'équation des ondes dans un ouvert non borné. Application à la théorie de la diffusion", Comm. Partial Differential Equations 7 (1982), 905-958. https://doi.org/10.1080/03605308208820241

[BK62] M. Sh. Birman, M. G. Krein, "On the theory of wave operators and scattering operators", Dokl. Akad. Nauk SSSR 144 (1962), 475-478.

[BMN08] J. Behrndt, M. M. Malamud, H. Neidhardt, "Scattering matrices and Weyl functions", Proc. London Math. Soc. (3) 97 (2008), 568-598. https://doi.org/10.1112/plms/pdn016

[BY93] M. Sh. Birman, D. R. Yafaev, "The spectral shift function. The papers of M. G. Krein and their further development", St. Petersburg Math. J. 4 (1993), 833-870.

[Chr98] T. Christiansen, "Spectral asymptotics for compactly supported perturbations of the Laplacian on $\mathbb{R}^n$", Comm. Partial Differential Equations 23 (1998), 933-948. https://doi.org/10.1080/03605309808821373

[dMU21] L. de Moura, S. Ullrich, "The Lean 4 theorem prover and programming language", in: Automated Deduction, CADE 28, Lecture Notes in Computer Science 12699, Springer, 2021, 625-635. https://doi.org/10.1007/978-3-030-79876-5_37

[DS92] E. Doron, U. Smilansky, "Semiclassical quantization of chaotic billiards: a scattering theory approach", Nonlinearity 5 (1992), 1055-1084. https://doi.org/10.1088/0951-7715/5/5/003

[EP95] J. P. Eckmann, C. A. Pillet, "Spectral duality for planar billiards", Comm. Math. Phys. 170 (1995), 283-313. https://doi.org/10.1007/BF02108330

[EP97] J.-P. Eckmann, C.-A. Pillet, "Zeta functions with Dirichlet and Neumann boundary conditions for exterior domains", Helv. Phys. Acta 70 (1997), 44-65.

[Fil22] N. Filonov, "On the Pólya conjecture for circular sectors and for balls", arXiv:2208.03463 (2022).

[FL24] R. L. Frank, S. Larson, "Semiclassical inequalities for Dirichlet and Neumann Laplacians on convex domains", arXiv:2410.04769 (2024).

[FLPS23] N. Filonov, M. Levitin, I. Polterovich, D. A. Sher, "Pólya's conjecture for Euclidean balls", Invent. Math. 234 (2023), 129-169; arXiv:2203.07696. https://doi.org/10.1007/s00222-023-01198-1

[FS10] N. D. Filonov, Yu. G. Safarov, "Asymptotic estimates of the difference between the Dirichlet and Neumann counting functions", Funct. Anal. Appl. 44 (2010), 286-294. https://doi.org/10.1007/s10688-010-0039-5

[GK12] A. A. Glutsyuk, Yu. G. Kudryashov, "No planar billiard possesses an open set of quadrilateral trajectories", J. Mod. Dyn. 6 (2012), 287-326. https://www.aimsciences.org/article/doi/10.3934/jmd.2012.6.287

[GMWZ24] J. Galkowski, P. Marchand, J. Wang, M. Zworski, "The scattering phase: seen at last", SIAM J. Appl. Math. 84 (2024), 246-261; arXiv:2210.09908. https://doi.org/10.1137/23M1547147

[GRI19] J. Gell-Redman, M. Ingremeau, "Equidistribution of phase shifts in obstacle scattering", Comm. Partial Differential Equations 44 (2019), 1-19; arXiv:1704.00966. https://doi.org/10.1080/03605302.2018.1499778

[GSW20] J. Galkowski, E. A. Spence, J. Wunsch, "Optimal constants in nontrapping resolvent estimates and applications in numerical analysis", Pure Appl. Anal. 2 (2020), 157-202; arXiv:1810.13426. https://doi.org/10.2140/paa.2020.2.157

[HR76] J. W. Helton, J. V. Ralston, "The first variation of the scattering matrix", J. Differential Equations 21 (1976), 378-394. https://doi.org/10.1016/0022-0396(76)90127-3

[Ivr80] V. Ya. Ivrii, "Second term of the spectral asymptotic expansion of the Laplace-Beltrami operator on manifolds with boundary", Funct. Anal. Appl. 14 (1980), 98-106. https://doi.org/10.1007/BF01086550

[JK78] A. Jensen, T. Kato, "Asymptotic behavior of the scattering phase for exterior domains", Comm. Partial Differential Equations 3 (1978), 1165-1195.

[McG13] I. McGillivray, "The spectral shift function for planar obstacle scattering at low energy", Math. Nachr. 286 (2013), 1208-1239. https://doi.org/10.1002/mana.201100317

[Mel80] R. B. Melrose, "Weyl's conjecture for manifolds with concave boundary", in: Geometry of the Laplace Operator, Proc. Sympos. Pure Math. 36, AMS, Providence, RI, 1980, 257-274.

[Mel88] R. B. Melrose, "Weyl asymptotics for the phase in obstacle scattering", Comm. Partial Differential Equations 13 (1988), 1431-1439. https://doi.org/10.1080/03605308808820582

[Mel95] R. B. Melrose, "Geometric Scattering Theory", Cambridge University Press, Cambridge, 1995.

[Mor75] C. S. Morawetz, "Decay for solutions of the exterior problem for the wave equation", Comm. Pure Appl. Math. 28 (1975), 229-264. https://doi.org/10.1002/cpa.3160280204

[MR78] A. Majda, J. Ralston, "An analogue of Weyl's theorem for unbounded domains. I, II", Duke Math. J. 45 (1978), 183-196 and 513-536. https://doi.org/10.1215/S0012-7094-78-04512-X

[MR79] A. Majda, J. Ralston, "An analogue of Weyl's formula for unbounded domains III. An epilogue", Duke Math. J. 46 (1979), 725-731. https://doi.org/10.1215/S0012-7094-79-04636-2

[MRS77] C. S. Morawetz, J. V. Ralston, W. A. Strauss, "Decay of solutions of the wave equation outside nontrapping obstacles", Comm. Pure Appl. Math. 30 (1977), 447-508. https://doi.org/10.1002/cpa.3160300405

[MT85] R. B. Melrose, M. E. Taylor, "Near peak scattering and the corrected Kirchhoff approximation for a convex obstacle", Adv. Math. 55 (1985), 242-315. https://doi.org/10.1016/0001-8708(85)90093-3

[Pol54] G. Pólya, "Mathematics and Plausible Reasoning", Princeton University Press, Princeton, 1954.

[Pol61] G. Pólya, "On the eigenvalues of vibrating membranes", Proc. London Math. Soc. (3) 11 (1961), 419-433. https://doi.org/10.1112/plms/s3-11.1.419

[PP82] V. Petkov, G. Popov, "Asymptotic behaviour of the scattering phase for non-trapping obstacles", Ann. Inst. Fourier (Grenoble) 32 (1982), 111-149. https://doi.org/10.5802/aif.882

[PS92] V. M. Petkov, L. N. Stoyanov, "Geometry of Reflecting Rays and Inverse Spectral Problems", John Wiley and Sons, Chichester, 1992.

[Pus11] A. Pushnitski, "The Birman-Schwinger principle on the essential spectrum", J. Funct. Anal. 261 (2011), 2053-2081. https://doi.org/10.1016/j.jfa.2011.06.002

[Rob94] D. Robert, "A trace formula for obstacles problems and applications", in: Mathematical Results in Quantum Mechanics, Oper. Theory Adv. Appl. 70, Birkhäuser, Basel, 1994, 283-292.

[Rob96] D. Robert, "On the Weyl formula for obstacles", in: Partial Differential Equations and Mathematical Physics, Progr. Nonlinear Differential Equations Appl. 21, Birkhäuser, Boston, 1996, 264-285.

[Ryc89] M. R. Rychlik, "Periodic points of the billiard ball map in a convex domain", J. Differential Geom. 30 (1989), 191-205. https://doi.org/10.4310/jdg/1214443290

[Saf88] Yu. G. Safarov, "Asymptotics of a spectral function of a positive elliptic operator without a nontrapping condition", Funct. Anal. Appl. 22 (1988), 213-223. https://doi.org/10.1007/BF01077627

[Saf01] Yu. Safarov, "Fourier Tauberian theorems and applications", J. Funct. Anal. 185 (2001), 111-128; arXiv:math/0003014. https://doi.org/10.1006/jfan.2001.3764

[Sto91] L. Stojanov, "Note on the periodic points of the billiard", J. Differential Geom. 34 (1991), 835-837. https://doi.org/10.4310/jdg/1214447542

[SV97] Yu. Safarov, D. Vassiliev, "The Asymptotic Distribution of Eigenvalues of Partial Differential Operators", Translations of Mathematical Monographs 155, AMS, Providence, RI, 1997.

[SW20] A. Strohmaier, A. Waters, "Geometric and obstacle scattering at low energy", Comm. Partial Differential Equations 45 (2020), 1451-1511. https://doi.org/10.1080/03605302.2020.1774898

[TW26] Q. Tang, Z. Wang, "Strict Dirichlet Pólya Inequality for Simply Connected Planar Domains", arXiv:2610.13139 (2026).

[Vaa85] J. D. Vaaler, "Some extremal functions in Fourier analysis", Bull. Amer. Math. Soc. (N.S.) 12 (1985), 183-216. https://doi.org/10.1090/S0273-0979-1985-15349-2

[Vor94] Ya. B. Vorobets, "On the measure of the set of periodic points of a billiard", Math. Notes 55 (1994), 455-460. https://doi.org/10.1007/BF02110371

[Wey11] H. Weyl, "Über die asymptotische Verteilung der Eigenwerte", Nachr. Kgl. Ges. Wiss. Göttingen, Math.-Phys. Kl. (1911), 110-117.

[Woj94] M. P. Wojtkowski, "Two applications of Jacobi fields to the billiard ball problem", J. Differential Geom. 40 (1994), 155-164. https://doi.org/10.4310/jdg/1214455290

[WP26a] P. Wu, Q. Peng, "Unconditional Ivrii Conjecture, Two-Term Weyl Laws, and Asymptotic Pólya Inequalities on Compact Flat and Hyperbolic Manifolds with Boundary", Zenodo, 15 December 2026. https://doi.org/10.5281/zenodo.25225557

[WP26b] P. Wu, Q. Peng, "A Uniform Perimeter Deficit for the Dirichlet Counting Function on Planar Convex Domains", Zenodo, 17 December 2026. https://doi.org/10.5281/zenodo.25319548

[WP26c] P. Wu, Q. Peng, "A Uniform High-Frequency Dirichlet Deficit and Three-Dimensional Pólya Bounds on Convex Bodies", Zenodo, 17 December 2026. https://doi.org/10.5281/zenodo.25321139

[Yaf92] D. R. Yafaev, "Mathematical Scattering Theory: General Theory", Translations of Mathematical Monographs 105, AMS, Providence, RI, 1992.

[Yaf07] D. R. Yafaev, "The Schrödinger operator: perturbation determinants, the spectral shift function, trace identities, and all that", Funct. Anal. Appl. 41 (2007), 217-236; arXiv:math/0701301. https://doi.org/10.1007/s10688-007-0019-6

[Yaf10] D. R. Yafaev, "Mathematical Scattering Theory: Analytic Theory", Mathematical Surveys and Monographs 158, AMS, Providence, RI, 2010.

# Version history {#sec.version-history .unnumbered}

**Version 1.1 (26 December 2026).** Replaces the proofs of Theorem 1 (Section 2) and Lemma 3 (Section 5) with self-contained unconditional arguments while leaving Theorem A and all theorem statements unchanged, and updates the literature positioning to credit Filonov and Safarov [FS10, Theorem 1.4 and proof of Theorem 2.1 at (2.3)] and Glutsyuk and Kudryashov [GK12, Theorem 2] (who already established unconditional asymptotic Pólya bounds of $1/2$ in all $d \ge 2$ and $3/5$ in $d = 2$ for all bounded smooth Euclidean domains), reframing the manuscript as an independent, self-contained exterior-scattering and Vaaler-minorant proof for strictly convex domains. In Theorem 1, boundary conjugation by $\Lambda^{1/2} = (1 - \Delta_{\partial\Omega})^{1/4}$ yields the uniform form comparison $H(k) + L C(k) \ge 0$ and forbidden-arc bound $\cot(a/2) \ge -L$, holomorphic functional calculus gives trace-norm continuity of the normalized phase sum $F$, [Yaf07, Theorem 2.6 and Corollary 2.7] at resolvent power $m > d + 2$ yields $L^1$-continuity of $\xi$ in the coupling parameter $r$, the boundary trace of $\partial_z^{m-1}(M_r^{-1} M_r')$ proves smoothness of $\xi^{(m)}$ on $\mathrm{int}(J^2)$, and the right-continuous representative $\xi = s_{\mathrm{ext}}^D - N_D$ is specified at eigenvalues, fixing the integer ambiguity at $0$ without asserting continuity of $F$ across interior eigenvalues (and correcting the antilinear-first-slot sign in Step 1). In Lemma 3, [GRI19, Proposition 3.3] is applied only pointwise on individual transverse rays (without invoking Proposition 4.1 or iterating via Corollary 4.2), time reversal $S(k)^* = J S(k) J$ avoids iteration for $p = 2$ (noting $S(k) - I$ is trace-class analytic while $S(k)$ itself is operator-norm analytic), the rotational-cap frame constant is recomputed explicitly with unit packets, dominated convergence handles bounded impact sets, and angular integration by parts (with the exact $k^{-1/2}/|\eta_0|$ gain) combined with a compact cutoff lift (using the volume wave $v_f/c_d(k)$ inside the commutator with $\gamma u_{\mathrm{in}} = \Gamma_0(k)^* f / c_d(k)$) and the non-trapping exterior resolvent proves the integrable exterior tail.

**Version 1.0.1 (19 December 2026).** Stamped the Zenodo DOI and bibliographic metadata.

**Version 1.0 (19 December 2026).** Initial release of the manuscript, companion introduction, unit-ball sanity check, and Lean 4 conditional algebraic assembly.
