# The great drum ("super barrel"), 1834–1836, and its replacement by cards (opened 29 Nov 2026)

A research track, separate from the arithmetic milestone (`arithmetic-milestone.md`, closed).
**Central question:** did the move from the great drum to punched cards (mid-1836) change the
computational capabilities available at the application-control level? **Not assumed:** that cards
preserved or increased what the drums could do. No model is built until the semantics are specified
by the sources; alternative readings are kept apart.

Source surveys: `sources/notes/super-barrels-1834-1836.md` (first, ~40 image regions) and
`sources/notes/super-barrels-2-1835-1836.md` (second, ~29 regions: Vol XIII pp 136–151, Vol II pp 64–67,
120–121, 146–148, A/021, A/033, A/035) and `sources/notes/super-barrels-3-1836.md` (third: Vol II
pp 122–145 in full, pp 68–119 at overview), all 29 Nov 2026. Readings by a coding agent, not checked by a
person; the decisive passages of the second and third surveys (Vol II pp 65, 120, 128, 129) were re-cropped and compared
with the images in a second, independent AI reading, also unchecked by a person. S = stated, I = implied, NF = not found.

## 1. What the sources say (first survey)

| Question | Finding | Status | Source |
|---|---|---|---|
| Name | "G.t Barrel" (Vol XIII p 15, 26 Feb 1835, once), then "large drum", "great drum". **"Super" in no source read**; identifying Bromley's "super barrels" with the great drum is a working assumption | S (names); NF ("super") | Vol XIII p 15; history image 89; Vol II pp 5, 8, 14; Vol XIII p 140 |
| Levels | barrels with fixed studs "corresponding to all the cases for each axis"; a small drum per barrel, adjustable stops; a large drum "with adjustable stops which advanced a tooth at each operation" | S | Vol XIII history images 90, 89 |
| Division of labour | "Thus the large drum decided when any ⟨given⟩ operation was to be performed and what quantities were to be concerned … The small drum acting on the barrels decided the nature of the operation and which of the 4 variables" | S | image 89 |
| Signals to the drum | "Each operation at its end tells the G.t Drum to move"; "After all op.ns are done G.t Drum backs and recommences" (24 July 1835) | S | Vol XIII pp 140–141 |
| Repetition of part of a formula; a counted repetition | not at drum level | NF | — |
| Choice on a result (branching) | not at drum level; in the sources read, both looping and branching on results appear in the mill barrels from March 1836 (`c1836-control.md`) | NF (drum) | — |
| Store–mill | the cases selected are transfers: "each var. has only 2 cases 1 Rec. Add.n 2 Give off to Central" (28 Nov 1835) | I (strong) | Vol II p 8 |
| Programmability | adjustments "made from the operations required by the algebraic formula"; "the danger of error in setting" | S | history; Vol II p 5 (6 Nov 1835) |
| Replacement | "Suggested Jacards loom as a substitute for the Drums" (30 June 1836); cards "to govern the barrels of the mill and also the store Axes": **the drums replaced, the barrels kept** | S | Vol II p 146; history image 86 |
| Gains Babbage lists | easier to punch than to screw on studs; a verified formula never remade; quick change; "no backing of the drums as the Jacard paste board will circulate"; formulae preserved; "extent of formulae … almost unbounded" | S | image 86 |
| Losses | none stated | NF | — |
| First card control | cards "direct a series of operations and then recommence with the first" (10 July 1836): the drum's cycle; repeated sets of cards from 31 July 1836 | S | Vol II p 150; pp 178–179 |

## 1b. What the second survey adds

