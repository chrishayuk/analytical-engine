"""Three ways to stop a repeated subtraction, run side by side on the same wheels.

A COMPUTATIONAL COMPARISON, NOT A RECONSTRUCTION AND NOT A HISTORY. Division and
square root by repeated subtraction must stop each figure when the subtrahend no
longer goes. The sources of 1834 - early 1836 describe or imply three ways:

  feel     Nov-Dec 1834 (Vol XIII history image 91, written from May 1836): "feelers
           should try the 1st fig. both of Div.r and dividend if the former were smallest
           subtract and proceed as before if the latter advance one fig to the right ...
           If the 1st fig of each are equal feel the 2nd and so on untill an inequality
           take place". Compare first, figure by figure from the top; subtract (with
           carriage) only when the subtrahend is not larger.
  restore  late 1835 (Vol II p 15, 30 Nov 1835; p 47, 31 Dec 1835; p 94, 22 Mar 1836):
           subtract with carriage; the overshoot is learned from the running up (a borrow
           leaving the top cage); add the subtrahend back, with carriage.
  prevent  the January 1836 charts (F/021-024, F/026-029): subtract without carriage;
           where the subtraction overshoots, carriage is prevented and the subtrahend is
           returned without carriage. The decision is made here by H-OD
           (scripts/f_overshoot.py), which is this project's hypothesis, not a mechanism
           found in the sources; this file is scripts/f_srt.py's loop, counted.

What is this project's, not Babbage's, in `feel`: the alignment of the "1st fig."
(here: the highest cage holding a nonzero figure of either number; the reads are
counted from there down); what happens when every figure is equal. The quoted passage
says "if the former were smallest subtract"; read strictly, equal numbers would not
be subtracted and 7 / 7 would give 0 remainder 7. Two variants are run: `ties=subtract`
(numbers equal: subtract; needed for a correct quotient) and `ties=advance` (the strict
reading). Neither is claimed as Babbage's.

What the counts are: events of this model, cage by cage, not times. Teeth are counted as
in f_div.py: a subtraction or addition of a figure f turns its cage f teeth; a borrow or
carry turns one cage one tooth. A feeler read is one cage of each number felt. No
conversion of reads, teeth or bands into time is attempted: the sources give no timing
for feelers. Nothing here says why Babbage moved from one approach to another.

  python3 scripts/f_compare.py          the chart cases, the counts, the checks
"""

import math
import random
import sys
from collections import Counter
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
from f_overshoot import sub_nocarry, overshoots  # noqa: E402
from f_srt import Capacity, figs, show, place, step_up, wheel_inc, wheel_dec  # noqa: E402
from f_srt import CHART_DIV, CHART_SQRT  # noqa: E402


# --- primitives, counted -------------------------------------------------------------

def sub_carry(R, S, c):
    """Subtract S from R with carriage. Returns the wheels and whether a borrow left the top
    (the running up). Counts teeth and borrows."""
    after, warn = sub_nocarry(R, S)
    c["teeth"] += sum(S)
    w = list(after)
    pending = [i for i, x in enumerate(warn) if x]
    ran_up = False
    while pending:
        nxt = []
        for i in pending:
            if i + 1 < len(w):
                old = w[i + 1]
                w[i + 1] = (old - 1) % 10
                c["carriage"] += 1
                if old == 0:
                    nxt.append(i + 1)
            else:
                ran_up = True
        pending = nxt
    return w, ran_up


def add_carry(R, S, c):
    """Add S to R with carriage; a carry out of the top is lost (it cancels the borrow that left)."""
    w = [(a + b) % 10 for a, b in zip(R, S)]
    c["teeth"] += sum(S)
    pending = [i for i, (a, b) in enumerate(zip(R, S)) if a + b >= 10]
    while pending:
        nxt = []
        for i in pending:
            if i + 1 < len(w):
                old = w[i + 1]
                w[i + 1] = (old + 1) % 10
                c["carriage"] += 1
                if old == 9:
                    nxt.append(i + 1)
        pending = nxt
    return w


def feel(R, S, c):
    """Compare R and S figure by figure from the highest cage holding a nonzero figure of
    either, down, until an inequality. Returns '<', '=' or '>' (R against S)."""
    top = max([i for i, x in enumerate(R) if x] + [i for i, x in enumerate(S) if x] + [0])
    for i in range(top, -1, -1):
        c["feels"] += 1
        if R[i] != S[i]:
            return "<" if R[i] < S[i] else ">"
    return "="


# --- one loop, three ways of stopping a figure ----------------------------------------

