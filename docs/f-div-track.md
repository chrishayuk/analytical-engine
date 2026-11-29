# Division without table: a reconstruction track (opened 28 November 2026)

Separate from the closed multiplication work (`f-mill-milestone.md`), which
stays as it is: its wheel arithmetic (T1–T6, `f-mill-rules.md`) is reused
here only where the division sheets support it.

## 1. What Babbage wrote about division without table, by date

| Date | Page | Words | Depth |
|---|---|---|---|
| 30 Nov 1835 | Vol II p 14 | "Long Division": "9 teeth for subtr. / 1 for raising wires which put out gear to prepare for complement / 4 for raising gather.g teeth to next cage / 4 gathering up / 2 for feeling on snail to put lifters in gear / 1 for raising lifters" | full resolution |
| 30 Nov 1835 | Vol II p 15 | "In the simplest mode of dividing / step up both to top this takes ½·30−q turns / subtr. ⟨one from other⟩ and register ditto ditto untill a running up when add complement / sum of digits in quotient + 2" | full resolution |
| 5 Dec 1835 | Vol II p 24 | "For simple Division S + 2n turns of Cycle 16" | full resolution (`running-up-designs-1836.md` §1.1) |
| 17 Dec 1835 | Vol II p 36 | division (by table): "Find how many B exceeds A or q−p / Then step down B q−p steps … Continue untill there are q−p+1 figures in the quotient" | overview |
| 31 Dec 1835 | Vol II p 47 | "Division without table / Step up divisor to level with top fig of div.d which is found by digit counting app.s / Subtract and register in Quot.t Ax. / Continue untill a running up occurs when add complement from other Ax. / Step down divisor and proceed as before / Set register for quotient to q−p fig above decimal pt. … Time = 1+(q−p) + sum of digits in Quot.t + 2(q−p+d)" | full resolution |
| 13 Jan 1836 | BAB/F/021–024 | the chart, four sheets (inputs: `sources/notes/F021-F033-inputs.md`; marks: `F021-F033-arrows.md`) | transcribed |

Sources: `sources/notes/next-running-up-1836-1837.md` §3 and
`running-up-designs-1836.md` §1.1.

## 2. What the sheets record (from the blind transcription)

"Figures upon Axis A": 49 throughout (the divisor). "Figures upon Axis B",
band by band, and the quotient cages n, n−1, n−2 (row 3):

| Sheet, band | Axis B (as written) | Quotient n, n−1, n−2 |
|---|---|---|
| F/021 1 | 09889 above; 04989 at row 15 | 0, 0, 0 |
| F/021 2 | 00089 | 0, 0, 1 |
| F/021 3 | 06189 | 0, 0, 2 |
| F/022 1 | 06189 above; 00089 at row 15 | 0, 0, 2 |
| F/022 2 | 00890 | — |
| F/022 3 | 06990 | 0, 2, 0 |
| F/023 1 | 06990 above; 00890 at row 15 | 0, 2, 0 |
| F/023 2 | 08900 | — |
| F/023 3 | 04000 | 2, 0, 0 |
| F/024 1 | 04000 above; 00100 at row 15 | 2, 0, 1 |
| F/024 2 | 04000 | 2, 0, 1 |
| F/024 3 | 40000 | — |

9889 = 49 × 201 + 40: the quotient is 201, the multiplier of F/018, and
the remainder 40. Some written values (06189, 06990) are not yet
explained: they may be the remainder after a subtraction that ran up,
written in some complement, or before the complement is added back.
**That is the first thing to work out, and it must be worked out from the
rules, not fitted to these numbers.** These numbers have been seen (they
are in this file), so no test on them is blind.

## 3. What is documented and what is not

