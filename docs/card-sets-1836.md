# The card sets of 31 July 1836, as a configuration, against March 1836 and December 1837

Built 29 Nov 2026 from `sources/notes/card-sets-july-1836.md` (Vol II pp 178–179; BAB/F/064x No 5,
F/065x, F/067x). **Those readings are an AI agent's, unchecked by a person, and so is everything
built on them here.** Nothing below goes beyond the note: where the note says NF, the model makes a
choice and says so. S = stated on the pages, I = implied (by the pages or by No 5), MC = a modelling
choice that no page makes.

Code: `src/cardsets.rs`, `tests/cardsets.rs`, decks in `control/cardsets/`. Proofs:
`formal/Babbage/CardSets.lean` (no `sorry`; axioms `propext`, `Quot.sound`); `Straight.lean` and `LeverFixed.lean` for §3.6. `sketch::CONFIGS`,
`sketch::DECKS` and `report_json` are unchanged: the new configurations live beside them and reuse
the card machine of `sketch.rs` card by card, as `drum.rs` does.

**Status.** Accepted 29 Nov 2026 as the July 1836 computational milestone, at `3aef8b1` (with the archival
notes that follow it). Since then the reader refuses a first set that names a column in the range reserved
for holes (from v2^30; `reserved_hole_columns_are_refused`).

