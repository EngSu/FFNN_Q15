#!/usr/bin/env python3
"""Generate per-image Q1.15 hex files for ALL images in data/mnist/images/inputs.txt.

Conversion: q15 = clamp(round(x * 32768), -32768, 32767), x in [0, 1].
This reproduces the committed image_0001/0002/0003/0004/0925 files exactly;
the script re-checks that every time it runs and stops if they ever differ.

Run from the repository root:   python3 scripts/gen_q15_images.py
Output: build/q15_images/image_NNNN_q15.hex  (build/ is git-ignored)
"""
import os, sys

SRC = "data/mnist/images/inputs.txt"
REF = "data/test_vectors/q15_baseline"
OUT = "build/q15_images"

def q15(x: float) -> int:
    # Python round() is ties-to-even; a tie would need x*32768 = k+0.5 exactly, which
    # cannot happen for the 4-decimal inputs, and the 5-file check below guards it.
    return max(-32768, min(32767, int(round(x * 32768))))

def main() -> int:
    os.makedirs(OUT, exist_ok=True)
    n = 0
    for n, line in enumerate(open(SRC), start=1):
        vals = line.split()
        if len(vals) != 784:
            print(f"line {n}: expected 784 values, got {len(vals)}"); return 1
        with open(f"{OUT}/image_{n:04d}_q15.hex", "w") as f:
            for v in vals:
                f.write(f"{q15(float(v)) & 0xFFFF:04x}\n")
    print(f"wrote {n} images to {OUT}")
    bad = 0
    for k in (1, 2, 3, 4, 925):
        a = open(f"{OUT}/image_{k:04d}_q15.hex").read().split()
        b = open(f"{REF}/image_{k:04d}_q15.hex").read().split()
        if [x.lower() for x in a] != [x.lower() for x in b]:
            print(f"MISMATCH vs committed image {k}"); bad += 1
    print("committed-file check:", "FAILED" if bad else "OK (5 of 5 identical)")
    return 1 if bad else 0

if __name__ == "__main__":
    sys.exit(main())
