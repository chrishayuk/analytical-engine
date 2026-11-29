# H-201 survey: the operands of Babbage's worked examples (29 Nov 2026)

A survey for the tests in `docs/h-201.md` §3. Read by a coding agent;
**no person has checked these readings**. Nothing here is put forward as
Babbage's intention.

**Result in one paragraph.** 13 distinct sets of operands for ×, ÷ or √ are
found with their controlling figures determinable (25 rows in the raw
table, including incidental arithmetic and examples whose figures cannot be
determined). Only **two independent mechanical-notation examples** have
known operands: F/001's multiplier 1021 and the January 1836 cluster
(201). Both contain a figure > 1, a 0 and a 1. Of the hand-worked examples
whose figures can be determined, **1 of 9** does (the quotient 10225 of Vol II
p 20, Dec 1835, by its working; written by Babbage, with a slip, as "11225", which has no 0 — counted by what he wrote, **0 of 9**). With length controlled the contrast remains (2 of 2
against 1 of 6 among worked examples of 3 or more figures) but it rests on
two observations. A Fisher exact test gives p ≈ 0.11, and the hypothesis
was formed after seeing those two, so **the sample cannot establish
intention**. **Sensitivity (audit, §3.8):** the root 999999 pasted on F/007's
cover is a negative case whose admission to the mechanical side is
undetermined; admitted, the mechanical count is **2 of 3** and p ≈ 0.29.
The headline count is not reported without it. No recurrence of 1028, 9889, 40601 or 1021 was found; 201
occurs once, as the tail of 043201 in a signed addition of 1839. New
readings: F/021's cover says **"Divide 9889 by 49"**; F/026's cover gives
no radicand. A worked root pasted on F/007 (April 1835) is a largest case:
root 999999, nine subtractions at every figure. If it was chosen as a test
(not established; corrected in the audit, §3.8), it was by a different
criterion from 2, 0, 1.

## 0. Sources and method

1. What the repository already transcribes (`sources/notes/*.md`), searched
   for worked numbers.
2. The Science Museum Group catalogue records cached under
   `sources/downloads/smg/F/`.
   The cached file `F007-116.json` ends at F/026 despite its name; the
   records of F/027–F/140 were fetched for this survey (search API, one
   request every 2.5 s, no refusals) into `sources/downloads/smg/F/`
   (not committed). **No catalogue title or description of F/001–F/140
   gives an operand** (all were searched for numbers).
3. Images through the local cache (`scripts/smg_cache.py`, `crop`), full
   resolution tiles, one request every 2.5 s, no refusals. **13 images**
   were opened, all covers or a cover's pasted leaf: 216/279, 291, 337,
   388, 262, 325, 329, 355; 217/431, 483, 514; 218/636, 652. Only a
   region of each was fetched (usually x 512/1024–4096, y 512–2560, the
   title block, where F/018 and F/021 write their operands), so an operand
   written elsewhere on a cover would have been missed. The tables of the
   later notations were **not** read.

## 1. Readings from covers

- **F/021 cover (216/279)**, read at full resolution, region x 1536–4608,
  y 1024–2560: "Division / without Table / 13 Jan 1836 / **Divide 9889 by
  49**" (the "by" raised, with a stroke under it). Top right "(21)",
  "Sheet 1". The operands of the division chart are therefore **written on
  the sheet**, as on F/018–019's covers; until now they were known only by
  decoding the table (`docs/f-div-f021.md`).
- **F/026 cover (216/291)**, region x 1024–4096, y 512–2560: "Square Root /
  15 Jan 1836" and nothing else in that region. No radicand on the cover
  (other parts of the cover not fetched). 40601 remains a decoding from
  the table (`docs/f-div-track.md` §5a), not a written operand.
- **F/003 cover (216/337)**, same region: "Division before division by
  Table was contrived" and nothing else there; a memorandum at top right
  (x > 4096, not fetched).
- **F/015 cover (216/262)**: "Table Division 8 Jan.ʸ 1836" [the day
  written 8 with 7 above, [?7/8]], nothing else in the region.
