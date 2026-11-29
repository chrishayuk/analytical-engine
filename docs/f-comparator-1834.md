# Three ways to stop a figure: the 1834 feelers, the 1835 restore, the January 1836 charts (29 Nov 2026)

Generated from `python3 scripts/f_compare.py`. **A computational comparison,
not a reconstruction and not a history.** Division and square root by
repeated subtraction must end each figure when the subtrahend no longer
goes. Three ways are run on the same wheels, the same loop and the same
operands (`scripts/f_srt.py`'s primitives):

| Way | Source | What the controller does |
|---|---|---|
| **feel** | Nov–Dec 1834, Vol XIII history image 91 (written from May 1836): "feelers should try the 1st fig. both of Div.r and dividend if the former were smallest subtract and proceed as before if the latter advance one fig to the right … If the 1st fig of each are equal feel the 2nd and so on untill an inequality take place" | compare the remainder and the aligned subtrahend figure by figure from the top; subtract, with carriage, only if the subtrahend is not larger; otherwise end the figure |
| **restore** | late 1835, Vol II p 15 (30 Nov 1835), p 47 (31 Dec 1835): subtract "untill a running up occurs when add complement" | subtract with carriage; a borrow leaving the top cage (the running up) ends the figure; add the subtrahend back, with carriage |
| **prevent** | the January 1836 charts, F/021–024 and F/026–029: "Carriage prevented" on the overshooting subtractions | subtract without carriage; decide by H-OD whether a borrow would leave the top; if so, prevent carriage and return the subtrahend without carriage (`f_srt.py`, proved in `SRT.lean` conditional on H-OD) |

**Not Babbage's, in `feel`:** where the "1st fig." is (here: the highest
cage holding a nonzero figure of either number, read downward); and what
happens when every figure is equal, which the quoted passage does not say.
"If the former were smallest subtract", read strictly, would not subtract
equal numbers. Both readings are run: `ties = subtract` and the strict
`ties = advance`. Neither is put forward as Babbage's mechanism; nothing is
known of how the feelers were to be made. **Not Babbage's, in `restore`:**
which number is added back ("add complement", "from other Ax." on p 47); the
model adds the subtrahend back, which is what restores the remainder.
**Not Babbage's, in `prevent`:** H-OD itself (`f-overshoot-hypothesis.md`).

**What the counts are.** Events of this model, cage by cage: a *try* is one
attempt at a further subtraction (a comparison in `feel`); an *operation* is
one state written on the figure wheels (a subtraction, a restore or a step,
as the charts write one per band); *teeth* count a figure f added or
subtracted as f teeth of its cage; *carriage* counts one cage turned one
tooth by a borrow or carry; a *feel* is one cage of both numbers read;
a *decision* is one H-OD reading of warnings and zeros. **No count is
converted into time**: the sources give no timing for feelers or for an
H-OD decision, and the cost of a feel against a tooth is unknown.

## 1. What the comparison shows

1. **All three are correct**, with ties subtracting: 9000 of 9000 runs on
   random operands (seed 1834), division and square root, checked afterwards
   by host arithmetic. **The strict reading of the 1834 words is not**: with
   ties advancing, 83 of 3000 runs are wrong, exactly the cases where a
   remainder equals the subtrahend (7 ÷ 7 gives 0 r 7; 98 ÷ 49 gives 1 r 49).
   The quoted passage therefore needs an equality rule it does not state;
   whether Babbage's working had one is not known from it.
2. **The charts' intermediate states identify subtraction without carriage.**
   Of the 11 states F/021–024 write for 9889 ÷ 49 up to the last restore
   (the chart's twelfth band, a final step to 40000, is not compared),
   `prevent` writes 11, in order. `restore` writes 8: its three overshoots leave the tens'
   complement (95189, 95990, 99100), where the chart writes the wheels after
   a subtraction without carriage (06189, 06990, 00100). `feel` writes 5 of
   the 11 and nothing else: it never subtracts in vain, so the chart's
   overshoot and restore bands have no counterpart. The square root is the
   same (11, 8, 5 of 11). So the January charts are not a trace of the 1834
   proposal, nor of the late-1835 procedure as modelled here; they record
   subtractions done without carriage and undone without carriage. That is
   a statement about what the charts write, not about how the decision to
   prevent carriage was made (`h-et.md`).
3. **Trade-offs, as measured in this model** (means per operation over the
   random operands):
   - `feel` writes 30% fewer states on the figure wheels (17.2 against
     24.5) and turns 34% fewer teeth (173 against 263), because it never
     makes the failed subtraction and its restore (3.6 of each per
     operation). It pays in a different currency: 19.4 feels per operation,
     about 1.06 per comparison on random operands (the top figures usually
     differ), 1.33 on F/007's root 999999, and up to every cage when the
     leading figures agree. A feel needs two axes read against each other
     at every cage, in a chain that stops at the first inequality.
   - `restore` and `prevent` write the same states in number and turn the
     same teeth in subtraction and restore. `restore` makes 2.4 times as
     many carriage turns (42.4 against 17.6): the borrows of a failed
     subtraction run to the top and the carries of its restore run back.
     `prevent` makes none for a failed subtraction, but needs a decision
     before carriage at every subtraction (18.2 per operation) and its
     warnings held until then.
4. **The largest and smallest cases.** On F/007's pasted root (999999 of
   999998000001, inferred), all three take the maximum nine subtractions at
   every figure; `feel` saves only the six failed subtractions. On 7 ÷ 7 the
   difference is one subtraction against two and a restore.

