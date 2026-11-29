# One control loop for division and square root (a hypothesis)

Generated from `python3 scripts/f_srt.py`. **A computational hypothesis**: its decision rule is H-OD, which the sources of 1834 – early 1836 do not support (`f-overshoot-hypothesis.md`). What it shows: one subtract / test / carry-or-restore loop generates every band of F/021–024 and of F/026–029, the operations differing only in the subtrahend (the divisor; an odd-number wheel D) and in how it advances (the divisor fixed while the remainder steps up; the root's subtrahend coming down a cage as the remainder steps up). The number of figures and the first alignment are supplied.

**Proved, conditional on H-OD** (`formal/Babbage/SRT.lean`, 29 Nov 2026; no
`sorry`, standard axioms only). The controller is formalised as its actual
band loop, with the overshoot decision a parameter `od`; the main theorems
assume `od = Overshoot.overshoot` (H-OD) and carry `_HOD` in their names:

- `success_path` / `overshoot_path`: with no overshoot the borrows give
  exactly R − S·10^off; the overshoot happens exactly when R < S·10^off, and
  the restore returns R cage by cage (and, at tooth level, the subtrahend to
  its wheel). `subRows_eq_subFig_off` extends the DivNoCarry–Overshoot link
  to any offset; `warnings_from_teeth` derives the warnings from tooth turns.
- `figure_terminates_HOD`: under valid alignment each figure ends after at
  most ten subtractions, is the quotient R / (S·10^off) and at most 9, the
  remainder is R mod (S·10^off), and a divisor is unchanged; `bumpD_spec`,
  `nextD_spec` for the square root's odd-number wheel.
- `divide_correct_HOD`: with d > 0, a < d·10^m and enough cages, the figures
  read as a / d and the remainder stands as (a mod d)·10^(m−1).
- `sqrt_correct_HOD`: with x < 100^m and 2m + 1 ≤ n, the figures read as the
  integer square root and the remainder stands as (x − root²)·10^(m−1). The
  identity used: at each figure (D − 1)/2 is the root so far including the
  figure being counted (41 at root 2: (41 − 1)/2 = 20), and each success
  subtracts (2u + 1)·10^off.
- `ex_div_9889`, `ex_sqrt_40601`: the chart cases, by computation.

Not proved: H-OD itself (the mechanism that reads warnings and zeros); the
band labels; the refusals the theorems' hypotheses rule out; the order of
cages within a row; and the number of figures and first alignment, which
are supplied.

**Audit (29 Nov 2026).** The first run of this controller had two errors of
mine, both fixed before the result above: the random checker compared the
remainder without undoing the steps' scaling (all but 421 of 3000 failed),
and the square root's subtrahend was not moved down a cage at each new
figure (7 of 11 chart bands). Since then: figures that would leave the
wheels, a zero divisor and a result figure above 9 are refused rather than
dropped; the checker requires the scaled remainder to be exact (nothing
below the scale); the chart comparison reports the sequence length; and
boundary cases are run separately (below). Second pass (29 Nov): the
counting wheel refuses to run over its top or below zero; an operand that is
negative or wider than the wheels is refused. Operations here are cage by
cage, not tooth by tooth: tooth-level behaviour of the same primitives is in
`scripts/f_div.py`, `f_control.py` and `formal/Babbage/DivNoCarry.lean`.

```
Division, 9889 ÷ 49 (F/021–024): three figures, first subtrahend at cage 2
  subtract 4900                                04989  chart 04989 ✓
  subtract 4900                                00089  chart 00089 ✓
  subtract 4900, carriage prevented            06189  chart 06189 ✓
  return the subtrahend, without carriage      00089  chart 00089 ✓
  step up                                      00890  chart 00890 ✓
  subtract 4900, carriage prevented            06990  chart 06990 ✓
  return the subtrahend, without carriage      00890  chart 00890 ✓
  step up                                      08900  chart 08900 ✓
  subtract 4900                                04000  chart 04000 ✓
  subtract 4900, carriage prevented            00100  chart 00100 ✓
  return the subtrahend, without carriage      04000  chart 04000 ✓
  bands 11 (chart 11), quotient [2, 0, 1], remainder 04000; agree with the chart 11 of 11

Square root of 40601 (F/026–029): three figures, first subtrahend at cage 4
  subtract 10000                               030601  chart 030601 ✓
  subtract 30000                               000601  chart 000601 ✓
  subtract 50000, carriage prevented           050601  chart 050601 ✓
  return the subtrahend, without carriage      000601  chart 000601 ✓
  step up                                      006010  chart 006010 ✓
  subtract 41000, carriage prevented           065010  chart 065010 ✓
  return the subtrahend, without carriage      006010  chart 006010 ✓
  step up                                      060100  chart 060100 ✓
  subtract 40100                               020000  chart 020000 ✓
  subtract 40300, carriage prevented           080700  chart 080700 ✓
  return the subtrahend, without carriage      020000  chart 020000 ✓
  bands 11 (chart 11), root [2, 0, 1], remainder 020000; agree with the chart 11 of 11

Boundaries (each must be refused or exact):
  divisor zero: refused (division by zero: the subtraction would never overshoot)
  dividend wider than the wheels: refused (123456 does not fit 5 cages)
  alignment too low (a figure > 9): refused (result figure 1 would exceed 9: the alignment supplied is too low)
  step out of the top: refused (stepping up would carry the figure 2 out of the top cage)
  subtrahend above the top: refused (subtrahend figure 9 at cage 5 is above the top cage 4)
  divisor wider than the wheels: refused (123456 does not fit 5 cages)
  negative operand: refused (-5 is not a whole number written in figures)
  counting wheel over its top: refused (the counting wheel ran over its top cage)
  counting wheel below zero: refused (the counting wheel was turned back below zero)
  0 ÷ 7: 0 r 0
  6 ÷ 7: 0 r 6
  7 ÷ 7: 1 r 0
  99 ÷ 1: 99 r 0
  1000 ÷ 999: 1 r 1
  √0: 0 r 0
  √1: 1 r 0
  √4: 2 r 0
  √99: 9 r 18
  √100: 10 r 0
  √99999999: 9999 r 19998

Random operands (seed 1836), checked afterwards by host arithmetic: 3000 of 3000 correct
```
