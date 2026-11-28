# Division without table: rules for F/021–024, before the run

Committed before `scripts/f_div.py` is written or run. **Not blind**: the
numbers the sheets record (`f-div-track.md` §2) were seen before these rules
were written, and the reading in T-D3 was noticed by checking it mentally
against them. What can be tested is whether rules taken from the sheets'
own words reproduce every recorded value, band by band, with the same
wheel arithmetic as multiplication (`f-mill-rules.md`).

Band words are those of the blind transcription
(`sources/notes/F021-F033-arrows.md`), listed per band by
`scripts/f_div.py --words`.

## 1. Reused from multiplication, unchanged

- **T1/T2 give off and receive**: the wheel marked "Zeros" turns back a
  tooth per row until zero; "Figs" and the receiving wheel turn tooth for
  tooth. "Give off and retain" on the divisor's axis (Axis A) keeps the
  divisor on the other wheel, as in F/018.
- **T3 a step**: one cage higher ("Step up").
- **T5/T6 warning and carriage** where "Carry" is written.

## 2. New for division (each from the sheet's words)

- **T-D1 "Suffer Subtraction"** (in Carriage b, ′p′p or ′P): the product
  axis's receiving wheel (Axis B, the dividend and remainder) turns *back*
  one tooth for each tooth the divisor gives off. A backward turn from 0 to
  9 sets a warning (a borrow).
- **T-D2 alignment**: the divisor (49, two figures) subtracts from the
  dividend (9889, four figures) with its top figure level with the
  dividend's top figure: cage *i* of A acts on cage *i* + (q − p) of B,
  q − p = 2, fixed. Source: Vol II p 47 (31 Dec 1835), "Step up divisor to
  level with top fig of div.d"; on these sheets the remainder is stepped
  up instead of the divisor down ("Step up" on Axis B, F/022 b2, F/023 b2).
  The fixed offset is this project's reading.
- **T-D3 "Carriage prevented"**: in a band so marked, warnings are not
  acted on: each cage keeps its own figure, no borrow (or carry) passes to
  the cage above. **"Receive addition of Divisor without carriage"**: the
  same for an addition. Source: the words. Consequence, checked only after
  these rules: a subtraction without carriage, then the addition of the
  same number without carriage, restores the remainder exactly.
- **T-D4 "Carry"** with "Suffer Subtraction": warnings are acted on: each
  warned cage turns the cage above back one tooth (a borrow carried).
- **T-D5 "Step up quotient"**: the quotient wheels (A₂, N.os 3 and 4)
  step one cage higher, as T3.

## 3. Not settled by the words (named, not filled)

- **G1 Quotient registration.** R1 Cir carries "Gears with N.o 3 [or 4] in
  Cage n−2" in some subtraction bands. Which bands add one to the quotient
  is not written band by band. The quotient cages recorded at row 3 (n,
  n−1, n−2) are **targets**, not inputs; the simulator reports what a rule
  "one registered for each subtraction band with Carry" would give, and
  every disagreement.
- **G2 How the machine knows to prevent carriage.** "Carriage prevented"
  stands in the bands where the subtraction overshoots. Whether the running
  up is detected before row 13 (from the top cage during the give-off) or
  the chart was written knowing the result is not said. In 4000 − 4900 the
  top cages give 4 − 4 = 0 and the overshoot appears only through a borrow,
  so detection from the top cage alone would not see it. Reported, not
  resolved.
- **G3 Sign changed.** Written in the overshooting bands; recorded, not
  modelled.
- **G4 The cropped fourth band of each sheet** (the paper ends after row
  1): not run.

## 4. Targets

"Figures upon Axis B" at row 15 (or above row 1) of each band, and the
quotient cages (row 3), from `f-div-track.md` §2.
