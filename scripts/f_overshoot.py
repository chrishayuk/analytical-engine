"""Overshoot detection: a computational hypothesis, not a reconstruction.

H-OD. After a subtraction done without carriage (rows 1-9 of a band), the wheels
already hold what is needed to tell whether carriage would carry a borrow out of
the top cage: each cage that passed from 0 to 9 holds a warning (it generates a
borrow), and each cage now at 0 would pass a borrow on. The borrow leaves the top
if some warned cage is followed, upwards to the top cage, only by cages at 0
(and those cages themselves not warned would pass it on; a warned cage above
generates its own). So the decision "carriage or carriage prevented" can be made
in row 13 from the wheels' state, before any borrow is executed - the pattern an
anticipating carriage follows, with chains of zeros in subtraction where addition
has chains of nines.

Nothing here says Babbage built this. The archive reading on carriage warning,
anticipating carriage and running up (sources/notes/overshoot-detection-1834-1836.md,
when written) is what could support or refute it.

Tested here:
  1. on 200,000 random pairs of five-figure numbers (seed 1836; not exhaustive),
     biased towards equal leading figures and long chains, that H-OD's decision
     equals "the subtraction overshoots";
  2. on the bands of F/021-024 and F/026-029: does H-OD, from the wheels' state
     after the give-off, choose "carriage prevented" exactly where the chart writes it?

  python3 scripts/f_overshoot.py
"""

import random
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))


def sub_nocarry(a, b):
    """Cage by cage, no borrow passed: returns (figures, warnings)."""
    out, warn = [], []
    for x, y in zip(a, b):
        out.append((x - y) % 10)
        warn.append(x < y)
    return out, warn


def overshoots(figs, warn):
    """H-OD: some warned cage with only zero, unwarned cages above it, to the top."""
    for i in range(len(figs)):
        if warn[i] and all(figs[j] == 0 and not warn[j] for j in range(i + 1, len(figs))):
            return True
    return False


def digits(n, cages):
    return [int(c) for c in reversed(str(n).rjust(cages, "0"))]


def random_sample(cages=5, trials=200000, seed=1836):
    rng = random.Random(seed)
    bad = []
    for _ in range(trials):
        a = rng.randrange(10 ** cages)
        b = rng.randrange(10 ** cages)
        if rng.random() < 0.3:                  # bias towards equal leading figures and long chains
            b = int(str(a)[:rng.randint(0, len(str(a)))].ljust(len(str(a)), "0") or "0") + rng.randrange(10 ** rng.randint(0, cages - 1))
            b %= 10 ** cages
        f, w = sub_nocarry(digits(a, cages), digits(b, cages))
        if overshoots(f, w) != (a < b):
            bad.append((a, b))
    return trials, bad


# the chart's subtractions: (sheet, band, remainder before, subtrahend aligned, chart says carriage prevented?)
CHART = [
    ("F/021", "1", "09889", "04900", False), ("F/021", "2", "04989", "04900", False),
    ("F/021", "3", "00089", "04900", True), ("F/022", "3", "00890", "04900", True),
    ("F/023", "3", "08900", "04900", False), ("F/024", "1", "04000", "04900", True),
    ("F/026", "2", "040601", "010000", False), ("F/026", "3", "030601", "030000", False),
    ("F/027", "1", "000601", "050000", True), ("F/028", "1", "006010", "041000", True),
    ("F/029", "1", "060100", "040100", False), ("F/029", "2", "020000", "040300", True),
]

if __name__ == "__main__":
    n, bad = random_sample()
    print(f"H-OD against the true comparison, {n} random pairs of five-figure numbers (biased to equal leading "
          f"figures and long chains): {n - len(bad)} agree" + (f"; failures {bad[:5]}" if bad else ""))
    for a, b in [(4000, 4900), (10000, 1), (10000, 10001), (50000, 49999), (0, 0), (99999, 99999), (12345, 12346)]:
        f, w = sub_nocarry(digits(a, 5), digits(b, 5))
        print(f"  {a:05d} − {b:05d}: wheels {''.join(map(str, reversed(f)))}, warnings at cages "
              f"{[i for i, x in enumerate(w) if x]}, H-OD overshoot = {overshoots(f, w)}, true = {a < b}")
    ok = 0
    print("\n| Sheet | Band | Remainder | Subtrahend | Wheels after, no carriage | H-OD: prevent carriage? | Chart |")
    print("|---|---|---|---|---|---|---|")
    for sheet, band, r, s, chart in CHART:
        k = len(r)
        f, w = sub_nocarry(digits(int(r), k), digits(int(s), k))
        h = overshoots(f, w)
        ok += h == chart
        print(f"| {sheet} | {band} | {r} | {s} | {''.join(map(str, reversed(f)))} | {'yes' if h else 'no'} | "
              f"{'Carriage prevented' if chart else 'Carry'}{' ✓' if h == chart else ' ✗'} |")
    print(f"\n{ok} of {len(CHART)} subtractions: H-OD chooses as the chart writes.")
