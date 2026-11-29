# Overshoot detection: a computational hypothesis (H-OD)

Generated from `python3 scripts/f_overshoot.py` (28–29 Nov 2026). **A
computational hypothesis, not a reconstruction**; the archive reading on
carriage warning, anticipating carriage and running up is pending.

**H-OD.** After a subtraction done without carriage (rows 1–9), each cage
that passed from 0 to 9 holds a warning, and each cage at 0 would pass a
borrow on. A borrow leaves the top cage exactly when some warned cage has
only unwarned cages at 0 above it, to the top. So whether to carry or to
prevent carriage can be decided in row 13 from the wheels' state alone,
before any borrow is turned (random sampling, not an exhaustive check, below): the pattern an anticipating carriage follows,
with chains of zeros in subtraction where addition has chains of nines.

**What the checks show, and what they do not.** H-OD is equivalent to "the
subtraction overshoots", so its agreement with every chart band below shows
only that the charts are arithmetically consistent and that the decision is
available from local wheel state at the time the charts write it (row 13,
after the give-off). It does not show that Babbage's mill decided this way,
or that his anticipating carriage could read zeros and warnings like this.
The hard case 4000 − 4900 (top cages equal) is decided: the hundreds cage
warns and the cages above it stand at 0.

```
H-OD against the true comparison, 200000 random pairs of five-figure numbers (biased to equal leading figures and long chains): 200000 agree
  04000 − 04900: wheels 00100, warnings at cages [2], H-OD overshoot = True, true = True
  10000 − 00001: wheels 10009, warnings at cages [0], H-OD overshoot = False, true = False
  10000 − 10001: wheels 00009, warnings at cages [0], H-OD overshoot = True, true = True
  50000 − 49999: wheels 11111, warnings at cages [0, 1, 2, 3], H-OD overshoot = False, true = False
  00000 − 00000: wheels 00000, warnings at cages [], H-OD overshoot = False, true = False
  99999 − 99999: wheels 00000, warnings at cages [], H-OD overshoot = False, true = False
  12345 − 12346: wheels 00009, warnings at cages [0], H-OD overshoot = True, true = True

| Sheet | Band | Remainder | Subtrahend | Wheels after, no carriage | H-OD: prevent carriage? | Chart |
|---|---|---|---|---|---|---|
| F/021 | 1 | 09889 | 04900 | 05989 | no | Carry ✓ |
| F/021 | 2 | 04989 | 04900 | 00089 | no | Carry ✓ |
| F/021 | 3 | 00089 | 04900 | 06189 | yes | Carriage prevented ✓ |
| F/022 | 3 | 00890 | 04900 | 06990 | yes | Carriage prevented ✓ |
| F/023 | 3 | 08900 | 04900 | 04000 | no | Carry ✓ |
| F/024 | 1 | 04000 | 04900 | 00100 | yes | Carriage prevented ✓ |
| F/026 | 2 | 040601 | 010000 | 030601 | no | Carry ✓ |
| F/026 | 3 | 030601 | 030000 | 000601 | no | Carry ✓ |
| F/027 | 1 | 000601 | 050000 | 050601 | yes | Carriage prevented ✓ |
| F/028 | 1 | 006010 | 041000 | 065010 | yes | Carriage prevented ✓ |
| F/029 | 1 | 060100 | 040100 | 020000 | no | Carry ✓ |
| F/029 | 2 | 020000 | 040300 | 080700 | yes | Carriage prevented ✓ |

12 of 12 subtractions: H-OD chooses as the chart writes.
```