def run(op, start, divisor=None, figures=None, offset=None, cages=6, way="prevent", ties="subtract"):
    """As f_srt.run, with the stopping rule `way`. Returns result figures, the remainder wheels,
    the states written (one per operation on the figure wheels) and the counts."""
    if op == "div" and int(divisor) == 0:
        raise ValueError("division by zero")
    if len(str(start)) > cages:
        raise Capacity(f"{start} does not fit {cages} cages")
    R = figs(start, cages)
    D = figs(divisor, cages) if op == "div" else figs(1, cages)
    c = Counter()
    states, result, off = [], [], offset
    for k in range(figures):
        digit = 0
        while True:
            sub = place(D, off, cages)
            c["tries"] += 1
            if way == "feel":
                rel = feel(R, sub, c)
                go = rel == ">" or (rel == "=" and ties == "subtract")
                if not go:
                    break
                R, ran_up = sub_carry(R, sub, c)
                assert not ran_up
                c["subtractions"] += 1
                states.append(("subtract " + show(sub).lstrip("0"), show(R)))
            elif way == "restore":
                trial, ran_up = sub_carry(R, sub, c)
                c["subtractions"] += 1
                if ran_up:
                    c["overshoots"] += 1
                    states.append(("subtract " + show(sub).lstrip("0") + ", runs up", show(trial)))
                    R = add_carry(trial, sub, c)
                    c["restores"] += 1
                    states.append(("add the subtrahend back, with carriage", show(R)))
                    break
                R = trial
                states.append(("subtract " + show(sub).lstrip("0"), show(R)))
            elif way == "prevent":
                after, warn = sub_nocarry(R, sub)
                c["teeth"] += sum(sub)
                c["subtractions"] += 1
                c["decisions"] += 1
                if overshoots(after, warn):
                    c["overshoots"] += 1
                    states.append(("subtract " + show(sub).lstrip("0") + ", carriage prevented", show(after)))
                    R = [(a + b) % 10 for a, b in zip(after, sub)]
                    c["teeth"] += sum(sub)
                    c["restores"] += 1
                    states.append(("return the subtrahend, without carriage", show(R)))
                    break
                # carry the borrows (row 13)
                w = list(after)
                pending = [i for i, x in enumerate(warn) if x]
                while pending:
                    nxt = []
                    for i in pending:
                        if i + 1 < len(w):
                            old = w[i + 1]
                            w[i + 1] = (old - 1) % 10
                            c["carriage"] += 1
                            if old == 0:
                                nxt.append(i + 1)
                    pending = nxt
                R = w
                states.append(("subtract " + show(sub).lstrip("0"), show(R)))
            else:
                raise ValueError(way)
            digit += 1
            if digit > 9:
                raise Capacity(f"result figure {k + 1} would exceed 9")
            if op == "sqrt":
                D = wheel_inc(D, 2)
        result.append(digit)
        if k < figures - 1:
            R = step_up(R)
            c["steps"] += 1
            if op == "sqrt":
                D = wheel_inc(step_up(wheel_dec(D)), 1)
                off -= 1
            states.append(("step up", show(R)))
    c["operations"] = len(states)
    return result, R, states, c


def setup(op, a, d=None):
    if op == "div":
        p, qq = len(str(d)), len(str(a))
        figures = max(qq - p + 1, 1)
        return dict(figures=figures, offset=figures - 1, cages=qq + 2)
    pairs = (len(str(a)) + 1) // 2
    return dict(figures=pairs, offset=2 * (pairs - 1), cages=2 * pairs + 3)


def answer(op, res, R, figures):
    q = int("".join(map(str, res)))
    rem, lost = divmod(int(show(R)), 10 ** (figures - 1))
    return q, rem, lost


