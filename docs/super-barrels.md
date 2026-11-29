# The great drum ("super barrel"), 1834–1836, and its replacement by cards (opened 29 Nov 2026)

A research track, separate from the arithmetic milestone (`arithmetic-milestone.md`, closed).
**Central question:** did the move from the great drum to punched cards (mid-1836) change the
computational capabilities available at the application-control level? **Not assumed:** that cards
preserved or increased what the drums could do. No model is built until the semantics are specified
by the sources; alternative readings are kept apart.

Source surveys: `sources/notes/super-barrels-1834-1836.md` (first, ~40 image regions) and
`sources/notes/super-barrels-2-1835-1836.md` (second, ~29 regions: Vol XIII pp 136–151, Vol II pp 64–67,
120–121, 146–148, A/021, A/033, A/035), both 29 Nov 2026. Readings by a coding agent, not checked by a
person; the two decisive passages of the second survey (Vol II pp 65, 120) were re-cropped and compared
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

Read in the second survey: Vol XIII pp 136–151, Vol II pp 64–67, 120–121, 146–148, A/021 and A/033 at
overview, A/035 in part. Still unread, in order of priority: **Vol II pp 122–145** (23 May – 25 June
1836, between the store and mill drums and the card proposal: why the drums were given up); **Vol II
pp 68–119** (Feb – May 1836, read earlier for running up, not for drums); **A/018–A/020, A/026, A/027**
(Sketches 5, 7, 7*, 10*, 11, July 1835 – early 1836, the most likely to draw the drum "under the
engine"); the right half of A/035 and the pencil strip of A/033; Vol XIII image 90 right page; N/001's
pencil draft; Bromley 1987 and his 1980 reports (unavailable). Side finding, checked (`sources/notes/n003-dating-check.md`): six N/003 entries are
1835 events copied onto the 1836 sheet a year late — Barrels May (racks and central wheels), Aug ("Each
variable to have a barrel") and Oct (incompatible cases, 24), Selectors June (adjustable snail, 23),
Carriage June (circular chain, probable) and July (superposition of motion, Vol XIII p 119); April General
Plans undetermined (A/033 unread). In the other direction three N/002 entries are 1836 events. So the
"one barrel per variable" plan is of July 1835, under drum control, not of August 1836. No date the
repository relies on changes.

## 5. Status

Open. No model built. What is now specified by the sources, for the great drum of 1835 and the drums
of February–June 1836: a fixed sequence of steps, set by hand from the formula; one step per operation,
taken when the operation ends; transfers (store) and operations (mill) named at each step; after the
last step, back to the first. Not specified: anything that reads a result, any partial or counted
repetition, and how a run stops. That is enough for a minimal model of reading (A), but the unread Vol
II pages 68–145 are where (B) would show if it exists, so they are read before the model is built; the
model, when built, carries (B) and (C) as named open alternatives, not as excluded.
