---
title: "Asymptotic Dirichlet Pólya Inequality for Strictly Convex Domains in All Dimensions via Exterior Scattering and Vaaler Minorants"
description: "An unconditional all-dimension (d >= 2) one-sided two-term Weyl upper bound N_D <= W_d - (1/3) B_d + o(k^{d-1}) and asymptotic Dirichlet Pólya inequality for smooth strictly convex domains without periodic-billiard hypotheses, with a standalone Lean 4 conditional algebraic assembly."
author: "Michaël Perreault"
date: "2026-12-19"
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

**Abstract.** Let $d \ge 2$ and let $\Omega \subset \mathbb{R}^d$ be a bounded open strictly convex domain with $C^\infty$ boundary $\partial\Omega$ having strictly positive definite second fundamental form at every point. Without any periodic interior billiard hypothesis, symmetry, separability, or real-analyticity, this paper proves the unconditional one-sided two-term Weyl upper bound
$$N_D(\Omega, k^2) \le W_d(\Omega, k^2) - \frac{1}{3}\, B_d(\Omega, k^2) + o(k^{d-1}) \qquad (k \to \infty),$$
where $W_d$ and $B_d$ are the Weyl volume and boundary terms. Consequently, there exists a finite, non-effective threshold $K_0(\Omega)$ such that the strict Dirichlet Pólya inequality $N_D(\Omega, k^2) < W_d(\Omega, k^2)$ holds for all $k \ge K_0(\Omega)$. The proof combines five links: inside-outside spectral duality in all $d \ge 2$; an elementary proof of the degree-2 Vaaler minorant of mean $1/3$; classical two-term exterior scattering-phase asymptotics across odd and even dimensions; an elementary double-normal measure-zero proof for $p = 1, 2$ periodic exterior trajectories; and coherent-state trace asymptotics adapted from [GRI19]. A C++17 unit-ball calculation ($d = 2, \dots, 6$) checks the constants and signs, and a standalone Lean 4 package (`PolyaConvexAllDim`, zero `sorry`) verifies the conditional algebraic assembly.

**Keywords.** Pólya's conjecture; Dirichlet Laplacian; Weyl asymptotics; strictly convex domains; inside-outside duality; spectral shift function; exterior scattering matrix; Vaaler trigonometric minorant; coherent states; Lean 4.

*Version 1.0.1, 2026-12-19. DOI: [doi:10.5281/zenodo.25422489](https://doi.org/10.5281/zenodo.25422489). This work is licensed under CC BY 4.0; the accompanying code is MIT-licensed.*

# Introduction {#sec.intro}

Let $d \ge 2$ and let $\Omega \subset \mathbb{R}^d$ be a bounded open domain with $C^\infty$ boundary $\partial\Omega$. Denote by $|\Omega| = \mathrm{Vol}_d(\Omega)$ its $d$-dimensional volume, by $|\partial\Omega| = \mathrm{Vol}_{d-1}(\partial\Omega)$ its boundary $(d-1)$-area, by $\omega_n := \pi^{n/2}/\Gamma(n/2 + 1)$ the volume of the unit ball $\mathbb{B}^n \subset \mathbb{R}^n$, and by
$$N_D(\Omega, k^2) := \#\big\{ j \ge 1 : \lambda_j^D(\Omega) \le k^2 \big\}$$
the eigenvalue counting function of the interior Dirichlet Laplacian $-\Delta_D^\Omega$, counted with multiplicity. Weyl's law [Wey11] states that $N_D(\Omega, k^2) \sim W_d(\Omega, k^2)$ as $k \to \infty$, where the Weyl volume and boundary terms are
$$W_d(\Omega, k^2) := \frac{\omega_d |\Omega|}{(2\pi)^d}\, k^d, \qquad B_d(\Omega, k^2) := \frac{\omega_{d-1} |\partial\Omega|}{4(2\pi)^{d-1}}\, k^{d-1}.$$
Pólya conjectured in 1954 [Pol54] that $N_D(\Omega, k^2) \le W_d(\Omega, k^2)$ holds for every bounded domain $\Omega$ and every $k > 0$, proving it for plane-tiling domains [Pol61]. Under Ivrii's non-periodicity hypothesis that the set of periodic interior billiard trajectories in $\Omega$ has Liouville measure zero, the two-term Weyl asymptotic $N_D(\Omega, k^2) = W_d(\Omega, k^2) - B_d(\Omega, k^2) + o(k^{d-1})$ holds [Ivr80, Mel80], which immediately implies $N_D(\Omega, k^2) < W_d(\Omega, k^2)$ for all sufficiently large $k$. However, Ivrii's billiard hypothesis remains open for general smooth strictly convex domains in $\mathbb{R}^d$: although 3-periodic billiard trajectories have Liouville measure zero in every dimension $d \ge 2$ [Ryc89, Sto91, Woj94, Vor94] and 4-periodic trajectories have measure zero in $d = 2$ [GK12], bounding the total measure of periodic orbits for all $p \ge 5$ in $d = 2$ and all $p \ge 4$ in $d \ge 3$ is unresolved.

The main result bypasses interior periodic-billiard dynamics for $p \ge 3$ completely by working on the **exterior** domain $\Omega^c := \mathbb{R}^d \setminus \overline{\Omega}$, where strict convexity guarantees that every exterior billiard trajectory reflects at most once and escapes to infinity.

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
   where $\{e^{i\theta_m(k)}\}_{m=1}^\infty$ are the eigenvalues of the exterior Dirichlet scattering matrix $S(k)$ and $\{x\} := x - \lfloor x \rfloor \in [0, 1)$. Section 2 gives a self-contained proof in all $d \ge 2$ via the monotone delta-shell homotopy $H_\alpha = -\Delta + \alpha\delta_{\partial\Omega}$ ($\alpha \in [0, \infty]$), Gårding's inequality for the single-layer operator, $\mathfrak{S}_1$-continuity of $(H_\alpha + 1)^{-m} - (H_0 + 1)^{-m}$ (trace class for $m > (d-1)/2$, fixed at $m = \lfloor d/2 \rfloor + 1 > d/2$ to maintain $\mathfrak{S}_1$-continuity up to $\alpha = \infty$), the Birman-Krein invariance principle, and enclosing-ball monotonicity.
2. **Global degree-2 Vaaler minorant (Section 3, Theorem 2 and Corollary 1):** An elementary analytic proof of the trigonometric minorant $P(x) \le \{x\}$ with $P(0) = 0$ and mean $a_1 + a_2 = 1/3$ yields, for every $k > 0$ (including interior Dirichlet eigenvalues by right-continuity),
   $$\begin{aligned}
   N_D(\Omega, k^2) \le s_{\mathrm{ext}}^D(\Omega, k^2) &- a_1\,\mathrm{Re}\,\mathrm{Tr}(I - S(k)) - a_2\,\mathrm{Re}\,\mathrm{Tr}(I - S(k)^2) \\
   &- b_1\,\mathrm{Im}\,\mathrm{Tr}(S(k) - I) - b_2\,\mathrm{Im}\,\mathrm{Tr}(S(k)^2 - I).
   \end{aligned}$$
3. **Classical exterior scattering-phase asymptotics (Section 4, Theorem 3):** Because $\Omega$ is strictly convex, $\Omega^c$ is non-trapping, and classical scattering theory yields $s_{\mathrm{ext}}^D(\Omega, k^2) = W_d(\Omega, k^2) + B_d(\Omega, k^2) + o(k^{d-1})$ unconditionally in every dimension $d \ge 2$ (odd and even, including $d = 2$).
4. **Classical scattering geometry for $p = 1, 2$ (Section 5, Lemmas 1 and 2):** The classical scattering map $\kappa$ is an exact symplectomorphism of the interacting shadow region $\mathcal{I} \subset T^* S^{d-1}$ of Liouville volume $\mathrm{Vol}_{2d-2}(\mathcal{I}) = \omega_{d-1}|\partial\Omega|$ (so $(k/(2\pi))^{d-1}\mathrm{Vol}_{2d-2}(\mathcal{I}) = 4 B_d$). An elementary Euclidean double-normal argument shows that $\mathcal{P}'_1 = \emptyset$ and that every $2$-periodic point in $\mathcal{P}'_2$ lies on the $(d-1)$-dimensional graph $\Gamma_{\mathrm{back}}$ of double normals, giving $\mathrm{Vol}_{2d-2}(\mathcal{P}'_1) = \mathrm{Vol}_{2d-2}(\mathcal{P}'_2) = 0$ in every $d \ge 2$.
5. **Coherent-state trace asymptotics (Section 5, Lemma 3):** Adapting the coherent-state trace framework of Gell-Redman and Ingremeau [GRI19, Proposition 4.1] and replacing its global periodic-orbit assumption by the unconditional $p = 1, 2$ measure-zero result of Lemma 2, an $O(d)$-invariant Gaussian coherent-state decomposition combines unitarity $\|I - S(k)^p\| \le 2$ on an $\varepsilon_0$-glancing collar $G_{\varepsilon_0}$, smooth Herglotz non-stationary phase plus polynomial non-trapping Dirichlet-to-Neumann bounds on the deep exterior $\mathcal{P}_1 \setminus G_{\varepsilon_0}$, and uniform coherent-state propagation from [GRI19, Proposition 3.3 and Corollary 4.2] on $\mathcal{I} \setminus G_{\varepsilon_0}$ to prove $\mathrm{Tr}(I - S(k)^p) = 4 B_d(\Omega, k^2) + o(k^{d-1})$ for $p = 1, 2$.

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

First, classical exterior scattering asymptotics [MR78, MR79, PP82, Mel88, Rob94, Rob96, Chr98, GMWZ24] establish $s_{\mathrm{ext}}^D = W_d + B_d + o(k^{d-1})$, whose second term has a **plus** sign (opposite to Dirichlet Pólya). Gell-Redman and Ingremeau [GRI19, Proposition 4.1 and Section 5] establish the coherent-state trace framework for $\mathrm{Tr}(S(k)^p - I)$ under Ivrii's billiard hypothesis for all periods $p \ge 1$ and run the scattering-phase implication in the reverse direction, combining that equidistribution with Ivrii's interior two-term Weyl law $N_D = W_d - B_d + o(k^{d-1})$ to re-derive $s_{\mathrm{ext}}^D = W_d + B_d + o(k^{d-1})$. Theorem A reverses this arrow: by pairing the unconditional exterior expansion of $s_{\mathrm{ext}}^D$ with the degree-2 Vaaler minorant, only the $p = 1, 2$ traces of the [GRI19, Proposition 4.1] framework are needed, and Lemma 2 discharges their measure-zero condition unconditionally in all $d \ge 2$.

Second, Safarov [Saf88] and Safarov and Vassiliev [SV97, Chapter 1, Theorems 1.6.1 and 1.8.5, Section 1.8] establish two-term asymptotics without Ivrii's non-periodicity condition of the form
$$W_d(k) - B_d(k) + Q_-(k)\, k^{d-1} - o(k^{d-1}) \le N_D(\Omega, k^2) \le W_d(k) - B_d(k) + Q_+(k)\, k^{d-1} + o(k^{d-1}),$$
where $Q_\pm(k)$ are bounded oscillating functionals determined by the Liouville measure and primitive periods of the set of absolutely periodic interior billiard trajectories. When that periodic set has positive measure, $Q_+(k) k^{d-1}$ can overwhelm $-B_d(k)$ (for instance on the round Dirichlet hemisphere $S_+^d$, where all geodesics are $2\pi$-periodic and eigenvalue clusters produce jumps of size $\sim 2 B_d(k)$, so $\limsup (N_D - W_d)/B_d > 0$). Thus deducing $N_D \le W_d - c B_d + o(k^{d-1})$ ($c > 0$) from [SV97] on a smooth strictly convex Euclidean domain still requires controlling the total Liouville measure of periodic interior billiard trajectories of all periods. Similarly, Safarov's parameter-uniform Fourier-Tauberian bound [Saf01, Section 3, eqs. (3.11), (3.16), (3.18)] yields $N_D(\Omega, k^2) \le W_d(\Omega, k^2) + C k^{d-1}\ln k$, with a positive remainder above $W_d$ rather than a negative boundary deficit.

Third, recent progress on Dirichlet Pólya's conjecture includes the all-dimension Euclidean ball theorem of Filonov, Levitin, Polterovich and Sher [FLPS23] (incorporating Filonov's preprint [Fil22] and circular sectors), Frank and Larson's Riesz-mean inequalities for $\gamma < 1$ on general convex domains [FL24] (which do not directly yield $\gamma = 0$ spectral counting bounds), Tang and Wang's strict planar theorem for simply connected domains via two-dimensional conformal exhaustion [TW26] (strictly $d = 2$), and the unrefereed December 2026 Zenodo preprints of Wu and Peng [WP26a, WP26b, WP26c], dated 15 and 17 December 2026, which treat compact flat and hyperbolic manifolds as well as convex bodies in dimensions $d = 2, 3$ via half-wave billiard propagation and slab comparisons. These preprints [WP26a, WP26b, WP26c] are cited neutrally; they use a different method restricted to $d = 2, 3$ for convex bodies, and no priority claim is made over them in $d = 2, 3$.

