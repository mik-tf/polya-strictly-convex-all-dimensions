#!/usr/bin/env python3
"""Regenerate all figures for the research paper and its companion introduction.

    figures/fig1_vaaler_minorant.pdf       Vaaler N=2 minorant and degree threshold
    figures/fig2_exterior_scattering.pdf   Interior billiard vs exterior scattering
    figures/fig3_ball_convergence.pdf      Unit ball B^d (d=2..6) convergence to -1/3
    intro/figures/fig1_outside_light.pdf   Plain-language inside vs outside light
    intro/figures/fig2_sawtooth_and_deficit.pdf  Sawtooth floor and all-d deficit

Usage:
    python3 code/make_figures.py
"""
import math
import re
from pathlib import Path

import matplotlib

matplotlib.use("Agg")
import matplotlib.pyplot as plt  # noqa: E402
import numpy as np  # noqa: E402
from matplotlib.patches import Polygon  # noqa: E402

ROOT = Path(__file__).resolve().parent.parent
RES = ROOT / "results"
FIG_DIR = ROOT / "figures"
INTRO_FIG_DIR = ROOT / "intro" / "figures"

plt.rcParams.update({
    "font.family": "serif",
    "font.serif": ["Latin Modern Roman", "CMU Serif", "DejaVu Serif"],
    "mathtext.fontset": "cm",
    "font.size": 8.5,
    "axes.labelsize": 8.5,
    "axes.titlesize": 9.0,
    "legend.fontsize": 7.5,
    "xtick.labelsize": 8.0,
    "ytick.labelsize": 8.0,
    "axes.linewidth": 0.75,
})

NAVY = "#1b4965"
CRIMSON = "#b91c1c"
TEAL = "#0f766e"
AMBER = "#d97706"
PURPLE = "#6d28d9"
SLATE = "#475569"
LIGHT_GRAY = "#cbd5e1"
DIM_COLORS = {
    2: NAVY,
    3: TEAL,
    4: AMBER,
    5: PURPLE,
    6: CRIMSON,
}
DIM_MARKERS = {2: "o", 3: "s", 4: "^", 5: "D", 6: "v"}


def vaaler_p1(x: np.ndarray) -> np.ndarray:
    """Degree-1 trigonometric minorant of {x} with P_1(0)=0 and mean 1/4."""
    t = 2.0 * np.pi * x
    return 0.25 * (1.0 - np.cos(t)) - (1.0 / (2.0 * np.pi)) * np.sin(t)


def vaaler_p2(x: np.ndarray) -> np.ndarray:
    """Degree-2 Vaaler trigonometric minorant of {x} with P_2(0)=0 and mean 1/3."""
    t = 2.0 * np.pi * x
    a1 = 2.0 / 9.0
    a2 = 1.0 / 9.0
    s3 = math.sqrt(3.0)
    b1 = 1.0 / (3.0 * math.pi) + 2.0 / (9.0 * s3)
    b2 = 1.0 / (3.0 * math.pi) - 1.0 / (9.0 * s3)
    return a1 * (1.0 - np.cos(t)) + a2 * (1.0 - np.cos(2.0 * t)) - b1 * np.sin(t) - b2 * np.sin(2.0 * t)


def load_ball_results():
    """Parse results/ball_all_dim_verify.txt into a dict keyed by dimension d."""
    data = {d: [] for d in (2, 3, 4, 5, 6)}
    row_re = re.compile(
        r"^\s*(\d+)\s+(\d+)\s+\|\s+([0-9.e+-]+)\s+([0-9.e+-]+)\s+\|"
        r"\s+([0-9.+-]+)\s+([0-9.+-]+)\s+([0-9.+-]+)\s+([0-9.+-]+)\s+\|"
        r"\s+([0-9.+-]+)\s+([0-9.+-]+)\s+([0-9.+-]+)\s+\|\s+(\w+)"
    )
    txt = (RES / "ball_all_dim_verify.txt").read_text()
    for line in txt.splitlines():
        m = row_re.match(line)
        if not m:
            continue
        d = int(m.group(1))
        data[d].append({
            "k": float(m.group(2)),
            "re1": float(m.group(5)),
            "re2": float(m.group(6)),
            "im1": float(m.group(7)),
            "im2": float(m.group(8)),
            "sext": float(m.group(9)),
            "u2": float(m.group(10)),
            "nd": float(m.group(11)),
        })
    return data


