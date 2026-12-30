#!/usr/bin/env python3
"""Trim trailing page background from a rendered long image."""

from __future__ import annotations

import argparse
from PIL import Image


def last_content_row(im: Image.Image, bg: tuple[int, int, int], tol: int = 8) -> int:
    px = im.load()
    width, height = im.size
    for y in range(height - 1, -1, -1):
        hits = 0
        for x in range(0, width, 6):
            r, g, b = px[x, y][:3]
            if abs(r - bg[0]) > tol or abs(g - bg[1]) > tol or abs(b - bg[2]) > tol:
                hits += 1
                if hits > 8:
                    return y
    return height - 1


def main() -> None:
    parser = argparse.ArgumentParser()
    parser.add_argument("src")
    parser.add_argument("dst")
    parser.add_argument("--pad", type=int, default=48)
    args = parser.parse_args()

    im = Image.open(args.src).convert("RGB")
    bg = im.getpixel((10, im.height - 1))
    cut = min(im.height, last_content_row(im, bg) + args.pad)
    im.crop((0, 0, im.width, cut)).save(args.dst, optimize=True)
    print(f"{im.width}x{cut}")


if __name__ == "__main__":
    main()