# Link 1: Exact inside-outside spectral duality in all dimensions {#sec.duality}

Let $d \ge 2$ and let $\Omega \subset \mathbb{R}^d$ be a bounded open domain with $C^\infty$ boundary $\partial\Omega$ and connected exterior $\Omega^c := \mathbb{R}^d \setminus \overline{\Omega}$. Inside-outside spectral duality was introduced by Doron and Smilansky [DS92], proved for planar billiards by Eckmann and Pillet [EP95, EP97], and placed in the boundary-triplet and Birman-Schwinger framework by Behrndt, Malamud and Neidhardt [BMN08], Pushnitski [Pus11], Behrndt, Exner and Lotoreichik [BEL14], and Behrndt, Grubb, Langer and Lotoreichik [BGLL15]. This section gives a self-contained proof in every dimension $d \ge 2$ that fixes the integer ambiguity, spectral gap, and low-energy normalization simultaneously.

Let $H_0 := -\Delta$ on $L^2(\mathbb{R}^d)$ with domain $H^2(\mathbb{R}^d)$. For each $\alpha \in [0, \infty)$, define the self-adjoint delta-shell operator $H_\alpha = -\Delta + \alpha \delta_{\partial\Omega}$ on $L^2(\mathbb{R}^d)$ through the closed, non-negative, densely defined quadratic form
$$q_\alpha(u) := \int_{\mathbb{R}^d} |\nabla u(x)|^2\, dx + \alpha \int_{\partial\Omega} |\gamma u(y)|^2\, dS(y), \qquad \mathrm{Dom}(q_\alpha) = H^1(\mathbb{R}^d),$$
where $\gamma: H^1(\mathbb{R}^d) \to H^{1/2}(\partial\Omega) \hookrightarrow L^2(\partial\Omega)$ is the boundary trace map. At $\alpha = \infty$, the monotone form limit is the decoupled Dirichlet Laplacian
$$H_\infty := H_{\mathrm{int}}^D \oplus H_{\mathrm{ext}}^D \quad \text{on } L^2(\Omega) \oplus L^2(\Omega^c), \qquad \mathrm{Dom}(q_\infty) = H_0^1(\Omega) \oplus H_0^1(\Omega^c).$$

Working in the Gelfand triple $H^{1/2}(\partial\Omega) \hookrightarrow L^2(\partial\Omega) \hookrightarrow H^{-1/2}(\partial\Omega)$, extend the $L^2(\partial\Omega)$ inner product to the duality pairing $\langle \cdot, \cdot \rangle$ between $H^{1/2}(\partial\Omega)$ and $H^{-1/2}(\partial\Omega)$. For every $k > 0$, let $R_0(k^2 + i0) := \lim_{\varepsilon \downarrow 0} (H_0 - k^2 - i\varepsilon)^{-1}$ be the outgoing free resolvent, let $\mathcal{V}_k := \gamma R_0(k^2 + i0)\gamma^*: H^{-1/2}(\partial\Omega) \to H^{1/2}(\partial\Omega)$ be the single-layer boundary integral operator, and let $\Gamma_0(k): H^{-1/2}(\partial\Omega) \to L^2(S^{d-1})$ be the far-field restriction map
$$(\Gamma_0(k) w)(\omega) := \frac{k^{(d-2)/2}}{\sqrt{2}\,(2\pi)^{(d-1)/2}} \int_{\partial\Omega} e^{-i k \omega \cdot y}\, w(y)\, dS(y).$$
Because the outgoing free resolvent has imaginary part $\mathrm{Im}\,R_0(k^2 + i0)(x, y) = \pi (2\pi)^{-d} \int_{\mathbb{R}^d} e^{i\xi\cdot(x-y)}\,\delta(|\xi|^2 - k^2)\,d\xi = \frac{k^{d-2}}{4(2\pi)^{d-1}} \int_{S^{d-1}} e^{i k \omega \cdot (x - y)}\,d\omega$, this normalization satisfies the exact identity
$$\mathrm{Im}\,\mathcal{V}_k = \frac{1}{2}\, \Gamma_0(k)^* \Gamma_0(k) \ge 0$$
(see [Yaf10, BEL14]). Write $\mathcal{V}_k = \mathcal{A}_k + i \mathcal{B}_k$ with $\mathcal{A}_k = \mathrm{Re}\,\mathcal{V}_k$ self-adjoint and $\mathcal{B}_k = \mathrm{Im}\,\mathcal{V}_k = \frac{1}{2}\Gamma_0(k)^*\Gamma_0(k) \ge 0$. Because $\Gamma_0(k)$ has a $C^\infty$ integral kernel on $S^{d-1} \times \partial\Omega$, both $\Gamma_0(k): H^{-1/2}(\partial\Omega) \to L^2(S^{d-1})$ and $\Gamma_0(k)^*: L^2(S^{d-1}) \to H^s(\partial\Omega)$ (for every $s \in \mathbb{R}$) are trace-class operators depending real-analytically on $k > 0$.

For every finite $\alpha \in (0, \infty)$, $\mathcal{V}_k: L^2(\partial\Omega) \to H^1(\partial\Omega) \hookrightarrow L^2(\partial\Omega)$ is compact, so $\alpha^{-1} I + \mathcal{V}_k$ is bounded Fredholm of index $0$ on $L^2(\partial\Omega)$. Whenever $(\alpha^{-1} I + \mathcal{V}_k) u = g$ with $\alpha \in (0, \infty)$ and $g \in H^{1/2}(\partial\Omega) \subset L^2(\partial\Omega)$ (in particular $g = \Gamma_0(k)^* f \in C^\infty(\partial\Omega)$), any solution $u$ automatically lies in $H^{1/2}(\partial\Omega) \subset L^2(\partial\Omega) \subset H^{-1/2}(\partial\Omega)$, so $\langle \alpha^{-1} u, u \rangle = \alpha^{-1} \|u\|_{L^2(\partial\Omega)}^2 \ge 0$ is unambiguously defined. At $\alpha = \infty$, $\alpha^{-1} = 0$ and $\mathcal{V}_k$ acts from $H^{-1/2}(\partial\Omega)$ to $H^{1/2}(\partial\Omega)$.

By the stationary Lippmann-Schwinger / Krein resolvent formula, for every $\alpha \in (0, \infty)$ and every $k > 0$, the unitary scattering matrix $S_\alpha(k)$ of the pair $(H_\alpha, H_0)$ on $L^2(S^{d-1})$ is
$$S_\alpha(k) = I - i\,\Gamma_0(k)\big(\alpha^{-1} I + \mathcal{V}_k\big)^{-1} \Gamma_0(k)^*.$$
At $\alpha = \infty$, for every $k > 0$ with $k^2 \notin \sigma(H_{\mathrm{int}}^D)$, $\mathcal{V}_k: H^{-1/2}(\partial\Omega) \to H^{1/2}(\partial\Omega)$ is boundedly invertible and the exterior Dirichlet scattering matrix $S(k) := S_\infty(k)$ is
$$S(k) = I - i\,\Gamma_0(k)\,\mathcal{V}_k^{-1}\,\Gamma_0(k)^*,$$
which is directly seen to be unitary via $S(k)^* S(k) - I = \Gamma_0 \mathcal{V}_k^{-*}[\Gamma_0^*\Gamma_0 - 2\,\mathrm{Im}\,\mathcal{V}_k]\mathcal{V}_k^{-1}\Gamma_0^* = 0$, and $S(k) - I \in \mathfrak{S}_1(L^2(S^{d-1}))$ extends real-analytically in trace norm to all $k > 0$.

Viewing $L^2(\Omega^c) \subset L^2(\mathbb{R}^d)$ by extension by $0$ on $\Omega$, identify $e^{-t H_{\mathrm{ext}}^D}$ with $0 \oplus e^{-t H_{\mathrm{ext}}^D}$ on $L^2(\Omega) \oplus L^2(\Omega^c) = L^2(\mathbb{R}^d)$ for every $t > 0$. By [JK78, BGR82] (see also [GMWZ24, eq. (1.2)]), $(0 \oplus e^{-t H_{\mathrm{ext}}^D}) - e^{-t H_0} \in \mathfrak{S}_1(L^2(\mathbb{R}^d))$ for every $t > 0$, and the exterior Dirichlet scattering phase $s_{\mathrm{ext}}^D(\Omega, \lambda) \in C^\infty((0, \infty))$ is uniquely characterized by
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

Fix any compact interval $J = [a, b] \subset (0, \infty)$ such that $k^2 \notin \sigma(H_{\mathrm{int}}^D)$ for all $k \in J$. The identity is proved for every $k \in J$ in five steps.

**Step 1 (Injectivity of $\mathcal{B}_k$ and $1 \notin \sigma_p(S_\alpha(k))$ on $J \times (0, \infty]$).**
First, $\ker \mathcal{B}_k = \{0\}$ on $H^{-1/2}(\partial\Omega)$: if $w \in H^{-1/2}(\partial\Omega)$ satisfies $\mathcal{B}_k w = 0$, then $\Gamma_0(k) w = 0$, so the outgoing single-layer potential $u := R_0(k^2 + i0)\gamma^* w$ has vanishing far-field pattern in $\Omega^c$. By Rellich's uniqueness theorem (since $\Omega^c$ is connected), $u \equiv 0$ in $\Omega^c$. By continuity of the single-layer trace across $\partial\Omega$, $u|_{\partial\Omega} = 0$, so $u|_\Omega$ solves $(\Delta + k^2)u = 0$ in $\Omega$ with zero Dirichlet trace. Since $k^2 \notin \sigma(H_{\mathrm{int}}^D)$, $u \equiv 0$ in $\Omega$ as well; the normal-derivative jump relation then yields $w = [\partial_\nu u]_{\partial\Omega} = 0$.

Second, suppose $S_\alpha(k) f = f$ for some $f \in L^2(S^{d-1})$ and $\alpha \in (0, \infty]$. If $(\alpha^{-1} I + \mathcal{A}_k + i \mathcal{B}_k) u = 0$, taking the imaginary part of the pairing with $u$ gives $\langle \mathcal{B}_k u, u \rangle = 0 \implies u = 0$, so by Fredholm index $0$, $\alpha^{-1} I + \mathcal{V}_k$ is invertible on $L^2(\partial\Omega)$ (for $\alpha < \infty$) or $H^{-1/2}(\partial\Omega) \to H^{1/2}(\partial\Omega)$ (for $\alpha = \infty$). Setting $w := (\alpha^{-1} I + \mathcal{V}_k)^{-1}\Gamma_0(k)^* f$ yields
$$0 = \mathrm{Re}\langle f, (I - S_\alpha(k)) f \rangle = \mathrm{Re}\big(i\langle (\alpha^{-1} I + \mathcal{A}_k + i \mathcal{B}_k) w, w \rangle\big) = -\langle \mathcal{B}_k w, w \rangle = -\frac{1}{2}\|\Gamma_0(k) w\|_{L^2}^2,$$
whence $w = 0$ by $\ker \mathcal{B}_k = \{0\}$. Therefore $\Gamma_0(k)^* f = (\alpha^{-1} I + \mathcal{V}_k) w = 0$. This means the Herglotz wave function
$$v_f(x) := \frac{k^{(d-2)/2}}{\sqrt{2}\,(2\pi)^{(d-1)/2}} \int_{S^{d-1}} e^{i k x \cdot \omega} f(\omega)\, d\sigma(\omega)$$
solves $(\Delta + k^2) v_f = 0$ in $\mathbb{R}^d$ and vanishes on $\partial\Omega$. Since $k^2 \notin \sigma(H_{\mathrm{int}}^D)$, $v_f \equiv 0$ in $\Omega$. By real-analyticity of $v_f$, unique continuation yields $v_f \equiv 0$ in $\mathbb{R}^d$, and Fourier inversion of the surface measure $f(\omega)\, d\sigma(\omega)$ forces $f = 0$. Thus $1 \notin \sigma_p(S_\alpha(k))$ for all $(k, \alpha) \in J \times (0, \infty]$.