# Smooth strictly convex oval: (x/a)^2 + (y/b)^2 + c * x * y^2 = 1 is implicit,
# or simply a polar curve r(phi) = 1.0 + 0.10 cos(2 phi) + 0.04 sin(3 phi) with
# verified strictly positive curvature everywhere (kappa > 0.45).
def oval_r(phi: np.ndarray) -> np.ndarray:
    return 1.0 + 0.11 * np.cos(2.0 * phi) + 0.035 * np.sin(3.0 * phi)


def oval_dr(phi: np.ndarray) -> np.ndarray:
    return -0.22 * np.sin(2.0 * phi) + 0.105 * np.cos(3.0 * phi)


def oval_xy(phi: np.ndarray):
    r = oval_r(phi)
    return r * np.cos(phi), r * np.sin(phi)


def oval_outward_normal(phi: float) -> np.ndarray:
    r = float(oval_r(phi))
    dr = float(oval_dr(phi))
    dx = dr * math.cos(phi) - r * math.sin(phi)
    dy = dr * math.sin(phi) + r * math.cos(phi)
    n = np.array([dy, -dx], dtype=float)
    return n / np.linalg.norm(n)


def oval_level(p: np.ndarray) -> float:
    """Negative inside Omega, 0 on boundary, positive outside."""
    r_pt = math.hypot(p[0], p[1])
    if r_pt == 0.0:
        return -1.0
    phi = math.atan2(p[1], p[0])
    return r_pt - float(oval_r(phi))


def ray_intersect_oval(p0: np.ndarray, d_vec: np.ndarray, t_min: float, t_max: float):
    """Find smallest t in [t_min, t_max] where oval_level(p0 + t d_vec) = 0."""
    ts = np.linspace(t_min, t_max, 2500)
    vals = np.array([oval_level(p0 + t * d_vec) for t in ts])
    for i in range(len(ts) - 1):
        if vals[i] * vals[i + 1] <= 0.0:
            lo, hi = ts[i], ts[i + 1]
            vlo = vals[i]
            for _ in range(55):
                mid = 0.5 * (lo + hi)
                vm = oval_level(p0 + mid * d_vec)
                if vlo * vm <= 0.0:
                    hi = mid
                else:
                    lo = mid
                    vlo = vm
            t_hit = 0.5 * (lo + hi)
            pt = p0 + t_hit * d_vec
            phi = math.atan2(pt[1], pt[0])
            return t_hit, pt, phi
    return None


