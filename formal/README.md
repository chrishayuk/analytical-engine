# formal: the control machine's theorems, in Lean

A Lean 4 model of the control machine of the Sketch Books (`src/sketch.rs`)
and theorems about what its dated configurations can compute. It uses only
Lean's core library (no Mathlib). Build it with `lake build`; CI checks that
there is no `sorry` and that the main theorems use only the axioms
`propext` and `Quot.sound`. The concrete instances for whole-number
division and for fractions (`intSized`, `ratSized` and what uses them) also
use `Classical.choice`, through core Lean's lemmas on `Int` division and
`Rat`.

The rules the model follows, and which of them are readings or
idealisations rather than what a page says, are in `docs/semantics.md`. What
the theorems mean for Babbage's mechanisms is in `docs/expressiveness.md`
§4.

| File | Contents |
|---|---|
| `Babbage/Machine.lean` | Cards, states, one step, runs; the configurations of 1836, Dec 1837, 30 May 1838 and `not-found`, and the rule each accepts. Generic in the numbers of the mill. |
| `Babbage/Termination.lean` | `never_halts_from_start` (A): a deck with an unconditional backing card never halts from its first card. `ends_of_counted` (B): with counted backing only and no combinatorial card inside a counted group, every run ends. `halting_dichotomy`: the two together. |
| `Babbage/Growth.lean` | One card's growth (`step_inv`), the cards in one phase (`phi_step`), and the bound through a run (`out_le_Q`), for repetition counts from number cards (`ConstReps`). |
| `Babbage/Tower.lean` | `tower_halts`: `control/tower-halting.txt` is accepted by the configuration of Dec 1837 and halts with 2↑↑n for every n ≥ 1, its repetition count read from the store. |
| `Babbage/GrowthStore.lean` | C3, with repetition counts from the store: one card's growth (`step_invS`), `out_le_ptw` (at most 2(L + 1) tetrations on the input plus a constant) and `no_pentation`: no deck of the pages halts with 2↑↑↑n for every n. `tower_below_pentation` applies it to the deck of `tower_halts`. |
| `Babbage/RatSize.lean` | `ratSized`: exact fractions (core `Rat`, size the larger of the absolute numerator and the denominator) satisfy the size condition; `no_tetration_rat`, `no_pentation_rat`. |
| `Babbage/Separation.lean` | `out_le_tower` and `no_tetration` (C1): with repetition counts from number cards, no deck of the pages halts with 2↑↑n for every n. `intSized`: whole numbers satisfy the size condition. `towerDeck_not_constReps`: the deck of `tower_halts` differs only in where its count comes from. `no_tetration_eventually`: the same, for every n from some point on. |
| `Babbage/Classes.lean` | December 1837 against 30 May 1838. `halt_within_1837`: where backing goes only to the first card, a halting run passes its cards in one loop, at most (w + 1)(L + 1) of them with w on the wheels at the start. `out_le_dexp_1837` and `no_triple_exp_1837`: with counts from number cards, nothing beyond 2^2^(linear), so no 2^2^2^n. `out_le_tet_1837` and `no_tet_exp_1837`: with counts from the store, nothing beyond a tetration of linear height, so no 2↑↑2ⁿ. `triple_halts_1838` and `tet_exp_halts_1838`: decks of May 1838 that give 2^2^2^n and 2↑↑2ⁿ (`tripleDeck_refused_1837`; the second follows from `no_tet_exp_1837`). |
| `Babbage/Minsky.lean` | Counter machines translated into decks (`compile`, as `src/minsky.rs`): `compile_accepted` by `not-found`, `compile_refused` by every configuration with rule 8, `compile_halts` and `machine_halts_of_compile`, so the deck halts exactly when the machine does and gives off its counters. |
| `Babbage/Trap.lean` | Model D, a stop at an operation the mill cannot do read as the end (`TrapStops`). With every backing counted a trap adds nothing (`reach_le_tower`, `reach_le_ptw`, `no_tetration_reach`, `no_pentation_reach`). With the unconditional backing card a counter machine translates into a deck of 30 May 1838 (`trapDeck_accepted`, `trap_halts`, `machine_halts_of_trap`), and, with repetition counts from the store, of December 1837 (`trapDeck37_accepted`, `trap37_halts`, `machine_halts_of_trap37`). |
| `Babbage/Note43.lean` | The configuration of the published accounts, 1842–1843 (`docs/published-control-1843.md`): one new card, a backing effective while a column is greater than zero (Note G's V₁₀), with `step43_lift` showing every older deck runs as before. `halts43`, `machine_halts_of_43`: counter machines translate into decks that halt by passing their last card exactly when the machine halts; `deck43_plain`: those decks have only operation cards, result cards and the new backing; `deck43_accepted`, `deck43_refused`. |
| `Babbage/Note43.lean` (Reading B) | `Card43.aheadIf`, a forward course taken when a result is zero. `haltsB`, `machine_halts_of_B`: counter machines translate with forward courses and one unconditional backing; `deckB_plain`, `deckB_accepted` (every configuration with backing cards, December 1837 included), `deckB_refused`. The halting arguments are generic (`haltsG`, `machineG`). |
| `Babbage/Multi.lean` | `run_expand` (for `Machine.lean`'s `run`, from the block's first card; it lifts to `run43` by `step43_lift`, not stated): an operation with several destinations is the operation into the first and a copy into each other, for any numbers in which adding 0 changes nothing (`intArith_copy`, `ratArith_copy`). |
| `Babbage/Mill.lean` | The figure-wheel multiplication of `scripts/f_control.py`, at the level of tooth turns (one tooth forward or back, a warning on passing 9 to 0, a running up): `give_off_retain` (nine rows leave the giver at zero, the retaining wheel with its figures); `add_band` (give off into the product, then carriage, is exact addition when the sum fits; the carriage stops by itself); `step_band`, `step_multiplier` (a step multiplies by ten, the top figure leaving the axis, onto K for the multiplier); `countDown_spec`, `add_loop` (K at d gives exactly d additions, then its running up, K left at 0); `multiply_correct`, `multiply_invariant`, `multiply_lists` (the controller ends after 2p + ΣM + 1 decisions with the product a · value M, after p + ΣM bands, nothing carried out, when a · value M < 10ⁿ, e.g. n ≥ len A + len M). Rows and carriage rounds are given cage by cage (argued equivalent to `execute`'s loop, not proved); the bolting and E0–E3 are not modelled. Uses `Classical.choice` (through `grind` and case analysis). |
| `Babbage/DivNoCarry.lean` | The overshooting bands of division without table (BAB/F/021–024, `scripts/f_div.py`, `docs/f-div-rules.md` T-D1–T-D3), at the level of tooth turns, carriage prevented (no warning acted on, so warnings are not modelled): `subRows_cage`, `subRows_cage_int` (after the nine rows of subtraction each remainder cage `j` in the divisor's reach, offset `k`, is `(a_j − d_{j−k}) mod 10`, the rest untouched); `give_off_retain_div` (the giver ends at zero, the retaining wheel holds the divisor); `sub_nocarry_add_nocarry` (subtracting, then adding from the retaining wheel, both without carriage, restores every cage of the remainder, for figures 0–9 and any offset); `ex_0089`, `ex_0890`, `ex_4000` (0089 − 4900 gives 0,6,1,8,9; 0890 − 4900 gives 0,6,9,9,0; 4000 − 4900 gives 0,0,1,0,0; each restored, by `decide`). Rows given cage by cage, argued equivalent to `Mill.give`'s loop, not proved; the bands with carriage and the quotient are not modelled. |
| `Babbage/Overshoot.lean` | The overshoot decision H-OD (`scripts/f_overshoot.py`, `docs/f-overshoot-hypothesis.md`), for wheels of n cages with figures 0–9: after the subtraction without carriage (`subFig`, `(a_i − b_i) mod 10`, equal to `DivNoCarry`'s rows at offset 0 by `subRows_eq_subFig`; warnings `a_i < b_i`), the borrow recursion from local state (generate = warned, propagate = at 0 and unwarned, `prop_iff`: a_i = b_i) equals the script's "warned cage with only unwarned zeros above it" (`overshootTop_eq`), and `overshoot_iff`: it is true exactly when val a < val b. `borrowCarriage_spec`, `no_overshoot_exact`: n rounds of borrowing (each warned cage turns the one above back a tooth, 0 to 9 setting a warning) leave no warning and give val a − val b exactly when there is no overshoot, the tens' complement with one borrow out of the top when there is. `ex_04000`, `ex_09889`, `ex_00089`, `ex_50000`, `ex_10000` by `decide`. Shows the rule is correct arithmetic, not that Babbage's mill used it; the mechanism that reads zeros and warnings is not modelled. |
| `Babbage/SRT.lean` | One controller for division and square root (`scripts/f_srt.py`, `docs/f-srt.md`), **conditional on H-OD**: the controller's decision `od` is a parameter and the main theorems assume `H_OD : od = Overshoot.overshoot`. The band loop itself (`figLoop`: subtract without carriage, decide, borrow or restore, 10 bands at most per figure; `ctrl`: figure after figure with step-up), at the cage-by-cage level of `f_srt.py`. `success_path` (no overshoot: the borrows leave R − S·10^off exactly, cages below off untouched; `subRows_eq_subFig_off` links `DivNoCarry`'s rows to `subFig` at any offset); `overshoot_path` (overshoot iff R < S·10^off; subtract-then-add without carriage restores R, by figures and by tooth turns); `bumpD_spec`, `nextD_spec` (D gains exactly 2; becomes (D − 1)·10 + 1); `figure_terminates_HOD` (with R < 10·S·10^off: at most 10 subtractions, figure R / (S·10^off) ≤ 9, remainder R mod (S·10^off), subtrahend unchanged); `divide_correct_HOD` (d > 0, a < d·10^m, d·10^m ≤ 10^n: m figures reading a / d, remainder (a mod d)·10^(m−1)); `sqrt_correct_HOD` (x < 100^m, n ≥ 2m + 1: m figures reading `isqrt x`, remainder (x − isqrt x²)·10^(m−1)); `warnings_from_teeth` (the warnings the borrows start from are those set by DivNoCarry's tooth turns, any offset); `ex_div_9889`, `ex_sqrt_40601` by `decide`. Not proved: H-OD itself (the mechanism reading zeros and warnings); the number of figures and first alignment are supplied. Uses `Classical.choice` (through `grind` and case analysis). |
| `Babbage/Drum.lean` | The drum of 1835–1836 against the first cards (`src/drum.rs`, `docs/super-barrels.md` §5). A drum machine of its own (`Drum.move`, `Drum.drun`: steps are operations, the repeated operation or results; a move executes the step and advances, after the last step back to the first; no halt; a failure of the mill is an error), not defined through `step`. `trace_equiv`: for every list of steps, `Arith`, store, wheels and earlier results, `n` moves of the drum from its first step and `n + n / L` cards of `Machine.lean`'s `run` on `steps.map toCard ++ [Card.back 0 false]` (one return card per completed cycle) end in corresponding states (same position, store and results, wheels untouched), or both in error (`out_equiv`, `err_equiv`; `trace_equiv_from` from any position). `cards_never_halt`, `cards_not_halts`: the deck never passes its last card; `empty_idle`: the empty drum stands still. An equivalence of the two models on shared assumptions (same `Arith`, a drum step is one card's action), not of the machinery; extent not modelled. |
| `Babbage/CardSets.lean` | The card sets of 31 July 1836 (`src/cardsets.rs`, `docs/card-sets-1836.md`). A pass machine of its own (`pmove`, `prun`: a first set F of m cards, its cards completed at each pass by a mechanism `inst`, backing after its last card while the mechanism advances `adv`), with the two candidates as mechanisms: the lever (`lever`, `linst`: holes at base + j or base + k) and sets one before the other (`setsAdv`, `sinst`: a 2nd and a 3rd set as tapes that never recede, the end-of-calculation mark choosing which stands before F). `unroll_equiv`: for every F, mechanism, `Arith`, store and wheels, `n ≤ K·m` cards of the fixed-sequence deck `unroll … K` (F written out once a pass) and `n` moves of the pass machine end in corresponding states (card `n`, same store and results), or both in error; `unroll_halts`, `unroll_accepted` (every configuration accepts it: a run of K passes is a halting deck of 1836); `lever_unroll`, `sets_unroll`. `run_local`: a deck of the card machine reads only the columns its cards name (any configuration, either reading of rule 3a). `window_computed`, `lever_reaches`: the one-card lever deck gives off the store at b + j at every pass, so it reads every column from b on; `window_not_computed`, `window_not_drum`: no deck of `Machine.lean` and no drum gives off that table for every store (the store taken as the input; numbers with two distinct values). Not covered: inputs confined to fixed columns (then the No 5 table has a fixed drum deck, tested), the 1843 configurations (argued), the mechanism itself. |
| `Diff.lean` | Not theorems: `lake exe diff` runs decks with `Babbage.step43` (which is `Babbage.step` on the older cards) on fractions, for the differential test against Rust (`scripts/lean-diff.sh`). |

**Not proved here:**
- that `src/sketch.rs` implements this model. `scripts/lean-diff.sh` (in CI)
  runs the same decks through both and compares them: they agree on every
  deck tried (the control decks, the counter-machine decks, 2,000 random
  decks with and without the trap), which is a test, not a proof;
- that any model's functions belong to, or exhaust, a class of the
  subrecursive hierarchies: the theorems bound numbers and the cards a run
  passes, and give decks, but membership and equality are argued or open
  (`docs/growth-classes.md`);
- that `src/minsky.rs` makes the same decks as `compile`, `trapDeck` and
  `trapDeck37`; it uses the same layout and is tested against direct
  simulation;
- Minsky's theorem that two counters suffice; it is cited.

**What the theorems take as given** (from an independent review of
`formal/`, 27 Nov 2026):
- `Ends` counts an error as an ending; "halts" means passing the last card,
  and an error is not a halt (`docs/semantics.md`, rule 14a).
- The separations cover runs that halt. A table that runs on, or results
  given off before an error, are outside them.
- `result … off`, operations with several destinations, and letters are not
  modelled. They can be simulated, so the theorems are unaffected.

**Axioms.** The generic bounds use only `propext` and `Quot.sound`. The
whole-number and fraction instances, and the theorems about the Minsky and
trap decks (`compile_halts`, `machine_halts_of_compile`, `trap_halts`,
`machine_halts_of_trap`, the 1837 versions, `trapDeck_accepted`,
`trapDeck_refused_1837`, `trapDeck37_not_constReps`) and
`tower_below_pentation`, also use `Classical.choice`: through core Lean's
lemmas on division and case analysis, and in `machine_halts_gen` through a
proof by contradiction.

**"Counts from number cards"** (`ConstReps`) means *repetition* counts.
Combinatorial cards may put a computed number on the wheels in every model
(rule 4), and the May 1838 constructions use it.