**Step 2 (Locally uniform upper spectral gap near $1$ on $J \times (0, \infty]$).**
For each $k > 0$, $\mathcal{V}_k$ is a classical elliptic pseudodifferential operator of order $-1$ on $\partial\Omega$ with real positive principal symbol $\sigma_{-1}(\mathcal{V}_k)(x, \xi') = \frac{1}{2|\xi'|} > 0$ (independent of $k$), and $k \mapsto \mathcal{V}_k - \mathcal{V}_a$ is continuous from $J$ into compact operators $H^{-1/2}(\partial\Omega) \to H^{1/2}(\partial\Omega)$. By Gårding's inequality for $\mathcal{A}_a$ plus compactness of $J$, there exist constants $c_0 > 0$ and $C_1 \ge 0$ depending only on $\Omega$ and $J$ such that
$$\langle \mathcal{A}_k u, u \rangle \ge c_0 \|u\|_{H^{-1/2}(\partial\Omega)}^2 - C_1 \|u\|_{H^{-1}(\partial\Omega)}^2 \qquad \forall\, k \in J,\; \forall\, u \in H^{-1/2}(\partial\Omega).$$
Let $e^{i\theta} \in \sigma(S_\alpha(k)) \setminus \{1\}$ with $\theta \in (-2\pi, 0)$ and set $\lambda := -\cot(\theta/2) \in \mathbb{R}$, so $e^{i\theta} = (\lambda - i)/(\lambda + i)$. If $S_\alpha(k) f = e^{i\theta} f$ ($f \neq 0$), putting $u := (\alpha^{-1} I + \mathcal{V}_k)^{-1}\Gamma_0(k)^* f \neq 0$ gives $(1 - e^{i\theta}) f = i\Gamma_0(k) u$, hence $\Gamma_0(k)^* f = \frac{2i}{1 - e^{i\theta}} \mathcal{B}_k u = (\lambda + i) \mathcal{B}_k u$ and therefore $(\alpha^{-1} I + \mathcal{A}_k - \lambda \mathcal{B}_k) u = 0$.

There exists $\Lambda_0 = \Lambda_0(\Omega, J) < \infty$, uniform across all $(k, \alpha) \in J \times (0, \infty]$, such that $\alpha^{-1}\|u\|_{L^2}^2 + \langle (\mathcal{A}_k - \lambda \mathcal{B}_k) u, u \rangle > 0$ (omitting the first term at $\alpha = \infty$) for every nonzero $u$ in the form domain ($L^2(\partial\Omega)$ if $\alpha < \infty$, $H^{-1/2}(\partial\Omega)$ if $\alpha = \infty$) and every $\lambda \le -\Lambda_0$. Suppose for contradiction that there exist $k_n \in J$, $\alpha_n \in (0, \infty]$, $\lambda_n \to -\infty$, and $u_n$ with $\|u_n\|_{H^{-1/2}} = 1$ satisfying $\alpha_n^{-1}\|u_n\|_{L^2}^2 + \langle (\mathcal{A}_{k_n} + |\lambda_n| \mathcal{B}_{k_n}) u_n, u_n \rangle \le 0$. Since $\alpha_n^{-1}\|u_n\|_{L^2}^2 \ge 0$ and $\mathcal{B}_{k_n} \ge 0$, Gårding's inequality gives $|\lambda_n|\langle \mathcal{B}_{k_n} u_n, u_n \rangle \le -\langle \mathcal{A}_{k_n} u_n, u_n \rangle \le C_1$, so $\langle \mathcal{B}_{k_n} u_n, u_n \rangle \to 0$. Passing to a subsequence with $k_n \to k_* \in J$ and $u_n \rightharpoonup u$ weakly in $H^{-1/2}(\partial\Omega)$, the Rellich compact embedding $H^{-1/2}(\partial\Omega) \hookrightarrow H^{-1}(\partial\Omega)$ yields $u_n \to u$ strongly in $H^{-1}(\partial\Omega)$. Because $\|\mathcal{B}_{k_n} - \mathcal{B}_{k_*}\|_{H^{-1/2} \to H^{1/2}} \to 0$, one obtains $\mathcal{B}_{k_*}^{1/2} u_n \to 0$ in $L^2(\partial\Omega)$, whence $\mathcal{B}_{k_*}^{1/2} u = 0$. By Step 1, $\ker \mathcal{B}_{k_*} = \{0\}$, so $u = 0$ and $\|u_n\|_{H^{-1}} \to 0$. Substituting back into Gårding's inequality gives $0 \ge \langle \mathcal{A}_{k_n} u_n, u_n \rangle \ge c_0 - C_1 \|u_n\|_{H^{-1}}^2 = c_0 - o(1)$, a contradiction. Setting $\gamma_0(J) := 2\,\mathrm{arccot}(\Lambda_0(\Omega, J)) > 0$, it follows that for every $(k, \alpha) \in J \times (0, \infty]$,
$$\sigma(S_\alpha(k)) \subset K_J := \big\{ e^{i\theta} : \theta \in [-2\pi + \gamma_0(J), 0] \big\}.$$

**Step 3 (Uniform invertibility and joint trace-norm continuity on $J \times [0, \infty]$).**
For $(k, \alpha) \in J \times [0, 1]$, rewrite $S_\alpha(k) - I = -i\alpha\,\Gamma_0(k)(I + \alpha\mathcal{V}_k)^{-1}\Gamma_0(k)^*$. By Step 1, $I + \alpha\mathcal{V}_k$ is boundedly invertible on $L^2(\partial\Omega)$ for every $(k, \alpha) \in J \times [0, 1]$ (at $\alpha = 0$ it equals $I$; for $\alpha > 0$, $(I + \alpha\mathcal{V}_k) u = 0$ implies $\alpha\langle \mathcal{B}_k u, u \rangle = 0$ and hence $u = 0$). Since $(k, \alpha) \mapsto I + \alpha\mathcal{V}_k$ is operator-norm continuous on the compact rectangle $J \times [0, 1]$, the inverse $(I + \alpha\mathcal{V}_k)^{-1}$ is uniformly bounded and norm-continuous on $J \times [0, 1]$, giving joint $\mathfrak{S}_1$-continuity of $(k, \alpha) \mapsto S_\alpha(k) - I$ on $J \times [0, 1]$ with $S_0(k) = I$.

On $J \times [1, \infty]$, applying the compactness-contradiction argument of Step 2 to $(\alpha_n^{-1} I + \mathcal{V}_{k_n}) u_n = g_n \in H^{1/2}(\partial\Omega)$ with $\|u_n\|_{H^{-1/2}} = 1$ and $\|g_n\|_{H^{1/2}} \to 0$ yields $C(\Omega, J) < \infty$ such that $\|(\alpha^{-1} I + \mathcal{V}_k)^{-1}\|_{H^{1/2} \to H^{-1/2}} \le C(\Omega, J)$ for all $(k, \alpha) \in J \times [1, \infty]$. The resolvent identity $(\alpha^{-1} I + \mathcal{V}_k)^{-1} - \mathcal{V}_k^{-1} = -\alpha^{-1}(\alpha^{-1} I + \mathcal{V}_k)^{-1}\mathcal{V}_k^{-1}$ together with trace-class continuity of $\Gamma_0(k)^*: L^2(S^{d-1}) \to H^s(\partial\Omega)$ then gives
$$\|S_\alpha(k) - S_\infty(k)\|_{\mathfrak{S}_1(L^2(S^{d-1}))} = O_J(\alpha^{-1}) \xrightarrow{\alpha \to \infty} 0$$
uniformly on $J$, establishing joint continuity of $(k, \alpha) \mapsto S_\alpha(k) - I$ from $J \times [0, \infty]$ into $\mathfrak{S}_1(L^2(S^{d-1}))$.

**Step 4 (Heat-trace identification and low-energy normalization in all $d \ge 2$).**
Since $H_\infty = H_{\mathrm{int}}^D \oplus H_{\mathrm{ext}}^D$, the difference $e^{-t H_\infty} - e^{-t H_0} = (e^{-t H_{\mathrm{int}}^D} \oplus 0) + ((0 \oplus e^{-t H_{\mathrm{ext}}^D}) - e^{-t H_0})$ belongs to $\mathfrak{S}_1(L^2(\mathbb{R}^d))$ for every $t > 0$ (by interior compactness and [JK78, BGR82]), so the spectral shift function $\xi(\cdot; H_\infty, H_0)$ exists on $\mathbb{R}$ (normalized to $0$ on $(-\infty, 0)$) by Krein's theorem [BK62, Yaf92]. Applying the Birman-Krein trace formula to $f(\lambda) = e^{-t\lambda}$ ($t > 0$) gives
$$\begin{aligned}
-\int_0^\infty t e^{-t\lambda}\,\xi(\lambda; H_\infty, H_0)\, d\lambda &= \mathrm{Tr}\big(e^{-t H_{\mathrm{int}}^D}\big) + \mathrm{Tr}\big((0 \oplus e^{-t H_{\mathrm{ext}}^D}) - e^{-t H_0}\big) \\
&= \int_0^\infty t e^{-t\lambda}\big(N_D(\Omega, \lambda) - s_{\mathrm{ext}}^D(\Omega, \lambda)\big)\, d\lambda.
\end{aligned}$$
Uniqueness of the Laplace transform yields $\xi(\lambda; H_\infty, H_0) = s_{\mathrm{ext}}^D(\Omega, \lambda) - N_D(\Omega, \lambda)$ a.e., hence everywhere on $(0, \infty) \setminus \sigma(H_{\mathrm{int}}^D)$ by continuity; in particular, $\xi(\cdot; H_\infty, H_0)$ is smooth on $J^2 := [a^2, b^2]$. Enclosing $\overline{\Omega}$ in a ball $\mathbb{B}_R$ of radius $R$ gives the quadratic-form ordering $H_0 \le H_\infty(\Omega) \le H_{\mathrm{int}}^D(\Omega) \oplus H_{\mathrm{int}}^D(\mathbb{B}_R \setminus \overline{\Omega}) \oplus H_{\mathrm{ext}}^D(\mathbb{B}_R)$. By monotonicity of the spectral shift function under quadratic-form order [GKS95, Kat78, JK78, Yaf92], for all $\lambda \in (0, \lambda_1^D(\mathbb{B}_R))$,
$$0 \le \xi(\lambda; H_\infty(\Omega), H_0) = s_{\mathrm{ext}}^D(\Omega, \lambda) \le s_{\mathrm{ext}}^D(\mathbb{B}_R, \lambda) \xrightarrow{\lambda \to 0^+} 0$$
(in $d = 2$, the $s$-wave eigenphase satisfies $\theta_0(k) \sim \pi / \ln(kR/2) \to 0^-$ so $s_{\mathrm{ext}}^D(\mathbb{B}_R, k^2) \sim -1/(2\ln(kR/2)) \to 0^+$ [McG13, SW20]; in $d \ge 3$, $s_{\mathrm{ext}}^D(\mathbb{B}_R, k^2) = O(k^{d-2}) \to 0$).

**Step 5 (Continuous logarithm on $K_J$, $m$-th power resolvent $\mathfrak{S}_1$-continuity, and Birman-Krein invariance).**
Since the closed arc $K_J$ omits the open upper arc $\{e^{i\theta} : \theta \in (-2\pi, -2\pi + \gamma_0(J))\}$, there exists a fixed $C^\infty$ function $\tilde\phi: S^1 \to \mathbb{R}$ such that $\tilde\phi(e^{i\theta}) = -\theta/(2\pi)$ for all $\theta \in [-2\pi + \gamma_0(J), 0]$ (in particular $\tilde\phi(1) = 0$). Expanding $\tilde\phi(e^{i\theta}) = \sum_{n \in \mathbb{Z}} c_n(e^{in\theta} - 1)$ with $\sum_n |n||c_n| < \infty$ and using $\|U^n - V^n\|_{\mathfrak{S}_1} \le |n|\|U - V\|_{\mathfrak{S}_1}$ shows that
$$F(\lambda, \alpha) := \mathrm{Tr}\big(\tilde\phi(S_\alpha(\sqrt{\lambda}))\big) = \sum_{m=1}^\infty \frac{-\theta_m(\alpha, \sqrt{\lambda})}{2\pi}$$
is jointly continuous on $J^2 \times [0, \infty]$, vanishes at $\alpha = 0$, satisfies $\det S_\alpha(\sqrt{\lambda}) = e^{-2\pi i\, F(\lambda, \alpha)}$, and at $\alpha = \infty$ equals $\sum_{m=1}^\infty \{-\theta_m(\sqrt{\lambda})/(2\pi)\}$.