| Question | Finding | Status | Source |
|---|---|---|---|
| The February 1836 change | "About this time I gave up the gr.t central Drum under the engine and substituted small drums governed by one great wheel. ⟨or by radial ones from a central wh.l⟩ each of the 4 div.ns of Mill having one drum and each add.l ax to have a drum — This plan diminishes the [?ht] of the eng. and gives much greater extent to the drums —". So the history's "central drum" (10 Feb) **is the great drum** | S | Vol II p 65, 16 Feb 1836 |
| Why | smaller ([?height]) engine; "much greater extent to the drums". Nothing on stepping, signals, repetition or choice | S (reasons); NF (control) | Vol II p 65 |
| Drums by May 1836 | "Drums of Store only cause giving off or receiving from Central wh.l / Drums of Mill always indicate operations" | S | Vol II p 120, 23 May 1836 |
| Waiting for completion | "the great operations should be completed in the mill their results put in Store and all the numbers in mill rubbed out before proceeding to another operation" | S | Vol II p 120 |
| Choosing the next operation by a result, at drum level | not found; Babbage nowhere contrasts waiting and choosing | NF | — |
| Partial or counted repetition at drum level | not found; the formulae in view are tabulated or iterated whole (cycle of differences; A sin θ + B for θ, θ+h, θ+2h; x′ = a + bx, x″ = a + bx′) | NF (mechanism); S (formulae on the page) | Vol XIII p 138; Vol II pp 146–148 |
| A result signal (running up, sign, zero) reaching a drum | not found. The conditional on Vol II p 121 ("it will subtr. one if a tooth is opp. to it but if no tooth is opp. …") is the mill's counting apparatus, set by hand and from digit counts | NF (drum) | Vol II p 121 |
| How a whole run ends | one pass ends by backing and recommencing; how the engine stops after a run is not found | S (pass); NF (run) | Vol XIII p 141 |
| First cards: kept / removed | kept: store and mill jobs, mill barrels, recommencing cycle. Removed: backing, the drum's limit of extent, setting by studs. No loss stated | S (with I for the identity of the jobs) | history image 86; Vol II pp 120, 146, 149, 150 |
| General arrangements | A/033 (21 Apr 1836): great central wheel, mill axes and store round it, "Give off from Store"/"… Mill"; **no drum drawn**. A/021 (31 July 1835) gearing: no drum identified at overview. A/035 (12 Sep 1836): a mill barrel of "80 positions"; no drum or card in what was read | S (what is drawn); NF (drum) | `214/342`, `212/669`, `214/349` |

## 1c. What the third survey adds (Vol II pp 68–145, Feb – June 1836)

| Question | Finding | Status | Source |
|---|---|---|---|
| Drums still in use in June 1836 | "Drums of Mill" over "Count.g App.s", "Barrel of A", "for Bar. B", "for Bar. C"; a band list "Restore by backing [?barrel] / Subtraction / Addition / Differences / Square root / Division / Multiplication ⟨[?Set off by teeth in central]⟩ / Subtraction / Addition" | S | Vol II p 128, 1 June 1836 |
| Store drums sized | "one set of studs for giving off / one — receiving"; "Suppose each stud of Store [?surface] is one inch long / Sup. 200 operations on each variable / there are four vars on each [?axis] / 800 inches" → "255 inches of diameter", wound as "64 [?rings] each 4 inches diam", "16 = inch [?ht] of spiral"; "Let Drums be 30 inches high" | S (the arithmetic); I (that it bears on the replacement) | Vol II p 129, June 1836 |
| A mill drum ordering steps within an operation | sectors put into gear by a contrivance "acted on by the tooth on the drum ⟨of Mill⟩ … put out one by one as the making of the table proceeds" | S | Vol II p 69, 20 Feb 1836 |
| Result signals | zero of a counting wheel and running up act on the mill barrels A–F through "conditional arms", inside an operation ("Running up may put conditional arms before barrel of C", p 139); **none reaches a drum** | S (mill); NF (drum) | Vol II pp 132–141, June 1836 |
| Formulae written as fixed lists | "Rec. a & b — Mult a by b / send out ab …" (p 117, 11 May); "1 Receive T on Store / 2 Give off T from Store to Store and to Print.g Ax / 3 Put T … in gear with Type circle" (p 145, 22 June) | S | Vol II pp 117, 145 |
| Partial or counted repetition at drum level; how a run stops | not found; "Restore by backing [?barrel]" (p 128) is either a drum backing or a mill restore, kept apart | NF | Vol II pp 68–145 |
| Why the drums were given up | no reason or loss stated in pp 122–145; p 129's sizing (800 inches of studs for 200 operations on four variables) fits the cards' stated gain, "extent of formulae … almost unbounded", but Babbage draws no conclusion on the page | NF (reason); I (extent) | Vol II p 129; history image 86 |
| "One great wheel" (p 65) | not described; "central wheel(s)" in these months is the store–mill transfer path (pp 93, 108, 120, 130); p 128's arms from a centre carry no text | NF | — |