- **F/007 cover (216/388)**: "Ex.ⁿ of Sq.ʳ Root / 8 April 1835"; no operand
  in the title. Pasted at the left is a manuscript leaf stamped
  "BAB.[F]7[2]" with a **worked square root by subtraction of odd
  numbers**, read at full resolution (x 0–1792, y 1024–5880, scale 0.45).
  What is visible begins at "199700" and runs: 19981, 19983, 19985, 19987,
  19989, 19991, 19993, 19995, 19997 subtracted in turn (179719, 159736, …
  19799), then "19999" with "Sign changes" and "Added"; the remainder
  brought down as "01979900"; 199981 … 199997 the same, "Sign changes",
  "added"; then 1999981 … 1999997, leaving "0000000", "1999999 Sign
  changes", "added", "00000000". A left column records the odd numbers
  being stepped by 4 or −1 ("19983", "4 / 19987", … "−1 / 199983").
  Each odd number is 20p + 1, 20p + 3, …, with p = 999, 9999, 99999, so the
  root being extracted is **999999** and the radicand **999998000001**
  (999999²; the final remainder is exactly 0). The start of the working
  (the first figures) is not on the part read and the radicand is
  **inferred**, not written there. Every figure of this root is 9: each
  stage takes the **largest** number of subtractions (nine) before its
  overshoot. It is the opposite kind of test case from 201.
- **Later notations, covers (title regions only): no operand on any.**
  F/037 (216/325) "Notation for Division / 30 March 18[36] / for Sketch
  N.º 11"; F/038 (216/329) "Notation for Multiplication / 8 April 1836 /
  for Sketch N.º 11"; F/044 (216/355) the face fetched carries a
  memorandum headed "Consequences of doing without Carriages b and c —
  31 Dec.ʳ 1836" (writing shows through from the other side); F/057
  (217/431) "Multiplication" only; F/068 (217/483) "[Notation] of
  Multiplication / 31 May 1837 / Altered to suit Notation 71 on 7 July
  1837" and a memorandum in words ("If c does not run up in the 2nd turn
  the second number brought from Store to Mill is multiplier …"; "a
  gathering up wheel of 30 … which at 0 puts in a conditional arm"); F/074/1
  enclosure (217/514) words and letters only ("p − d − 1 is Pos", "Neg",
  "(Turn over)"); F/108/1 (218/636) "Multiplication / Standard Case Feb
  1839" with memoranda (30 Jan 1839: "… when d = 0 …"; "When Cards order
  'No Stepping' they put in a conditional arm …"); F/109/01 (218/652)
  "Notation Division Standard Case Feb. 1839", "There are 12 sheets",
  "Not.ⁿ of Trains N.º 126", and a memorandum of 8 Aug 1839 on "the case of
  there being but one fig[ure in] the quotient".
- **What the 1839 covers show instead.** From 1838 the notations are
  organised by **cases** written in letters: "Standard Case", "variations",
  "36 variations of approximative division" (F/109/12), "Cases of common
  and approximative multiplication" (F/112), "Trains of accidents in common
  division" (F/131/5), and memoranda about d = 0 and a one-figure quotient.
  The control paths are then enumerated symbolically, not exercised by a
  chosen number. Whether any of these sheets also carries a numerical
  example was not determined (tables not read).

## 2. Raw table: every set of operands found

Every example as found, before any grouping. "Kind": **M** = mechanical
notation (a chart of the engine, Series F); **H** = hand-worked in a
notebook (Scribbling Books, BAB/S/1); **P** = numbers in a program sheet
(Series L), derived from a formula; **I** = incidental arithmetic (counts of
turns or time), not an example of the operation. "Controlling figures" =
the multiplier (×), the integer part of the quotient (÷) or of the root (√):
the figures whose values decide how often the repetition is taken.
">1 / 0 / 1": whether the controlling figures include a figure greater than
1, an internal 0, a 1 (leading zeros not counted).

