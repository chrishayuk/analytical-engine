"""Division without table, F/021-024 (13 January 1836), run tooth by tooth from the
chart's words. Rules: docs/f-div-rules.md (committed first, 94822cb).

Not blind: the recorded numbers were seen before the rules were written.

The chart's bands are read from the blind transcription
(sources/notes/F021-F033-arrows.md). Each band's words decide what the
wheels do; the numbers it records are only compared afterwards. The only
operation on a figure is one wheel turned one tooth.

  python3 scripts/f_div.py             run, band by band, against the record
  python3 scripts/f_div.py --words     the words of each band
  python3 scripts/f_div.py --md OUT    write the result document
"""

import re
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
from score_heldout2 import observations  # noqa: E402

SHEETS = ["F/021", "F/022", "F/023", "F/024"]
CAGES_B = 5          # the remainder is written to five places ("09889")
QCAGES = 5           # quotient cages: n-2, n-1, n headed on the chart (indices 0-2), two more above, unheaded (assumed)
DIVIDEND, DIVISOR = "9889", "49"
OFFSET = len(DIVIDEND) - len(DIVISOR)   # T-D2: q - p


def words(o, sheet, band):
    """Every quoted word of a band, by column, and the recorded numbers."""
    w, rec = {}, {}
    for (s, b, c), v in o.items():
        if s != sheet or b != band:
            continue
        t = v[3] or ""
        qs = re.findall(r'"([^"]+)"', t)
        w[c] = [q for q in qs if not re.fullmatch(r"[0-9 ]+", q)]
        nums = [q for q in qs if re.fullmatch(r"[0-9]+", q)]
        if c == "Figures upon Axis B" and nums:
            m = re.search(r'row 15 "(\d+)"', t)
            rec["B"] = m.group(1) if m else nums[-1] if len(nums) == 1 else nums[0]
            above = re.search(r'"(\d{5})"[^"]*above row 1', t) or re.search(r'^"(\d{5})" and', t)
            if above:
                rec["B above"] = above.group(1)
        if c in ("n", "n−1", "n−2") and nums:
            rec[c] = nums[0]
    return w, rec


def has(w, phrase):
    """A phrase in a band's words, ignoring spaces and the line breaks the transcription keeps
    ("Carri / age / prevent / ed" is "Carriage prevented")."""
    squash = lambda t: re.sub(r"[\s/]+", "", t.lower())
    return any(squash(phrase) in squash(" ".join(xs)) for xs in w.values())


class Mill:
    def __init__(self):
        self.B = [int(f) for f in reversed(DIVIDEND.rjust(CAGES_B, "0"))]
        self.A = {1: [int(f) for f in reversed(DIVISOR)], 2: [0] * len(DIVISOR)}   # divisor, N.o 1 and N.o 2
        self.Q = [0] * QCAGES                     # index 0 = cage n-2 (lowest), 2 = cage n
        self.turns = 0
        self.out = []                             # figures stepped out of a top cage: (wheel, figure)

    def turn(self, wheel, cage, by):
        self.turns += 1
        old = wheel[cage]
        wheel[cage] = (old + by) % 10
        return (by < 0 and old == 0) or (by > 0 and old == 9)

    def give(self, sign, carriage):
        """T1/T2 with T-D1: the divisor gives off (and is retained), each tooth turning
        cage i + OFFSET of the remainder back (subtract) or on (add). Warnings acted on only
        with carriage (T-D3, T-D4). Returns whether a borrow left the top cage (running up)."""
        warn = set()
        g = 1 if any(self.A[1]) else 2              # the divisor's wheel that holds it gives off ("Zeros")
        self.last_giver = g
        G, R = self.A[g], self.A[3 - g]             # the other retains it ("Figs"): "Give off and retain"
        for _row in range(9):
            for i in range(len(G)):
                if G[i] == 0:
                    continue
                self.turn(G, i, -1)
                self.turn(R, i, +1)
                j = i + OFFSET
                if self.turn(self.B, j, sign):
                    warn.add(j)
        ran = False
        if carriage:
            while warn:
                nxt = set()
                for j in sorted(warn):
                    if j + 1 >= CAGES_B:
                        ran = True
                    elif self.turn(self.B, j + 1, sign):
                        nxt.add(j + 1)
                warn = nxt
        else:
            ran = None                             # not known from carriage: it was prevented
        return ran

    def step(self, wheel, name):
        """T3: one cage higher, tooth by tooth onto a fresh wheel; a top figure leaves and is recorded."""
        new = [0] * len(wheel)
        for c in range(len(wheel)):
            if c + 1 >= len(new) and wheel[c]:
                self.out.append((name, wheel[c]))
            while wheel[c]:
                self.turn(wheel, c, -1)
                if c + 1 < len(new):
                    self.turn(new, c + 1, +1)
        wheel[:] = new

    def value(self, wheel):
        return "".join(map(str, reversed(wheel)))


