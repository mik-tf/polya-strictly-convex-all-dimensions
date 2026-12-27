---
title: "Outside light and strictly convex drums: Pólya's conjecture at high frequencies in all dimensions"
description: "A plain-language companion introduction to Asymptotic Dirichlet Pólya Inequality for Strictly Convex Domains in All Dimensions via Exterior Scattering and Vaaler Minorants."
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
header_title: "Outside light and strictly convex drums"
---

Michaël Perreault, ORCID 0009-0003-0017-7658, Independent researcher.

**Abstract.** This companion introduction explains the independent exterior-scattering and Vaaler-minorant proof in *Asymptotic Dirichlet Pólya Inequality for Strictly Convex Domains in All Dimensions via Exterior Scattering and Vaaler Minorants*: why interior bouncing light rays blocked full two-term equality asymptotics, how stepping outside the drum turns chaotic trapping into a single clean reflection to infinity, how a two-harmonic smooth floor of the sawtooth function flips the exterior boundary sign into a guaranteed negative deficit of $-1/3$ (and a finite, non-effective threshold $K_0(\Omega)$) in every dimension $d \ge 2$ (complementing the stronger interior-method unconditional bounds of $1/2$ in all $d \ge 2$ and $3/5$ in $d = 2$ established by Filonov and Safarov [FS10] and Glutsyuk and Kudryashov [GK12]), and what is checked in Lean 4 versus proved analytically in the manuscript.

**Keywords.** Pólya's conjecture; Dirichlet eigenvalues; Weyl law; strictly convex domains; exterior scattering; inside-outside duality; Vaaler minorant; Lean 4.

