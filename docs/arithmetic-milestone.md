# The arithmetic mill: the formal milestone accepted at 1809fcc (29 November 2026)

**Closed, 29 November 2026, as a computational reconstruction.** Left open,
deliberately: the historical mechanism by which the January 1836 charts
prevent carriage on an overshoot (H-OD is unsupported as that mechanism),
and the physical machinery (bolting to gearing, gearing geometry, digit
counting). Babbage's March 1835 trial subtraction on a subsidiary axis
(Vol XIII pp 30–31) is recorded as a further strategy, not modelled
(`f-comparator-1834.md` §2a). Further work moves to an integrated
interactive mill, which exposes the strategies side by side, and then to
the super barrels.

Multiplication, division and square root of the January 1836 charts each
have a controller in Python and a machine-checked model in Lean. This page
records what was accepted, at which commit, and what it is evidence of. It
changes no result. The multiplication milestone (`f-mill-milestone.md`)
stays as it was closed; this extends it to the other two operations.

**Commit.** `1809fcc` (CI run 46208195974, success, 29 Nov 2026 00:48 UTC):
every module under `formal/Babbage/` builds, contains no `sorry`, `admit`
or added `axiom`, and CI's `#print axioms` check of the main theorems
(SRT.lean's included from this commit) shows only Lean's standard axioms. `formal/` is unchanged between 1809fcc and the commit
that adds this page.

## 1. What is proved, by module

| Operation or primitive | Module | Main theorems | Conditional on |
|---|---|---|---|
| Multiplication without table (F/018–020) | `Mill.lean` | `give_off_retain`, `add_band`, `step_band`, `countDown_spec`, `multiply_correct` (ends with a · m after p + Σd bands, within capacity) | nothing beyond capacity |
| Subtraction and addition without carriage | `DivNoCarry.lean` | `sub_nocarry_add_nocarry`: every cage restored exactly | nothing |
| The overshoot decision (H-OD) | `Overshoot.lean` | `overshoot_iff` (decision from warnings and zeros = minuend < subtrahend); `no_overshoot_exact` (exact difference, or the tens' complement with one borrow out of the top) | nothing; but H-OD is this project's rule, not a mechanism found (`f-overshoot-hypothesis.md`) |
| Division without table (F/021–024) | `SRT.lean` | `success_path`, `overshoot_path`, `figure_terminates_HOD`, `divide_correct_HOD`, `ex_div_9889` | `od = overshoot` (H-OD) |
| Square root (F/026–029) | `SRT.lean` | `bumpD_spec`, `nextD_spec`, `sqrt_correct_HOD`, `ex_sqrt_40601` | H-OD |
| Warnings from teeth | `SRT.lean` | `warnings_from_teeth`: the warning flags the decision reads are derived from individual tooth turns | nothing |

The chart cases, by computation in Lean:

| Operation | Babbage's example | Result | Chart states reproduced (Python) |
|---|---|---|---|
| Multiplication | 1028 × 201 (F/018–019) | 206628 | 5 of 5 products (4 from the marks, the 5th from band 6's words) |
| Division | 9889 ÷ 49 (F/021–024) | 201, remainder 40 (standing as 04000) | 11 of 11 states compared (the chart's 12th band, a final step to 40000, is not compared; `f-div-f021.md` reproduces all 12 remainders) |
| Square root | √40601 (F/026–029) | 201, remainder 200 (standing as 020000) | 11 of 11 scored states |

## 2. What this is evidence of, and what it is not

**Computational correctness** (established, for the models): the
controllers, as modelled, give the right answer for every input that fits
the wheels and satisfies the alignment hypotheses, and they terminate.

**Historical implementation** (not established):

- That Babbage's mill of January 1836 decided overshoots by H-OD, or by
  any mechanism that acts before the borrows. The sources of 1834 – early
  1836 learn of an overshoot from the running up (`f-overshoot-hypothesis.md`;
  Babbage proposed comparing first in Nov–Dec 1834, but the January charts
  subtract and restore). The theorems carry `_HOD` in their names for this
  reason.
- That the Python and Lean controllers are equivalent. Rows and carriage
  are cage by cage in Lean and sequential in Python; the correspondence is
  argued in module docstrings, not proved, and no run compares the two.
- The bolting (E0–E3) and gearing geometry. The Lean models name wheels
  directly.
- The number of figures of the result and the first alignment, which are
  supplied to the division and root controllers, not computed.
- The transcriptions, which are readings by coding agents, not verified by
  a person.

## 3. Where the results live

`f-mill-milestone.md` (multiplication), `f-div-track.md`, `f-div-f021.md`,
`f-srt.md` (the shared loop and its audit), `f-overshoot-hypothesis.md`
(H-OD), `f-comparator-1834.md` (the three ways of stopping a figure, run
side by side). The write-up for readers is the notebook *Reconstructing
Babbage's 1836 Arithmetic Processor* (draft, chrishayuk.com).