def run():
    o = observations()
    m = Mill()
    out = []
    for sheet in SHEETS:
        for band in "123":
            w, rec = words(o, sheet, band)
            before = m.value(m.B)
            did = []
            if has(w, "Suffer Subtraction"):
                carriage = not has(w, "Carriage prevented")
                ran = m.give(-1, carriage)
                did.append("subtract" + ("" if carriage else ", carriage prevented"))
                if carriage and not ran:
                    m.turn(m.Q, 0, +1)             # G1, stated rule: one registered per subtraction with carriage
                    did.append("register 1 in cage n−2 (G1 rule)")
            elif has(w, "addition of Divisor") or has(w, "addition of divisor"):
                carriage = not (has(w, "without carriage") or has(w, "Carriage prevented"))
                m.give(+1, carriage)
                did.append("add the divisor" + ("" if carriage else " without carriage"))
            if has(w, "Step up"):
                m.step(m.B, "remainder")
                did.append("step up the remainder")
            if has(w, "Step up quotient"):
                m.step(m.Q, "quotient")
                did.append("step up the quotient")
            zeros = [k for k, c in ((1, "Figure wh. N.º 1"), (2, "Figure wh. N.º 2")) if "Zeros" in w.get(c, [])]
            giver_check = (getattr(m, "last_giver", None), zeros[0] if len(zeros) == 1 else None) if (
                has(w, "Suffer Subtraction") or has(w, "addition of Divisor")) else None
            m.last_giver = None
            got_B = m.value(m.B)
            q = m.value(m.Q)[-3:]                  # the three headed cages n, n-1, n-2
            out.append({"sheet": sheet, "band": band, "did": did, "before": before, "B": got_B,
                        "rec_B": rec.get("B"), "Q": q,
                        "rec_Q": "".join(rec.get(c, "?") for c in ("n", "n−1", "n−2")),
                        "words": w, "giver": giver_check})
    return out, m.turns, m