Next consider $\mathfrak{S}_1$-continuity of the $m$-th power resolvent difference $(H_\alpha + 1)^{-m} - (H_0 + 1)^{-m}$. Let $R_\alpha(z) := (H_\alpha - z)^{-1}$ ($z < 0$), $K(z) := \gamma R_0(z)$, $\mathcal{V}(z) := \gamma R_0(z)\gamma^*$, $\mathcal{V}_i := \mathcal{V}(-1) > 0$ (elliptic self-adjoint $\Psi$DO of order $-1$ on the $(d-1)$-manifold $\partial\Omega$), and $M_\alpha(z) := \alpha(I + \alpha\mathcal{V}(z))^{-1}$ ($M_0 = 0$, $M_\infty = \mathcal{V}(z)^{-1}$). Differentiating Krein's formula $R_\alpha(z) - R_0(z) = -K(\bar z)^* M_\alpha(z) K(z)$ $(m-1)$ times at $z = -1$ gives
$$(H_\alpha + 1)^{-m} - (H_0 + 1)^{-m} = \sum_{p+q+r = m-1} C_{p,q,r}\, (\partial_z^p K(-1))^*\, (\partial_z^q M_\alpha(-1))\, (\partial_z^r K(-1)).$$
Counting pseudodifferential orders on $\partial\Omega$: $T_p := \mathcal{V}_i^{-1/2}\partial_z^p K(-1)$ has gramian $\mathcal{V}_i^{-1/2}(\gamma R_0(-1)^{2p+2}\gamma^*)\mathcal{V}_i^{-1/2}$ of order $+1 - (4p+3) = -(4p+2)$, so its singular values satisfy $s_n(T_p) = O(n^{-(2p+1)/(d-1)})$. Writing $M_\alpha(-1) = \mathcal{V}_i^{-1/2} Q_\alpha \mathcal{V}_i^{-1/2}$ with $Q_\alpha := \alpha\mathcal{V}_i(I + \alpha\mathcal{V}_i)^{-1}$ ($\|Q_\alpha\|_{L^2 \to L^2} \le 1$), Faà di Bruno's formula expresses $\partial_z^q M_\alpha(-1)$ as a finite linear combination of products of $Q_\alpha$ and conjugated derivatives $\mathcal{V}_i^{-1/2}(\partial_z^{r_j}\mathcal{V}(-1))\mathcal{V}_i^{-1/2}$ of order $+1 - (2r_j + 1) = -2r_j$ ($\sum r_j = q$). By Hölder's inequality for Schatten ideals, every term with $p + q + r = m - 1$ has total smoothing order $-(2p+1) - 2q - (2r+1) = -2m$, so
$$s_n\big((H_\alpha + 1)^{-m} - (H_0 + 1)^{-m}\big) = O\big(n^{-2m/(d-1)}\big)$$
(in particular $O(n^{-2/(d-1)})$ at $m = 1$, matching [BGLL15]). Thus $(H_\alpha + 1)^{-m} - (H_0 + 1)^{-m} \in \mathfrak{S}_1(L^2(\mathbb{R}^d))$ for every integer $m > (d-1)/2$. To preserve $\mathfrak{S}_1$-continuity all the way to $\alpha = \infty$, fix $m := \lfloor d/2 \rfloor + 1 > d/2 > (d-1)/2$. Telescoping the $Q_\alpha$ factors in $(H_\alpha + 1)^{-m} - (H_\beta + 1)^{-m}$ produces finite sums each containing one factor $Q_\alpha - Q_\beta$. For finite $\alpha, \beta$, $\|Q_\alpha - Q_\beta\| \le |\alpha - \beta|\|\mathcal{V}_i\| \to 0$ gives $O(|\alpha - \beta|)$ convergence in $\mathfrak{S}_1$. As $\alpha \to \infty$, writing $I - Q_\alpha = [(I + \alpha\mathcal{V}_i)^{-1}\mathcal{V}_i^{1/2}]\mathcal{V}_i^{-1/2}$ yields $\|(I + \alpha\mathcal{V}_i)^{-1}\mathcal{V}_i^{1/2}\| \le \frac{1}{2\sqrt{\alpha}}$, while absorbing $\mathcal{V}_i^{-1/2}$ raises the total order from $-2m$ to $-(2m - 1/2)$. Because $m > d/2$ gives $2m \ge d + 1$, one has $2m - \frac{1}{2} \ge d + \frac{1}{2} > d - 1$, so the remaining product stays in $\mathfrak{S}_1$ and $\|(H_\alpha + 1)^{-m} - (H_\infty + 1)^{-m}\|_{\mathfrak{S}_1} = O(\alpha^{-1/2}) \to 0$.

Now let $\varphi(\lambda) := -(\lambda + 1)^{-m}$ on $[0, \infty)$ (a strictly increasing diffeomorphism onto $[-1, 0)$) and $A_\alpha := \varphi(H_\alpha) = -(H_\alpha + 1)^{-m}$. By the Birman-Krein invariance principle and Krein's $L^1$ stability theorem [BK62, BY93] and [Yaf92, Ch. 8, Theorem 8.2.1(5), Theorem 8.4.1, Proposition 8.11.4, Theorem 8.11.5], the spectral shift function $\xi(\lambda; H_\alpha, H_0)$ (normalized to $0$ on $(-\infty, 0)$) satisfies
$$m \int_0^\infty \big|\xi(\lambda; H_\alpha, H_0) - \xi(\lambda; H_\beta, H_0)\big|\, (\lambda + 1)^{-m-1}\, d\lambda \le \|(H_\alpha + 1)^{-m} - (H_\beta + 1)^{-m}\|_{\mathfrak{S}_1} \xrightarrow{\beta \to \alpha} 0,$$
so $\alpha \mapsto \xi(\cdot; H_\alpha, H_0)$ is continuous from $[0, \infty]$ into $L^1(J^2)$. Set $n(\lambda, \alpha) := \xi(\lambda; H_\alpha, H_0) - F(\lambda, \alpha)$ on $J^2 \times [0, \infty]$. By the Birman-Krein determinant formula $\det S_\alpha(\sqrt{\lambda}) = e^{-2\pi i\,\xi(\lambda; H_\alpha, H_0)}$ a.e. and $\det S_\alpha(\sqrt{\lambda}) = e^{-2\pi i\, F(\lambda, \alpha)}$ everywhere, $n(\lambda, \alpha) \in \mathbb{Z}$ for a.e. $\lambda \in J^2$. For finite $\alpha \in [0, \infty)$, $H_\alpha$ has no positive eigenvalues (Rellich's lemma forces $u \equiv 0$ in $\Omega^c$, then the jump condition forces zero Cauchy data on $\partial\Omega^-$, hence $u \equiv 0$ in $\Omega$), so $\lambda \mapsto \xi(\lambda; H_\alpha, H_0)$ has a continuous representative on $(0, \infty)$ [BMN08, Pus11, Yaf10]. At $\alpha = \infty$, Step 4 shows that $\xi(\lambda; H_\infty, H_0) = s_{\mathrm{ext}}^D(\Omega, \lambda) - N_D(\Omega, \lambda)$ is smooth on $J^2$. Thus $n(\cdot, \alpha)$ is continuous and $\mathbb{Z}$-valued on $J^2$, hence constant: $n(\lambda, \alpha) \equiv n_J(\alpha) \in \mathbb{Z}$. Continuity in $L^1(J^2)$ gives $|J^2|\,|n_J(\alpha) - n_J(\beta)| = \|n(\cdot, \alpha) - n(\cdot, \beta)\|_{L^1(J^2)} \to 0$ as $\beta \to \alpha$ (equivalently, passing along an a.e.-convergent subsequence $\alpha_r \to \infty$ gives the same limit by continuity of both sides). Therefore $\alpha \mapsto n_J(\alpha) \in \mathbb{Z}$ is continuous on the connected interval $[0, \infty]$, hence $n_J(\alpha) = n_J(0) = 0$ for all $\alpha \in [0, \infty]$. Evaluating $n_J(\infty) = 0$ together with Step 4 proves the identity for every $k \in J$, hence for all $k^2 \notin \sigma(H_{\mathrm{int}}^D)$.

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

*For every smooth bounded domain $\Omega \subset \mathbb{R}^d$ ($d \ge 2$) with connected exterior and every $k > 0$ (including interior Dirichlet eigenvalues $k^2 \in \sigma(H_{\mathrm{int}}^D)$),*
$$\begin{aligned}
N_D(\Omega, k^2) \le s_{\mathrm{ext}}^D(\Omega, k^2) &- a_1\,\mathrm{Re}\,\mathrm{Tr}(I - S(k)) - a_2\,\mathrm{Re}\,\mathrm{Tr}(I - S(k)^2) \\
&- b_1\,\mathrm{Im}\,\mathrm{Tr}(S(k) - I) - b_2\,\mathrm{Im}\,\mathrm{Tr}(S(k)^2 - I).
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
Because $S(k) - I \in \mathfrak{S}_1(L^2(S^{d-1}))$ and $S(k)^2 - I = (S(k) + I)(S(k) - I) \in \mathfrak{S}_1(L^2(S^{d-1}))$, and $\mathrm{Im}(e^{ip\theta_m} - 1) = \sin(p\theta_m)$, each of the four spectral sums converges absolutely to the corresponding trace of $I - S(k)^p$ or $S(k)^p - I$. Summing over $m \ge 1$ and substituting Theorem 1 proves the bound whenever $k^2 \notin \sigma(H_{\mathrm{int}}^D)$.

For arbitrary $k_0 > 0$ (possibly with $k_0^2 \in \sigma(H_{\mathrm{int}}^D)$), choose a sequence $k_n \downarrow k_0$ with $k_n^2 \notin \sigma(H_{\mathrm{int}}^D)$. The counting function $N_D(\Omega, k^2)$ is right-continuous, so $N_D(\Omega, k_0^2) = \lim_{n \to \infty} N_D(\Omega, k_n^2)$. Meanwhile $s_{\mathrm{ext}}^D(\Omega, k^2)$ is $C^\infty$ on $(0, \infty)$ [Mel88, Rob94, Rob96] and $k \mapsto S(k) - I$ is continuous in $\mathfrak{S}_1(L^2(S^{d-1}))$ on $(0, \infty)$, so the right-hand side converges to its value at $k_0$. Passing to the limit $k_n \downarrow k_0$ yields the inequality for all $k > 0$.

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

For $d = 2$ (and uniformly across all $d \ge 2$), Robert [Rob94, Rob96] lifts the odd-dimension restriction via a trace perturbation formula valid for all $d \ge 2$ (see also Christiansen [Chr98] for general compactly supported perturbations of $-\Delta$ on $\mathbb{R}^d$, and the review in Galkowski, Marchand, Wang and Zworski [GMWZ24, Section 1, eqs. (1.1), (1.4)-(1.5)]), establishing under the opposite sign convention $\sigma(k) := \frac{1}{2\pi i}\log\det S(k)$ with $\sigma(0) = 0$ that $\sigma(k) = -W_d(\Omega, k^2) - B_d(\Omega, k^2) + o(k^{d-1})$, and in particular $\sigma(k) = -\frac{|\Omega|}{4\pi}k^2 - \frac{|\partial\Omega|}{4\pi}k + o(k)$ in $d = 2$. In even dimensions $d \ge 2$, the free resolvent has a logarithmic branch point at $k = 0$, so the low-energy normalization $\lim_{k \to 0^+} s_{\mathrm{ext}}^D(\Omega, k^2) = 0$ exhibits logarithmic behavior as $k \to 0^+$ (see [McG13, SW20] and Step 4 of Theorem 1). Because the high-energy Weyl asymptotic evaluates the spectral shift through a smooth spectral cutoff supported away from $k = 0$, the low-energy branch contributes at most a fixed $O(1)$ additive constant absorbed into $o(k^{d-1})$. Reversing the sign from $\sigma(k)$ gives $s_{\mathrm{ext}}^D(\Omega, k^2) = -\sigma(k) = W_d(\Omega, k^2) + B_d(\Omega, k^2) + o(k^{d-1})$ uniformly for all $d \ge 2$.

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
\caption{Geometric contrast underlying Theorem A. (a) Inside a smooth strictly convex domain $\Omega$, billiard trajectories stay trapped and can form $p \ge 3$ periodic sets obstructing direct two-term asymptotics for $N_D$. (b) On the exterior $\Omega^c$, every incoming ray reflects at most once under $\kappa$ and escapes to infinity; deep exterior rays in $\mathcal{P}_1 \setminus G_{\varepsilon_0}$ decay rapidly, the $\varepsilon_0$-glancing collar $G_{\varepsilon_0}$ (shaded in amber) is controlled by unitarity, and $2$-periodic rays lie on the $(d-1)$-dimensional double-normal graph $\Gamma_{\mathrm{back}}$.}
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

Lemma 3 adapts the coherent-state trace-asymptotic proof template of Gell-Redman and Ingremeau [GRI19, Proposition 4.1] to the restricted case $p \in \{1, 2\}$, where Lemma 2 discharges the periodic-orbit measure-zero condition unconditionally for every smooth strictly convex obstacle in all $d \ge 2$. To keep all normalizations, uniformity bounds, non-compact tail integrals, and signs completely self-contained (see Appendix A for remarks on the normalization and sign conventions of [GRI19]), Steps 0 through 3 derive the $O(d)$-invariant resolution of the identity, deep-exterior rapid decay, uniform propagation bounds, and tail integrability explicitly.

```{=latex}
\begin{lemma}[unconditional trace asymptotics for $I - S(k)$ and $I - S(k)^2$]\label{lem:traces}
```

*Let $d \ge 2$ and let $\Omega \subset \mathbb{R}^d$ be a bounded $C^\infty$ strictly convex obstacle with positive definite second fundamental form. Then for both $p = 1$ and $p = 2$,*
$$\mathrm{Tr}\big(I - S(k)^p\big) = 4\, B_d(\Omega, k^2) + o(k^{d-1}) \qquad \text{as } k \to \infty.$$
*Consequently,*
$$\mathrm{Re}\,\mathrm{Tr}(I - S(k)) = 4 B_d(\Omega, k^2) + o(k^{d-1}), \qquad \mathrm{Re}\,\mathrm{Tr}(I - S(k)^2) = 4 B_d(\Omega, k^2) + o(k^{d-1}),$$
$$\mathrm{Im}\,\mathrm{Tr}(S(k) - I) = o(k^{d-1}), \qquad \mathrm{Im}\,\mathrm{Tr}(S(k)^2 - I) = o(k^{d-1}).$$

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

**Step 0 (Exact $O(d)$-invariant coherent-state resolution of the identity and SVD/Fubini trace formula).**
Fix a smooth cutoff $\chi: [0, \infty) \to [0, 1]$ supported in $[0, 1/2]$ with $\chi \equiv 1$ on $[0, 1/4]$. For each $z = (\omega_0, \eta_0) \in T^* S^{d-1}$ and $k \ge 16$, define the $L^2$-normalized Gaussian coherent state on $S^{d-1}$:
$$\phi_{\omega_0, \eta_0}(\omega; k) := A_k\, \chi\big(k^{1/4}|\omega - \omega_0|\big)\, e^{-i k \eta_0 \cdot (\omega - \omega_0)}\, e^{-\frac{k}{2}|\omega - \omega_0|^2}, \qquad A_k := \left(\frac{k}{\pi}\right)^{(d-1)/4}.$$
For any fixed $\omega_0 \in S^{d-1}$, orthogonal projection $x' = \pi_{\omega_0^\perp}(\omega')$ maps the open hemisphere $\{\omega' \cdot \omega_0 > 0\}$ (which contains $\mathrm{supp}\,\chi(k^{1/4}|\cdot - \omega_0|)$ since $k^{-1/4}/2 \le 1/4$) diffeomorphically onto the unit ball $\mathbb{B}^{d-1} \subset \omega_0^\perp$ with $d\omega' = dx'/\sqrt{1 - |x'|^2}$ and $|\omega' - \omega_0|^2 = 2(1 - \sqrt{1 - |x'|^2}) = |x'|^2 + \frac{1}{4}|x'|^4 + O(|x'|^6)$.

1. **$L^2$-norm:** Substituting $x' = k^{-1/2} u$ yields, uniformly in $z = (\omega_0, \eta_0) \in T^* S^{d-1}$,
   $$\|\phi_z\|_{L^2(S^{d-1})}^2 = A_k^2 \int_{\mathbb{B}^{d-1}} \chi\big(k^{1/4}|\omega' - \omega_0|\big)^2 e^{-k|\omega' - \omega_0|^2}\, \frac{dx'}{\sqrt{1 - |x'|^2}} = 1 + O(k^{-1}).$$