| # | Date | Source | Kind | Op. | As written | Controlling figures | >1 | 0 | 1 | Carriage / overshoot | Notes |
|---|---|---|---|---|---|---|---|---|---|---|---|
| 1 | about 1835 (before Jan 1836) | F/001–002 (`F001.md`, `F002.md`) | M | × | "Multiply a, b, c, d, by 1021." | 1021 | yes | yes | yes | carriage not determinable (a–d never given) | 4 figures |
| 2 | 16 Mar 1835 | F/003–006 "Division before division by table was contrived" | M | ÷ | none found on the cover's centre (216/337, x 1024–4096, y 512–2560): title only | — | | | | | see §1 |
| 3 | 8 Apr 1835 | F/007–010 "Extraction of square root" (cover 216/388) | M | √ | cover centre: "Ex.ⁿ of Sq.ʳ Root / 8 April 1835", no operand | — | | | | | the chart's own operand not read |
| 3a | 1–14 Apr 1835 (catalogue: F.7/[1] 1 Apr, F.7/[2] 14 Apr) | manuscript note pasted on F/007's cover, stamped "BAB.[F]7[2]" (216/388, x 0–1792, y 1024–5880; this survey §1) | H (a hand working attached to a chart) | √ by odd numbers | visible from "199700": subtract 19981, 19983, … 19997; "19999 Sign changes", "Added"; then 199981 … 199997, "Sign changes", "added"; then 1999981 … 1999997 leaving "0000000", "1999999 Sign changes", "added", "00000000" | 9, 9, 9 … (each stage: nine subtractions, then an overshoot); the odd numbers 20p+1 give p = 999, 9999, 99999, so the root is **999999** and the radicand 999999² = 999998000001 [inferred; the start of the working is not on the part read] | yes | no | no | an overshoot after every figure ("Sign changes", "Added") | a **largest-case** example: every figure needs the maximum nine repetitions |
| 4 | 30 Nov 1835 | Vol II p 11 (`overshoot-detection-1834-1836.md`) | H | × | "123 × 345 = 042435"; also "12·3 × 34·5" | 345 (or 123; which is the multiplier is not said) | yes | no | no (345) / yes (123) | every repeated addition carries, either way round (computed) | the decimal version is a copy of the same example |
| 5 | Dec 1835 | Vol II p 20 (`overshoot-detection…`, `running-up-designs-1836.md` §1.2) | H | ÷ (by table of multiples) | "099 ) 01012345 ( 011225707" [re-read at full resolution, 29 Nov 2026: written clearly "011225707"; the working below it on the same page, and 1012345 ÷ 99 = 10225·707…, give 010225707, so the written second figure is a slip of Babbage's] | 10225 | yes | yes | yes | by table: a figure selects a multiple; no repeated subtraction | the dividend's figures 1 0 1 2 3 4 5 look made up as a sequence [?] |
| 6 | 5 Dec 1835 | Vol II p 24 (`running-up-designs-1836.md`) | I | ÷ | "4)2520, 4)630, 158" | — | | | | | a time count |
| 7 | 15 Dec 1835 | Vol II p 33 (`overshoot-detection…`) | H | ÷ [?] | "0·02000 / 1001 / 9990", "·2000 / 10·01 / 999" | not determinable | | | | overshoots written as 9s | operands not identifiable |
| 8 | 1 Jan 1836 | Vol II p 50 (`overshoot-detection…`) | H | ÷ | "800 ÷ 52" (and "8175)" with "00002935" [?]) | 15 | yes | no | yes | | not worked in the transcription |
| 9 | 11 Jan 1836 | F/018–019 covers (`F018.md`) | M | × | "1028 × 201" | 201 | yes | yes | yes | carriage: 1028 + 1028 (8 + 8) | 3 figures; cluster J |
| 10 | 13 Jan 1836 | F/021 cover (this survey §1); F/021–024 table (`docs/f-div-f021.md`) | M | ÷ | "Divide 9889 by 49" | 201 (r 40) | yes | yes | yes | one overshoot per figure (3), restored | 3 figures; cluster J; 9889 = 49 × 201 + 40 |
| 11 | 15 Jan 1836 | F/026–029 tables (`docs/f-div-track.md` §5a) | M | √ | not written on the cover (§1); "040601" on the Div axis | 201 | yes | yes | yes | three overshoots (5, 41, 403), restored | decoded, not written; cluster J; 40601 = 201² + 200 |
| 12 | 16 Feb 1836 | Vol II p 65 (`running-up-designs-1836.md` §1.3) | H | ÷ [?roles] | "For divi.n A 00001000 / B 00864210", "p = 4 / q = 6" | 864 [?] | yes | no | no | | a digit count, not worked |
| 13 | Feb 1836 | Vol II p 67 (`counting-running-up-1836.md`) | H | ÷ | "0008697903", "p = 5" (divisor not written) | not determinable | | | | | stepping only |
| 14 | 22 Mar 1836 | Vol II p 94 (`next-running-up-1836-1837.md` §1.1) | H | ÷ (by table of 03 … 27) | "Div.d 000514", "03" | 171 (r 1) | yes | no | yes | | |
| 15 | 22 Mar 1836 | Vol II p 95 | H | √ | "·000021 / ·000010 / 0·000000000021" | not determinable | | | | | a count of figures |
| 16 | 3 Apr 1836 | Vol II p 102 (`next-running-up-1836-1837.md`) | H | ÷ | "000,002234,000 ) 000,067812341" | 30 (67812341 ÷ 2234000 = 30·35…) | yes | yes | no | | a count of quotient figures, not worked |
| 17 | 27 July 1836 | Vol II p 173, p 175 (`sketchbooks-control.md`) | I | × | "3×20×39 = 780 × 3 = 2340", "20×39 = 780" | — | | | | | sums of series |
| 18 | 30 July 1836 | Vol II p 178 (`sketchbooks-control.md`) | H | ÷ | "0004) 9864 / 2466" | 2466 | yes | no | no | | |
| 19 | 7 Aug 1836 | Vol II p 180 (preview only) | H | ÷ by complement | "9996 \| 013600 / 999996 …", "10000 − 4", "9988 / 0136" | not determinable | | | | | b/(10ⁿ − a) |
| 20 | 6 Dec 1837 | Vol III p 153 (`next-running-up-1836-1837.md` §2.7) | H | × | "7891 × 191 = 875901" [7891 × 191 = 1507181; 7891 × 111 = 875901, so "191" is probably 111, [?]] | 191 or 111 [?] | yes / no | no | yes | | |
| 21 | 6–8 June 1838 | Vol III pp 200–201 (`codesign-L023.md` §1.3) | I | ×, ÷ | "101/2 · 100 = 5050", "× 6 = 90900", "÷ 20 = 4545", "60)15150" | — | | | | | a time count |
| 22 | 1 Oct 183[8/9] | L/018 (`L018.md`) | P | ×, ÷ | "Let n = 6, p = 0": P0 = 288, Q0 = 168, ΔP = 72 … | — | | | | | values of a formula, not chosen operands |
| 22a | 30 Mar 1836 – Feb 1839 | F/037, F/038, F/044, F/057, F/068, F/074/1, F/108/1, F/109/01 (covers, §1) | M | ×, ÷, √ | no operand in the title regions read | — | | | | | tables not read |
| 23 | 7 Dec 1839 | Vol IV p 270 (`sketchbooks-control.md` §5) | H | table of multiples | "13 26 39 52 65", "117 = 9 × 13", "104 = 8 × 13", "6 × 13 = 78" | 1–9 (a table) | | | | | table making |

Rows found but left out of the table because they are not ×, ÷ or √ with
operands: subtractions and complements (Vol II pp 11, 13, 30, 34, 50, 73,
88–92; Vol IV pp 4–17), the sums of L/010 (a table of n⁴ by differences,
store 024, 036, 014, 001), table-making by multiples (Vol II p 20's
"099 198 … 891", p 94's "03 … 27"), Bromley's "325 × 132" (1982, a modern
illustration, not Babbage's; `docs/literature-mechanical-notation.md`), and
the project's own controller runs (1028 × 631 for F/020 and 15 other pairs,
`docs/f-control-result.md`), which are not Babbage's.

## 3. The comparison `docs/h-201.md` §3.1 predicts

**Prediction (written before this survey):** the operands of the mechanical
notations exercise all three paths (a figure > 1, a 0, a 1) more often than
the hand-worked examples.

### 3.1 Units of count (confounds 3 and 4)

- **The January 1836 cluster counts once.** Rows 9, 10, 11 share the
  controlling figures 201 and fall within five days (11–15 Jan 1836), so
  they are not independent observations of how operands were chosen.
  Counted as one example, "J". (The reason is the shared result and dates,
  not how the operands were made.) The division's and the root's operands
  are **consistent with** having been made backwards from 201 (9889 =
  49 × 201 + 40; 40601 = 201² + 200), but that arithmetic holds for any
  division or root whose result is 201 and does not show how Babbage
  selected them. Babbage did make a traced division's dividend by
  multiplying a chosen quotient first in March 1835 (2314 × 436 = 1008904,
  Vol XIII pp 22–24; `sources/notes/carriage-drawings-and-chart-method-1834-1836.md`),
  which shows the practice existed, not that it was used in January 1836.
- **Copies count once.** F/019's cover repeats F/018's "1028 × 201";
  "12·3 × 34·5" repeats "123 × 345" (row 4); F/022–024 and F/027–029
  continue the same runs.
- **Constructed operands.** Possibly constructed backwards from a chosen
  answer: J (two of its three; see above), and row 3a (a perfect square,
  999999², the final remainder exactly 0, if the inferred radicand is right). Possibly constructed for their figures: row 5's
  dividend 1012345 (a run 1 0 1 2 3 4 5) [?], row 18's 9864 (exactly
  4 × 2466) [?]. Construction fits a deliberate test and convenience
  alike; it is not used as evidence either way.
- **Excluded from the counts:** rows whose controlling figures cannot be
  determined (2, 3, 7, 13, 15, 19, 22a), incidental arithmetic (6, 17, 21),
  formula values (22), table-making (23).

### 3.2 Raw counts

| Group | Distinct examples | Include >1, 0 and 1 | Which |
|---|---|---|---|
| Mechanical notations (M) | 2 (1021; J) | **2** | 1021; 201 |
| Hand-worked (H), all determinable | 9 (rows 3a, 4, 5, 8, 12, 14, 16, 18, 20) | **1** | 10225 (row 5) |
| H, worked out on the page (rows 12 and 16 are only digit counts) | 7 | 1 | row 5 |

### 3.3 Confound 1: number of figures

A number of one or two figures cannot contain all three kinds; longer
numbers contain them more often by chance. Rate for a number of n figures
with the leading figure uniform on 1–9 and the others on 0–9 (counted
exhaustively):

| n | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 |
|---|---|---|---|---|---|---|---|---|
| P(has >1, 0 and 1) | 0 | 0 | 0.036 | 0.077 | 0.125 | 0.176 | 0.229 | 0.283 |

| Figures in the controlling number | M: hits / examples | H (worked): hits / examples | H expected by chance |
|---|---|---|---|
| 2 | — | 0 / 1 (row 8, 15) | 0 |
| 3 | 1 / 1 (J, 201) | 0 / 3 (rows 4, 14, 20) | 0.11 |
| 4 | 1 / 1 (1021) | 0 / 1 (row 18) | 0.08 |
| 5 | — | 1 / 1 (row 5, 10225) | 0.13 |
| 6 | — | 0 / 1 (row 3a, 999999) | 0.18 |
| **3 or more** | **2 / 2** (chance expectation 0.11) | **1 / 6** (chance expectation 0.49) | |

(Unworked digit counts: row 12, 864, 0/1; row 16, 30, two figures, 0/1.)

The hand-worked examples hit about as often as random figures would (1
observed, 0.5 expected). Both mechanical examples hit, where chance would
give about 0.1. Fisher's exact test on the ≥3-figure table (2/2 against
1/6): p = 3/28 ≈ 0.11 (one-sided). Under the random-figure model the chance
that both mechanical examples hit is 0.036 × 0.077 ≈ 0.003, but **that is
not a valid test**: the hypothesis was formed after these two were seen
(`docs/h-201.md` §2), and random figures are not how a person picks a
multiplier (small numbers with a zero, such as 201 or 1021, are easy to work
and to check).

