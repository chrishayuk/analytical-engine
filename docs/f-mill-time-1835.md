# The controller's band count against Babbage's own times for multiplication without table

28 November 2026. Sources: Vol II p 24 (5 Dec 1835; transcribed at full
resolution in `sources/notes/running-up-designs-1836.md` §1.1) and pp 46–47
(31 Dec 1835; `sources/notes/next-running-up-1836-1837.md` §3). The
controller (`scripts/f_control.py`) and its Lean model
(`formal/Babbage/Mill.lean`, `multiply_correct`) were built, and the band
count p + Σd proved, **before** either passage was read for this question.
This is retrospective corroboration from primary sources read afterwards,
not a blind test.

## 0. Exposure: when each source entered the repository (commit times, 28 Nov 2026)

| Time | Commit | Event |
|---|---|---|
| 11:21 | b527855 | the controller, with its band count |
| 11:42 | 83eef2a | the band count p + Σd checked on 112,000 runs |
| 11:59 | f7479ae | the Lean model, `multiply_correct` (bands = p + ΣM) |
| 13:30 | 350e5dd | Vol II p 24's lower half, with "S + n = time for simple multiplication", **first transcribed**, by a reader working on the running-up question; it was not compared with the controller then (an earlier note, `bolting-plates-sources.md` §3.5, had transcribed only the page's upper half) |
| 19:42 | 765e709 | Vol II pp 46–47 (31 Dec 1835) first read |
| 19:47 | 4969dfc | p 24's formula **recognised and compared** with the controller (this page) |

Both passages entered the repository after the controller and its proof. Two qualifications: p 24's **upper half** (the cycle for multiplication by table) had been transcribed on 27 November (268af30, `bolting-plates-sources.md` §3.5); only its lower half, with the time, came later. And p 46 had been skimmed at preview on 27 November among "pages searched at preview" for other words (`bolting-plates-sources.md`), without being read or transcribed. "Simple Mult" is read as multiplication without table by its contrast with "Compound Mult.n including tabulating"; S and n are read as the multiplier's digit sum and length (p 46: "sum of digits in p", A the lesser, the multiplier). Both are readings.
p 46 was unread until after; p 24's formula sat in the repository for six
hours, transcribed for another purpose, before it was noticed.

## 1. The three counts

| Source | Date | Count for multiplication without table | For 1028 × 201 (n = p = 3, S = Σd = 3) |
|---|---|---|---|
| The controller, proved in Lean | — | **p + Σd** bands (p step bands, one per multiplier figure; Σd addition bands) | 6 |
| F/018–019, the chart | 11 Jan 1836 | 6 bands of 16 rows | 6 |
| Vol II p 24 | 5 Dec 1835 | "S = sum of digits n = number of digits / Simple Mult S + 1 + ⟨n−1⟩ of turns whose Cycle is 16 / S + n = time for simple multiplication" | **6**, in cycles of 16 |
| Vol II p 46 | 31 Dec 1835 | "Time = 1 + p + sum of digits in p + d" (p the multiplier's digits, d decimals) | **7** (d = 0) |

## 2. What follows, and what does not

- **5 December 1835 gives exactly the controller's count, in the chart's
  unit.** "S + n … turns whose Cycle is 16": F/018–019's bands are cycles of
  16 rows, and the chart has S + n = 6 of them. Babbage also writes it as
  "S + 1 + ⟨n−1⟩", the ⟨n−1⟩ interlined. Read against the controller, that
  is one step band for the first figure, which moves the multiplier alone
  (F/018 band 1), n − 1 later step bands, which move product and multiplier
  together (bands 4, 5), and S addition bands. That reading of the split is
  this project's; the page gives only the sum.
- **The extra unit is in the 31 December formula, not in the chart.**
  "1 + p + sum of digits + d" adds one turn to the 5 December count (and d
  steppings down for decimals). Candidates, kept apart:
  - **(a) a preparatory turn**: setting the register feeler, or putting the
    multiplier "on a Register and stepping axis" (p 46's first lines), or
    setting the barrels — two years later Babbage's turn tables put "Set
    Barrels for Division — 1" first (Vol III p 146, Nov 1837); a later
    design, so only suggestive;
  - **(b) the partial rows above band 1 of F/018**, where R2, Axis C Ver and
    ″S1 are bolted before the first step: part of a cycle, not a band;
  - **(c) a difference between the designs of 5 and 31 December.**
  The pages do not settle it. Neither the chart nor the 5 December count
  has the extra turn.
- **Not established:** that Babbage's "turns" of 31 December are the
  chart's bands (5 December says "Cycle is 16", which matches; 31 December
  does not name the cycle), or that his counting was the controller's
  count-down with a running up and a reset. p 46 says the wheel below is
  "gathered up" and the multiplicand added "at each tooth": one addition per
  tooth of the figure, which the controller also does, by another means.

## 3. Division, for the next track

The same page of 5 December gives "simple Division S + 2n turns of Cycle
16" (S presumably the sum of the quotient's digits; the page defines S only as "sum of digits"), and 31 December gives
"Time = 1 + (q − p) + sum of digits in Quot.t + 2(q − p + d)". These are
counts the division sheets F/021–024 can be tested against
(`docs/f-div-track.md`).