2. **Exact operator resolution of the identity:** For any $f \in C^\infty(S^{d-1})$ and fixed $\omega_0 \in S^{d-1}$, Fourier inversion on $\omega_0^\perp \cong \mathbb{R}^{d-1}$ gives
   $$\int_{\omega_0^\perp} \phi_{\omega_0, \eta_0}(\omega)\, \langle \phi_{\omega_0, \eta_0}, f \rangle_{L^2(S^{d-1})}\, d\eta_0 = A_k^2 \left(\frac{2\pi}{k}\right)^{d-1} \frac{\chi(k^{1/4}|\omega - \omega_0|)^2 e^{-k|\omega - \omega_0|^2}}{\omega \cdot \omega_0}\, f(\omega).$$
   Integrating over $\omega_0 \in S^{d-1}$, by $O(d)$-invariance of $S^{d-1}$ the scalar integral
   $$J_k := \int_{S^{d-1}} \frac{\chi(k^{1/4}|\omega - \omega_0|)^2 e^{-k|\omega - \omega_0|^2}}{\omega \cdot \omega_0}\, d\omega_0 = \left(\frac{\pi}{k}\right)^{(d-1)/2}\!\big(1 + O(k^{-1})\big)$$
   is strictly independent of $\omega \in S^{d-1}$. Setting $c_k := \big(A_k^2 (2\pi/k)^{d-1} J_k\big)^{-1}$ gives the exact identity on $L^2(S^{d-1})$:
   $$f = c_k \int_{T^* S^{d-1}} \phi_z\, \langle \phi_z, f \rangle_{L^2(S^{d-1})}\, dz, \qquad c_k = \left(\frac{k}{2\pi}\right)^{d-1}\!\big(1 + O(k^{-1})\big),$$
   and hence $c_k \|\phi_z\|_{L^2}^2 = (k/(2\pi))^{d-1}(1 + O(k^{-1}))$ uniformly in $z$.
3. **Trace formula via SVD and Fubini-Tonelli:** For any $T \in \mathfrak{S}_1(L^2(S^{d-1}))$ with singular-value decomposition $T = \sum_{n=1}^\infty s_n |u_n\rangle \langle v_n|$ ($\sum_n s_n = \|T\|_{\mathfrak{S}_1} < \infty$), Cauchy-Schwarz and the resolution of the identity give $c_k \int_{T^* S^{d-1}} |\langle \phi_z, u_n \rangle \langle v_n, \phi_z \rangle|\, dz \le \|u_n\|_{L^2}\|v_n\|_{L^2} = 1$. By Fubini-Tonelli,
   $$\mathrm{Tr}(T) = \sum_{n=1}^\infty s_n \langle v_n, u_n \rangle = c_k \int_{T^* S^{d-1}} \langle \phi_z,\, T\phi_z \rangle_{L^2(S^{d-1})}\, dz.$$

Fix an arbitrary small $\varepsilon_0 \in (0, 1]$, and let $G_{\varepsilon_0} := \{z \in T^* S^{d-1} : \mathrm{dist}(z, \partial\mathcal{I}) < \varepsilon_0\}$ (with respect to the product Euclidean/round metric on $T^* S^{d-1} \subset S^{d-1} \times \mathbb{R}^d$). Because $\partial\mathcal{I}$ is a compact smooth hypersurface (the image of the unit tangent bundle $S(T\partial\Omega)$ under $(y, \omega) \mapsto (\omega, \pi_{\omega^\perp}(y))$), $\mathrm{Vol}_{2d-2}(G_{\varepsilon_0}) \le C(\Omega)\, \varepsilon_0$. Applying the coherent-state trace formula to $T = I - S(k)^p \in \mathfrak{S}_1$ ($p \in \{1, 2\}$), split $T^* S^{d-1}$ into three disjoint regions:
$$\mathrm{Tr}\big(I - S(k)^p\big) = J_{\mathrm{ext}}(k) + J_{\mathrm{glanc}}(k) + J_{\mathrm{trans}}(k),$$
integrating over $\mathcal{P}_1 \setminus G_{\varepsilon_0}$, $G_{\varepsilon_0}$, and $\mathcal{I} \setminus G_{\varepsilon_0}$, respectively.

**Step 1 (Glancing collar $J_{\mathrm{glanc}}(k)$ via unitarity).**
Since $S(k)$ is unitary on $L^2(S^{d-1})$, $\|I - S(k)^p\|_{L^2 \to L^2} \le 2$. By Cauchy-Schwarz,
$$\big|J_{\mathrm{glanc}}(k)\big| \le 2 c_k \int_{G_{\varepsilon_0}} \|\phi_z\|_{L^2}^2\, dz \le 2\left(\frac{k}{2\pi}\right)^{d-1}\!\big(1 + O(k^{-1})\big)\,\mathrm{Vol}_{2d-2}(G_{\varepsilon_0}) \le C_1(\Omega)\,\varepsilon_0\, k^{d-1}$$
for all sufficiently large $k$. No Airy or Fock remainder estimate inside the glancing region is required.

**Step 2 (Deep exterior region $J_{\mathrm{ext}}(k)$ via Herglotz non-stationary phase).**
For every $z \in \mathcal{P}_1 = T^* S^{d-1} \setminus \mathcal{I}$, the nearest point of $\overline{\mathcal{I}}$ lies on $\partial\mathcal{I}$, so $\mathrm{dist}(z, \overline{\mathcal{I}}) = \mathrm{dist}(z, \partial\mathcal{I})$ and therefore $\mathcal{P}_1 \setminus G_{\varepsilon_0} = \{z \in T^* S^{d-1} : \mathrm{dist}(z, \overline{\mathcal{I}}) \ge \varepsilon_0\}$. By Melrose-Taylor microlocal vanishing [MT85, Mel95], $S(k) - I$ is microlocally $O(k^{-\infty})$ there. To keep the estimate self-contained and avoid differentiating the Lipschitz Kirchhoff factor $|\nu_y \cdot \omega|$ anywhere, use the exact Helton-Ralston / Green integral formula [HR76, p. 381] (see also [GRI19, eqs. (3.1)-(3.5)]):
$$\big((S(k) - I)\phi_{\omega_0, \eta_0}\big)(\theta) = \frac{1}{2i} k^{d-2} (2\pi)^{1-d} \int_{\partial\Omega} e^{-ik\theta \cdot y} \big(\partial_\nu u_{\mathrm{in}}(y) + \partial_\nu u_{\mathrm{sc}}(y)\big)\, dS(y),$$
where $u_{\mathrm{in}}(x) := \int_{S^{d-1}} e^{i k x \cdot \omega}\, \phi_{\omega_0, \eta_0}(\omega)\, d\omega$ is the incoming Herglotz wave packet and $u_{\mathrm{sc}}$ is the unique outgoing solution to $(\Delta + k^2) u_{\mathrm{sc}} = 0$ in $\Omega^c$ with $u_{\mathrm{sc}}|_{\partial\Omega} = -u_{\mathrm{in}}|_{\partial\Omega}$. For $y \in \partial\Omega$,
$$\begin{aligned}
u_{\mathrm{in}}(y) &= \left(\frac{k}{\pi}\right)^{(d-1)/4} e^{ik\eta_0 \cdot \omega_0} \int_{S^{d-1}} \chi\big(k^{1/4}|\omega - \omega_0|\big)\, e^{i k \psi(\omega; y)}\, d\omega, \\
\psi(\omega; y) &:= (y - \eta_0)\cdot\omega + \frac{i}{2}|\omega - \omega_0|^2.
\end{aligned}$$
This integrand is $C^\infty$ with amplitude in $S_{1/4}(S^{d-1})$. Its tangential phase gradient on $S^{d-1}$ has real part
$$\mathrm{Re}\,\nabla_{S^{d-1}}\psi(\omega; y) = \pi_{\omega^\perp}(y - \eta_0) = \big(\pi_{\omega_0^\perp}(y) - \eta_0\big) + (\pi_{\omega^\perp} - \pi_{\omega_0^\perp})(y) + (\eta_0 \cdot \omega)\omega.$$
Let $R_\Omega := \max_{y \in \partial\Omega} |y|$. Because $(\omega_0, \eta_0) \in \mathcal{P}_1 \setminus G_{\varepsilon_0}$ and $(\omega_0, \pi_{\omega_0^\perp}(y)) \in \overline{\mathcal{I}}$ for every $y \in \partial\Omega$, one has $|\pi_{\omega_0^\perp}(y) - \eta_0| \ge \varepsilon_0$. On $\mathrm{supp}\,\chi(k^{1/4}|\cdot - \omega_0|)$, $|\omega - \omega_0| \le \frac{1}{2}k^{-1/4}$ and $|\eta_0 \cdot \omega| \le \frac{1}{2}k^{-1/4}|\eta_0|$. Hence if $|\eta_0| \le 2 R_\Omega + 1$ then $|\mathrm{Re}\,\nabla_{S^{d-1}}\psi| \ge \frac{1}{2}\varepsilon_0$ for large $k$, while if $|\eta_0| > 2 R_\Omega + 1$ then $|\pi_{\omega^\perp}(y)| \le R_\Omega < \frac{1}{2}|\eta_0|$ and $|\pi_{\omega^\perp}(\eta_0)| \ge \frac{3}{4}|\eta_0|$ give $|\mathrm{Re}\,\nabla_{S^{d-1}}\psi| \ge \frac{1}{4}|\eta_0|$. In both cases $|\nabla_{S^{d-1}}\psi(\omega; y)| \ge c(\Omega, \varepsilon_0)(1 + |\eta_0|)$ uniformly on $(\mathcal{P}_1 \setminus G_{\varepsilon_0}) \times \partial\Omega \times \mathrm{supp}\,\chi$. Repeated smooth integration by parts in $\omega$ (gaining $k^{-3/4}(1 + |\eta_0|)^{-1}$ per step) yields, for every integer $M \ge 1$ and $s \ge 0$,
$$\|u_{\mathrm{in}}|_{\partial\Omega}\|_{H^s(\partial\Omega)} + \|\partial_\nu u_{\mathrm{in}}|_{\partial\Omega}\|_{H^s(\partial\Omega)} \le C_{M, s, \varepsilon_0}\, k^{-M}(1 + |\eta_0|)^{-M}.$$
Because $\Omega$ is strictly convex (hence exterior non-trapping), the exterior Dirichlet-to-Neumann operator $\Lambda_k^{\mathrm{ext}}: u_{\mathrm{in}}|_{\partial\Omega} \mapsto -\partial_\nu u_{\mathrm{sc}}|_{\partial\Omega}$ satisfies the polynomial bound $\|\Lambda_k^{\mathrm{ext}}\|_{H^1(\partial\Omega) \to L^2(\partial\Omega)} \le C(\Omega)\, k$ [Mor75, MRS77, MT85]. Substituting into the Helton-Ralston formula yields, for every $M \ge 1$,
$$\|(S(k) - I)\phi_{\omega_0, \eta_0}\|_{L^2(S^{d-1})} \le C_{M, \varepsilon_0}\, k^{-M}(1 + |\eta_0|)^{-M} \qquad \forall\, (\omega_0, \eta_0) \in \mathcal{P}_1 \setminus G_{\varepsilon_0}.$$
For $p = 1$ directly and for $p = 2$ via $I - S(k)^2 = (I + S(k))(I - S(k))$ with $\|I + S(k)\| \le 2$, Cauchy-Schwarz yields $|\langle \phi_z, (I - S(k)^p)\phi_z \rangle| \le 2 C_{M, \varepsilon_0}\, k^{-M}(1 + |\eta_0|)^{-M}$ for every $M \ge 1$. Integrating over $\mathcal{P}_1 \setminus G_{\varepsilon_0}$ with arbitrary $M \ge d + 1$ gives $J_{\mathrm{ext}}(k) = O_{\varepsilon_0, M}(k^{d - 1 - M})$, hence $J_{\mathrm{ext}}(k) = O_{\varepsilon_0}(k^{-\infty})$ for both $p = 1$ and $p = 2$.