### 3.4 Confound 2: operation

| Operation | M | H (worked) |
|---|---|---|
| × | 2 / 2 (1021; 1028 × 201) | 0 / 2 (123 × 345; 7891 × 191 [?111]) |
| ÷ | (J, counted once, under ×) | 1 / 4 (10225 yes; 15, 171, 2466 no) |
| √ | (J) | 0 / 1 (999999) |

Like with like, multiplication is the only operation with independent
examples on both sides: 2 of 2 against 0 of 2. Four examples in all.

### 3.5 Confound 5: date and design

| Period | M | H (worked) |
|---|---|---|
| 1835 – Jan 1836 (the platform design of the early F sheets) | 2 / 2 | 1 / 4 (rows 3a, 4, 5, 8) |
| Feb 1836 – 1839 (barrels, then the 1838 design) | none with operands found (row 22a) | 0 / 3 (rows 14, 18, 20) |

Every mechanical example with known operands is from 1835 – January 1836;
none from the later designs was found (their tables were not read). The
contrast is therefore also a contrast of date.

### 3.6 Carriage and overshoot do not discriminate

Every multiplication example carries in its repeated additions (computed
for 1028 × 201, 123 × 345 either way round, 7891 × 191 and × 111); 1021's
multiplicands are not given. In division and root by repeated subtraction
every figure ends with one overshoot whatever its value (h-201's "three
overshoots" for 201 is one per figure). Carriage and overshoot are
exercised by almost any operands and cannot separate chosen from unchosen
examples. The figure 0 is the path a typical example misses: it gives an
immediate overshoot (÷, √) or a step with no addition (×).

### 3.7 Verdict

The direction is as predicted (2 of 2 against 1 of 6 at three or more
figures; 2 of 2 against 0 of 2 for multiplication), but the mechanical side
is **two observations**, one of them the cluster that suggested the
hypothesis. **A sample this small cannot establish intention**, and the
contrast is confounded with date. Two plain negative findings: (a) the
hand-worked examples are no less "complete" than chance would make them;
(b) the one other early example of a deliberately constructed test operand,
the root 999999 pasted on F/007 (April 1835), has the opposite property:
the largest repetition at every figure, with no 0 and no 1. [Corrected in
the audit, §3.8: that it was chosen for that property is not established;
this section first said it was.] That he chose 201 to exercise 2, 0 and 1 is consistent with the
evidence but not shown.

### 3.8 Audit (29 Nov 2026): sensitivity to what is admitted

**The root 999999 (row 3a) and its admission status.** It was counted
above on the hand-worked side. Its status is **undetermined**, and it is
the one example that fails the predicted pattern, so it must not be left
out of the mechanical side without an independent reason. For admitting it
as a mechanical observation: it is pasted on the cover of a mechanical
notation of the same operation (F/007, "Ex.ⁿ of Sq.ʳ Root", 8 April 1835)
and dated within the same weeks (the catalogue's F.7/[2], 14 April 1835),
so it may be the example the chart was drawn for. Against: it is a hand
working by subtraction of odd numbers, not a chart; F/007's own operand was
not read, so whether the chart uses 999999 is unknown; its root and
radicand are **inferred** from the visible part (the start of the working
is not on the part read). Neither reason is decisive, so both counts are
reported. A third reading, dropping it altogether, is shown for
completeness; there is no independent reason to prefer it.

| Variant (controlling numbers of 3 or more figures) | Mechanical | Hand-worked | Fisher, one-sided | Chance expectation, mechanical |
|---|---|---|---|---|
| As in §3.3 (999999 hand-worked; row 5 by its working, 10225) | 2 / 2 | 1 / 6 | 0.11 | 0.11 |
| Row 5 as Babbage wrote it (11225) | 2 / 2 | 0 / 6 | 0.04 | 0.11 |
| **999999 admitted as mechanical** | **2 / 3** | 1 / 5 | **0.29** | 0.29 |
| 999999 mechanical, row 5 as written | 2 / 3 | 0 / 5 | 0.11 | 0.29 |
| 999999 dropped | 2 / 2 | 1 / 5 | 0.14 | 0.11 |

(Chance expectation: the sum over the mechanical examples of the §3.3 rate
for their length, 0.036 + 0.077, + 0.176 for a six-figure root.) No variant
is evidence of intention: the one with the smallest p (0.04) counts a slip
of Babbage's pen against the arithmetic of his own working and keeps
999999 off the mechanical side, two choices that both favour the
hypothesis; and every p here is for a hypothesis formed after its two
supporting observations were seen.

**Two test strategies, not one, in what is known.** Of the mechanical-side
examples with known operands, 1021 and 201 have controlling figures mixing
0, 1 and a figure > 1 (repetition skipped, taken once, taken more than
once); 999999 takes the **maximum** repetition at every figure. If any of
these was chosen as a test, they test different things: varied control
paths, and the largest repetition. Whether either was chosen as a test is
not established (§3.7, §6).

### 3.9 Limitations of the corpus

- **Corpus.** Two (or three) independent mechanical examples. The tables of
  F/034 onward, of F/003–010 and of F/015–016 were not read for operands;
  only the title region of each cover was fetched. The hand-worked side is
  the Scribbling Book pages read for other questions (carriage, running up,
  control), so worked numbers on pages read only in preview may be missing.
- **Exposure.** The hypothesis was formed after F/018–029 were decoded; the
  §3.1 prediction was written before the survey but after its two
  supporting observations. No count here is a blind test.
- **Date.** Every mechanical example with known operands is from April 1835
  – January 1836; the hand-worked examples run to 1839. The contrast is also
  a contrast of date and of design (§3.5).
- **Operation.** Multiplication is the only operation with independent
  examples on both sides (2 of 2 against 0 of 2); the January cluster counts
  under one operation though it spans three (§3.4).
- **Length.** Controlled only by the random-figure model of §3.3, which is
  not how a person picks numbers.
- **Readings.** All by coding agents from images; row 5's written figure,
  row 12's roles and row 20's multiplier are uncertain (§7).

## 4. Recurrences of 201, 1028, 9889, 49, 40601, 1021 outside the January 1836 sheets

Searched: every file in `sources/notes/` (the transcriptions of F/001–002,
F/013–F/033, the Scribbling Book notes for Vol II, III, IV and XIII, the
Series L and N notes), and the catalogue titles and descriptions of
F/001–F/140 (§0, §5).

- **1028, 9889, 40601: none.**
- **1021:** only F/001 ("Multiply a, b, c, d, by 1021") and F/013's note
  that quotes F/001's wheel states (1021, 0021, 0021, 0011, 0001, 0000).
  Near-miss, not a recurrence: Vol IV p 16 (June 1839), a signed working
  "−1 021" (a sign figure 1 and the group 021 of −014,231,763 /
  +021,306,925).
- **201:** one occurrence, as the last three figures of a six-figure number:
  Vol IV p 15 (26 June 1839), complements worked "−043 123 / +043 201 /
  000078" (043201 − 043123 = 78). An addition of signed numbers, not a
  multiplier, quotient or root. Weak; probably chance.
- **49:** only as a count, not an operand: L/021's running count of
  operations "49" (49 + 49 = 98).

So the operands of January 1836 are **not reused** in anything transcribed so
far. That is a negative finding of limited weight: the tables of the later
notations (F/034 on) have not been read for operands (§5).

## 5. The notations of 1835–1840 by operation (catalogue titles and dates)

Dates from the catalogue, image file names or covers. Last column: what is
known of operands.

| Operation | Sheets (date) | Operands |
|---|---|---|
| Multiplication | F/001–002 (1835); F/013–014 table (5 Jan 1836); F/018–020 without table (11 Jan 1836); F/035 with division (16 Mar 1836); F/038 (8 Apr 1836); F/039 (6 May 1836); F/040–041 barrels, counting (May–Jun 1836); F/047, F/049 60 figures (Jun 1836); F/052 by stepping in store (Jul 1836); F/057 (Jul 1836); F/064 locking (1837); F/068 (31 May 1837); F/074/1–2 hoarded carriages (1837); F/083 approximative (1838); F/086, F/089, F/094, F/107 directive (1838); F/093/1 verticals (5 Jul 1838); F/097 cards (1838); F/103/3–5 (May 1837 – Aug 1839); F/108/1–4 standard case and approximative (Feb 1839); F/110 verticals (1839); F/112/1–2 cases (Apr 1839); F/127, F/129 trains (Jul 1839) | 1021 (F/001); 1028 × 201 (F/018–019); none on the covers of F/038, F/057, F/068, the F/074/1 enclosure, F/108/1; the rest not looked at |
| Division | F/003–006 before table (16 Mar 1835); F/011–012 lifters (15 Jun 1835); F/015–017 table (8 Jan 1836); F/021–025 without table (13 Jan 1836); F/036 part (26 Mar 1836); F/037 (30 Mar 1836); F/042 (21 Apr 1836); F/043 barrels (Jun 1836); F/048 30 figures (1836); F/056, F/059 counting (Jul 1836, Feb 1837); F/067 (27 May 1837); F/071 (Jul 1837); F/075/1–2 two figure wheels (9, 13 Dec 1837); F/078 insert (3 Feb 1838); F/085 approximative (23 Apr 1838); F/087, F/096, F/106 directive (1838); F/093/2–3 verticals (Jul 1838); F/098 cards (1838); F/103/2; F/109/01–12 standard case and 36 variations (Feb 1839); F/111 verticals (Mar 1839); F/126, F/128, F/131 trains (Jul–Aug 1839); F/136 (1839) | 9889 ÷ 49 (F/021 cover); none on the covers of F/003, F/015, F/037, F/109/01; the rest not looked at |
| Square root | F/007–010 (8 Apr 1835; pasted working, root 999999 inferred); F/026–031 (15 Jan 1836); F/044 (3 May 1836); F/045 barrels (6 Jun 1836); F/046 counting (Jun 1836); F/058 (Jul 1836); F/065 locking (Apr 1837); F/069 (6 Jun 1837); F/073 approximations to square and cube roots (1836) | 40601 decoded (F/026–029), not on the cover; none on F/007's title or F/044's fetched face; the rest not looked at |

## 6. Babbage's own words on choosing examples (h-201 §3.3)

One passage found, Vol II p 176, 27 July 1836 (`sketchbooks-control.md`):

> When very complicated formula are worked by Engine after the cards are
> once made … it will be better to verify the cards by assuming such
> constants that the coeff. of the series may all be some very simple
> numbers as unity or all be in geom. progress. or in arithmetical

This is a stated policy of choosing test values, but for **checking a set of
cards against a known answer** (results easy to recognise), not for
exercising the mill's control paths. Nothing found says why 201, 1021 or
999999 was chosen.

## 7. Limits

- The mechanical side has two independent examples. The tables of F/034 on
  (and of F/003–010, F/015–016) were not read for operands, and only the
  title region of each cover was fetched.
- **Row 5 matters.** The quotient is transcribed "011225707"; the
  arithmetic (1012345 ÷ 99 = 10225·707…) gives 010225707. Counted here on
  the arithmetic (10225: a hit). If Babbage wrote 11225 (a slip), it has no
  0 and the hand-worked side becomes 0 of 6, which strengthens the contrast
  without making it decisive. The page should be re-read. Row 12's roles
  (864 or 1000) and row 20's 191 or 111 miss either way.
- Row 3a's root and radicand are inferred from the visible part of the
  working; F.7/[1] (1 April 1835) was not located on the region read.
- The Scribbling Book notes were written for other questions (carriage,
  running up, control); worked numbers on pages read only in preview may
  be missing.
