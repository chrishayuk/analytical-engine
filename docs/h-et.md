# H-ET: were the January 1836 charts expected traces, written to specify machinery? (opened 29 Nov 2026)

A historical question, separate from H-OD (`f-overshoot-hypothesis.md`) and
H-201 (`h-201.md`). Nothing here is assumed by any simulator.

## 1. The puzzle

- The charts of division and square root (F/021–024, 13 Jan 1836; F/026–029,
  15 Jan 1836) write **"Carriage prevented"** in exactly the subtractions that
  overshoot, and **"Carry"** in the others (`f-overshoot-hypothesis.md`, 12 of
  12 bands).
- The sources of 1834 – early 1836 read so far learn of an overshoot only
  from the **running up** itself, the borrow leaving the top wheel during
  carriage, and repair it afterwards; anticipating carriage is first found in
  November 1836 (`sources/notes/overshoot-detection-1834-1836.md`).
- A mill that learns of the overshoot only during carriage could not have
  prevented that carriage in the same band. So either a detection mechanism
  existed that has not been found, or the charts record behaviour that was
  decided outside the mechanism.

## 2. Readings, kept apart

| Reading | For | Against / open |
|---|---|---|
| **(a) An earlier detection mechanism existed, not yet found** | The charts' decisions are exactly right; Vol II p 50 (1 Jan 1836) already separates subtraction "without Car." (00875) from its pending carriages (11110) | No mechanism read, 1834 – early 1836; the carriage drawings A/003, A/004, A/006, A/014, A/022 and Vol I p 119 are being read |
| **(b) Running up was a signal felt before the figure wheels' borrows were all made** | Running up is used as a signal (Vol II pp 84–94); "Carriage is in some cases to be prevented when running up occurs" (p 94, 22 Mar 1836) | Does not explain preventing *all* carriage in the band; nothing read describes the timing |
| **(c) Babbage wrote the charts knowing the arithmetic, as expected traces** | Every number on the sheets is a correct result; the operands were plausibly worked back from 201 (H-201); the Science Museum describes most notations as traces of micro-programs "except in the earliest part of the series" | Needs Babbage's own words on how the notations were made; would not mean the charts are wrong, only that they specify rather than record |
| **(d) The charts specify intended behaviour for machinery not yet designed** | The F-series of January 1836 is followed by months of redesign of counting and running up (Feb–Mar 1836) | Hard to separate from (c) |

## 3. How to test

1. The carriage drawings and early history (in progress).
2. The Science Museum's exact wording on the earliest notations, and
   Babbage's own statements on how he drew notations (the 1826 paper on
   mechanical notation; the "Notations" entries of the history sheets).
3. Internal evidence on F/018–F/029: corrections, working figures, numbers
   written before marks, erasures — anything showing the arithmetic was done
   first.

## 3a. What the second reading found (29 Nov 2026)

- **The Science Museum (BAB/F):** "Most of the notations, except in the
  earliest part of the series, are 'walk throughs' or 'traces' of
  micro-programs …"; the Series L record: "Earlier examples of user program
  'traces' are found amongst the earliest Series F notations." Nothing more
  on the earliest part.
- **Babbage on notations as design tools:** 1826 (Phil. Trans. 116, p 261):
  "In contriving machinery … it furnishes most important assistance";
  Passages p 104–105 (1852 letter): "Without the aid of this language I could
  not have invented the Analytical Engine"; Vol XIII history image 90 (early
  1835): "the several cases of the actions of each fig. axis were made and
  their vertical motion found and notations made" — before the barrels were
  designed.
- **Numbers worked first:** Vol XIII p 22 (March 1835) multiplies out
  2314 × 436 before the division is traced on pp 23–24.
- **The January charts themselves:** F/021–024 and F/026's number columns
  (read at full resolution) are a clean fair copy, operands at the head
  ("09889 / 49"), results at the band ends, no working and no corrections;
  the corrections on the January sheets change the machinery, not the
  numbers.
- **The history sheets' "Notations" columns are empty** for Sept 1834 – 1836.
- **A comparison before subtraction** is Babbage's idea of Nov–Dec 1834
  (feelers, history image 91): it bears on reading (a), but the January
  charts subtract and restore rather than feel first.

Net: reading (c) is consistent with everything found — Babbage used
notations to contrive machinery, worked numbers before tracing them, and
the January charts are fair copies with exact results — but no source says
how F/018–029 were made. Not settled.

## 3b. Third reading (29 Nov 2026; `sources/notes/carriage-drawings-2-1834-1835.md`)

Vol XIII pp 26–35 (March 1835): five methods of division compared on paper
by the machinery each needs — axes, carriages and "loss of time" — and the
square root worked by hand in figures (pp 34–35, 16 March), each overshoot
added back afterwards. No mention of notations. It shows the arithmetic and
the comparison of mechanisms being worked before machinery was settled,
which is consistent with reading (c), but it is of March 1835, not of the
January 1836 charts. It also bears on reading (a): a pre-test existed as a
plan (a trial subtraction on a subsidiary axis, method 3) and was not the
method kept. Not settled.

## 4. Status

Open. If (c) or (d) holds, the reconstructions of these sheets remain valid
as reconstructions of what the charts **specify**; what changes is what they
are evidence of.
