# Before the punched card: the milestone closed at aec7f6c (29 November 2026)

**Closed, 29 November 2026, as a computational and mathematical reconstruction.** This page
records what was accepted, at which commit, and what it is evidence of. It changes no result.
The unresolved questions in §3 stay open on purpose. Closing the phase does not settle them,
and none of them is needed for the results in §1.

**Commit.** `aec7f6c`. CI run 46314322976 succeeded on 29 Nov 2026 at 21:50 UTC. At that commit:

- every module under `formal/Babbage/` builds;
- no module contains `sorry`, `admit` or an added `axiom`;
- CI's `#print axioms` check shows only `propext`, `Quot.sound` and, for some theorems,
  `Classical.choice`.

The reader-facing write-up is the notebook *Before the Punched Card: How Powerful Was Babbage's
Engine?* (chrishayuk.com, version 1.0, pinned to `aec7f6c`; site PR #89).

**Source readings.** Every manuscript reading behind these results was made by an AI agent. No
person has checked them. That includes Vol XIII, Vol II pp 129 and 178–179, BAB/F/061x–067x and
the general arrangements A/018–A/020, A/026 and A/027.

## 1. What was accepted

| Result | Where | Status | Conditional on |
|---|---|---|---|
| The drums of 1835 and Feb 1836 order the same decks as the first cards: n drum moves correspond to n + ⌊n/L⌋ cards | `Drum.lean` (`trace_equiv`, `out_equiv`, `err_equiv`) | proved | reading A of the drum (`super-barrels.md` §5); that the two media are equivalent is a consequence of this reading |
| The March 1836 drums, with a repeated operation, simulate counter machines | `DrumTrap.lean` (`drum_trap_iff`, `drum37_count_from_store`) | proved: **conditional universality** | repetition counts read from the store; Model D (an impossible operation ends the run), which is this project's assumption and not Babbage's; unbounded columns; Minsky's counter machines |
| Without Model D the drums never halt; endings are kept apart as normal halt, trap, and a run stopped from outside | `Drum.lean`, `DrumTrap.lean` (`drum_never_halts`, `drum37_never_halts`), `src/drum.rs` (`Ending`) | proved / implemented | none |
| The card sets of 31 July 1836 compress the schedule but add no expressiveness | `CardSets.lean` (`unroll_equiv`, `unroll_accepted`) | proved | the reading in `card-sets-1836.md` |
| The moving lever gives a separation in addressing uniformity | `LeverFixed.lean`, `card-sets-1836.md` §3.3 | proved | the whole store as the input. There is no separation for inputs in fixed columns (`lever_in_1836`, `lever_no_two_pow`) |
| Dec 1837 against July 1836: 2ⁿ, and 2↑↑n with n in v0 and on the wheels for both sides | `Straight.lean` (`sep_numcards`, `sep_store`, `tower_halts_dbl`, `no_tet_1836`, `sets_no_tet`) | proved and independently reviewed | convention (b) below; the repetition assumptions are stated in each theorem |
| Dec 1837 with the input in the store only and empty wheels cannot give 2ⁿ for every n | `Straight.lean` (`no_two_pow_1837_empty`, `empty37_le_pow`, `empty37_le_tw`) | proved | normal halting; repetition counts from number cards |
| Capacity is separate from expressiveness | `src/drum.rs` (`fits_store_drums`) | implemented | stud estimate for the store drums only, not the whole drum system |

**Three input conventions** (`card-sets-1836.md` §3.6.1):

- **(a) Store only.** Dec 1837 obeys the straight-line bounds.
- **(b) Store and wheels.** Both sides get n. The separations hold.
- **(c) Wheels only.** This is an input-access result, not a comparison of growth (the
  `_wheels_only` theorems).

## 2. What this is evidence of, and what it is not

**Established for the models:** the theorems above, as stated, with their assumptions.

**Not established:**

- That Babbage designed a universal computer by March 1836. The universality result depends on
  Model D and on reading the counts from the store. Neither is found in the sources.
- What Bromley's "super barrels" covers. The reading that it means the drums as a system is
  implied, not stated (`super-barrels.md` §2). Bromley's account is not shown to be wrong.
- Which of S (card sets), L (lever) or B (barrel) Babbage meant in July 1836, and in what order
  he took them up. No mark on F/061x–064x decides either question.
- Any historical priority. See `priority-register.md` C8, which makes no priority claim.

## 3. Left open

- Sets against lever against barrel. The order of F/061x–064x.
- The stroke in row 5 of No 5.
- Whether the drums are universal with counts from number cards only.
- A table for the lever with inputs in fixed columns.
- A 2↑↑n result with the input in the store only. This corollary has not been stated.
- Drum readings (B) and (C) (`super-barrels.md` §5).
- A person's check of the manuscript readings.

## 4. Where the results live

- `super-barrels.md`: the drums and their chronology.
- `card-sets-1836.md`: July 1836, the lever and the three input conventions.
- `priority-register.md` C8.
- Source notes in `sources/notes/`:
  - `super-barrels-2-1835-1836.md`
  - `super-barrels-3-1836.md`
  - `card-sets-july-1836.md`
  - `general-arrangements-drums-1835-1836.md`
  - `f061-063-july-1836.md`
