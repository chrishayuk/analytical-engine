"""Write docs/data/f-compare.json: runs of scripts/f_compare.py, for the site's port to be checked against.

Every way of stopping a figure (feel with ties subtracting, feel strict, restore, prevent), on the
chart cases, boundary cases, F/007's root and a seeded random sample. Each run records the result
figures, the remainder wheels, every state written (words and wheels) and the counts.

    python3 scripts/f_compare_fixture.py
"""

import json
import random
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
from f_compare import run, setup, show, KEYS  # noqa: E402

WAYS = [("feel", "subtract"), ("feel", "advance"), ("restore", "subtract"), ("prevent", "subtract")]


def record(op, a, d, kw):
    out = []
    for way, ties in WAYS:
        res, R, states, c = run(op, a, d, way=way, ties=ties, **kw)
        out.append({"op": op, "a": str(a), "d": None if d is None else str(d), **kw, "way": way, "ties": ties,
                    "result": res, "remainder": show(R), "states": [list(s) for s in states],
                    "counts": {k: c.get(k, 0) for k in KEYS}})
    return out


cases = [("div", 9889, 49, dict(figures=3, offset=2, cages=5)),
         ("sqrt", 40601, None, dict(figures=3, offset=4, cages=6))]
for op, a, d in [("div", 7, 7), ("div", 0, 7), ("div", 98, 49), ("div", 4900, 49), ("div", 1012345, 99),
                 ("div", 99, 1), ("sqrt", 999998000001, None), ("sqrt", 0, None), ("sqrt", 1, None),
                 ("sqrt", 99, None), ("sqrt", 100, None)]:
    cases.append((op, a, d, setup(op, a, d)))
rng = random.Random(1836)
for _ in range(60):
    if rng.random() < 0.5:
        d = rng.randint(1, 999)
        a = d * rng.randint(0, 9999) + rng.randint(0, d - 1)
        cases.append(("div", a, d, setup("div", a, d)))
    else:
        a = rng.randint(0, 10 ** rng.randint(1, 8))
        cases.append(("sqrt", a, None, setup("sqrt", a)))

runs = [r for op, a, d, kw in cases for r in record(op, a, d, kw)]
path = Path(__file__).resolve().parent.parent / "docs/data/f-compare.json"
path.write_text(json.dumps({"source": "scripts/f_compare.py", "runs": runs}, indent=1) + "\n")
print(f"{len(runs)} runs written to {path.relative_to(path.parent.parent.parent)}")