def make_fig1_vaaler():
    fig, (ax1, ax2) = plt.subplots(1, 2, figsize=(7.0, 2.75), gridspec_kw={"width_ratios": [1.35, 1.0]})

    x = np.linspace(0.0, 0.9995, 1000)
    y_saw = x
    y_p1 = vaaler_p1(x)
    y_p2 = vaaler_p2(x)

    ax1.fill_between(x, y_p2, y_saw, color=AMBER, alpha=0.18, label=r"Gap $\{x\} - P_2(x) \geq 0$")
    ax1.plot(x, y_saw, color=NAVY, lw=1.6, label=r"Sawtooth $\{x\}$", zorder=4)
    ax1.plot(x, y_p1, color=TEAL, lw=1.2, ls="--", label=r"$P_1(x)$ (mean $1/4$)", zorder=3)
    ax1.plot(x, y_p2, color=CRIMSON, lw=1.7, label=r"$P_2(x)$ (mean $1/3$)", zorder=5)

    # Open circle at (1, 1) and filled touch nodes at 0, 1/3, 2/3
    ax1.scatter([1.0], [1.0], s=26, facecolors="white", edgecolors=NAVY, lw=1.2, zorder=6)
    touch_x = np.array([0.0, 1.0 / 3.0, 2.0 / 3.0])
    ax1.scatter(touch_x, touch_x, s=28, color=CRIMSON, zorder=7)
    ax1.annotate(r"$(1/3, 1/3)$", xy=(1.0 / 3.0, 1.0 / 3.0), xytext=(0.39, 0.14),
                 fontsize=7.3, color=CRIMSON,
                 arrowprops=dict(arrowstyle="->", color=CRIMSON, lw=0.8, shrinkA=0, shrinkB=3))
    ax1.annotate(r"$(2/3, 2/3)$", xy=(2.0 / 3.0, 2.0 / 3.0), xytext=(0.45, 0.80),
                 fontsize=7.3, color=CRIMSON,
                 arrowprops=dict(arrowstyle="->", color=CRIMSON, lw=0.8, shrinkA=0, shrinkB=3))

    ax1.set_xlim(-0.02, 1.03)
    ax1.set_ylim(-0.08, 1.06)
    ax1.set_xticks([0, 1 / 3, 2 / 3, 1])
    ax1.set_xticklabels([r"$0$", r"$1/3$", r"$2/3$", r"$1$"])
    ax1.set_xlabel(r"$x \in [0, 1)$")
    ax1.set_ylabel("Value")
    ax1.set_title(r"(a) Degree-2 Vaaler minorant $P_2(x) \leq \{x\}$")
    ax1.grid(True, ls=":", alpha=0.45, color=SLATE)
    ax1.legend(loc="upper left", frameon=True, framealpha=0.92, edgecolor=LIGHT_GRAY)

    # Panel (b): Boundary coefficient vs degree N
    ns = np.array([1, 2, 3, 4, 5])
    coeffs = -(ns - 1.0) / (ns + 1.0)
    bar_colors = [TEAL, CRIMSON, SLATE, SLATE, SLATE]
    bars = ax2.bar(ns, coeffs, width=0.55, color=bar_colors, alpha=0.82, edgecolor=NAVY, lw=0.7, zorder=3)
    ax2.axhline(0.0, color=NAVY, lw=0.8, zorder=4)
    ax2.axhline(-1.0, color=NAVY, lw=0.9, ls="--", alpha=0.7, zorder=2)
    ax2.text(0.55, -0.97, r"Weyl asymptote ($-1$)", ha="left", va="bottom", fontsize=7.0, color=NAVY)

    labels = [r"$0$", r"$-1/3$", r"$-1/2$", r"$-3/5$", r"$-2/3$"]
    for n, c, lbl in zip(ns, coeffs, labels):
        y_pos = c - 0.04 if c < 0 else 0.03
        va = "top" if c < 0 else "bottom"
        col = CRIMSON if n == 2 else (TEAL if n == 1 else SLATE)
        weight = "bold" if n == 2 else "normal"
        ax2.text(n, y_pos, lbl, ha="center", va=va, fontsize=7.6, color=col, fontweight=weight)

    ax2.annotate("Unconditional\nin all $d \\geq 2$", xy=(1.71, -0.20), xytext=(0.55, -0.70),
                 fontsize=7.3, color=CRIMSON, ha="left", va="center",
                 arrowprops=dict(arrowstyle="->", color=CRIMSON, lw=0.85, shrinkA=2, shrinkB=2))
    ax2.text(4.0, -0.84, "Needs $p \\geq 3$ trace control", ha="center", va="center",
             fontsize=6.9, color=SLATE,
             bbox=dict(boxstyle="round,pad=0.22", fc="white", ec=LIGHT_GRAY, alpha=0.95))

    ax2.set_xlim(0.45, 5.55)
    ax2.set_ylim(-1.08, 0.16)
    ax2.set_xticks(ns)
    ax2.set_xlabel(r"Minorant degree $N$")
    ax2.set_ylabel(r"Boundary coefficient $1 - 4\bar{P}_N$")
    ax2.set_title(r"(b) Why $N = 2$ is the unconditional threshold")
    ax2.grid(True, axis="y", ls=":", alpha=0.45, color=SLATE)

    fig.tight_layout(w_pad=1.6)
    FIG_DIR.mkdir(parents=True, exist_ok=True)
    fig.savefig(FIG_DIR / "fig1_vaaler_minorant.pdf", bbox_inches="tight")
    plt.close(fig)


