/*
 * All-Dimension Unit Ball B^d (d = 2..6) Exterior-Scattering Vaaler N=2 Check
 *
 * Double-precision libm constants-and-sign sanity check for Theorem A on the unit
 * ball B^d subset R^d for d = 2, 3, 4, 5, 6 and k = 40, 80, 160, 320, 640:
 *   - W_d(B^d, k^2) = (omega_d^2 / (2*pi)^d) * k^d
 *   - B_d(B^d, k^2) = k^{d-1} / (2 * (d-1)!)
 *   - Re Tr(I - S(k)) / B_d -> 4
 *   - Re Tr(I - S(k)^2) / B_d -> 4
 *   - Im Tr(S(k) - I) / B_d -> 0, Im Tr(S(k)^2 - I) / B_d -> 0
 *   - (s_ext^D - W_d) / B_d -> +1
 *   - (U_2 - W_d) / B_d -> -1/3
 *   - N_D(B^d, k^2) <= U_2(B^d, k) < W_d(B^d, k^2) at every tested (d, k).
 *
 * Scope note: s_ext is evaluated as sum_l m_l * (nzeros_l + frac_l), which builds
 * inside-outside duality (Link 1) in by construction. Hence this script independently
 * checks the constants, signs, and asymptotic limits of Links 2-5 (Vaaler N=2,
 * Theorem 4.1, and Lemma 5.3), NOT Link 1, and is a floating-point sanity check
 * rather than an interval certificate or evidence for non-spherical convex Omega.
 *
 * Build & run (C++17, standard library only):
 *   g++ -O2 -Wall -Wextra -Werror -std=c++17 ball_all_dim_verify.cpp -o ball_all_dim_verify
 *   ./ball_all_dim_verify
 */

#include <cmath>
#include <cstdio>
#include <cstdlib>
#include <vector>

static const double PI = 3.141592653589793238462643383279502884;

/* Multiplicity of spherical harmonics of degree l on S^{d-1}. */
static double harm_mult(int d, int l) {
    if (d == 2) return (l == 0) ? 1.0 : 2.0;
    double num = (2.0 * l + d - 2.0);
    double prod = 1.0;
    for (int j = 1; j <= d - 3; ++j) {
        prod *= (double)(l + j) / (double)j;
    }
    return num * prod / (double)(d - 2);
}

static double fact(int n) {
    double f = 1.0;
    for (int i = 2; i <= n; ++i) f *= i;
    return f;
}

/* Count zeros of J_nu(t) in (0, k].
 * Since j_{nu,1} > nu and consecutive positive zeros of J_nu(t) have spacing > 3.11 for all nu >= 0
 * (e.g. j_{0,2} - j_{0,1} = 3.1153..., and spacing >= pi for all nu >= 1/2 by Sturm comparison,
 * with equality = pi at nu = 1/2 where j_{1/2,n} = n*pi, and > pi for nu > 1/2),
 * stepping by dt = 0.5 from max(nu, 1e-6) to k detects every sign change exactly once. */
static int count_j_zeros(double nu, double k) {
    if (k <= nu) return 0;
    double t0 = (nu > 0.0) ? nu : 1e-6;
    double prev = std::cyl_bessel_j(nu, t0);
    int cnt = 0;
    const double dt = 0.5;
    for (double t = t0 + dt; t < k; t += dt) {
        double val = std::cyl_bessel_j(nu, t);
        if ((prev > 0.0 && val <= 0.0) || (prev < 0.0 && val >= 0.0)) {
            cnt++;
            prev = val;
        } else if (val != 0.0) {
            prev = val;
        }
    }
    double val_k = std::cyl_bessel_j(nu, k);
    if ((prev > 0.0 && val_k <= 0.0) || (prev < 0.0 && val_k >= 0.0)) {
        cnt++;
    }
    return cnt;
}