**Step 3 (Strictly transverse region $J_{\mathrm{trans}}(k)$ via [GRI19, Proposition 3.3, Corollary 4.2, and Proposition 4.1] and Lemma 2).**
Write
$$J_{\mathrm{trans}}(k) = c_k \int_{\mathcal{I} \setminus G_{\varepsilon_0}} \|\phi_z\|_{L^2}^2\, dz - c_k \int_{\mathcal{I} \setminus G_{\varepsilon_0}} \langle \phi_z,\, S(k)^p \phi_z \rangle\, dz =: J_{\mathrm{trans}}^{(0)}(k) - J_{\mathrm{trans}}^{(p)}(k).$$
By Step 0 and Lemma 1(2),
$$\begin{aligned}
J_{\mathrm{trans}}^{(0)}(k) &= \left(\frac{k}{2\pi}\right)^{d-1}\!\big(\mathrm{Vol}_{2d-2}(\mathcal{I}) - \mathrm{Vol}_{2d-2}(\mathcal{I} \cap G_{\varepsilon_0})\big)\big(1 + O(k^{-1})\big) \\
&= 4 B_d(\Omega, k^2) + O(\varepsilon_0 k^{d-1}) + O(k^{d-2}).
\end{aligned}$$

Because $\kappa$ is a smooth symplectomorphism of $\mathcal{I}$ onto itself (Lemma 1(1)), $\kappa(\mathcal{I} \setminus G_{\varepsilon_0})$ is a compact subset of $\mathcal{I}$ disjoint from $\partial\mathcal{I}$, so
$$\varepsilon_1(\varepsilon_0) := \min\!\Big(\varepsilon_0,\; \mathrm{dist}\big(\kappa(\mathcal{I} \setminus G_{\varepsilon_0}),\, \partial\mathcal{I}\big)\Big) > 0.$$
Set $K_{\varepsilon_1} := \mathcal{I} \setminus G_{\varepsilon_1/2}$ (compact in $\mathcal{I}$). By Gell-Redman and Ingremeau [GRI19, Section 3.4, Proposition 3.3] (quoted in Appendix A), for every $z_0 = (\omega_0, \eta_0) \in K_{\varepsilon_1}$, writing $(\omega_1, \eta_1) := \kappa(z_0)$,
$$S(k)\phi_{z_0}(\theta) = A_{1,1}(\theta; z_0, k) + A_{2,1}(\theta; z_0, k), \qquad A_{1,1}(\theta; z_0, k) = a_1(\theta; z_0) e^{i k \Phi_1(\theta; z_0)},$$
with $\|A_{2,1}(\cdot; z_0, k)\|_{L^2(S^{d-1})} = O_{\varepsilon_0}(k^{-1/3})$, $a_1 \in k^{(d-1)/4} S_0(S^{d-1})$, and $\Phi_1(\cdot; z_0) \in C^\infty(S^{d-1}; \mathbb{C})$ having non-negative imaginary part vanishing only at $\omega_1$, $\partial_\theta \Phi_1(\omega_1; z_0) = \eta_1$, and $\mathrm{Im}\,\partial_\theta^2 \Phi_1(\omega_1; z_0) > 0$.

Uniformity of these bounds over the compact set $K_{\varepsilon_1}$ follows directly from the proof of [GRI19, Proposition 3.3] in [GRI19, Section 3.2 (Theorem 3.1), Section 3.4, and Appendix A (Lemmas A.1 and A.2)]. Specifically: the Kirchhoff remainder $E(\omega, y, k)$ lies in $k^{-1/3} S_{1/3}(S^{d-1} \times \partial\Omega)$ uniformly over the compact manifold $S^{d-1} \times \partial\Omega$ ([GRI19, Theorem 3.1], citing [MT85]); on the compact set $K_{\varepsilon_1}$, the entry and exit points $y_\pm(z_0)$ vary smoothly with $z_0$, the incidence cosines satisfy $|\omega_0 \cdot \nu_{y_\pm(z_0)}| \ge c(\Omega, \varepsilon_1) > 0$, the second fundamental form at $y_\pm(z_0)$ is uniformly positive definite with bounded derivatives of every order, and the stationary-phase block Hessian $\mathcal{M}(\theta_j; z_0)$ at the critical points $\theta_j$ ($j \in \{0, +, -\}$) has uniformly bounded inverse $\|\mathcal{M}(\theta_j; z_0)^{-1}\| \le C(\Omega, \varepsilon_1)$ across all $z_0 \in K_{\varepsilon_1}$. Because the complex stationary-phase and non-stationary-phase lemmas ([GRI19, Lemmas A.1 and A.2]) bound all remainders solely in terms of finitely many $C^N$ norms of the phase, finitely many $S_{1/3}$ symbol seminorms of the amplitude, and the inverse Hessian norm, every implied constant in $\|A_{2,1}(\cdot; z_0, k)\|_{L^2} = O_{\varepsilon_0}(k^{-1/3})$, the $S_0$-seminorms of $a_1(\cdot; z_0)$, the $C^N$-norms of $\Phi_1(\cdot; z_0)$, and the lower bound on $\mathrm{Im}\,\partial_\theta^2\Phi_1(\omega_1; z_0)$ holds uniformly for all $z_0 \in K_{\varepsilon_1}$. (By linearity of $S(k)$, rescaling $\phi_{z_0}$ by $2^{(d-1)/4}$ from the prefactor of [GRI19] to $(k/\pi)^{(d-1)/4}$ scales $A_{1,1}$ and $A_{2,1}$ by $2^{(d-1)/4}$ and preserves all uniform estimates.)