*Version 1.1, 2026-12-26. DOI: [doi:10.5281/zenodo.25422489](https://doi.org/10.5281/zenodo.25422489). This text is licensed under CC BY 4.0.*

# The trapped-ray obstacle {#sec.question}

Every bounded drum or cavity $\Omega$ in $d$-dimensional space, clamped along its boundary $\partial\Omega$, vibrates at a discrete sequence of squared frequencies $0 < \lambda_1 \le \lambda_2 \le \cdots$, the eigenvalues of the Dirichlet Laplacian. Write $N_D(\Omega, k^2)$ for the number of eigenvalues at most $k^2$. Weyl proved in 1911 [Wey11] that at high frequency the count tracks the $d$-dimensional volume $|\Omega|$:
$$N_D(\Omega, k^2) \approx W_d(\Omega, k^2) = \frac{\omega_d |\Omega|}{(2\pi)^d}\, k^d,$$
where $\omega_d$ is the volume of the unit ball in $\mathbb{R}^d$. In 1954, Pólya conjectured [Pol54] that this volume term is not merely an asymptotic average, but a universal ceiling: $N_D(\Omega, k^2) \le W_d(\Omega, k^2)$ for every $k > 0$.

For a clamped drum, boundary pinning stiffens the membrane and pushes frequencies upward, which should pull the count $N_D(\Omega, k^2)$ **below** Weyl's volume term by an amount proportional to the boundary area $|\partial\Omega|$:
$$B_d(\Omega, k^2) = \frac{\omega_{d-1}|\partial\Omega|}{4(2\pi)^{d-1}}\, k^{d-1}.$$
In fact, Ivrii and Melrose proved [Ivr80, Mel80] that the full equality $N_D(\Omega, k^2) = W_d - B_d + o(k^{d-1})$ holds whenever the set of periodic billiard orbits bouncing inside $\Omega$ has zero measure. While proving that zero-measure hypothesis for all periods remains an open problem for general smooth strictly convex shapes in $\mathbb{R}^d$, Filonov and Safarov [FS10] (building on Vorobets [Vor94]) already proved unconditionally via interior wave methods that $|N_b - W_d - s_b B_d| \le \frac{1}{2} B_d + o(k^{d-1})$ ($b \in \{D, N\}$, $s_D = -1$, $s_N = +1$, giving $N_D \le W_d - \frac{1}{2} B_d + o(k^{d-1})$) for all bounded smooth Euclidean domains, and Glutsyuk and Kudryashov [GK12] improved this in the plane to $N_D \le W_2 - \frac{3}{5} B_2 + o(k)$.

# Stepping outside the drum {#sec.outside}

The research paper gives an independent, self-contained proof for strictly convex domains by changing vantage point: instead of working inside $\Omega$, it shines waves onto $\Omega$ from **outside**, in the unbounded exterior space $\Omega^c$, obtaining $N_D(\Omega, k^2) \le W_d - \frac{1}{3} B_d + o(k^{d-1})$ unconditionally without periodic-billiard assumptions.

\begin{figure}[H]
\centering
\includegraphics[width=0.90\linewidth]{figures/fig1_outside_light.pdf}
\caption{Why exterior scattering avoids the periodic-orbit bottleneck. (a) Inside a curved strictly convex drum, a ray reflects forever and can lock into multi-bounce periodic loops. (b) Outside the same drum, every incoming ray reflects at most once and escapes to infinity; waves launched along rays that miss the drum scatter negligibly, the glancing rim (shaded in amber) is controlled by energy conservation (unitarity), and head-on reflections occupy a thin set of measure zero.}
\end{figure}

Figure 1 shows the geometric payoff of strict convexity when viewed from outside. Because the wall curves outward everywhere, an exterior ray can bounce off $\partial\Omega$ **at most once** before escaping to infinity forever. There are no trapped exterior loops of any length. As a result, classical scattering theory gives an unconditional two-term asymptotic law for the exterior scattering phase $s_{\mathrm{ext}}^D(\Omega, k^2)$ in every dimension $d \ge 2$ [PP82, Rob96, Chr98]:
$$s_{\mathrm{ext}}^D(\Omega, k^2) = W_d(\Omega, k^2) + B_d(\Omega, k^2) + o(k^{d-1}).$$

At first glance, the boundary term $+B_d$ has the **wrong** sign for Pólya's conjecture. The key bridge back to the interior is **inside-outside spectral duality** [DS92, EP95, Pus11]: at every non-eigenvalue frequency $k$, the exact gap between the exterior scattering phase and the interior eigenvalue count equals a sum of fractional parts of the exterior scattering phase shifts,
$$s_{\mathrm{ext}}^D(\Omega, k^2) - N_D(\Omega, k^2) = \sum_{m=1}^\infty \left\{\frac{-\theta_m(k)}{2\pi}\right\},$$
where $\{x\} = x - \lfloor x \rfloor \in [0, 1)$ is the sawtooth function.

# Turning $+1$ into $-1/3$ with two harmonics {#sec.vaaler}

Because the sawtooth $\{x\}$ has a sharp jump from $1$ down to $0$, summing it directly requires knowing all powers $S(k)^p$ of the exterior scattering matrix $S(k)$, which would drag higher-period trajectories back in. Instead, the proof replaces $\{x\}$ from **below** by a smooth two-harmonic trigonometric polynomial $P_2(x) \le \{x\}$ due to Vaaler [Vaa85], touching $\{x\}$ at $0$, $1/3$, and $2/3$ and having average value $1/3$.

\begin{figure}[H]
\centering
\includegraphics[width=0.90\linewidth]{figures/fig2_sawtooth_and_deficit.pdf}
\caption{(a) The sawtooth $\{x\}$ (navy) and its smooth two-wave lower bound $P_2(x)$ (crimson), touching at $0, 1/3, 2/3$ with average value $1/3$ and non-negative gap shaded in amber. (b) Unit-ball check across dimensions $d = 2$ to $6$ showing the resulting upper bound $(U_2 - W_d)/B_d$ staying strictly below Pólya's ceiling ($0$) and approaching the guaranteed $-1/3$ deficit (monotonically for $d \ge 3$, with finite-$k$ oscillation in $d = 2$ reaching $-0.355$ at $k = 80$).}
\end{figure}

The two panels of Figure 2 show both the two-wave floor and its numerical footprint across dimensions $2$ to $6$. Summing $P_2(-\theta_m/(2\pi))$ over all scattering channels needs only the **first two** traces $\mathrm{Tr}(I - S(k))$ and $\mathrm{Tr}(I - S(k)^2)$. By Cauchy's surface-area formula (which relates the direction-averaged shadow area of a convex body to its boundary area $|\partial\Omega|$), time reversal $S(k)^* = J S(k) J$ (so the second power $S(k)^2$ compares two single reflections without iterating $S(k)$), transverse-ray propagation [GRI19], and energy conservation (unitarity) with dominated convergence over bounded rays plus rapid decay on rays that miss the obstacle, both real traces equal $4 B_d(\Omega, k^2) + o(k^{d-1})$ unconditionally in every dimension $d \ge 2$: for $p = 1$, no ray bounces straight forward; for $p = 2$, only head-on double normals bounce straight back, lying inside a smooth $(d-1)$-dimensional graph (hence of dimension at most $d-1$) inside $(2d-2)$-dimensional ray space. Subtracting $(a_1 + a_2) \cdot 4 B_d = (4/3) B_d$ from $W_d + B_d$ flips $+1$ to $1 - 4/3 = -1/3$:
$$N_D(\Omega, k^2) \le W_d(\Omega, k^2) - \frac{1}{3}\, B_d(\Omega, k^2) + o(k^{d-1}).$$
Once $k$ is large enough that the $o(k^{d-1})$ error is smaller than $B_d/6$, the strict Dirichlet Pólya inequality $N_D(\Omega, k^2) < W_d(\Omega, k^2)$ follows automatically in every dimension $d \ge 2$.

# Scope and machine-checked assembly {#sec.scope}

Three boundaries are worth keeping clear. First, the proof is purely asymptotic: it guarantees a finite threshold $K_0(\Omega)$ above which $N_D(\Omega, k^2) < W_d(\Omega, k^2)$ holds, without producing an explicit formula for $K_0(\Omega)$ or closing low frequencies. Second, the unit-ball C++17 calculation in dimensions $2$ to $6$ is a constants-and-sign sanity check on spheres, not a proof for general shapes. Third, the accompanying 2,110-line standalone Lean 4 package (`PolyaConvexAllDim`, zero `sorry`, verified by `leanchecker`) formally checks the exact degree-2 Vaaler algebra, the $+1 - 4/3 = -1/3$ cancellation, and the epsilon-threshold conditional assembly of the main theorem from its five analytic inputs; the analytic PDE and scattering theorems themselves are proved in the manuscript rather than inside Lean.

# Use of AI {#sec.ai .unnumbered}

Claude (Anthropic) and Gemini (Google) were used in December 2026, under the author's direction, for drafting, figures and checks.

# Read the research paper {#sec.read .unnumbered}

The full proofs, bibliography, C++17 sanity check, and Lean 4 conditional assembly are in the accompanying research paper, *Asymptotic Dirichlet Pólya Inequality for Strictly Convex Domains in All Dimensions via Exterior Scattering and Vaaler Minorants*.

# References {#sec.refs .unnumbered}

\setlength{\parskip}{0.18\baselineskip}

[Chr98] T. Christiansen, "Spectral asymptotics for compactly supported perturbations of the Laplacian on $\mathbb{R}^n$", Comm. Partial Differential Equations 23 (1998), 933-948. https://doi.org/10.1080/03605309808821373

[DS92] E. Doron, U. Smilansky, "Semiclassical quantization of chaotic billiards: a scattering theory approach", Nonlinearity 5 (1992), 1055-1084. https://doi.org/10.1088/0951-7715/5/5/003

[EP95] J. P. Eckmann, C. A. Pillet, "Spectral duality for planar billiards", Comm. Math. Phys. 170 (1995), 283-313. https://doi.org/10.1007/BF02108330

[FS10] N. D. Filonov, Yu. G. Safarov, "Asymptotic estimates of the difference between the Dirichlet and Neumann counting functions", Funct. Anal. Appl. 44 (2010), 286-294. https://doi.org/10.1007/s10688-010-0039-5

[GK12] A. A. Glutsyuk, Yu. G. Kudryashov, "No planar billiard possesses an open set of quadrilateral trajectories", J. Mod. Dyn. 6 (2012), 287-326. https://www.aimsciences.org/article/doi/10.3934/jmd.2012.6.287

[GRI19] J. Gell-Redman, M. Ingremeau, "Equidistribution of phase shifts in obstacle scattering", Comm. Partial Differential Equations 44 (2019), 1-19; arXiv:1704.00966. https://doi.org/10.1080/03605302.2018.1499778

[Ivr80] V. Ya. Ivrii, "Second term of the spectral asymptotic expansion of the Laplace-Beltrami operator on manifolds with boundary", Funct. Anal. Appl. 14 (1980), 98-106. https://doi.org/10.1007/BF01086550

[Mel80] R. B. Melrose, "Weyl's conjecture for manifolds with concave boundary", in: Geometry of the Laplace Operator, Proc. Sympos. Pure Math. 36, AMS, Providence, RI, 1980, 257-274.

[Pol54] G. Pólya, "Mathematics and Plausible Reasoning", Princeton University Press, Princeton, 1954.

[PP82] V. Petkov, G. Popov, "Asymptotic behaviour of the scattering phase for non-trapping obstacles", Ann. Inst. Fourier (Grenoble) 32 (1982), 111-149. https://doi.org/10.5802/aif.882

[Pus11] A. Pushnitski, "The Birman-Schwinger principle on the essential spectrum", J. Funct. Anal. 261 (2011), 2053-2081. https://doi.org/10.1016/j.jfa.2011.06.002

[Rob96] D. Robert, "On the Weyl formula for obstacles", in: Partial Differential Equations and Mathematical Physics, Progr. Nonlinear Differential Equations Appl. 21, Birkhäuser, Boston, 1996, 264-285.

[Vaa85] J. D. Vaaler, "Some extremal functions in Fourier analysis", Bull. Amer. Math. Soc. (N.S.) 12 (1985), 183-216. https://doi.org/10.1090/S0273-0979-1985-15349-2

[Vor94] Ya. B. Vorobets, "On the measure of the set of periodic points of a billiard", Math. Notes 55 (1994), 455-460. https://doi.org/10.1007/BF02110371

[Wey11] H. Weyl, "Über die asymptotische Verteilung der Eigenwerte", Nachr. Kgl. Ges. Wiss. Göttingen, Math.-Phys. Kl. (1911), 110-117.

# Version history {#sec.version-history .unnumbered}

**Version 1.1 (26 December 2026).** Updated to align with Version 1.1 of the research paper, which replaces the proofs of inside-outside spectral duality (Theorem 1) and the $p = 1, 2$ coherent-state trace asymptotics (Lemma 3) with self-contained unconditional proofs via a uniform forbidden-arc form comparison, resolvent-power trace smoothness, transverse-ray propagation, and time reversal without altering Theorem A, and updates the literature framing to credit Filonov and Safarov [FS10] and Glutsyuk and Kudryashov [GK12] while presenting the work as an independent exterior-scattering and Vaaler-minorant proof for strictly convex domains.

**Version 1.0.1 (19 December 2026).** Stamped the Zenodo DOI and bibliographic metadata.

**Version 1.0 (19 December 2026).** Initial release of the companion introduction.
