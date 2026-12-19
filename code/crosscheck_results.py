#!/usr/bin/env python3
"""Deterministic algebraic and archive-integrity crosscheck for Theorem A.

Checks:
1. Exact rational Vaaler N=2 constants a1=2/9, a2=1/9, mean=1/3, surplus 1-4(a1+a2)=-1/3.
2. Exact touch-node values g(0)=g(2*pi/3)=g(4*pi/3)=0, g'(2*pi/3)=g'(4*pi/3)=0,
   g''(2*pi/3)>0, g''(4*pi/3)>0, and 100,000-point grid non-negativity of {x} - P_2(x).
3. SHA-256 digest of results/ball_all_dim_verify.txt against results/SHA256SUMS.txt.
4. All 25 rows of results/ball_all_dim_verify.txt pass with N_D <= U_2 < W_d.
"""
from fractions import Fraction
import hashlib
import math
import re
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
RES = ROOT / "results"


def main():
    a1 = Fraction(2, 9)
    a2 = Fraction(1, 9)
    mean = a1 + a2
    surplus = Fraction(1, 1) - 4 * mean
    assert mean == Fraction(1, 3)
    assert surplus == Fraction(-1, 3)

    s3 = math.sqrt(3.0)
    b1 = 1.0 / (3.0 * math.pi) + 2.0 / (9.0 * s3)
    b2 = 1.0 / (3.0 * math.pi) - 1.0 / (9.0 * s3)

    def gap(t):
        return (
            t / (2.0 * math.pi)
            - 1.0 / 3.0
            + float(a1) * math.cos(t)
            + float(a2) * math.cos(2.0 * t)
            + b1 * math.sin(t)
            + b2 * math.sin(2.0 * t)
        )

    def gap_d(t):
        return (
            1.0 / (2.0 * math.pi)
            - float(a1) * math.sin(t)
            - 2.0 * float(a2) * math.sin(2.0 * t)
            + b1 * math.cos(t)
            + 2.0 * b2 * math.cos(2.0 * t)
        )

    def gap_dd(t):
        return (
            -float(a1) * math.cos(t)
            - 4.0 * float(a2) * math.cos(2.0 * t)
            - b1 * math.sin(t)
            - 4.0 * b2 * math.sin(2.0 * t)
        )

    for node in (0.0, 2.0 * math.pi / 3.0, 4.0 * math.pi / 3.0):
        assert abs(gap(node)) < 1e-14
    for node in (2.0 * math.pi / 3.0, 4.0 * math.pi / 3.0):
        assert abs(gap_d(node)) < 1e-14
        assert gap_dd(node) > 0.25

    grid_n = 100000
    min_gap = min(gap(2.0 * math.pi * i / grid_n) for i in range(grid_n))
    assert min_gap > -1e-14

    ball_txt = RES / "ball_all_dim_verify.txt"
    sha_txt = RES / "SHA256SUMS.txt"
    got_sha = hashlib.sha256(ball_txt.read_bytes()).hexdigest()
    expected_sha = sha_txt.read_text().strip().split()[0]
    assert got_sha == expected_sha

    row_re = re.compile(
        r"^\s*(\d+)\s+(\d+)\s+\|\s+([0-9.e+-]+)\s+([0-9.e+-]+)\s+\|"
        r"\s+([0-9.+-]+)\s+([0-9.+-]+)\s+([0-9.+-]+)\s+([0-9.+-]+)\s+\|"
        r"\s+([0-9.+-]+)\s+([0-9.+-]+)\s+([0-9.+-]+)\s+\|\s+(\w+)"
    )
    rows = []
    for line in ball_txt.read_text().splitlines():
        m = row_re.match(line)
        if m:
            u2_norm = float(m.group(10))
            nd_norm = float(m.group(11))
            status = m.group(12)
            assert status == "PASS"
            assert nd_norm <= u2_norm < 0.0
            rows.append((int(m.group(1)), int(m.group(2)), u2_norm, nd_norm))
    assert len(rows) == 25

    print("Vaaler N=2 exact algebra: a1=%s, a2=%s, mean=%s, surplus=%s" % (a1, a2, mean, surplus))
    print("Vaaler N=2 touch nodes and %d-point grid: OK (min_gap >= -1e-14)" % grid_n)
    print("SHA256 match (ball_all_dim_verify.txt): %s" % got_sha)
    print("Unit-ball rows verified: %d/25 PASS (N_D <= U_2 < W_d)" % len(rows))
    print("ALL CROSSCHECKS PASS")


if __name__ == "__main__":
    main()