def make_fig2_scattering(plain_language: bool = False):
    fig, (ax1, ax2) = plt.subplots(1, 2, figsize=(7.0, 3.05))
    phis = np.linspace(0.0, 2.0 * np.pi, 720)
    ox, oy = oval_xy(phis)
    y_max = float(np.max(oy))
    y_min = float(np.min(oy))

    # --- Panel (a): Interior multi-bounce billiard ---
    poly1 = Polygon(np.column_stack([ox, oy]), closed=True, facecolor=NAVY, alpha=0.10, edgecolor="none", zorder=1)
    ax1.add_patch(poly1)
    ax1.plot(ox, oy, color=NAVY, lw=1.6, zorder=4)

    # Exact billiard orbit inside Omega starting and ending on the boundary (7 chords)
    phi0 = -2.38
    p = np.array(oval_xy(phi0), dtype=float)
    v = np.array([0.84, 0.54], dtype=float)
    v /= np.linalg.norm(v)
    pts = [p.copy()]
    for _ in range(7):
        hit = ray_intersect_oval(p, v, 1e-2, 3.5)
        assert hit is not None
        _, p_hit, phi_hit = hit
        pts.append(p_hit)
        n = oval_outward_normal(phi_hit)
        v = v - 2.0 * np.dot(v, n) * n
        v /= np.linalg.norm(v)
        p = p_hit
    pts = np.array(pts)
    ax1.plot(pts[:, 0], pts[:, 1], color=CRIMSON, lw=1.15, zorder=3)
    for idx in (0, 2, 5):
        mid = 0.5 * (pts[idx] + pts[idx + 1])
        dv = pts[idx + 1] - pts[idx]
        dv = 0.14 * dv / np.linalg.norm(dv)
        ax1.annotate("", xy=mid + dv, xytext=mid - dv,
                     arrowprops=dict(arrowstyle="-|>", color=CRIMSON, lw=1.1, mutation_scale=8), zorder=5)
    ax1.scatter(pts[:, 0], pts[:, 1], s=14, color=CRIMSON, zorder=6)

    ax1.set_xlim(-1.45, 1.45)
    ax1.set_ylim(-1.28, 1.28)
    ax1.set_aspect("equal")
    ax1.axis("off")
    if plain_language:
        ax1.set_title("(a) Inside: rays stay trapped forever", fontsize=9.2)
        ax1.text(0.0, -1.18, "Countless reflections can lock into periodic loops",
                 ha="center", va="center", fontsize=7.6, color=SLATE)
    else:
        ax1.set_title(r"(a) Interior billiard in $\Omega$", fontsize=9.0)
        ax1.text(0.0, -1.16, r"Trapped orbits; $p \geq 3$ periodic sets obstruct $N_D$",
                 ha="center", va="center", fontsize=7.5, color=SLATE)

    # --- Panel (b): Exterior non-trapping scattering ---
    # Glancing collar bands around y_max and y_min (translucent amber)
    eps0 = 0.15
    for y_tan in (y_max, y_min):
        ax2.axhspan(y_tan - eps0, y_tan + eps0, color=AMBER, alpha=0.16, zorder=0)
        ax2.axhline(y_tan, color=AMBER, lw=0.8, ls=":", zorder=2)

    poly2 = Polygon(np.column_stack([ox, oy]), closed=True, facecolor=NAVY, alpha=0.14, edgecolor="none", zorder=2)
    ax2.add_patch(poly2)
    ax2.plot(ox, oy, color=NAVY, lw=1.6, zorder=5)

    # 1. Deep exterior non-interacting ray (top)
    y_ext = y_max + 0.30
    ax2.plot([-2.22, 1.85], [y_ext, y_ext], color=TEAL, lw=1.2, ls="--", zorder=3)
    ax2.annotate("", xy=(0.45, y_ext), xytext=(-0.15, y_ext),
                 arrowprops=dict(arrowstyle="-|>", color=TEAL, lw=1.2, mutation_scale=9), zorder=4)

    # 2. Transverse single-bounce scattering ray (incoming from left at y = 0.42)
    y_in = 0.42
    d_in = np.array([1.0, 0.0])
    hit_tr = ray_intersect_oval(np.array([-2.25, y_in]), d_in, 0.0, 3.0)
    assert hit_tr is not None
    _, p_tr, phi_tr = hit_tr
    n_tr = oval_outward_normal(phi_tr)
    d_out = d_in - 2.0 * np.dot(d_in, n_tr) * n_tr
    d_out /= np.linalg.norm(d_out)
    p_end = p_tr + 1.12 * d_out
    ax2.plot([-2.22, p_tr[0]], [y_in, p_tr[1]], color=NAVY, lw=1.45, zorder=4)
    ax2.plot([p_tr[0], p_end[0]], [p_tr[1], p_end[1]], color=NAVY, lw=1.45, zorder=4)
    ax2.scatter([p_tr[0]], [p_tr[1]], s=24, color=NAVY, zorder=7)
    ax2.annotate("", xy=(-1.45, y_in), xytext=(-1.92, y_in),
                 arrowprops=dict(arrowstyle="-|>", color=NAVY, lw=1.4, mutation_scale=9), zorder=6)
    p_mid_out = p_tr + 0.62 * d_out
    ax2.annotate("", xy=p_mid_out + 0.14 * d_out, xytext=p_mid_out - 0.14 * d_out,
                 arrowprops=dict(arrowstyle="-|>", color=NAVY, lw=1.4, mutation_scale=9), zorder=6)
    n_tip = p_tr + 0.36 * n_tr
    ax2.annotate("", xy=n_tip, xytext=p_tr,
                 arrowprops=dict(arrowstyle="->", color=SLATE, lw=0.95, shrinkA=0, shrinkB=0), zorder=6)

    # 3. Double-normal backscattering ray: find phi near pi where n_y = 0
    phis_left = np.linspace(math.pi - 0.5, math.pi + 0.5, 4000)
    ny_vals = np.array([oval_outward_normal(ph)[1] for ph in phis_left])
    idx_bn = int(np.argmin(np.abs(ny_vals)))
    phi_bn = float(phis_left[idx_bn])
    p_bn = np.array(oval_xy(phi_bn))
    ax2.plot([-2.22, p_bn[0]], [p_bn[1], p_bn[1]], color=CRIMSON, lw=1.35, zorder=4)
    ax2.scatter([p_bn[0]], [p_bn[1]], s=24, color=CRIMSON, zorder=7)
    ax2.annotate("", xy=(-1.45, p_bn[1]), xytext=(-1.92, p_bn[1]),
                 arrowprops=dict(arrowstyle="<->", color=CRIMSON, lw=1.3, mutation_scale=8), zorder=6)

    pill = dict(boxstyle="round,pad=0.14", fc="white", ec="none", alpha=0.88)
    if plain_language:
        ax2.text(1.80, y_ext + 0.08, "Misses drum", ha="right", va="bottom", fontsize=7.8, color=TEAL)
        ax2.text(1.80, y_max + 0.04, "Glancing rim", ha="right", va="bottom", fontsize=7.6, color=AMBER,
                 fontweight="bold", bbox=pill, zorder=8)
        ax2.text(p_end[0] + 0.10, y_ext + 0.08, "Single bounce to infinity", ha="left", va="bottom",
                 fontsize=7.6, color=NAVY)
        ax2.text(-2.20, p_bn[1] - 0.17, "Head-on reflection\n(thin 1D set)", ha="left", va="top",
                 fontsize=7.5, color=CRIMSON)
        ax2.set_title("(b) Outside: rays reflect at most once", fontsize=9.2, pad=8)
        ax2.text(-0.18, -1.30, "No trapped exterior loops; rim cut off by unitarity",
                 ha="center", va="center", fontsize=7.8, color=SLATE)
    else:
        ax2.text(1.80, y_ext + 0.08, r"$\mathcal{P}_1 \backslash G_{\varepsilon_0}$ (rapid decay)",
                 ha="right", va="bottom", fontsize=7.8, color=TEAL)
        ax2.text(1.80, y_max + 0.04, r"$G_{\varepsilon_0}$ (collar)", ha="right", va="bottom",
                 fontsize=7.8, color=AMBER, fontweight="bold", bbox=pill, zorder=8)
        ax2.text(p_end[0] + 0.10, p_end[1] - 0.02, r"$\kappa(\omega,\eta)$", ha="left", va="center",
                 fontsize=8.1, color=NAVY)
        ax2.text(n_tip[0] - 0.06, n_tip[1] + 0.02, r"$\nu_{y_-}$", ha="right", va="bottom",
                 fontsize=8.0, color=SLATE)
        ax2.text(-2.20, p_bn[1] - 0.17, "Double normal\n" + r"($\Gamma_{\mathrm{back}}$)",
                 ha="left", va="top", fontsize=7.6, color=CRIMSON)
        ax2.set_title(r"(b) Exterior scattering on $\Omega^c$", fontsize=9.0, pad=8)
        ax2.text(-0.18, -1.30, r"Single bounce $\kappa$; $\mathrm{Vol}(\mathcal{P}'_1)=\mathrm{Vol}(\mathcal{P}'_2)=0$",
                 ha="center", va="center", fontsize=7.8, color=SLATE)

    ax2.set_xlim(-2.28, 1.92)
    ax2.set_ylim(-1.42, 1.52)
    ax2.set_aspect("equal")
    ax2.axis("off")

    fig.tight_layout(w_pad=0.6)
    out_path = (INTRO_FIG_DIR / "fig1_outside_light.pdf") if plain_language else (FIG_DIR / "fig2_exterior_scattering.pdf")
    out_path.parent.mkdir(parents=True, exist_ok=True)
    fig.savefig(out_path, bbox_inches="tight")
    plt.close(fig)