**Three questions kept apart throughout.** (1) **Schedule compression**: how much shorter Babbage's own
schedule (No 5, every product by the same nine cards) is written with card sets or the lever than written
out. (2) **Minimum program size**: the shortest deck of a configuration for the mathematical table, whatever
its schedule — a different algorithm may be shorter (§3.2: a 12-card drum cycle gives No 5's table).
(3) **Expressiveness**: whether a configuration computes a function no deck of another does. A new construct
can make a computation more natural to write without making it the shortest or the fastest, and without
adding power.

**What the lever is, and is not.** The lever makes the column an instruction addresses depend on the
progress of the run (the pass, or the calculation): a forerunner of **indexed addressing**. It is not
general indirect addressing: the address is set by the mechanism's position, not by a number computed in
the store. The proved result (§3.3) is best described as **a formal separation in addressing uniformity
between alternative reconstructions of Babbage's July 1836 designs**: with the whole unbounded store as the
input, one lever deck reaches every column, and no fixed deck does. It does not show greater power for
inputs in fixed columns.

## 1. What is modelled

Two configurations, kept apart as the note keeps its candidates. Candidate B (a revolving barrel) is
not built: no page gives its rate or which wires it governs, and a barrel's finite circumference
makes its overlay periodic (note B-c, I), which the triangular schedule of No 5 is not.

| Key | Candidate | What it adds to the first cards of June–July 1836 |
|---|---|---|
| `1836-07` | S (S-c1, S-d, S-e, S-f(i)): the note's recommendation | a first set F passed again and again, with a 2nd and a 3rd set "one before the other" filling the holes of F's cards |
| `1836-07-L` | L (L1, L-d(ii), L-e) | the same F, its holes shifted by a lever that "at each backing advances laterally one hole" |

The rules, each with its status:

| # | Rule | Status |
|---|---|---|
| R1 | F is m cards of the card machine of `sketch.rs` (operation, repeated operation of 7 Mar 1836, result), read in order from the first. Some of their variables are **holes** (`@g`, `@s`, …) that the arrangement fills at each pass. | C1: S ("set to have 9 cards"; "every horizontal line … denotes a card"); the holes C5: I (No 5 rows 12 & 15, 21 & 24); the notation MC |
| R2 | Calculation k passes F k times; F backs to its first card after every pass, and the next calculation begins at F's first card. F's own motion is therefore the same at every pass. | C2: S for "once … twice / thrice … four", I for "to its first card"; C3: I |
| R3 | No number of the store or the mill reaches the arrangement; k and j are outside the store. | C4: NF of the contrary, taken as a rule (as `semantics.md` rule 10) |
| R4 | An order whose hole the arrangement leaves unfilled at a pass does not act: that card time passes as a blank. | MC (S that the 2nd set "pass[es] to a blank"; how holes of two cards combine is NF; union is S-b, MC) |
| R5 | The run ends when the arrangement is exhausted (1836-07), or is stopped from outside after so many results or card times (both). | C6: MC (how a run ended is NF) |
| S1 | The 2nd and 3rd sets are tapes that never recede. | S-c1: MC; S-d "It does not recede": S for the 3rd |
| S2 | The 2nd set's card stands before F at the first pass of each calculation and then moves on; it has one card per calculation. | S ("The 1st time No 3 passes a card of the 2nd set is to act and then pass to a blank"); one card per calculation, MC |
| S3 | The 3rd set's card stands before F at the 2nd, 3rd, … passes; it moves on one card at each passage where it acts. | S ("acts at the 2nd 3rd &c. passages … does not recede"); S-e: I |
| S4 | A card may carry the **end-of-calculation mark**: after a pass whose auxiliary card has it, the next pass is the first of a calculation (2nd set in position), otherwise a later pass (3rd set). | S-f(i): MC. Under R2 the mark does not change F's motion; it decides which auxiliary set stands before F next |
| S5 | The auxiliary cards also fill the holes of the small letters, of card 1's G_k, and of the result card. | S-g: MC (the page names only cards 3 and 6; No 5 writes no printing order) |
| L1 | A hole addresses base + stride·(position − 1), the position being j (the pass), k (the calculation) or fixed. | L-a: S for the lever's advance; the address rule, the stride, and k-indexed holes (L-e) MC |
| L2 | The lever is at hole 1 at the start of each calculation; backing stops after pass k (a stop at hole k, advanced one hole per calculation). | L-c and L-d(ii): MC (how the lever returns and how backing stops are NF) |
| L3 | A hole may act only at the first pass, only at later passes, or only at the last pass. | MC (No 5's drawing shades the first hole; unexplained) |
| L4 | The run never ends of itself; the store, and so the windows of great and small letters, is unbounded. | MC; `semantics.md` rule 12 (idealisation) |

Columns of the No 5 decks (MC): v1 C.A (the letter held over), v2 Comp2, v3 the unlabelled column,
v4 the mill; G_j in v10, v12, v14, …; the small letters a, b, c, … in v11, v13, v15, … (even and odd,
so the two windows never meet). The complement transfers of No 5's rows 2 and 7–9 are written as
plain transfers ("their meaning beyond that is not needed here", note §1.3).

The nine cards (`control/cardsets/no5-1836-07.txt`), against No 5's rows:

| Card | Order | No 5 |
|---|---|---|
| 1 | `+ v1 0 > @k`: the held letter A into G_k (first pass only) | row 1, "A⌐" in G_k |
| 2 | `+ @g 0 > v2`: G_j given off | row 3 (Comp2 receives) |
| 3 | `× @g 0 > @g`: G_j left at 0 | row 3: "the zero marked at 3" at pass 1; the 0 of "0/B in 12 & … 21" later |
| 4 | `× v2 @s > v4`: G_j times the pass's small letter | rows 2–4 (Mult) |
| 5 | `+ v10 v4 > v10`: G1 receives the running sum | rows 4–5 |
| 6 | `+ v1 0 > @h`: G_j receives the letter of the pass before (later passes only) | row 6: the B of "0/B in … 15 … 24" |
| 7, 8 | `+ v2 0 > v3`, `+ v3 0 > v1` | rows 7–8 (unlabelled column, then C.A) |
| 9 | `result @r`: the coefficient, at the last pass | MC |

The sketch machine has no "give off and leave at zero", so No 5's row 3 is cards 2 and 3 here; cards
3 and 6 are still the ones the 3rd set completes, as p 179 says.

## 2. No 5 reproduced (`tests/cardsets.rs`)

- **With letters**, `1836-07` gives B, C, D, E, each checked as the sheet writes it: B = Aa,
  C = Ba + Ab, D = Ca + Bb + Ac, E = Da + Cb + Bc + Ad (`no5_by_sets`). The run is 4 calculations, 10
  passes, 90 card times (9·4·5/2), and ends with its sets.
- **Against the rows** (`no5_rows`), row 9(j − 1) + r of group k being card r of pass j of
  calculation k: A enters G_k at row 1 of every group, and card 1 is blank at later passes; G1 goes to 0
  at row 3 of every group; in group 2, G2 is 0 at row 12 and B at row 15; in group 3, G2 is 0 at 12 and
  C at 15, G3 0 at 21 and B at 24; G1 holds Ca, Ca + Bb, D at row 5 of the three passes of group 3,
  and Da, Da + Cb, Da + Cb + Bc in the cut-off group 4; at the start of group 4 G1…G4 hold D, C, B, A.
  Every great-letter entry the note transcribes for these rows is matched (the complement columns
  of rows 2 and 7–9 are not modelled as complements). The vertical strokes and the "1 1 2 1 1 1"
  tallies (unexplained, note §5) are not modelled.
- **With numbers** (`no5_with_numbers`), p 176's check: A = a = 1, the rest 0, gives unity, 1, 1, 1, 1;
  A = a = b = c = d = 1 gives 1, 2, 4, 8 ("in geom. progress"); other numbers agree with the
  recurrence.
- **The lever** (`lever_and_sets_agree`): `1836-07-L` gives the same four coefficients with the same
  trace card for card, and runs on (F, G, … checked to the sixth with letters e, f). Its schedule for
  four calculations written into sets (`lever_to_sets`) is exactly the 2nd and 3rd sets of the
  1836-07 deck: "they differ only in how the schedule is stored" (note §3.5), now a tested statement
  for finite runs.

## 3. Separation

The three kinds of difference are those of `docs/super-barrels.md` §5: **instruction set** (an
earlier configuration refuses a deck), **program size** (it needs a longer deck for the same
results), **expressiveness** (no deck of it computes the same function).

### 3.1 Instruction set (tested: `which_configurations_accept_which_decks`)

| Deck | drum-1835 | drums-1836-02 | drums-1836-03 | cards-1836 | 1836-07 | 1836-07-L | 1837-12 | 1838-05 |
|---|---|---|---|---|---|---|---|---|
| `no5-1836-07` (sets) | no | no | no | no | **yes** | no | no | no |
| `no5-lever`, `window-lever` | no | no | no | no | no | **yes** | no | no |
| No 5 unrolled (`unroll`, either) | yes | yes | yes | yes | yes | yes | yes | yes |
| `no5-recurrence-1835` | yes | yes | yes | yes | yes | yes | yes | yes |

For plain decks (the drum decks and the whole card suite of `sketch.rs`), 1836-07 and 1836-07-L
accept exactly what `cards-1836` accepts, and 1837-12 accepts everything `cards-1836` accepts.

So the card sets are a difference of instruction set against every other configuration, including
December 1837, whose cards have no holes and no auxiliary sets. Each card-set configuration also
refuses the other's arrangement (MC: they are kept apart as variants). A first set may not hold a
backing card, a combinatorial card or a letter row (December 1837 and later). 1836-07 and its
alternative accept exactly the plain decks the first cards accept, and run them as the first cards
do (I: nothing is said to have been lost).

### 3.2 Program size (tested: `unrolling`, `unrolled_store_drum_load`; proved: `unroll_equiv`)

A run of K calculations is P = K(K+1)/2 passes and **m·P = 9·K(K+1)/2 card times**, as the note
argues. `unroll` writes it out as a fixed-sequence deck: F once for each pass, its holes filled. Left
out are the blanks (in No 5, card 6 at a first pass, card 1 at later passes, card 9 except at a last
pass), so the deck has 7P + K cards; with a blank card for each blank it is exactly m·P. Under
`cards-1836` and `drums-1836-03` (one cycle) and as a halting deck of `1836-03`, the unrolled deck
gives the same results and the same store as the card-set run, for K = 1…4 (sets) and K = 1…7 (lever).

| K | 1836-07 deck (F + tapes) | 1836-07-L deck | card times | unrolled deck |
|---|---|---|---|---|
| 1 | 9 + 1 | 9 | 9 | 8 |
| 2 | 9 + 3 | 9 | 27 | 23 |
| 3 | 9 + 6 | 9 | 54 | 45 |
| 4 | 9 + 10 = 19 | 9 | 90 | 74 |
| K | 9 + K(K+1)/2 | 9 | 9K(K+1)/2 | 7K(K+1)/2 + K |

Three things follow, and the third qualifies the first two.

- **1836-07 (sets) saves a constant factor, not an order.** Its tapes carry one card a pass, so its
  deck grows as K²/2, against 3.5K² cards (4.5K² card times) for the straight-line deck: about 7
  times shorter for large K, never more than m = 9. Only the lever's deck stays at m cards whatever K, an unbounded saving.
- **Capacity of the store drums (kept apart from size).** In the unrolled deck G1 takes
  K² + 5K + 1 studs (Vol II p 129's way of counting); against Babbage's supposed 200 a variable, the
  drums would hold No 5 only to K = 11. Cards hold any K. That is capacity, not expressiveness.
- **Against the function, not the schedule, the drums are not longer.** With n small letters the
  No 5 table satisfies a recurrence of order n, and a fixed recommencing cycle of 3n cards gives it
  for ever: `no5-recurrence-1835`, 12 cards for a–d, accepted by the great drum of 1835, gives
  exactly the lever's table while the higher small letters are zero (`windows_and_locality`). To
  produce K coefficients it passes 12K cards, fewer than the card sets' 9K(K+1)/2 for every K ≥ 2. What the card sets
  shorten is one way of writing the computation — the one in No 5, every product by the same nine
  cards — not the shortest deck for the table. Not shown: that no shorter drum deck exists.

**Proved** (`formal/Babbage/CardSets.lean`). A pass machine is defined on its own terms (`pmove`,
`prun`): F's card r, completed by a mechanism, then the next card; after the last, back to the first
while the mechanism advances. The lever (`lever`, `linst`) and the sets (`setsAdv`, `sinst`, the
mark choosing which set stands before F) are two mechanisms. `unroll_equiv`: for every F, every
mechanism, every `Arith`, store and wheels, and every n ≤ K·m, the card machine of `Machine.lean`
after n cards of `unroll … K` stands at card n with the pass machine's store and results after n
moves, or both have erred. `unroll_halts`: it then halts. `unroll_accepted`: every configuration of
`Machine.lean` accepts the unrolled deck (it has only operation, repetition and result cards).
`sets_unroll`, `lever_unroll` are the two instances. In Lean a blank is whatever step the deck
chooses for it (`blank`); in Rust it is left out of the unrolled deck, which changes the card count
(7P + K against m·P) but nothing else.

### 3.3 Expressiveness

**1836-07 (sets) against the drums and the first cards: no difference, proved.** Every run of a
1836-07 deck is finite (its tapes are), and by `sets_unroll` and `unroll_accepted` it is a run of a
fixed-sequence deck that every configuration accepts. Its cards are drum steps, so by `Drum.lean`'s
`trace_equiv` a drum set with those steps gives the same results in its first cycle. The translation copies each repetition card
as it stands, with its count from a number card or from a column, so it holds **under both readings
of rule 3a**: a deck that reads its counts only from number cards becomes one that does too. So
1836-07, on the recommended reading, is a difference of instruction set and of program size against
`drums-1836-03` and `cards-1836`, and **not** of expressiveness.

**1836-07-L against the drums, the first cards and every configuration of `Machine.lean`: a
difference, proved, for one way of taking the input.** The one-card lever deck `window-lever`
(`result @w`, `@w = v100 j`) gives off v100; v100, v101; v100, v101, v102; … (`window_computed`,
`lever_reaches`: every column from v100 on is read). `run_local`: a deck of the card machine reads
only the columns its cards name, for every deck, with or without combinatorial and backing cards,
and whichever reading of rule 3a (a count is a number card or a named column). So
`window_not_computed`: for any numbers with two distinct values, no deck of `Machine.lean` — 1836,
December 1837, 30 May 1838 or `not-found` — gives off that table for every store; `window_not_drum`:
nor does any drum. The No 5 deck shows the same thing for the job itself: for every N tested
(1…8), a change to the N-th small letter alone changes the N-th coefficient under the lever, and the
fixed-width drum deck ignores every small letter beyond its width (tested, not proved).

What this does and does not establish:

- **It rests on the input convention.** The function is taken from the whole store (`semantics.md`
  rules 12 and 15: an unbounded store, inputs placed in it before the first card) to the table. A
  fixed deck names finitely many columns, so it cannot respond to arbitrarily many; the lever's
  addressing can. The separation is of **uniformity**: one lever deck for every width of input,
  against one fixed deck per width.
- **For inputs confined to a fixed set of columns, no separation is shown.** For No 5 with n small
  letters there is a drum deck (above). For an arbitrary lever deck with a fixed input, the question
  is open. It is not trivial: the lever writes an unbounded window, which a drum, with its fixed
  columns, could keep only by coding many numbers into a few. And under the store reading of rule 3a
  with Model D, the drums are already general: `Trap.lean`'s `trapDeck37` is operation and
  repetition cards followed by one return to card 0, which is the form of a drum deck (proved: `deck_drum37`), and it simulates any counter machine
  (`trap37_halts`; for the drum itself `drum_trap_iff`, `formal/Babbage/DrumTrap.lean`). On that reading, then,
  no configuration later than March 1836 can compute a function of fixed-width inputs that the drums
  cannot. The window separation survives because it is not about which functions of fixed inputs are
  computable.
- **The recommended candidate does not have it.** Only the lever runs endlessly with a window that
  grows. A 1836-07 deck is finite and unrolls, so it reads only the columns it names, like any fixed
  deck. Whether Babbage's arrangement was the lever or the sets (the page prefers the lever, "the
  first seems best", and adds the sets as an alternative that "would do the same thing") decides
  whether July 1836 adds expressiveness in this sense. The sources do not settle it.

**1836-07 against 1836-07-L.** For K calculations they coincide (`lever_to_sets`, tested; both
unroll). As endless tables the lever computes the window and the sets cannot (no finite deck does).

### 3.4 Against December 1837

- **Instruction set.** 1837-12 refuses every card-set deck (no holes, no auxiliary sets, no lever).
- **Does 1837-12 subsume 1836-07? By translation, yes, at a cost in size.** Every 1836-07 run is
  an unrolled deck, and 1837-12 accepts it (`unroll_accepted` for `c1837`; tested). No translation
  of the same order of size is known: December 1837 has counted backing to card 0 and a computed
  count, but no address that changes with the pass. It could repeat F under a counted group only by
  moving the window's contents rather than its addresses, which costs O(width) cards a pass, and its
  one counted group inside an endless loop (`docs/expressiveness.md` §2) has no second level for the
  calculations. Not attempted further.
- **It does not subsume the lever.** `window_not_computed` covers every deck of `c1837` (and of
  `c1838` and `not-found`). L/023's letter rows (`Row`, 1838) do not change this: a row chooses
  among letters written on cards, not among store columns, and its place is computed from named
  columns.
- **What 1837-12 adds beyond 1836-07: counts given by the data.** In a 1836-07 run the number of
  card times is fixed by the deck (90 for No 5, whatever the store: tested). Under 1837-12 it
  depends on the input: `factorial-1837` with 3, 5, 10 on the wheels passes 10, 16, 31 cards
  (`counts_fixed_against_counts_given`). As expressiveness, see §3.6 (proved).

### 3.6 Proved: fixed schedules against December 1837; the lever for fixed inputs

`formal/Babbage/Straight.lean` and `formal/Babbage/LeverFixed.lean` (no sorry; axioms `propext`,
`Quot.sound`, and `Classical.choice` in the whole-number separations, through core Lean's `Int`
lemmas). Conventions: **normal halting** (passing the last card; an error is not an ending), whole
numbers (`intArith`, size the absolute value), the input n placed before the first card (rule 15). Where
the input stands is a convention of its own, and the results differ with it: see §3.6.1.

- **Bounds** (`fwd_bound`: a run that only goes forward passes each card at most once). A deck of
  `c1836` (the straight-line decks, to which every run of a fixed number of passes of 1836-07 or
  1836-07-L unrolls) with counts from number cards gives off at most X^((3^(K+1))^L) from numbers
  within X (`straight_le_pow`; for the card sets `sets_le_pow`): a power of the input fixed by the
  deck. With counts from the store too: at most a tower of 2s of height 3L on X + 2L
  (`straight_le_tw`, `sets_le_tw`). Here every number card has size at most K, X ≥ K and X ≥ 2 bound the
  size of every store column, of the count on the wheels and of the results so far, and L is the
  number of cards.
- **The lever, fixed-column inputs, number-card counts, normal termination** (item 3 of §4). The
  pass machine never halts, so normal termination must be supplied; read as stopping after a number
  of passes fixed by the deck, the lever adds nothing: `lever_in_1836` (the unrolled deck is a
  `c1836` deck that halts with exactly the lever's store and results, or errs with it, from every
  store; it keeps number-card counts, `lever_constReps`). **Open:** the lever's endless table from
  fixed-column inputs against a drum's table (counts from number cards, no Model D). The lever can
  write and read back an unbounded window, which a drum with finitely many columns could only imitate
  by coding many numbers into a few; no such coding, and no impossibility proof, is known. A lever
  whose stop is set by the data is not on the pages and is not modelled.


### 3.6.1 Three input conventions

Each convention fixes the state before the first card (card 0, no results yet) and gives the **same**
state to both sides. "Gives 2ⁿ" means: for every n ≥ 1 the run halts (passes its last card) with 2ⁿ among
its results; the negative results say that for each deck there is some n ≥ 1 at which it does not.

**(a) Input in the store only: an ordinary comparison of computations.** n in fixed store columns,
nothing on the wheels.
- *Theorems:* `empty37_le_pow`, `empty37_le_tw`. For every deck accepted by **December 1837**, started at
  card 0 with **nothing on the wheels** from any store within X: if it halts, everything it gives off is
  within X^((3^(K+1))^L) (counts from number cards) or `tw (3L) (X + 2L)` (counts from the store too), with X, K, L as above:
  the same bounds as for the `c1836` decks (`straight_le_pow`, `straight_le_tw`).
- *What they show:* a result about the December 1837 design. Its combinatorial card cannot stand before
  a counted backing to card 0, so a run from empty wheels meets a counted backing with empty wheels and
  errs; a halting run passes no backing card and only goes forward. Under this convention a halting
  December 1837 run grows no faster than a straight-line deck, and these bounds do not separate December
  1837 from 1836: the separations of (b) need n on the wheels.
- *What they do not:* they are bounds, not equality of what is computed; that each December 1837 deck
  from empty wheels computes what some `c1836` deck computes is not proved. The 2ⁿ corollary is stated:
  `no_two_pow_1837_empty` — no December 1837 deck with counts from number cards gives 2ⁿ for every n ≥ 1
  from `storeInit n` (n in v0, empty wheels); the 2↑↑n analogue follows the same way but is not stated.
  Runs that do not halt, or err, are outside them. **They rest on normal halting**: the December 1837
  arrangement of `expressiveness.md` §2 ends with an unconditional backing and so never halts normally,
  and under Model D, with counts from the store, December 1837 simulates counter machines
  (`trap37_halts`). The bounds cover `wheels = none`; a count of 0 on the wheels would also err at a
  counted backing but is not in the hypothesis.

**(b) Input in the store and on the wheels: a comparison with preinitialised control state.** The
initial state `dblInit n`: n in v0, 1 in v1, every other column 0, n on the wheels. A `c1836` deck has no
card that reads the wheels, so it sees n through v0; the December 1837 witnesses read n from the wheels
and never read v0.
- *Theorems:* `sep_numcards` (counts from number cards on both sides): `dblDeck`
  (`× v1 2 > v1; back counted; result v1`), accepted by December 1837 and with no repetition card, halts
  from `dblInit n` with the single result 2ⁿ for every n ≥ 1 (`dbl_halts`); every `c1836` deck with
  counts from number cards has an n ≥ 1 at which, from `dblInit n`, every result it gives off on halting
  is less than 2ⁿ in size (`no_two_pow_1836`). `sep_store` (counts from the store allowed on both
  sides): `towerDeck`, accepted by December 1837, halts from `dblInit n` with the single result 2↑↑n for
  every n ≥ 1 (`tower_halts_dbl`); every `c1836` deck, whatever its counts, has an n ≥ 1 at which, from
  `dblInit n`, every result it gives off on halting is less than 2↑↑n (`no_tet_1836`). For the card sets
  and the lever, any mechanism, a number of passes P fixed by the deck, the pass machine started with
  the store of `dblInit n` (it has no wheels): `sets_no_two_pow` (the unrolled deck with counts from
  number cards), `sets_no_tet` (any counts), `lever_no_two_pow`.
- *What they show:* with n readable by both sides, December 1837 gives functions that no straight-line
  deck gives, and so that no fixed number of passes of July 1836 gives. It is a difference of growth
  given the preset wheels: the 1836 side has n and still cannot reach 2ⁿ (resp. 2↑↑n); December 1837
  reaches it only through n on its wheels (see (a)).
- *What they do not:* the 1837 side also starts with its control state set to n, which no 1836 card
  can use; by (a), without that the bounds do not separate the two. They concern halting runs; an
  endless table, or results given off before an error, are outside them. Whole numbers only.

**(c) Input on the wheels only: access to control state.** The initial state `towerInit n`
(`GrowthStore.lean`): 1 in v1, every other column 0, n on the wheels and in no column.
- *Theorems:* `sep_wheels_only`: `towerDeck` halts from `towerInit n` with the single result 2↑↑n for
  every n ≥ 1 (`tower_halts`); every `c1836` deck, whatever its counts, has an n ≥ 1 at which, from
  `towerInit n`, every result it gives off on halting is less than 2↑↑n (`no_tet_1836_wheels_only`);
  `sets_no_tet_wheels_only` for a fixed number of passes of the card sets or the lever, from the store
  of `towerInit n`.
- *What they show:* only that December 1837 can read its combinatorial wheels and 1836 cannot. The 1836
  side never sees n: its run is the same for every n.
- *What they do not:* anything about growth. Since the 1836 run is the same for every n, the same
  argument would separate the two on n ↦ n (argued, not proved). They are kept as the earlier form of `sep_store`, under its present name.

### 3.5 Summary

| Pair | Instruction set | Program size | Expressiveness |
|---|---|---|---|
| drum-1835 / drums-1836-02 → drums-1836-03 | the repeated operation (tested, `drum.rs`) | — | not examined here |
| drums-1836-03 ↔ cards-1836 | none (tested; same rules) | — | none (proved, `Drum.lean`) |
| cards-1836 / drums-1836-03 → 1836-07 (sets) | yes: card sets (tested) | yes: about m-fold, a constant factor (tested; unrolling proved) | **none** (proved: every run unrolls, under both readings of rule 3a) |
| cards-1836 / drums-1836-03 → 1836-07-L | yes (tested) | yes: m against m·K(K+1)/2, unbounded (tested; proved) | **yes, for the whole store as input** (proved: `window_not_computed`, `window_not_drum`, under both readings); for fixed-width input, none for a number of passes fixed by the deck (proved, `lever_in_1836`), endless tables open; none for No 5 (tested) |
| 1836-07 ↔ 1836-07-L | each refuses the other's arrangement (MC) | the lever's deck is fixed, the sets' grows (tested) | the same for finite K (tested); the lever's window beyond the sets (proved, as above) |
| 1836-07 → 1837-12 | 1837-12 refuses card sets (tested) | 1837-12 needs the unrolled deck (tested, proved accepted); nothing shorter known | 1837-12 computes 2ⁿ (counts from number cards) and 2↑↑n (counts from the store) from n in v0 and on the wheels, beyond every 1836-07 run of a fixed number of passes from the same state (proved, §3.6.1 (b)); with the input in columns only and empty wheels, 1837-12 obeys the straight-line bounds (proved, `empty37_le_pow`, `empty37_le_tw`, §3.6.1 (a)) |
| 1836-07-L → 1837-12 | as above | as above | 1837-12 does not compute the window (proved); 1837-12 gives 2ⁿ from n in v0 and on the wheels (the lever from the same store), beyond every fixed number of lever passes (proved, `lever_no_two_pow`; lever runs themselves do not halt) |

## 3.7 The notations before No 5 (`sources/notes/f061-063-july-1836.md`)

Read 29 Nov 2026 by an AI agent, unchecked by a person; the No 1 heading and the F/061x count re-cropped and
compared with the images in a second AI reading.

- **F/061x (26 July 1836, `217/449`) and F/063x (29 July, `217/457`)** work the series straight through with
  two mills: no groups, no passes. F/061x is headed by the count "40 × 39 / 2 = 780 × 4 = 3120" (read as
  written; that it counts cards for 40 coefficients is an uncertain inference).
- **F/062x is "No 1", 29 July (`217/453`)**: the same series with one mill, each group a 5-card head and a
  **9-card unit written out k − 1 times** — the passes first appear here, two days before No 5. Faint strokes
  stand at the row before each pass of the unit begins: k − 1 strokes in group k, none in group 1.
- **No 5's strokes, re-read:** at rows 5 and 9 (group 2) and 5, 9, 18 (group 3); none in group 1; group 4 is
  unfinished (no strokes, no row numbers). Rows 9 and 18 are the backings (a strong inference, by No 1's
  rule); the stroke at row 5 of the first pass is **open** (carried over from No 1's head, or a first-pass
  action: the 2nd set, or the lever's extra advance). No 3's "1 1 2 1 1 1" tallies stand on the 2nd and 3rd
  of its four passes, the "2" on the "+a" row; undecided between card times and repeated passes.
- **Not found on F/061x–F/063x:** a lever or hole bar, a second or third set, a barrel or studs, a pass count,
  or a mark at the end of a group. The hole bar first appears on No 5.
- **Conclusion: no mark decides between the sets (S), the lever (L) and the barrel (B)**, or between the two
  readings of the lever's "advance with it". One weak point against a lever-only reading: in No 1, as in
  No 5, the small-letter addresses step from pass to pass as well as the great-letter ones, while p 178 gives
  the lever only "the great letters" (an argument from silence). No 2 was not found.

## 4. Open questions

1. **Which candidate.** The sets or the lever decides whether July 1836 adds expressiveness (§3.3).
   The pages give both ("the first seems best"; the sets "would do the same thing"). F/061x–F/063x
   have since been read (§3.7): no mark on them decides it.
2. **The unexplained marks.** The vertical strokes of No 5 (rows 5, 9 of group 2; 5, 9, 18 of group
   3) and No 3's tallies "1 1 2 1 1 1" may record when the auxiliary sets move. If so, rule S4 (the
   end-of-calculation mark) and the one-card-per-pass tapes (S2, S3) could be replaced by what they
   record. They should be read at full scale.
3. **Fixed-width separation.** Is there a lever deck with inputs in fixed columns whose endless table
   no drum deck gives, with counts from number cards only? Under the store reading with Model D the
   answer is no (§3.3, `drum_trap_iff`); for a number of passes fixed by the deck, normal halting, the
   answer is no (`lever_in_1836`, §3.6); for endless tables otherwise, open.
4. **Straight-line growth bounds in Lean.** Done (§3.6: `straight_le_pow`, `straight_le_tw`,
   `sep_numcards`, `sep_store`).
5. **The 1842–1843 configurations** (`Note43.lean`) are not covered by `run_local`; their new card
   reads a named column, so the window argument should carry over (argued).
6. **Blanks.** How an auxiliary set's "blank" combines with F's card (R4) is not on the page; a
   different rule (e.g. a blank hole addressing a default column) would change the deck, not the
   unrolling theorem.