def report(rows, turns):
    L = ["# Division without table, F/021–024: the run", "",
         "Generated by `python3 scripts/f_div.py --md docs/f-div-f021.md` under "
         "[`f-div-rules.md`](f-div-rules.md) (committed first, 94822cb). **Not blind**: the recorded "
         "numbers were seen before the rules were written.", "",
         f"9889 ÷ 49, {turns} single tooth turns. Each band's words choose what the wheels do; the "
         "recorded numbers are compared afterwards.", "",
         "| Sheet | Band | What the words order | Remainder before | After (run) | Recorded | Quotient n, n−1, n−2 (run) | Recorded at the next band's row 3 |",
         "|---|---|---|---|---|---|---|---|"]
    ok_b = n_b = 0
    for k, r in enumerate(rows):
        nxt = rows[k + 1]["rec_Q"] if k + 1 < len(rows) else "—"
        rb = r["rec_B"]
        mark = ""
        if rb:
            n_b += 1
            hit = rb.lstrip("0") == r["B"].lstrip("0") or rb == r["B"]
            ok_b += hit
            mark = " ✓" if hit else " **✗**"
        L.append(f"| {r['sheet']} | {r['band']} | {'; '.join(r['did']) or '—'} | {r['before']} | {r['B']}{mark} | "
                 f"{rb or '—'} | {', '.join(r['Q'][::-1][::-1])} | {', '.join(nxt) if nxt != '—' else '—'} |")
    qok = qn = 0
    for k, r in enumerate(rows[:-1]):
        nxt = rows[k + 1]["rec_Q"]
        if "?" not in nxt:
            qn += 1
            qok += nxt == r["Q"]
    kinds = {"sub": sum("subtract" in " ".join(r["did"]) for r in rows),
             "over": sum("carriage prevented" in " ".join(r["did"]) for r in rows),
             "add": sum("add the divisor" in " ".join(r["did"]) for r in rows),
             "step": sum("step up the remainder" in " ".join(r["did"]) for r in rows)}
    gc = [r["giver"] for r in rows if r["giver"]]
    gok = sum(a == b for a, b in gc if b)
    L += ["", f"**The divisor's giving wheel**, taken from the wheels' state (the one holding the divisor gives off, the "
          f"other retains), against the wheel the chart marks \"Zeros\": {gok} of {sum(1 for _, b in gc if b)} bands agree.",
          "", f"**Remainders: {ok_b} of {n_b} recorded values reproduced. Quotient cages: {qok} of {qn} recorded "
          "states reproduced** under rule G1 as stated before the run (one registered in cage n−2 for each "
          "subtraction with carriage).", "",
          "## What made 06189 and 06990", "",
          "The bands where the subtraction overshoots are marked \"Carriage prevented\", and the next band "
          "\"Receive addition of Divisor without carriage\". With no borrow or carry passed between cages "
          "(T-D3), each cage keeps its own figure: 0089 − 4900 gives the cages 0−4, 0−9, 8−0, 9−0, that is "
          "6, 1, 8, 9 (06189); adding 4900 back the same way restores 0089. 0890 − 4900 gives 06990, and "
          "4000 − 4900 gives 00100. The rule comes from the sheets' words; it was checked against the numbers "
          "only after it was written down, but the numbers had been seen.", "",
          "## Not settled", "",
          "- **G2: how the machine knows to prevent carriage.** The simulator does not decide it: it reads "
          "\"Carriage prevented\" from the chart. In 4000 − 4900 the top cages give 4 − 4 = 0, and the "
          "overshoot shows only through a borrow from the cage below, so a test of the top cage alone during "
          "the give-off would not find it. Babbage's own words (Vol II p 47) are \"Continue untill a running "
          "up occurs\". An autonomous division would need this decision made by the wheels; it is not made "
          "here.",
          "- **G1** is a rule stated before the run, not read band by band from the chart; it agrees with every "
          "recorded quotient state.",
          "- **The last band** steps the quotient up a cage; with only the three headed cages (n, n−1, n−2) "
          "the 2 leaves the top. Nothing is recorded there. The quotient register may have more cages than "
          "are headed.",
          "", "## The band count against Babbage's times", "",
          f"The chart runs {len(rows)} bands for a quotient of three figures summing to 3 (S = 3, n = 3, q − p "
          f"= 2, d = 0): {kinds['sub']} subtractions ({kinds['over']} of them overshooting), {kinds['add']} "
          f"restoring additions, {kinds['step']} steps.", "",
          "- 5 Dec 1835 (Vol II p 24), \"simple Division S + 2n turns of Cycle 16\": 3 + 6 = 9.",
          "- 31 Dec 1835 (p 47), \"1 + (q − p) + sum of digits in Quot.t + 2(q − p + d)\": 1 + 2 + 3 + 4 = 10.",
          f"- The chart: {len(rows)}.", "",
          "**They do not agree**, unlike multiplication. One reading, not adopted: S + 2n counts the "
          "successful subtractions and two turns per quotient figure (the overshoot and its restoring "
          "addition), with the steps done in the same turns as the restoring additions; the chart gives each "
          "step a band of its own (12 = S + 3n). That reading is fitted to the count and is only a lead.", ""]
    return "\n".join(L), ok_b, n_b


if __name__ == "__main__":
    if "--words" in sys.argv:
        o = observations()
        for s in SHEETS:
            for b in "123":
                w, rec = words(o, s, b)
                print(s, b, {k: v for k, v in w.items() if v}, rec)
        sys.exit()
    rows, turns, m = run()
    text, ok, n = report(rows, turns)
    text += (f"\n## Final state (not scored)\n\nQuotient register, all {QCAGES} cages (two above the headed n, n−1, n−2 "
             f"assumed): {m.value(m.Q)}; the last band steps it a cage up, so 201 stands as {m.value(m.Q).lstrip('0') or '0'} "
             f"(201 × 10, ready for a decimal figure). Remainder: {m.value(m.B)}. Divisor retained: "
             f"{m.value(m.A[1]) if any(m.A[1]) else m.value(m.A[2])} on N.o {1 if any(m.A[1]) else 2}, the other wheel at zero. "
             f"Figures stepped out of a top cage: {m.out or 'none'}. Tooth turns counted: every turn of the divisor's giving and "
             "retaining wheels, the remainder, the quotient, and stepping.\n")
    if "--md" in sys.argv:
        Path(sys.argv[sys.argv.index("--md") + 1]).write_text(text)
    print(text)
