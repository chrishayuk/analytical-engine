# One control loop for division and square root (a hypothesis)

Generated from `python3 scripts/f_srt.py`. **A computational hypothesis**: its decision rule is H-OD, which the sources of 1834 – early 1836 do not support (`f-overshoot-hypothesis.md`). What it shows: one subtract / test / carry-or-restore loop generates every band of F/021–024 and of F/026–029, the operations differing only in the subtrahend (the divisor; an odd-number wheel D) and in how it advances (the divisor fixed while the remainder steps up; the root's subtrahend coming down a cage as the remainder steps up). The number of figures and the first alignment are supplied.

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
  bands 11 (chart: 11 after the first band's start), quotient [2, 0, 1], remainder 04000; agree with the chart 11 of 11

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
  bands 11, root [2, 0, 1], remainder 020000; agree with the chart 11 of 11

Random operands (seed 1836), checked afterwards by host arithmetic: 3000 of 3000 correct
```