- **Documented (Babbage's words):** subtract and register until a running
  up; then add the complement back from the other axis; step the divisor
  down and repeat; the quotient register set q − p figures above the
  decimal point; the times S + 2n (5 Dec) and 1 + (q−p) + Σ + 2(q−p+d) (31
  Dec).
- **To be reconstructed (hypotheses, each labelled when made):** which
  wheel holds the remainder and which the divisor at each band; how
  "register" turns the quotient cage; how the complement is added back;
  what "running up" is on the wheels (the borrow out of the top cage, as
  in `scripts/c1836.py`); the alignment ("step up divisor to level with
  top fig of div.d") and how many cages; the bolting (E0–E3 of
  `f-engage-rules.md` tested on these sheets: E1 6/6 where scorable).

## 4. Plan

1. Write the rules (wheel transitions for subtract-and-register, running
   up, complement, stepping) from the pages above, and commit them before
   running anything against §2's numbers.
2. Run them tooth by tooth on 9889 ÷ 49; compare band by band with §2 and
   with the band counts (S + 2n; 1 + (q−p) + Σ + 2(q−p+d)), reporting both
   agreement and every mismatch.
3. Only if the rules reproduce the sheets: a controller for division, tests
   on new operands, and a Lean model of the arithmetic.

Not to be done: fitting rules to make the written numbers come out.

## 5. Is 201 a chosen test case? (exploratory, 28 Nov 2026)

The worked examples whose operands are written, as far as read:

| Sheet or page | Date | Operation | Numbers | Digits exercised |
|---|---|---|---|---|
| F/001–002 | about 1835 | multiplication | "Multiply a, b, c, d by 1021" | 1, 0, 2, 1: a zero, a two, ones |
| F/018–019 | 11 Jan 1836 | multiplication without table | 1028 × 201 | multiplier 2, 0, 1 |
| F/021–024 | 13 Jan 1836 | division without table | 9889 ÷ 49 = 201 r 40 | quotient 2, 0, 1 |
| F/026–029 | 15 Jan 1836 | square root | Axis A records 100, 500, 400, 410, 401, 505 …; the "Div axis" 040601, 030601, 000601 … | not decoded here; 401 = 2·200 + 1 would be the trial figure for a root 20_ → 201, **unverified** |
| Vol II p 11 | about 30 Nov 1835 | multiplication worked by hand | 123 × 345, 1.23 × 3.45 | — |
| Vol II p 94 | 22 Mar 1836 | division worked by hand | 514 ÷ 3 | — |

Two of the three operations of January 1836 whose operands are written
turn on the figures 2, 0, 1, which exercise two repetitions, a figure that
gives none (a step with no successful addition or subtraction), and a
single repetition; F/001's 1021 has the same three kinds. Whether Babbage
chose them for that is not said on any page read. A test: decode the
square-root sheets (whether their root is 201 is the obvious prediction,
written here before decoding) and look for operands on F/003–006,
F/013–016 and the later notations.

### 5a. The prediction tested (28 Nov 2026)

`scripts/f_sqrt_check.py` reads F/026–029's words into a sequence of
operations by hand and runs them with the two primitives of division: a
number subtracted or added cage by cage, **with or without carriage**, and
a step up. Starting from **40601** (written "040601" on the Div axis), the
odd numbers are subtracted: 1, 3, then 5 overshoots (carriage prevented,
050601) and is returned; step; 41 overshoots (065010) and is returned;
step; 401 is subtracted (020000); 403 overshoots (080700) and is returned.
**11 of 11** recorded Div-axis values after the starting value agree. One
(F/027 band 3) was transcribed "00b010"; re-read on the image, after the result, at full
resolution it is 006010, the third figure being Babbage's 6 with its tall
stroke.
The root's cages n, n−1, n−2 are recorded at the end as **2, 0, 1**.

So **the prediction holds: the root is 201** (the integer part of √40601 =
201.497…; 40601 = 201² + 200; the sheets end before a decimal figure).
Qualifications: the prediction was written after seeing Axis A's 401 and
the Div-axis values, though not the root cages (which the transcription
already held); the sequence was read from the words by hand after the
numbers were seen; this is not yet a chart-driven run. What it does show
is that square root uses the same primitives as division, including
"carriage prevented" on every overshoot (three: 5, 41, 403) and the return of
the subtrahend, here called "the Divisor".

Three operations of January 1836 — 1028 × 201, 9889 ÷ 49 = 201 r 40, and
√40601 = 201.4… — turn on the same figures 2, 0, 1. Whether chosen for
that is still not said on any page read.