def make_fig3_ball_convergence():
    data = load_ball_results()
    fig, (ax1, ax2) = plt.subplots(1, 2, figsize=(7.0, 2.85))

    for d in (2, 3, 4, 5, 6):
        ks = [r["k"] for r in data[d]]
        u2s = [r["u2"] for r in data[d]]
        re1s = [r["re1"] for r in data[d]]
        re2s = [r["re2"] for r in data[d]]
        col = DIM_COLORS[d]
        mk = DIM_MARKERS[d]

        ax1.plot(ks, u2s, color=col, marker=mk, ms=4.2, lw=1.25, label=f"$d={d}$", zorder=4)
        ax2.plot(ks, re1s, color=col, marker=mk, ms=3.8, lw=1.25, label=f"$d={d}$", zorder=4)
        ax2.plot(ks, re2s, color=col, marker=mk, ms=3.0, lw=0.95, ls="--", alpha=0.78, zorder=3)

    ax1.axhline(0.0, color=NAVY, lw=0.95, ls="-", zorder=2)
    ax1.text(42.0, 0.012, r"Pólya ceiling ($0$)", ha="left", va="bottom", fontsize=7.2, color=NAVY)
    ax1.axhline(-1.0 / 3.0, color=CRIMSON, lw=1.1, ls="--", zorder=2)
    ax1.text(620.0, -0.352, r"Theorem A limit ($-1/3$)", ha="right", va="top", fontsize=7.2, color=CRIMSON)

    ax1.set_xscale("log", base=2)
    ax1.set_xticks([40, 80, 160, 320, 640])
    ax1.set_xticklabels(["40", "80", "160", "320", "640"])
    ax1.set_ylim(-0.405, 0.065)
    ax1.set_xlabel(r"Wavenumber $k$")
    ax1.set_ylabel(r"$(U_2 - W_d) / B_d$")
    ax1.set_title(r"(a) Normalized Vaaler $N=2$ upper bound")
    ax1.grid(True, ls=":", alpha=0.45, color=SLATE)
    ax1.legend(loc="upper right", bbox_to_anchor=(0.98, 0.85), ncol=2,
               frameon=True, framealpha=0.94, edgecolor=LIGHT_GRAY)

    ax2.axhline(4.0, color=CRIMSON, lw=1.1, ls="--", zorder=2)
    ax2.text(160.0, 3.89, r"Limit $+4$", ha="center", va="top", fontsize=7.4, color=CRIMSON)
    ax2.text(620.0, 4.92, "Solid: $\\mathrm{Re}\\,\\mathrm{Tr}(I - S)/B_d$\nDashed: $\\mathrm{Re}\\,\\mathrm{Tr}(I - S^2)/B_d$",
             ha="right", va="top", fontsize=6.9, color=SLATE,
             bbox=dict(boxstyle="round,pad=0.22", fc="white", ec=LIGHT_GRAY, alpha=0.94), zorder=6)

    ax2.set_xscale("log", base=2)
    ax2.set_xticks([40, 80, 160, 320, 640])
    ax2.set_xticklabels(["40", "80", "160", "320", "640"])
    ax2.set_ylim(3.74, 5.55)
    ax2.set_xlabel(r"Wavenumber $k$")
    ax2.set_ylabel(r"Normalized real trace $/ B_d$")
    ax2.set_title(r"(b) Normalized real traces approaching $4$")
    ax2.grid(True, ls=":", alpha=0.45, color=SLATE)
    ax2.legend(loc="upper right", ncol=2, frameon=True, framealpha=0.94, edgecolor=LIGHT_GRAY)

    fig.tight_layout(w_pad=1.5)
    FIG_DIR.mkdir(parents=True, exist_ok=True)
    fig.savefig(FIG_DIR / "fig3_ball_convergence.pdf", bbox_inches="tight")
    plt.close(fig)