## 1d. The general arrangements, July 1835 – March 1836 (`sources/notes/general-arrangements-drums-1835-1836.md`)

Read 29 Nov 2026 by an AI agent, unchecked by a person (A/027's title re-cropped and compared in a second AI
reading). **None of the five sheets shows the great drum, the store drums or the mill drums.**

| Sheet | Date | What is drawn | Drum |
|---|---|---|---|
| A/018 (`212/665`) | 4 July 1835 | plans of axes with transfer cases: "N.o 1&3 Give off", "Rec.d Add.n", "Suffer Sub.n" | NF |
| A/019 (`212/666`) | 4 July 1835 | the same kind of plan; selection by height ("↑.5 gears with 3 & 4 / ↑1.0 gears with 3, 4 & f.") | NF |
| A/020 (`212/668`) | 27 and 31 July 1835 | Sketch 7* and Sketch 8, Fig. 2: mill parts only ("Multiplier or M Dividend", "Carr.e for Table", "Registering Axis", "Stepping axis A′"); the central circle empty | NF |
| A/026 (`212/674`) | 11 Dec 1835 | "Give off from Store." / "Give off from Mill."; three mill groups with unlabelled radial rectangles | NF |
| A/027 (`212/675`) | designed 18 Jan, drawn 7 Mar 1836 | five mill groups A–E; later "Count.g F. wheels" [?F.] in the mill and "Method of Stepping Designed 9 April 1836" | NF |

All five are plans (views from above). A drum "under the engine" (Vol II p 65) would lie below the central circle
and need not appear in a plan, so the absence is **weak evidence**: it neither supports nor contradicts
reading B or Bromley's looping and branching. The only counting device drawn is the mill's counting wheels
(A/027); what they connect to is not drawn. `212/676`, filed as a second image of A/027, is a different sheet:
"28 … Superposition of Motion. 16 March 1836" (A/028). The gap that remains is an elevation or section of the
engine, or a drawing of a drum; none of A/018–A/035 is catalogued as one.

## 2. Against Bromley (1990, p 76)

- "directed by 'super' barrels that initiated transfers … and started the sequences of operations of
  the subsidiary barrels": **consistent** with the great drum (S: when and which quantities; I: transfers).
- "The super barrels also included looping and branching capabilities": **not found** at drum level.
  The drum steps once per operation and backs to the start after the last: a whole-formula cycle, which
  is looping only in that sense. No choice on a result is found at drum level.
- "In mid-1836 the super barrels were replaced by strings of Jacquard punched cards": **stated**, for the
  drums (30 June – 1 July 1836); the barrels stayed under the cards.
- **What "super barrels" covers.** "Super" occurs in no page read. The great drum alone fits the 1835
  description (when, which quantities, starting the small drums), but by June 1836 there was no great
  drum: since February there were small store and mill drums under "one great wheel", and Babbage
  proposes cards "as a substitute for the Drums" (plural). So the reading that fits Bromley's account
  best is **the drums as a system, 1835 – June 1836** (I, not confirmed); the great drum alone fits only
  the 1835 half. The mill barrels fit the looping and branching but not the replacement (they stayed).
  Bromley cites no sheet, so his account is not shown wrong: the looping and branching he describes may
  rest on pages not yet read, or describe the hierarchy with the mill barrels included.

## 3. Readings kept apart (for the central question)

- **(A) Same capability, better medium.** Strengthened by the second survey, not settled. On the first survey, the drum and the first cards both run a
  fixed sequence and recommence; every gain Babbage lists is convenience, size or reliability. If this
  holds, the change at application level in mid-1836 is in length and changeability, not in power; the
  power changes come later (repetition of card sets, July 1836; combinatorial backing, Dec 1837).
- **(B) A capability not yet found.** The drum's "adjustable stops" or its interaction with the small
  drums may have allowed what the cards first did not (e.g. a stop that waits on the mill). Not found;
  the gaps below are where it would be.
  The second survey reads the February 1836 change and the May 1836 drums, and finds no such capability
  in them; the unread Vol II pages (below) are where it would still be.
- **(C) Losses with cards.** None stated. To be tested, not assumed: e.g. whether the drum's coupling to
  the small drums allowed choices that a single card sequence did not.

