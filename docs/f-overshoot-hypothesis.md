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

## Proved (29 Nov 2026)

`formal/Babbage/Overshoot.lean` (no `sorry`, standard axioms only):
`overshoot_iff` — for wheels of n cages with figures 0–9, the decision from
local state (borrow recursion bor₀ = false, borᵢ₊₁ = gᵢ ∨ (pᵢ ∧ borᵢ), with gᵢ a
warning and pᵢ a cage at 0 and unwarned after the subtraction without
carriage) is true exactly when the minuend is less than the subtrahend;
`overshootTop_eq` — the form used in `scripts/f_overshoot.py` is the same
decision; `no_overshoot_exact` — executing the borrows gives the exact
difference when there is no overshoot, and the tens' complement with one
borrow out of the top when there is; `subRows_eq_subFig` links the figures to
DivNoCarry's nine rows (offset 0 only); five cases by computation, among
them 04000 − 04900. **What it does not show:** that Babbage's mill decided
this way; warnings are defined from the figures, not from tooth turns; a
round of borrowing is cage by cage, its match with a sequential loop
argued, not proved.

## Third archive reading (29 Nov 2026; `sources/notes/carriage-drawings-2-1834-1835.md`)

A/006, A/022, A/014's lower third and Vol XIII image 61 bear on nothing
here. **Vol XIII pp 30–31, "History of contrivances for Division", dated
13 March 1835**, lists five methods in order:
(1) feelers on all snails in succession, "not fully contrived";
(2) feelers lowered when the first figures of divisor and dividend are
equal, which "caused much loss of time by making in many cases 10
subtr.ns instead of one";
(3) a **subsidiary axis**: "in case a = A sub.n made on sub.y Ax. (A′) and
if the remainder become neg. the highest fig on A′ changed to 9 and hence
lowering of pinion feeler" — **a trial subtraction on a copy, which tells
an overshoot such as 4000 − 4900 before the dividend is altered**;
(4) four further axes and three carriages, "change through 0 … instead of
snails"; (5) the method kept: subtract from the dividend itself; "When a
subt.n too much occurred the running up of 999 &c … threw in add.n [?of]
D.r and prevented regis.n". Its stated advantage: "only require the axes a
and A and the quotient and register Axis and only two carriage therefore
two divisions or even three might be carried on together".

So a mechanism that detects the overshoot before the real subtraction is
**documented, as a plan of March 1835** — by trial on a copy, not by
reading warnings and zeros — and Babbage moved past it in the same month
to learning from the running up. The one thing written as "prevented" in
1835 is the registering of the quotient figure, not carriage. **H-OD
remains unsupported as the mechanism of January 1836**, and the question
how the January charts prevent carriage in the overshooting band stays
open. Not found: any reading of a chain of 0s ahead of the borrows.

## Second archive reading (29 Nov 2026; `sources/notes/carriage-drawings-and-chart-method-1834-1836.md`, 6ef26b3)

This changes the picture. Babbage had, in 1834–35, the **ideas** a pre-test
needs, though not joined to "carriage prevented":

- **Comparison before subtraction, Nov–Dec 1834** (Vol XIII history, image
  91, written from May 1836; checked on the image): "I proposed that feelers
  should try the 1st fig. both of Div.r and dividend if the former were
  smallest subtract and proceed as before if the latter advance one fig to
  the right … If the 1st fig of each are equal feel the 2nd and so on untill
  an inequality take place". For 4000 against 4900 the feelers find 4 = 4,
  then 0 < 9: no subtraction. A comparison from the top figure down, not the
  warnings-and-zeros chain of H-OD, but the same decision.
- **A comparing mechanism, 7 March 1835** (Vol XIII p 22; history image 89,
  "a plan for finding which is largest of two numbers"): "B > A b rises /
  A > B a rises", beside an overshooting subtraction.
- **Foreseeing carriage through a chain of nines, Oct 1834** (history image
  92; A/004, 25 Oct 1834): the chain is set by the wheels' own figures before
  the carry is made. **This corrects the first reading**, which dated
  anticipation to November 1836: the idea is of October 1834; what is of
  November 1836 is the anticipating wheel.

Still not found: the same chain carrying a **borrow** through 0s, the top
of a chain being felt so that carriage is prevented, or any of these
mechanisms in the January 1836 charts — which subtract and then restore,
rather than feeling first. So: **H-OD remains unsupported as the mechanism
of the January charts; a comparison before subtraction is documented as
Babbage's idea from Nov–Dec 1834, by feelers working from the top.**

## The archive reading (`sources/notes/overshoot-detection-1834-1836.md`, e2a99af)

**No passage found, 1834 – early 1836, detects an overshoot before the
borrows are made.** In every source read, the mill learns of it from the
running up itself, the borrow coming out of the top cage, and repairs it
afterwards by adding the complement or the divisor back (Vol II p 15, 30 Nov
1835; p 47, 31 Dec 1835; p 94, 22 Mar 1836). The carriage warning detects one
wheel passing its own zero during its own motion (Vol XIII, 5 Oct 1835;
F/033), with carriage a separate stage after (Vol II p 17, 1 Dec 1835). The
first anticipating carriage found is November 1836 (N/001's draft "By
Anticip. Wh."; drawing A/040). The nearest page is Vol II p 50 (1 Jan 1836):
0 − 235 "without Car." (00875) and the pending carriages written "11110" —
the shape of 4000 − 4900, with no mechanism for reading the pending
carriages before they are made.

So **H-OD is not supported for January 1836**, and it is not refuted: the
1834–35 carriage drawings (A/003, A/004, A/006, A/014, A/022) and Vol XIII's
1834–early 1835 history were not read. The tension stands: the charts of
13–15 January write "Carriage prevented" in exactly the overshooting bands,
which a mill that learns of the overshoot only from a running up during
carriage could not do — unless the charts were written knowing the result.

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
