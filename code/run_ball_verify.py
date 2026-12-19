#!/usr/bin/env python3
"""Compile and run code/ball_all_dim_verify.cpp inside an isolated output directory."""
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent


def main():
    if len(sys.argv) != 2:
        print("usage: run_ball_verify.py <scratch_out_dir>", file=sys.stderr)
        return 2
    out_dir = Path(sys.argv[1])
    out_dir.mkdir(parents=True, exist_ok=True)
    exe = out_dir / "ball_all_dim_verify"
    src = ROOT / "code" / "ball_all_dim_verify.cpp"
    subprocess.run(
        ["g++", "-O2", "-Wall", "-Wextra", "-Werror", "-std=c++17", str(src), "-o", str(exe)],
        check=True,
    )
    res = subprocess.run([str(exe)], check=True, capture_output=True, text=True)
    sys.stdout.write(res.stdout)
    return 0


if __name__ == "__main__":
    sys.exit(main())