## 4. Gaps (next reading)

Read: Vol XIII pp 136–151; Vol II pp 64–67, 120–148 at full resolution and pp 68–119 at overview; A/018–A/020,
A/026, A/027 (§1d, no drum drawn); A/021 and A/033 at overview, A/035 in part. Still unread: an elevation
or section of the engine, or a drawing of a drum, if one exists (a catalogue search beyond A/035 and in
other series); the July 1836 notations F/061x–F/063x (which may decide between the sets and the lever);
the right half of A/035 and the pencil strip of A/033; pencil notes on Vol II pp 122, 140, 142,
144; Vol XIII image 90 right page; N/001's pencil draft; Bromley 1987 and his 1980 reports
(unavailable). Uncertain words for a person: p 128 "[?barrel]" and its interlined line; p 129
"[?surface]", "[?axis]", "[?rings]", "[?ht]". Side finding, checked (`sources/notes/n003-dating-check.md`): six N/003 entries are
1835 events copied onto the 1836 sheet a year late — Barrels May (racks and central wheels), Aug ("Each
variable to have a barrel") and Oct (incompatible cases, 24), Selectors June (adjustable snail, 23),
Carriage June (circular chain, probable) and July (superposition of motion, Vol XIII p 119); April General
Plans undetermined (A/033 unread). In the other direction three N/002 entries are 1836 events. So the
"one barrel per variable" plan is of July 1835, under drum control, not of August 1836. No date the
repository relies on changes.

## 5. The model (`src/drum.rs`, `tests/drum.rs`, `control/drum/`)

Accepted on 29 Nov 2026 as the provisional baseline for reading (A) (`da7dccd`); revised the same day as
below. Built on what the three surveys state and nothing more: a fixed sequence of steps set by hand;
one step per operation, taken when it ends; at each step, transfers and an operation; after the last
step, back to the first. It reuses the card machine of `sketch.rs`, so drums and cards are compared on
one footing. Four dated media:

| Medium | Date | Can order | Capacity | Source |
|---|---|---|---|---|
| `drum-1835` | July 1835 | operations and results, in a recommencing cycle | studs on drums; number unknown | Vol XIII pp 140–141; history images 89–90 |
| `drums-1836-02` | February 1836 | the same (the redesign changes size and arrangement, not what is ordered) | the same | Vol II p 65; p 120 for their jobs |
| `drums-1836-03` | from 7 March 1836 | the same, and the mill's repetition of one operation a given number of times | the same | as above; Vol 2 p 84 |
| `cards-1836` | 30 June – 10 July 1836 | the same as `drums-1836-03` | not limited ("almost unbounded") | Vol II pp 146, 150; history image 86 |

Decks: `differences-1835` (x³ by differences, the job of Vol XIII p 138), `iterate-1836` (x′ = a + bx,
Vol II p 148), `multiply-table-1836` (a repeated addition in each pass). What the tests pin
(`cargo test --test drum`):

- **Same decks, same results — under the present reading.** `drum-1835` and `drums-1836-02` accept the
  same decks; `drums-1836-03`
  and `cards-1836` accept the same decks with the same results and endings, over the drum decks and the
  whole card suite (`docs/expressiveness.md`). The March 1836 media add only the repeated operation, a
  mill ability. Both equalities follow from giving the media the same rules, because the pages read
  describe the same cycle; they are not established historical equivalences.
- **What they refuse.** Every refused deck of the card suite needs a backing card (repeating part of the
  sequence: card sets passing different numbers of times are described **from 31 July 1836**, Vol II
  pp 178–179), a combinatorial card (a computed count, December 1837), or a course chosen by a result of
  the mill (the published accounts, 1842–43).
- **Endings, in three kinds.** A run never ends of itself; it is **stopped from outside** after so many
  results or steps (an observation limit of the model, not a mechanism: how Babbage's runs stopped is
  not found); or it **fails** on an operation the mill cannot do (division by zero), **keeping the results
  given off before the failure**. A refusal (the medium cannot order the deck) is not a run. The
  project's Model D trap (`Trap halts`) is not used. Steps of the formula are counted without the return
  to the first step, which is counted apart as a completed cycle (n steps are n + ⌊n / L⌋ cards of the
  host machine, as `trace_equiv` states).
- **Capacity apart from expressiveness, and only in part.** `store_drum_load` counts, per variable, the
  studs one cycle needs on the **store drums**, as p 129 counts them (a stud for each giving off and each
  receiving); `fits_store_drums` checks a deck against a supposed number per variable. That is not the
  capacity of the drum system: the mill drums and the great drum of 1835 are not modelled, and no source
  read gives their extent. Whether a deck can be ordered never depends on it; cards always fit.
- **Sequential execution is a modelling restriction** (from "before proceeding to another operation",
  p 120), not a finding that no machinery worked concurrently.

**Trace equivalence, proved** (`formal/Babbage/Drum.lean`, no sorry; axioms `propext`, `Quot.sound`).
A drum machine is defined on its own terms, not through the card machine: a list of steps (operation,
repeated operation, result), a position, a store and the results given off; each move does the step at
the position and moves on one place, and after the last step goes back to 0; an impossible operation is
an error. The first cards are `Machine.lean`'s card machine on the same steps followed by one card that
backs to the first. `trace_equiv`: for every list of steps, every arithmetic, every store and every n,
the cards after n + ⌊n / L⌋ cards (one return card per completed cycle) stand where the drum stands after
n moves, with the same store and the same results in the same order, or have both erred
(`out_equiv`, `err_equiv` state the two halves). `cards_not_halts` and `drum_never_halts`: neither ever
halts; `empty_idle`: an empty drum stands still. **Not proved:** anything about the historical machinery;
that the sources are complete (readings B and C lie outside both models); capacity; that `src/drum.rs`
implements these Lean models; and `Machine.lean`'s idealisations (one destination per operation, no
letters) apply. The proof makes the equality general for these two models; it is still the sources'
semantics that make them the same.