def correct(op, a, d, q, rem, lost):
    if op == "div":
        return (q, rem, lost) == (a // d, a % d, 0)
    return (q, rem, lost) == (math.isqrt(a), a - math.isqrt(a) ** 2, 0)


def subsequence_hits(states, chart):
    """How many of the chart's states appear, in order, among the model's."""
    vals, j, hits = [s[1] for s in states], 0, 0
    for want in chart:
        k = j
        while k < len(vals) and vals[k] != want:
            k += 1
        if k < len(vals):          # found: consume up to it; a miss consumes nothing
            hits += 1
            j = k + 1
    return hits


WAYS = [("feel", "subtract"), ("restore", None), ("prevent", None)]
KEYS = ["tries", "operations", "subtractions", "overshoots", "restores", "steps", "feels", "decisions", "teeth", "carriage"]


def table(rows):
    head = "| Case | Way | " + " | ".join(KEYS) + " |"
    out = [head, "|" + "---|" * (len(KEYS) + 2)]
    for case, way, c in rows:
        out.append(f"| {case} | {way} | " + " | ".join(str(c.get(k, 0)) for k in KEYS) + " |")
    return "\n".join(out)


if __name__ == "__main__":
    cases = [("9889 ÷ 49 (F/021–024)", "div", 9889, 49, dict(figures=3, offset=2, cages=5), CHART_DIV),
             ("√40601 (F/026–029)", "sqrt", 40601, None, dict(figures=3, offset=4, cages=6), CHART_SQRT)]
    rows = []
    for name, op, a, d, kw, chart in cases:
        print(f"{name}")
        for way, ties in WAYS:
            res, R, states, c = run(op, a, d, way=way, ties=ties or "subtract", **kw)
            q, rem, lost = answer(op, res, R, kw["figures"])
            exact = "exact" if not lost else "NOT EXACT"
            same = sum(x == y for x, y in zip([s[1] for s in states], chart))
            print(f"  {way}: result {res}, remainder {rem} ({exact}); {len(states)} states written"
                  f" (chart {len(chart)}); position by position {same} of {len(chart)};"
                  f" chart states found in order {subsequence_hits(states, chart)} of {len(chart)}")
            for what, val in states:
                mark = "" if val in chart else "   (not on the chart)"
                print(f"      {what:<44} {val}{mark}")
            rows.append((name, way, c))
        print()

    print("Counts on the chart cases (events of this model; not times):\n")
    print(table(rows))

    # the largest and smallest cases: the root 999999 of F/007's pasted working; 201's mixture
    print("\nOther cases (F/007's pasted working: root 999999 of 999998000001, inferred):\n")
    rows = []
    for name, op, a, d in [("√999998000001", "sqrt", 999998000001, None),
                           ("1012345 ÷ 99 (Vol II p 20)", "div", 1012345, 99),
                           ("7 ÷ 7", "div", 7, 7)]:
        kw = setup(op, a, d)
        for way, ties in WAYS:
            res, R, states, c = run(op, a, d, way=way, ties=ties or "subtract", **kw)
            q, rem, lost = answer(op, res, R, kw["figures"])
            assert correct(op, a, d, q, rem, lost), (name, way)
            rows.append((name, way, c))
    print(table(rows))

    print("\nThe strict reading of 'if the former were smallest subtract' (ties advance):")
    for a, d in [(7, 7), (9889, 49), (98, 49), (4900, 49)]:
        kw = setup("div", a, d)
        res, R, _, _ = run("div", a, d, way="feel", ties="advance", **kw)
        q, rem, lost = answer("div", res, R, kw["figures"])
        ok = correct("div", a, d, q, rem, lost)
        print(f"  {a} ÷ {d}: {q} r {rem}{'' if ok else '   WRONG (true ' + str(a // d) + ' r ' + str(a % d) + ')'}")

    # random operands: all three correct; mean counts per operation
    rng = random.Random(1834)
    n, bad, sums, strict_wrong = 3000, [], {w: Counter() for w, _ in WAYS}, 0
    for _ in range(n):
        if rng.random() < 0.5:
            d = rng.randint(1, 999)
            a = d * rng.randint(0, 9999) + rng.randint(0, d - 1)
            op = "div"
        else:
            a, d, op = rng.randint(0, 10 ** rng.randint(1, 8)), None, "sqrt"
        kw = setup(op, a, d)
        for way, ties in WAYS:
            res, R, _, c = run(op, a, d, way=way, ties=ties or "subtract", **kw)
            q, rem, lost = answer(op, res, R, kw["figures"])
            if not correct(op, a, d, q, rem, lost):
                bad.append((way, op, a, d))
            sums[way] += c
        res, R, _, _ = run(op, a, d, way="feel", ties="advance", **kw)
        q, rem, lost = answer(op, res, R, kw["figures"])
        strict_wrong += not correct(op, a, d, q, rem, lost)
    print(f"\nRandom operands (seed 1834), checked afterwards by host arithmetic: {3 * n - len(bad)} of {3 * n}"
          f" runs correct (three ways × {n}){'; failures ' + str(bad[:3]) if bad else ''}")
    print(f"  the strict feeler reading (ties advance): wrong on {strict_wrong} of {n}")
    print("\nMean counts per operation over the random operands:\n")
    print("| Way | " + " | ".join(KEYS) + " |")
    print("|" + "---|" * (len(KEYS) + 1))
    for way, _ in WAYS:
        print(f"| {way} | " + " | ".join(f"{sums[way][k] / n:.2f}" for k in KEYS) + " |")
