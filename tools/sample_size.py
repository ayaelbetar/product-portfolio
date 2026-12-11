"""Users needed per group to detect a change in a conversion rate (two-sided z-test).

    python tools/sample_size.py 0.30 0.33      # baseline 30%, hoping for 33%
"""
import math
import sys
from statistics import NormalDist


def per_group(p1: float, p2: float, alpha: float = 0.05, power: float = 0.8) -> int:
    z_a = NormalDist().inv_cdf(1 - alpha / 2)
    z_b = NormalDist().inv_cdf(power)
    p_bar = (p1 + p2) / 2
    num = (z_a * math.sqrt(2 * p_bar * (1 - p_bar)) + z_b * math.sqrt(p1 * (1 - p1) + p2 * (1 - p2))) ** 2
    return math.ceil(num / (p2 - p1) ** 2)


if __name__ == "__main__":
    p1, p2 = float(sys.argv[1]), float(sys.argv[2])
    print(f"{per_group(p1, p2):,} users per group (alpha 0.05, power 80%)")