**What this shows and does not.** On the semantics the sources state, the change from drums to cards in
mid-1836 did not change what could be ordered at the application level; it changed capacity, setting and
keeping (reading A). That equality is **a consequence of the sources' semantics, not an independent
finding**: the model gives drums and first cards the same rules because the pages describe the same
cycle. It does not exclude (B) or (C): a drum ability not described on any page read would not be in
the model. The first change in kind found on cards is the card sets of 31 July 1836, a month after the
proposal (being reconstructed: `sources/notes/card-sets-july-1836.md`). Bromley's looping and branching
remain unfound at drum level; his account is not shown wrong (he cites no sheet).

**Conditional universality of the March 1836 drums, proved under two assumptions**
(`formal/Babbage/DrumTrap.lean`, no sorry; axioms `propext` and `Quot.sound`, and `Classical.choice` in
`cards_to_dtrap` and the theorems built on it, `drum_trap_halts`, `machine_halts_of_drum_trap` and
`drum_trap_iff`, through case analysis and `Trap.lean`'s `trap37_halts`; `dtrap_to_cards`, `deck_drum37`,
`drum37_steps`, `drum37_count_from_store` and `drum37_never_halts` use only `propext` and `Quot.sound`, by
`#print axioms`). The drum machine above is given a Model D ending (`DTrapStops`): the run
is **ended by a trap** when the step the drum stands at is an operation the mill cannot do (a division
that is not exact, or by zero), and the store at that moment is the result. This is kept apart from
halting (a drum never halts: `drum_never_halts`, `cards_not_halts`), from the model's external
observation limit (not used), and from other errors (a count that is not a whole number is an error, not
a trap; the decks used never meet one). `deck_drum37`: `Trap.lean`'s December 1837 deck `trapDeck37` is
exactly a drum, operation and repeated-operation steps followed by one return to the first step.
`dtrap_to_cards`, `cards_to_dtrap`: a drum is ended by a trap exactly when its first-card deck stops at a
trap, in the same state. So (`drum_trap_halts`, `machine_halts_of_drum_trap`, `drum_trap_iff`): **for
every well-formed counter machine and every input, a drum of the `drums-1836-03` kind is ended by a trap
exactly when the machine halts, with the machine's counters in its store.**