int main() {
    const double a1 = 2.0 / 9.0;
    const double a2 = 1.0 / 9.0;
    const double s3 = std::sqrt(3.0);
    const double b1 = 1.0 / (3.0 * PI) + 2.0 / (9.0 * s3);
    const double b2 = 1.0 / (3.0 * PI) - 1.0 / (9.0 * s3);

    std::printf("# Exact All-Dimension Unit Ball B^d (d = 2..6) Exterior-Scattering Vaaler N=2 Check\n");
    std::printf("# Vaaler N=2 coefficients: a1=%.10f a2=%.10f b1=%.10f b2=%.10f\n", a1, a2, b1, b2);
    std::printf("# Theoretical limits: Re(I-S)/B -> 4, Re(I-S2)/B -> 4, Im(S-I)/B -> 0, Im(S2-I)/B -> 0, (sext-W)/B -> +1, (U2-W)/B -> -1/3 (-0.333333)\n\n");

    /* Wronskian sanity check: J_nu(k) Y_{nu-1}(k) - J_{nu-1}(k) Y_nu(k) = 2 / (pi * k). */
    double max_wronsk_rel_err = 0.0;
    for (double nu : {1.0, 1.5, 10.0, 50.5, 150.0}) {
        double k = 200.0;
        double W = std::cyl_bessel_j(nu, k) * std::cyl_neumann(nu - 1.0, k)
                 - std::cyl_bessel_j(nu - 1.0, k) * std::cyl_neumann(nu, k);
        double exact = 2.0 / (PI * k);
        double rel = std::fabs(W - exact) / exact;
        if (rel > max_wronsk_rel_err) max_wronsk_rel_err = rel;
    }
    std::printf("# Bessel Wronskian max relative error (5 checks at k=200): %.3e\n\n", max_wronsk_rel_err);

    int dims[] = {2, 3, 4, 5, 6};
    double ks[] = {40.0, 80.0, 160.0, 320.0, 640.0};

    std::printf("%-2s %-5s | %-14s %-13s | %-8s %-8s %-9s %-9s | %-9s %-10s %-10s | %-4s\n",
        "d", "k", "W_d", "B_d", "Re1/B", "Re2/B", "Im1/B", "Im2/B",
        "(sext-W)/B", "(U2-W)/B", "(ND-W)/B", "OK?");
    std::printf("-------------------------------------------------------------------------------------------------------------------------------\n");

    int total = 0, passed = 0;
    for (int d : dims) {
        double omega_d = std::pow(PI, 0.5 * d) / std::tgamma(0.5 * d + 1.0);
        for (double k : ks) {
            total++;
            double W_d = (omega_d * omega_d / std::pow(2.0 * PI, d)) * std::pow(k, d);
            double B_d = std::pow(k, d - 1) / (2.0 * fact(d - 1));

            int Lmax = (int)std::ceil(k + 25.0 * std::pow(k, 1.0 / 3.0) + 25.0);
            double re1 = 0.0, re2 = 0.0, im1 = 0.0, im2 = 0.0;
            double s_ext = 0.0, N_D = 0.0;

            for (int l = 0; l <= Lmax; ++l) {
                double nu = l + 0.5 * (d - 2);
                double mult = harm_mult(d, l);
                double J = std::cyl_bessel_j(nu, k);
                double Y = std::cyl_neumann(nu, k);
                if (!std::isfinite(Y) || std::fabs(Y) > 1e150) break;
                double r2 = J * J + Y * Y;
                double c1 = (Y * Y - J * J) / r2;
                double s1 = (2.0 * J * Y) / r2;
                double c2 = 2.0 * c1 * c1 - 1.0;
                double s2 = 2.0 * s1 * c1;

                re1 += mult * (1.0 - c1);
                re2 += mult * (1.0 - c2);
                im1 += mult * s1;
                im2 += mult * s2;

                double ang = std::atan2(J, Y);
                double frac = 1.0 - ang / PI;
                frac = frac - std::floor(frac);
                if (frac >= 1.0) frac = 0.0;

                int nzeros = count_j_zeros(nu, k);
                N_D += mult * nzeros;
                s_ext += mult * (nzeros + frac);
            }

            double P_sum = a1 * re1 + a2 * re2 + b1 * im1 + b2 * im2;
            double U2 = s_ext - P_sum;
            bool ok = (U2 >= N_D - 1e-6) && (U2 < W_d);
            if (ok) passed++;

            std::printf("%-2d %-5.0f | %-14.2e %-13.2e | %-8.5f %-8.5f %-9.5f %-9.5f | %-9.5f %-10.5f %-10.5f | %s\n",
                d, k, W_d, B_d,
                re1 / B_d, re2 / B_d, im1 / B_d, im2 / B_d,
                (s_ext - W_d) / B_d, (U2 - W_d) / B_d, (N_D - W_d) / B_d,
                ok ? "PASS" : "FAIL");
        }
    }
    std::printf("\nSummary: %d/%d checks passed (N_D <= U2 < W_d across d=2..6, k=40..640)\n", passed, total);
    return (passed == total) ? 0 : 1;
}