Fix $\delta := \frac{1}{12(d-1)} > 0$. Next verify the uniform off-diagonal decay and non-compact tail integrability of $\langle \phi_{z'}, A_{1,1}(\cdot; z_0, k) \rangle$ over all $z' = (\omega', \eta') \in T^* S^{d-1}$ and $z_0 \in K_{\varepsilon_1}$. Explicitly,
$$\langle \phi_{z'}, A_{1,1}(\cdot; z_0, k) \rangle = A_k \int_{S^{d-1}} \chi\big(k^{1/4}|\theta - \omega'|\big)\, a_1(\theta; z_0)\, e^{i k \Psi(\theta; z', z_0)}\, d\theta,$$
where $\Psi(\theta; z', z_0) := \Phi_1(\theta; z_0) + \eta' \cdot (\theta - \omega') + \frac{i}{2}|\theta - \omega'|^2$. Let $M_1 := \sup_{z_0 \in K_{\varepsilon_1}} \|\partial_\theta \Phi_1(\cdot; z_0)\|_{L^\infty(S^{d-1})} < \infty$. On the outer region $|\eta'| > 2 M_1 + 2$, every $\theta \in \mathrm{supp}\,\chi(k^{1/4}|\cdot - \omega'|)$ satisfies $|\theta - \omega'| \le \frac{1}{2}k^{-1/4}$, so $|\pi_{\theta^\perp}(\eta')| \ge \frac{3}{4}|\eta'|$ and therefore $|\nabla_{S^{d-1}}\mathrm{Re}\,\Psi(\theta; z', z_0)| \ge \frac{3}{4}|\eta'| - M_1 \ge \frac{1}{4}(1 + |\eta'|)$ for large $k$. Repeated smooth integration by parts in $\theta$ (gaining $k^{-3/4}(1 + |\eta'|)^{-1}$ per step) yields, for every integer $N \ge 1$,
$$\big|\langle \phi_{\omega', \eta'}, A_{1,1}(\cdot; z_0, k) \rangle\big| \le C_{N, \varepsilon_0}\, k^{-N} (1 + |\eta'|)^{-N} \qquad \forall\, z_0 \in K_{\varepsilon_1},\; |\eta'| > 2 M_1 + 2.$$
On the compact complement $\{z' \in T^* S^{d-1} : |\eta'| \le 2 M_1 + 2,\; \mathrm{dist}(z', \kappa(z_0)) > k^{-1/2+\delta}\}$, note first that by [GRI19, Proposition 3.3], $\mathrm{Im}\,\Phi_1(\theta; z_0) \ge 0$ vanishes on $S^{d-1}$ solely at $\theta = \omega_1(z_0)$ with uniformly positive definite Hessian $\mathrm{Im}\,\partial_\theta^2\Phi_1(\omega_1; z_0) \ge c_1(\Omega, \varepsilon_1) I > 0$; compactness of $S^{d-1} \times K_{\varepsilon_1}$ therefore yields a global lower bound $\mathrm{Im}\,\Phi_1(\theta; z_0) \ge c_2(\Omega, \varepsilon_1)|\theta - \omega_1(z_0)|^2$ on $S^{d-1} \times K_{\varepsilon_1}$. Consequently, either $|\omega' - \omega_1| > \frac{1}{2}k^{-1/2+\delta}$ (in which case $\mathrm{Im}\,\Psi(\theta; z', z_0) \ge c_2|\theta - \omega_1|^2 + \frac{1}{2}|\theta - \omega'|^2 \ge c_3(\Omega, \varepsilon_1) k^{-1+2\delta}$ uniformly on $\mathrm{supp}\,\chi$, giving exponential decay $O_{\varepsilon_0}(e^{-c_3 k^{2\delta}})$), or $|\omega' - \omega_1| \le \frac{1}{2}k^{-1/2+\delta}$ and $|\eta' - \eta_1| > \frac{1}{2}k^{-1/2+\delta}$ (in which case $|\nabla_{S^{d-1}}\Psi| \ge c(\Omega, \varepsilon_1) k^{-1/2+\delta}$ uniformly on $\mathrm{supp}\,\chi$, so [GRI19, Lemma A.1] gives $O_{N, \varepsilon_0}(k^{-N})$ for every $N \ge 1$). In particular, combining the compact region with the outer region (taking $N \ge d + 1$) and using $\|S(k)\phi_{z'}\|_{L^2} = \|\phi_{z'}\|_{L^2} = 1 + O(k^{-1})$, the tail integral over $\{z' \in T^* S^{d-1} : \mathrm{dist}(z', \kappa(z_0)) > k^{-1/2+\delta}\}$ converges absolutely and satisfies
$$c_k \int_{\mathrm{dist}(z', \kappa(z_0)) > k^{-1/2+\delta}} \big|\langle \phi_{z'}, A_{1,1}(\cdot; z_0, k) \rangle\big|\,\|S(k)\phi_{z'}\|_{L^2}\, dz' = O_{\varepsilon_0}(k^{-\infty})$$
uniformly for all $z_0 \in K_{\varepsilon_1}$.

Let $L_{\varepsilon_0} := \sup_{z \in K_{\varepsilon_1}} \|D\kappa(z)\| < \infty$ be the Lipschitz constant of $\kappa$ on $K_{\varepsilon_1}$, and fix the explicit constant $C_{\varepsilon_0} := L_{\varepsilon_0} + 2$. For $p = 1$, Proposition 3.3 applies directly on $\mathcal{I} \setminus G_{\varepsilon_0} \subset K_{\varepsilon_1}$ with $\|A_{2,1}\|_{L^2} = O_{\varepsilon_0}(k^{-1/3})$ and $|\langle \phi_z, A_{1,1}(\cdot; z_0, k) \rangle| = O_{\varepsilon_0}(k^{-\infty})$ whenever $\mathrm{dist}(z, \kappa(z_0)) > C_{\varepsilon_0} k^{-1/2+\delta}$ (since $C_{\varepsilon_0} > 1$). For $p = 2$, following [GRI19, Corollary 4.2] (quoted in Appendix A), expand $S(k)^2 \phi_{z_0} = S(k) A_{1,1}(\cdot; z_0, k) + S(k) A_{2,1}(\cdot; z_0, k)$ via Step 0 for $k$ large enough that $k^{-1/2+\delta} < \varepsilon_1/4$. For every $z'$ in the ball $B(\kappa(z_0), k^{-1/2+\delta})$, the minimizing geodesic segment in $T^* S^{d-1}$ joining $\kappa(z_0) \in \mathcal{I} \setminus G_{\varepsilon_1}$ to $z'$ remains inside $B(\kappa(z_0), \varepsilon_1/4) \subset K_{\varepsilon_1}$, so the mean-value inequality along that geodesic gives $\mathrm{dist}(\kappa(z'), \kappa^2(z_0)) \le L_{\varepsilon_0} k^{-1/2+\delta}$. Because $\mathrm{Vol}_{2d-2}(B(\kappa(z_0), k^{-1/2+\delta})) = O(k^{-(d-1) + (2d-2)\delta})$ with $(2d-2)\delta = 1/6$, combining the unitary cross term $\|S(k) A_{2,1}\|_{L^2} = O_{\varepsilon_0}(k^{-1/3})$, the ball integral of $c_k \langle \phi_{z'}, A_{1,1} \rangle A_{2,1}(\cdot; z', k)$ (bounded in $L^2$ by $O_{\varepsilon_0}(k^{-1/3 + 1/6}) = O_{\varepsilon_0}(k^{-1/6})$ via Minkowski's inequality), and the $O_{\varepsilon_0}(k^{-\infty})$ tail integral proved above yields uniformly for all $z_0 \in \mathcal{I} \setminus G_{\varepsilon_0}$
$$S(k)^2 \phi_{z_0} = A_{1,2}(\cdot; z_0, k) + A_{2,2}(\cdot; z_0, k), \qquad \|A_{2,2}(\cdot; z_0, k)\|_{L^2(S^{d-1})} = O_{\varepsilon_0}(k^{-1/6}),$$
where $A_{1,2}(\cdot; z_0, k) := c_k \int_{\mathrm{dist}(z', \kappa(z_0)) \le k^{-1/2+\delta}} \langle \phi_{z'}, A_{1,1}(\cdot; z_0, k) \rangle\, A_{1,1}(\cdot; z', k)\, dz'$. Whenever $\mathrm{dist}(z, \kappa^2(z_0)) > C_{\varepsilon_0} k^{-1/2+\delta}$, the triangle inequality gives, for every $z' \in B(\kappa(z_0), k^{-1/2+\delta})$,
$$\begin{aligned}
\mathrm{dist}(z, \kappa(z')) &\ge \mathrm{dist}(z, \kappa^2(z_0)) - \mathrm{dist}(\kappa(z'), \kappa^2(z_0)) \\
&> (L_{\varepsilon_0} + 2 - L_{\varepsilon_0}) k^{-1/2+\delta} = 2 k^{-1/2+\delta} > k^{-1/2+\delta},
\end{aligned}$$
so $|\langle \phi_z, A_{1,1}(\cdot; z', k) \rangle| = O_{\varepsilon_0}(k^{-\infty})$ uniformly on $B(\kappa(z_0), k^{-1/2+\delta})$, and hence $|\langle \phi_z, A_{1,2}(\cdot; z_0, k) \rangle| = O_{\varepsilon_0}(k^{-\infty})$ uniformly.

For $p \in \{1, 2\}$, define the near-fixed compact set
$$E_{p, k}(\varepsilon_0) := \Big\{ z \in \mathcal{I} \setminus G_{\varepsilon_0} : \mathrm{dist}\big(\kappa^p(z), z\big) \le C_{\varepsilon_0} k^{-1/2 + \delta} \Big\}.$$
Outside $E_{p, k}(\varepsilon_0)$, the uniform bounds give $|\langle \phi_z, S(k)^p \phi_z \rangle| = O_{\varepsilon_0}(k^{-1/6})$; inside $E_{p, k}(\varepsilon_0)$, unitarity gives $|\langle \phi_z, S(k)^p \phi_z \rangle| \le \|\phi_z\|_{L^2}^2 = 1 + O(k^{-1})$. Hence
$$\big|J_{\mathrm{trans}}^{(p)}(k)\big| \le c_k\,\mathrm{Vol}_{2d-2}\big(E_{p, k}(\varepsilon_0)\big)\big(1 + O(k^{-1})\big) + O_{\varepsilon_0}\big(k^{d - 1 - 1/6}\big).$$
As $k \to \infty$, the nested compact sets $E_{p, k}(\varepsilon_0)$ decrease to $\mathcal{P}'_p \cap (\mathcal{I} \setminus G_{\varepsilon_0})$. By continuity from above of Lebesgue measure and Lemma 2, $\lim_{k \to \infty} \mathrm{Vol}_{2d-2}(E_{p, k}(\varepsilon_0)) = \mathrm{Vol}_{2d-2}(\mathcal{P}'_p \cap (\mathcal{I} \setminus G_{\varepsilon_0})) = 0$ for both $p = 1$ and $p = 2$. Thus $J_{\mathrm{trans}}^{(p)}(k) = o_{\varepsilon_0}(k^{d-1})$.

**Step 4 (Limit $\varepsilon_0 \downarrow 0$ after $k \to \infty$).**
Combining Steps 1, 2, and 3 gives, for every fixed $\varepsilon_0 \in (0, 1]$,
$$\limsup_{k \to \infty} k^{-(d-1)} \big|\mathrm{Tr}(I - S(k)^p) - 4 B_d(\Omega, k^2)\big| \le C_2(\Omega)\,\varepsilon_0 \qquad (p = 1, 2).$$
Letting $\varepsilon_0 \downarrow 0$ yields $\mathrm{Tr}(I - S(k)^p) = 4 B_d(\Omega, k^2) + o(k^{d-1})$. Taking real and imaginary parts (using $\mathrm{Im}\,\mathrm{Tr}(I - S(k)^p) = -\mathrm{Im}\,\mathrm{Tr}(S(k)^p - I)$ and $4 B_d(\Omega, k^2) \in \mathbb{R}$) completes the proof.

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

Figure 3 displays the numerical behavior across dimensions $d = 2$ through $6$. Every curve in panel (a) stays strictly below Pólya's ceiling $0$ and approaches $-1/3$ as $k$ increases from $40$ to $640$: the approach is monotone for $d = 3, 4, 5, 6$, whereas the planar curve ($d = 2$) exhibits finite-$k$ oscillation around $-1/3$ (dipping to $-0.35490$ at $k = 80$ and ending at $-0.31918$ at $k = 640$). In panel (b), the normalized real traces approach $+4$ monotonically for $d \ge 3$, while the $d = 2$ quadratic trace oscillates between $3.92826$ and $4.43209$. Table 2 records all 25 rows verbatim from the archived output (with $U_2$ denoting the right-hand side of Corollary 1).

| $d$ | $k$ | $W_d$ | $B_d$ | $\frac{\mathrm{Re}\,\mathrm{Tr}(I-S)}{B_d}$ | $\frac{\mathrm{Re}\,\mathrm{Tr}(I-S^2)}{B_d}$ | $\frac{\mathrm{Im}\,\mathrm{Tr}(S-I)}{B_d}$ | $\frac{\mathrm{Im}\,\mathrm{Tr}(S^2-I)}{B_d}$ | $\frac{s_{\mathrm{ext}}^D - W_d}{B_d}$ | $\frac{U_2 - W_d}{B_d}$ | $\frac{N_D - W_d}{B_d}$ |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2 | 40 | `4.00e+02` | `2.00e+01` | `4.16998` | `3.92826` | `-0.29562` | `-0.44835` | `+1.00832` | `-0.26671` | `-1.00000` |
| 2 | 80 | `1.60e+03` | `4.00e+01` | `4.10717` | `4.43209` | `-0.18609` | `-0.05903` | `+1.00416` | `-0.35490` | `-0.92500` |
| 2 | 160 | `6.40e+03` | `8.00e+01` | `4.06755` | `4.30264` | `-0.11718` | `-0.11571` | `+1.00208` | `-0.34757` | `-0.93750` |
| 2 | 320 | `2.56e+04` | `1.60e+02` | `4.04257` | `4.14381` | `-0.07380` | `-0.17689` | `+1.00104` | `-0.33301` | `-0.97500` |
| 2 | 640 | `1.02e+05` | `3.20e+02` | `4.02682` | `3.95009` | `-0.04648` | `-0.07517` | `+1.00052` | `-0.31918` | `-0.95937` |
| 3 | 40 | `4.53e+03` | `4.00e+02` | `4.33039` | `4.55218` | `-0.60821` | `-0.46055` | `+1.02127` | `-0.28494` | `-0.94268` |
| 3 | 80 | `3.62e+04` | `1.60e+03` | `4.21051` | `4.32739` | `-0.37893` | `-0.33639` | `+1.01062` | `-0.30293` | `-1.00787` |
| 3 | 160 | `2.90e+05` | `6.40e+03` | `4.13357` | `4.20260` | `-0.23703` | `-0.20291` | `+1.00531` | `-0.31614` | `-1.08918` |
| 3 | 320 | `2.32e+06` | `2.56e+04` | `4.08452` | `4.12731` | `-0.14866` | `-0.12055` | `+1.00265` | `-0.32370` | `-1.01527` |
| 3 | 640 | `1.85e+07` | `1.02e+05` | `4.05340` | `4.08514` | `-0.09338` | `-0.07342` | `+1.00133` | `-0.32836` | `-1.01725` |
| 4 | 40 | `4.00e+04` | `5.33e+03` | `4.48084` | `4.82633` | `-0.93780` | `-0.81346` | `+1.03782` | `-0.24023` | `-0.92719` |
| 4 | 80 | `6.40e+05` | `4.27e+04` | `4.30992` | `4.51137` | `-0.57850` | `-0.48523` | `+1.01883` | `-0.28423` | `-0.82830` |
| 4 | 160 | `1.02e+07` | `3.41e+05` | `4.19803` | `4.32046` | `-0.35956` | `-0.29824` | `+1.00940` | `-0.30676` | `-0.93120` |
| 4 | 320 | `1.64e+08` | `2.73e+06` | `4.12586` | `4.20117` | `-0.22458` | `-0.18511` | `+1.00469` | `-0.31856` | `-0.95776` |
| 4 | 640 | `2.62e+09` | `2.18e+07` | `4.07973` | `4.12624` | `-0.14071` | `-0.11558` | `+1.00235` | `-0.32490` | `-0.96853` |
| 5 | 40 | `2.90e+05` | `5.33e+04` | `4.62102` | `5.11081` | `-1.28444` | `-1.13686` | `+1.05752` | `-0.18847` | `-0.88321` |
| 5 | 80 | `9.27e+06` | `8.53e+05` | `4.40532` | `4.68949` | `-0.78483` | `-0.67366` | `+1.02853` | `-0.25926` | `-1.00896` |
| 5 | 160 | `2.97e+08` | `1.37e+07` | `4.26092` | `4.42970` | `-0.48477` | `-0.40793` | `+1.01421` | `-0.29411` | `-1.07694` |
| 5 | 320 | `9.49e+09` | `2.18e+08` | `4.16658` | `4.26886` | `-0.30156` | `-0.25058` | `+1.00709` | `-0.31194` | `-1.01427` |
| 5 | 640 | `3.04e+11` | `3.50e+09` | `4.10582` | `4.16865` | `-0.18845` | `-0.15535` | `+1.00354` | `-0.32136` | `-1.00758` |
| 6 | 40 | `1.78e+06` | `4.27e+05` | `4.75060` | `5.40859` | `-1.64821` | `-1.50158` | `+1.08016` | `-0.12714` | `-0.89832` |
| 6 | 80 | `1.14e+08` | `1.37e+07` | `4.49662` | `4.86905` | `-0.99791` | `-0.87197` | `+1.03957` | `-0.23019` | `-0.77989` |
| 6 | 160 | `7.28e+09` | `4.37e+08` | `4.32221` | `4.54013` | `-0.61265` | `-0.52131` | `+1.01966` | `-0.27981` | `-0.95824` |
| 6 | 320 | `4.66e+11` | `1.40e+10` | `4.20668` | `4.33731` | `-0.37960` | `-0.31765` | `+1.00980` | `-0.30464` | `-0.95050` |
| 6 | 640 | `2.98e+13` | `4.47e+11` | `4.13166` | `4.21131` | `-0.23662` | `-0.19592` | `+1.00489` | `-0.31750` | `-0.97059` |

Table 2 confirms that all 25 test pairs satisfy $N_D \le U_2 < W_d$ with $(s_{\mathrm{ext}}^D - W_d)/B_d \to +1$, $\mathrm{Im}\,\mathrm{Tr}(S^p - I)/B_d \to 0$, and $(U_2 - W_d)/B_d \to -1/3$, matching the signs and constants of Theorem A across every dimension tested.

# Concluding remarks and scope boundary {#sec.concluding}

Theorem A establishes that for every bounded open strictly convex domain $\Omega \subset \mathbb{R}^d$ ($d \ge 2$) with $C^\infty$ boundary and strictly positive definite second fundamental form, without any periodic-billiard hypothesis,
$$N_D(\Omega, k^2) \le W_d(\Omega, k^2) - \frac{1}{3}\, B_d(\Omega, k^2) + o(k^{d-1}) \qquad (k \to \infty),$$
and consequently $N_D(\Omega, k^2) < W_d(\Omega, k^2)$ for all $k \ge K_0(\Omega)$. Three boundaries of what is proved should be stated plainly: (i) no effective formula or explicit upper bound for $K_0(\Omega)$ is obtained; (ii) no remainder rate sharper than $o(k^{d-1})$ is obtained; and (iii) Pólya's full conjecture $N_D(\Omega, k^2) \le W_d(\Omega, k^2)$ for all $k > 0$, including low and intermediate frequencies, remains open for general strictly convex domains.

# Prior art {#sec.prior-art}

A search of arXiv, OpenAlex, Crossref, Zenodo, GitHub, and Hexagon (hexagonmath.org) on 19 December 2026 and the Lean Zulip archive (to 25 October 2026) found no earlier published proof or Lean formalization establishing an unconditional one-sided two-term Weyl upper bound $N_D(\Omega, k^2) \le W_d(\Omega, k^2) - c B_d(\Omega, k^2) + o(k^{d-1})$ ($c > 0$) or unconditional asymptotic Dirichlet Pólya inequality for all smooth strictly convex domains in every dimension $d \ge 2$ without periodic-billiard hypotheses, nor combining inside-outside scattering duality with the degree-2 Vaaler minorant and the $p = 1, 2$ double-normal measure-zero reduction of the [GRI19, Proposition 4.1] trace framework. Foundational results include Weyl's law [Wey11], Pólya's conjecture and plane-tiling theorem [Pol54, Pol61], the conditional two-term Weyl law of Ivrii and Melrose [Ivr80, Mel80], the one-sided Fourier-Tauberian theory of Safarov and Vassiliev [Saf88, SV97, Saf01], inside-outside duality and delta-shell scattering [DS92, EP95, EP97, BMN08, Pus11, BEL14, BGLL15], classical exterior scattering-phase asymptotics [MR78, MR79, PP82, Mel88, Rob94, Rob96, Chr98, McG13, SW20, GMWZ24], Melrose-Taylor microlocal scattering and coherent-state trace asymptotics [HR76, MT85, Mel95, GRI19], periodic-billiard measure-zero results [Ryc89, Sto91, Woj94, Vor94, GK12], Vaaler's extremal trigonometric functions [Vaa85], and recent Dirichlet Pólya results [FLPS23, FL24, TW26, WP26a, WP26b, WP26c].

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

Lemma 3 adapts the coherent-state trace-asymptotic proof template of J. Gell-Redman and M. Ingremeau [GRI19, Proposition 4.1] to the restricted case $p \in \{1, 2\}$, using **Proposition 3.3** and **Corollary 4.2** of [GRI19] (from `arXiv:1704.00966` and *Comm. PDE* 44(1), 1-19) while replacing the global periodic-orbit hypothesis of Proposition 4.1 by the unconditional $p = 1, 2$ double-normal result of Lemma 2. Under the standing hypothesis of [GRI19, Section 1], $\Omega \subset \mathbb{R}^d$ ($d \ge 2$) is a bounded open strictly convex domain with $C^\infty$ boundary and strictly positive sectional curvature (equivalently, strictly positive definite second fundamental form). Neither Proposition 3.3 nor Corollary 4.2 uses any periodic-orbit hypothesis.

## Verbatim statements invoked in Lemma 3 {#sec.appendix-quotes .unnumbered}

### Proposition 3.3 of [GRI19] (Section 3.4) {#sec.app-prop33 .unnumbered}

> *Let $(\omega_0, \eta_0) \in T^* S^{d-1} \setminus G_{\varepsilon_0}$. Let us write $(\omega_1, \eta_1) := \kappa(\omega_0, \eta_0)$. We have*
> $$S_k \phi_{\omega_0, \eta_0}(\theta) = A_1(\theta; \omega_0, \eta_0, k) + A_2(\theta; \omega_0, \eta_0, k), \qquad \|A_2(\cdot; \omega_0, \eta_0, k)\|_{L^2(S^{d-1})} = O(k^{-1/3}),$$
> $$A_1(\theta; \omega_0, \eta_0, k) = a_1(\theta; \omega_0, \eta_0) e^{i k \Phi_1(\theta; \omega_0, \eta_0)},$$
> *where $a_1 \in k^{(d-1)/4} S_0$, $\Phi_1(\cdot; \omega_0, \eta_0) \in C^\infty(S^{d-1}; \mathbb{C})$ has a non-negative imaginary part vanishing only at $\omega_1$, $\partial\Phi_1(\omega_1; \omega_0, \eta_0) = \eta_1$, and $\partial^2 \Phi_1(\omega_1; \omega_0, \eta_0)$ has a positive definite imaginary part.*

### Corollary 4.2 of [GRI19] (Section 4) {#sec.app-cor42 .unnumbered}

> *Let $p \in \mathbb{N}$, let $(\omega_0, \eta_0) \in T^* S^{d-1} \setminus G_{\varepsilon_0}$. Let us write $(\omega_p, \eta_p) := \kappa^p(\omega_0, \eta_0)$. We have*
> $$S_k^p \phi_{\omega_0, \eta_0}(\theta) = A_{1,p}(\theta; \omega_0, \eta_0, k) + A_{2,p}(\theta; \omega_0, \eta_0, k),$$
> *where for all $\varepsilon > 0$, $\|A_{2,p}(\cdot; \omega_0, \eta_0, k)\|_{L^2(S^{d-1})} = O_\varepsilon(k^{-1/3 + \varepsilon})$, and $A_{1,p}(\theta; \omega_0, \eta_0, k)$ is such that $\langle \phi_{\omega, \eta}, A_{1,p}(\cdot; \omega_0, \eta_0, k)\rangle = O(k^{-\infty})$ for all $(\omega, \eta) \in T^* S^{d-1}$ satisfying $\mathrm{d}((\omega, \eta), (\omega_p, \eta_p)) > k^{-1/2 + \varepsilon}$ for some $\varepsilon > 0$.*

As established in Lemma 3 Step 3 via [GRI19, Theorem 3.1, Section 3.4, and Lemmas A.1 and A.2], the compactness of $K_{\varepsilon_1} = \mathcal{I} \setminus G_{\varepsilon_1/2}$ and the uniform invertibility of the stationary-phase Hessian yield all implied constants above uniformly for $z_0 \in K_{\varepsilon_1}$.

## Remarks on normalization and sign conventions in [GRI19] {#sec.appendix-slips .unnumbered}

To assist readers comparing the self-contained derivation in Lemma 3 (Steps 0 and 3) with the preprint `arXiv:1704.00966`, two normalization and sign details in [GRI19] are recorded below.

First, regarding the Gaussian normalization in [GRI19, Section 3.3, Lemma 3.2]: defining the coherent state with prefactor $A_k^{\mathrm{GRI}} := (k/(2\pi))^{(d-1)/4}$ and semiclassical parameter $h := k^{-1}$, Lemma 3.2 of `arXiv:1704.00966` states (paraphrased) that $\|\phi_z^{\mathrm{GRI}}\|_{L^2} = 1 + O(k^{-\infty})$ and $c_k^{\mathrm{GRI}} = 2^{-(d-1)/2}(k/(2\pi))^{d-1} + O(k^{d-3/2})$. By the exact integral $J_k = (\pi/k)^{(d-1)/2}(1 + O(k^{-1}))$ in Lemma 3 Step 0, one actually has $\|\phi_z^{\mathrm{GRI}}\|_{L^2}^2 = 2^{-(d-1)/2}(1 + O(k^{-1}))$ and $(c_k^{\mathrm{GRI}})^{-1} = 2^{-(d-1)/2}(2\pi/k)^{d-1}(1 + O(k^{-1}))$, so $c_k^{\mathrm{GRI}} = 2^{+(d-1)/2}(k/(2\pi))^{d-1}(1 + O(k^{-1}))$. The trace-density product is scaling-invariant:
$$c_k^{\mathrm{GRI}} \|\phi_z^{\mathrm{GRI}}\|_{L^2}^2 = \left(\frac{k}{2\pi}\right)^{d-1}\!\big(1 + O(k^{-1})\big),$$
agreeing identically with the $L^2$-normalized choice $A_k = (k/\pi)^{(d-1)/4}$ used in Step 0.

Second, regarding the sign factor in [GRI19, Section 4, Proposition 4.1, eq. (4.1)], which states verbatim:

> *Suppose that (2.2) [measure-zero interior periodic trajectories] holds. Let $p \in \mathbb{Z}$. We have*
> $$\mathrm{Tr}\big[S_k^p - \mathrm{Id}\big] = (-1)^p \mathrm{Vol}(\partial\Omega) \omega_{d-1} \left(\frac{k}{2\pi}\right)^{d-1} + o(k^{d-1}).$$

For any unitary operator $S$ on $L^2(S^{d-1})$ with $S - I \in \mathfrak{S}_1$ and eigenvalues $\{e^{i\theta_m}\}$, every $p \in \mathbb{Z}$ satisfies
$$\mathrm{Re}\,\mathrm{Tr}(S^p - I) = \sum_{m=1}^\infty (\cos(p\theta_m) - 1) \le 0.$$
Hence the leading coefficient of $\mathrm{Tr}(S_k^p - I)$ must be $-4 B_d < 0$ for every $p \neq 0$, never $+4 B_d > 0$ at even $p$; equivalently, $\mathrm{Tr}(I - S(k)^p) = +4 B_d(\Omega, k^2) + o(k^{d-1})$ for both $p = 1$ and $p = 2$.

# Use of AI {#sec.ai .unnumbered}

Claude (Anthropic) and Gemini (Google) were used in December 2026, under the author's direction, for derivations, C++17 and Lean 4 code, checks, figures, literature search and drafting.

# References {#sec.references .unnumbered}

\setlength{\parskip}{0.26\baselineskip}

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

[GK12] A. A. Glutsyuk, Yu. G. Kudryashov, "No planar billiard possesses an open set of quadrilateral trajectories", J. Mod. Dyn. 6 (2012), 287-326.

[GKS95] R. Geisler, V. Kostrykin, R. Schrader, "Concavity properties of Krein's spectral shift function", Rev. Math. Phys. 7 (1995), 161-181. https://doi.org/10.1142/S0129055X95000098

[GMWZ24] J. Galkowski, P. Marchand, J. Wang, M. Zworski, "The scattering phase: seen at last", SIAM J. Appl. Math. 84 (2024), 246-261; arXiv:2210.09908. https://doi.org/10.1137/23M1547147

[GRI19] J. Gell-Redman, M. Ingremeau, "Equidistribution of phase shifts in obstacle scattering", Comm. Partial Differential Equations 44 (2019), 1-19; arXiv:1704.00966. https://doi.org/10.1080/03605302.2018.1499778

[HR76] J. W. Helton, J. V. Ralston, "The first variation of the scattering matrix", J. Differential Equations 21 (1976), 378-394. https://doi.org/10.1016/0022-0396(76)90127-3

[Ivr80] V. Ya. Ivrii, "Second term of the spectral asymptotic expansion of the Laplace-Beltrami operator on manifolds with boundary", Funct. Anal. Appl. 14 (1980), 98-106. https://doi.org/10.1007/BF01086550

[JK78] A. Jensen, T. Kato, "Asymptotic behavior of the scattering phase for exterior domains", Comm. Partial Differential Equations 3 (1978), 1165-1195.

[Kat78] T. Kato, "Monotonicity theorems in scattering theory", Hadronic J. 1 (1978), 134-154.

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

[Yaf10] D. R. Yafaev, "Mathematical Scattering Theory: Analytic Theory", Mathematical Surveys and Monographs 158, AMS, Providence, RI, 2010.