The assumptions, each necessary to the construction: (1) the **store reading of rule 3a** — the drum's
repeated operations take their count from a counter's column (`drum37_count_from_store`); no page of 1836
says where the count comes from (`docs/semantics.md`, rule 3a); (2) **Model D** — a failed operation
read as the end of the run, a project assumption that no page of Babbage's states; (3) unbounded whole
numbers and store, and a drum of any length (capacity, studs and the great drum's extent are not
modelled); (4) Minsky's theorem that counter machines are universal, cited. It is a theorem about an
idealised reconstruction, **not** a claim that Babbage designed, or saw, a universal computer in March
1836. What fails without each: without Model D a drum never ends and so computes nothing by ending
(`drum37_never_halts`); with counts from number cards only, the construction is unavailable, and the C1
growth bound (`no_tetration`) does **not** apply to drums, since it covers halting runs of decks with no
unconditional backing and a drum's deck has one (likewise `Trap.lean`'s `no_tetration_reach`). Whether
drums with counts from number cards are universal under Model D is **open**.

### The card sets of 31 July 1836 (`sources/notes/card-sets-july-1836.md`)

Read 29 Nov 2026 by an AI agent, unchecked by a person; the p 179 passage and the No 5 header re-cropped and
compared with the images in a second AI reading. The "No 5 Not.n 31 July" that p 178 cites is **BAB/F/064x**
(`217/461`, "Product of two Polynomials", headed "31 July 1836 / To page 178 / No 5"): the job, worked card by
card, is the **development of a series** (B = Aa, C = Ba + Ab, D = Ca + Bb + Ac, …), one 9-card pass written out
1, 2, 3, 4 times in successive groups.

| Question | Finding | Status |
|---|---|---|
| The growing count | "The first set passes once and backs — It then passes twice / thrice times / four" (p 179); No 5 groups of 9, 18 and 27 rows, the fourth cut off at row 24 by the foot of the sheet (36 by the pattern); No 3 (F/065x) of 7, 14, 21, 28 | S |
| Where a count comes from | not said (axis, store, lever, computation: none named); fixed by the job and the cards' arrangement | NF; I |
| How sets interact | 2nd set acts with card 3 on the first passage, then "pass[es] to a blank"; 3rd set "acts at the 2nd 3rd &c. passages of the groups of the 1st … It does not recede"; "Two sets of cards one before the other with different times of movement would do the same thing" as the lever that "at each backing advances laterally one hole" | S |
| Counts computed during the run; a mill result acting on the cards | not found; the alternative "conditional arms … governed by studs on a revolving barrel" is a barrel, not the mill | NF |
| How a run ends | not found; No 5 stops after four calculations | NF |
| What is new | pass-dependent addressing (the great-letter column given off and received steps with the pass) and one short pass reused k times | I |

Candidate semantics are kept apart in the note: **S** (auxiliary card sets combined with the first set's
card; recommended as reproducing No 5 with least unstated mechanism), **L** (the lever offsetting a hole by
pass), **B** (a stepped barrel enabling wires). On every candidate nothing computed reaches the control, so a
finite run unrolls to a straight-line deck of m·K(K+1)/2 cards (argued, not proved): on the present reading
the gain is of **program size and addressing**, not yet shown of expressiveness. That is to be tested against
`drums-1836-03` under both readings of where its repetition count comes from.

**Built and compared, 29 Nov 2026** (`docs/card-sets-1836.md`; `src/cardsets.rs`, `tests/cardsets.rs`,
`formal/Babbage/CardSets.lean`). Candidate S is `1836-07`, candidate L is `1836-07-L`; both reproduce
No 5 card for card. Against `drums-1836-03` and `cards-1836`: a difference of instruction set (tested) and
of program size (tested; the unrolling into m·K(K+1)/2 card times proved in Lean). On candidate S there is
**no** difference of expressiveness (every run unrolls, proved, under both readings of rule 3a). On candidate
L there is one, **for the whole store taken as the input** only: the lever reads a window of columns that
grows without bound, and no deck of the drums or of any configuration of `Machine.lean` does
(`window_not_computed`, proved); for inputs in fixed columns none is shown, and No 5 itself has a fixed drum
deck (tested).

### Three kinds of difference (for the comparisons to come)

| What is shown | What it establishes |
|---|---|
| An earlier configuration refuses a particular deck | a difference of instruction set |
| An earlier configuration needs a longer deck for the same results | a difference of program size |
| No deck of the earlier configuration computes the same function | a difference of expressiveness |