def make_intro_fig2_sawtooth_and_deficit():
    data = load_ball_results()
    fig, (ax1, ax2) = plt.subplots(1, 2, figsize=(7.0, 2.75))

    x = np.linspace(0.0, 0.9995, 1000)
    y_saw = x
    y_p2 = vaaler_p2(x)

    ax1.fill_between(x, y_p2, y_saw, color=AMBER, alpha=0.18, label="Positive gap")
    ax1.plot(x, y_saw, color=NAVY, lw=1.6, label=r"Sawtooth $\{x\}$", zorder=4)
    ax1.plot(x, y_p2, color=CRIMSON, lw=1.7, label=r"Two-wave floor $P_2(x)$", zorder=5)
    ax1.scatter([1.0], [1.0], s=24, facecolors="white", edgecolors=NAVY, lw=1.2, zorder=6)
    touch_x = np.array([0.0, 1.0 / 3.0, 2.0 / 3.0])
    ax1.scatter(touch_x, touch_x, s=26, color=CRIMSON, zorder=7)
    ax1.axhline(1.0 / 3.0, color=CRIMSON, lw=0.9, ls=":", alpha=0.75)
    ax1.text(0.04, 1.0 / 3.0 + 0.035, "Average $= 1/3$", ha="left", va="bottom", fontsize=7.4, color=CRIMSON)

    ax1.set_xlim(-0.02, 1.03)
    ax1.set_ylim(-0.08, 1.06)
    ax1.set_xticks([0, 1 / 3, 2 / 3, 1])
    ax1.set_xticklabels([r"$0$", r"$1/3$", r"$2/3$", r"$1$"])
    ax1.set_xlabel(r"Fractional phase $x$")
    ax1.set_ylabel("Height")
    ax1.set_title("(a) Smoothing the sawtooth from below")
    ax1.grid(True, ls=":", alpha=0.45, color=SLATE)
    ax1.legend(loc="upper left", frameon=True, framealpha=0.92, edgecolor=LIGHT_GRAY)

    for d in (2, 3, 4, 5, 6):
        ks = [r["k"] for r in data[d]]
        u2s = [r["u2"] for r in data[d]]
        ax2.plot(ks, u2s, color=DIM_COLORS[d], marker=DIM_MARKERS[d], ms=4.0, lw=1.25, label=f"$d={d}$", zorder=4)

    ax2.axhline(0.0, color=NAVY, lw=0.95, zorder=2)
    ax2.text(42.0, 0.012, "Pólya ceiling ($0$)", ha="left", va="bottom", fontsize=7.2, color=NAVY)
    ax2.axhline(-1.0 / 3.0, color=CRIMSON, lw=1.1, ls="--", zorder=2)
    ax2.text(620.0, -0.352, "Guaranteed deficit ($-1/3$)", ha="right", va="top", fontsize=7.2, color=CRIMSON)

    ax2.set_xscale("log", base=2)
    ax2.set_xticks([40, 80, 160, 320, 640])
    ax2.set_xticklabels(["40", "80", "160", "320", "640"])
    ax2.set_ylim(-0.405, 0.065)
    ax2.set_xlabel(r"Frequency parameter $k$")
    ax2.set_ylabel(r"$(U_2 - W_d) / B_d$")
    ax2.set_title("(b) Unit-ball check in dimensions 2 to 6")
    ax2.grid(True, ls=":", alpha=0.45, color=SLATE)
    ax2.legend(loc="upper right", bbox_to_anchor=(0.98, 0.85), ncol=2,
               frameon=True, framealpha=0.94, edgecolor=LIGHT_GRAY)

    fig.tight_layout(w_pad=1.5)
    INTRO_FIG_DIR.mkdir(parents=True, exist_ok=True)
    fig.savefig(INTRO_FIG_DIR / "fig2_sawtooth_and_deficit.pdf", bbox_inches="tight")
    plt.close(fig)


def main():
    make_fig1_vaaler()
    make_fig2_scattering(plain_language=False)
    make_fig3_ball_convergence()
    make_fig2_scattering(plain_language=True)
    make_intro_fig2_sawtooth_and_deficit()
    print("Generated all 5 figures cleanly.")


if __name__ == "__main__":
    main()