## 2. What it does not show

- **Why Babbage moved from one approach to another**, or that he did: the
  three are dated by sources written for different purposes (a history
  written from May 1836; notebook pages; charts), and the order 1834 →
  1835 → January 1836 is the order of the documents, not a demonstrated
  line of development. The counts are this model's; Babbage's own
  estimates of time (Vol II p 15: "sum of digits in quotient + 2"; p 47)
  are not reproduced or compared here.
- **The mechanisms.** How feelers would read two axes, how the running up
  ends a figure, and how carriage was prevented are not reconstructed.
- **That H-OD was the January mechanism.** It is the decision used to run
  `prevent`; any rule that knows the comparison would write the same states.

## 2a. Babbage's own comparison of methods (13 March 1835)

Vol XIII pp 30–31 (`sources/notes/carriage-drawings-2-1834-1835.md`)
compares five methods of division by the machinery and time each needs.
Two points bear on this model. **Equal top figures:** his method 2, feelers
lowered when the first figures are equal, "caused much loss of time by
making in many cases 10 subtr.ns instead of one" — the case `feel` settles
here by reading further figures, which the 1834 passage proposes ("feel
the 2nd and so on"), at a cost this model counts only as feels. **The
method kept** subtracts from the dividend and learns from the running up
(`restore`), with the stated advantage that it needs "only two carriage"
and the axes a and A, "therefore two divisions or even three might be
carried on together". That is Babbage's criterion for March 1835, in his
words: axes and carriages, not the counts of this model. A fourth way, a
trial subtraction on a subsidiary axis (his method 3), is not modelled.

## 3. The run

```
9889 ÷ 49 (F/021–024)
  feel: result [2, 0, 1], remainder 40 (exact); 5 states written (chart 11); position by position 2 of 11; chart states found in order 5 of 11
      subtract 4900                                04989
      subtract 4900                                00089
      step up                                      00890
      step up                                      08900
      subtract 4900                                04000
  restore: result [2, 0, 1], remainder 40 (exact); 11 states written (chart 11); position by position 8 of 11; chart states found in order 8 of 11
      subtract 4900                                04989
      subtract 4900                                00089
      subtract 4900, runs up                       95189   (not on the chart)
      add the subtrahend back, with carriage       00089
      step up                                      00890
      subtract 4900, runs up                       95990   (not on the chart)
      add the subtrahend back, with carriage       00890
      step up                                      08900
      subtract 4900                                04000
      subtract 4900, runs up                       99100   (not on the chart)
      add the subtrahend back, with carriage       04000
  prevent: result [2, 0, 1], remainder 40 (exact); 11 states written (chart 11); position by position 11 of 11; chart states found in order 11 of 11
      subtract 4900                                04989
      subtract 4900                                00089
      subtract 4900, carriage prevented            06189
      return the subtrahend, without carriage      00089
      step up                                      00890
      subtract 4900, carriage prevented            06990
      return the subtrahend, without carriage      00890
      step up                                      08900
      subtract 4900                                04000
      subtract 4900, carriage prevented            00100
      return the subtrahend, without carriage      04000

√40601 (F/026–029)
  feel: result [2, 0, 1], remainder 200 (exact); 5 states written (chart 11); position by position 2 of 11; chart states found in order 5 of 11
      subtract 10000                               030601
      subtract 30000                               000601
      step up                                      006010
      step up                                      060100
      subtract 40100                               020000
  restore: result [2, 0, 1], remainder 200 (exact); 11 states written (chart 11); position by position 8 of 11; chart states found in order 8 of 11
      subtract 10000                               030601
      subtract 30000                               000601
      subtract 50000, runs up                      950601   (not on the chart)
      add the subtrahend back, with carriage       000601
      step up                                      006010
      subtract 41000, runs up                      965010   (not on the chart)
      add the subtrahend back, with carriage       006010
      step up                                      060100
      subtract 40100                               020000
      subtract 40300, runs up                      979700   (not on the chart)
      add the subtrahend back, with carriage       020000
  prevent: result [2, 0, 1], remainder 200 (exact); 11 states written (chart 11); position by position 11 of 11; chart states found in order 11 of 11
      subtract 10000                               030601
      subtract 30000                               000601
      subtract 50000, carriage prevented           050601
      return the subtrahend, without carriage      000601
      step up                                      006010
      subtract 41000, carriage prevented           065010
      return the subtrahend, without carriage      006010
      step up                                      060100
      subtract 40100                               020000
      subtract 40300, carriage prevented           080700
      return the subtrahend, without carriage      020000

Counts on the chart cases (events of this model; not times):

| Case | Way | tries | operations | subtractions | overshoots | restores | steps | feels | decisions | teeth | carriage |
|---|---|---|---|---|---|---|---|---|---|---|---|
| 9889 ÷ 49 (F/021–024) | feel | 6 | 5 | 3 | 0 | 0 | 2 | 9 | 0 | 39 | 1 |
| 9889 ÷ 49 (F/021–024) | restore | 6 | 11 | 6 | 3 | 3 | 2 | 0 | 0 | 117 | 13 |
| 9889 ÷ 49 (F/021–024) | prevent | 6 | 11 | 6 | 3 | 3 | 2 | 0 | 6 | 117 | 1 |
| √40601 (F/026–029) | feel | 6 | 5 | 3 | 0 | 0 | 2 | 8 | 0 | 9 | 0 |
| √40601 (F/026–029) | restore | 6 | 11 | 6 | 3 | 3 | 2 | 0 | 0 | 43 | 10 |
| √40601 (F/026–029) | prevent | 6 | 11 | 6 | 3 | 3 | 2 | 0 | 6 | 43 | 0 |

Other cases (F/007's pasted working: root 999999 of 999998000001, inferred):

| Case | Way | tries | operations | subtractions | overshoots | restores | steps | feels | decisions | teeth | carriage |
|---|---|---|---|---|---|---|---|---|---|---|---|
| √999998000001 | feel | 60 | 59 | 54 | 0 | 0 | 5 | 80 | 0 | 1485 | 159 |
| √999998000001 | restore | 60 | 71 | 60 | 6 | 6 | 5 | 0 | 0 | 1875 | 225 |
| √999998000001 | prevent | 60 | 71 | 60 | 6 | 6 | 5 | 0 | 60 | 1875 | 159 |
| 1012345 ÷ 99 (Vol II p 20) | feel | 16 | 15 | 10 | 0 | 0 | 5 | 16 | 0 | 180 | 19 |
| 1012345 ÷ 99 (Vol II p 20) | restore | 16 | 27 | 16 | 6 | 6 | 5 | 0 | 0 | 396 | 55 |
| 1012345 ÷ 99 (Vol II p 20) | prevent | 16 | 27 | 16 | 6 | 6 | 5 | 0 | 16 | 396 | 19 |
| 7 ÷ 7 | feel | 2 | 1 | 1 | 0 | 0 | 0 | 2 | 0 | 7 | 0 |
| 7 ÷ 7 | restore | 2 | 3 | 2 | 1 | 1 | 0 | 0 | 0 | 21 | 4 |
| 7 ÷ 7 | prevent | 2 | 3 | 2 | 1 | 1 | 0 | 0 | 2 | 21 | 0 |

The strict reading of 'if the former were smallest subtract' (ties advance):
  7 ÷ 7: 0 r 7   WRONG (true 1 r 0)
  9889 ÷ 49: 201 r 40
  98 ÷ 49: 1 r 49   WRONG (true 2 r 0)
  4900 ÷ 49: 99 r 49   WRONG (true 100 r 0)

Random operands (seed 1834), checked afterwards by host arithmetic: 9000 of 9000 runs correct (three ways × 3000)
  the strict feeler reading (ties advance): wrong on 83 of 3000

Mean counts per operation over the random operands:

| Way | tries | operations | subtractions | overshoots | restores | steps | feels | decisions | teeth | carriage |
|---|---|---|---|---|---|---|---|---|---|---|
| feel | 18.23 | 17.23 | 14.60 | 0.00 | 0.00 | 2.62 | 19.39 | 0.00 | 172.88 | 17.56 |
| restore | 18.23 | 24.47 | 18.23 | 3.62 | 3.62 | 2.62 | 0.00 | 0.00 | 262.94 | 42.43 |
| prevent | 18.23 | 24.47 | 18.23 | 3.62 | 3.62 | 2.62 | 0.00 | 18.23 | 262.94 | 17.56 |
```