The refusals above are of the first kind only. A fixed count of repetition written into the cards can be
unrolled into a longer fixed sequence (the second kind). A count that changes from pass to pass, or is
computed, may be of the third kind; that is the question for the card sets of 31 July 1836 ("The first
set passes once and backs — It then passes twice / thrice times / four"), to be settled once their
semantics are read: whether they make an existing computation shorter to write, or compute something the
March 1836 drums cannot. The mill's repetition of one operation a number of times taken from the store
(7 March 1836, one reading of `docs/semantics.md` rule 3a) already varies work from pass to pass, so the
comparison must be made against `drums-1836-03` under both readings of where its count comes from.

### 5a. The June 1836 sizing (Vol II p 129): an illustration, not a cause

Babbage's arithmetic (FR, `323/25`; readings by an AI agent, the uncertain words marked):

> Suppose each stud of Store [?surface] is one inch long / Sup. 200 operations on each variable / there
> are four vars on each [?axis] / 800 inches / [× 7, ÷ 2, ÷ 11:] 255 inches of ~~circumference~~ diameter /
> 64 [?rings] each 4 inches diam = one [?ring] 255 / 16 = inch [?ht] of spiral / Let Drums be 30 inches high

- **800 inches** of stud track for one axis of four variables (200 × 4, one inch a stud).
- Laid round one circle that is **800 × 7/22 ≈ 255 inches across (about 6.5 m)**: Babbage first wrote
  "circumference", struck it, and wrote "diameter" (π taken as 22/7).
- **He then winds it as a spiral**: 64 turns on a drum 4 inches across (64 × 4 = 256, the same track
  length, since each turn is 4π inches round), "16 … inch [?height] of spiral", and "Let Drums be 30
  inches high". The second half of the calculation is the agent's reading of the low-legibility lines.

So the page shows both the scaling problem and Babbage's own answer to it in the same calculation: a
long formula is a long track, and winding the track into a spiral keeps the drum small. That makes p 129
a concrete case of a program stored as mechanism whose length sets the size of the part that holds it,
which cards then ended (a card program's length does not change the size of the machine). It does
**not** show that size caused the change to cards. On this page the spiral answers the size, Babbage
draws no conclusion, and his stated gains of cards (history image 86) are ease of punching, a formula
verified once and kept, quick change, no backing, and an "almost unbounded" extent of formulae.

### 5b. Chronology corrections (N/002, N/003)

From `sources/notes/n003-dating-check.md` (AI agent's readings, unchecked by a person). Six entries on
the 1836 history sheet (N/003) are 1835 events copied a year late, and one is undetermined:

| N/003 entry | Corrected date | Evidence | Certainty |
|---|---|---|---|
| Barrels, May (racks and central wheels) | 21 May and 18 June 1835 | Vol XIII history | dated source |
| Barrels, Aug ("Each variable to have a barrel") | 27–31 July 1835 | Vol XIII history; drums already replaced by Aug 1836 | dated source |
| Barrels, Oct (preventing incompatible cases) | 24 Oct 1835 | Vol XIII history | dated source |
| Selectors, June (adjustable snail) | 23 June 1835 | Vol XIII history | dated source |
| Carriage, June (circular chain) | June 1835 | order of the history's carriage notes | probable |
| Carriage, July (superposition of motion) | 18 June – 24 July 1835 | Vol XIII p 119 | dated source |
| General Plans, April | undetermined | needs A/033 (21 Apr 1836) | open |

Three N/002 (1835 sheet) entries are 1836 events, one citing Vol II p 105, a volume that did not exist in
April 1835. Babbage's own note "This must be 1835" agrees with the direction. Consequence: "one barrel per
variable" is a July 1835 plan, under drum control. No date the repository relies on changes.

## 5. Status

Open. Model built and revised (29 Nov 2026) for reading (A); (B) and (C) open. Done since: the card
sets of 31 July 1836 read and built (`docs/card-sets-1836.md`), the general arrangements read (§1d).
The March 1836 drums under the store reading and Model D are proved general (§5, `DrumTrap.lean`;
open with counts from number cards only). Then: the notebook "Before the Punched Card: How Babbage First Programmed His Computer".
