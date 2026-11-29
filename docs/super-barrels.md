# The great drum ("super barrel"), 1834–1836, and its replacement by cards (opened 29 Nov 2026)

A research track, separate from the arithmetic milestone (`arithmetic-milestone.md`, closed).
**Central question:** did the move from the great drum to punched cards (mid-1836) change the
computational capabilities available at the application-control level? **Not assumed:** that cards
preserved or increased what the drums could do. No model is built until the semantics are specified
by the sources; alternative readings are kept apart.

Source survey: `sources/notes/super-barrels-1834-1836.md` (29 Nov 2026; ~40 image regions; readings
by a coding agent, not checked by a person). S = stated, I = implied, NF = not found.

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

## 2. Against Bromley (1990, p 76)

- "directed by 'super' barrels that initiated transfers … and started the sequences of operations of
  the subsidiary barrels": **consistent** with the great drum (S: when and which quantities; I: transfers).
- "The super barrels also included looping and branching capabilities": **not found** at drum level.
  The drum steps once per operation and backs to the start after the last: a whole-formula cycle, which
  is looping only in that sense. No choice on a result is found at drum level.
- "In mid-1836 the super barrels were replaced by strings of Jacquard punched cards": **stated**, for the
  drums (30 June – 1 July 1836); the barrels stayed under the cards.

## 3. Readings kept apart (for the central question)

- **(A) Same capability, better medium.** On the first survey, the drum and the first cards both run a
  fixed sequence and recommence; every gain Babbage lists is convenience, size or reliability. If this
  holds, the change at application level in mid-1836 is in length and changeability, not in power; the
  power changes come later (repetition of card sets, July 1836; combinatorial backing, Dec 1837).
- **(B) A capability not yet found.** The drum's "adjustable stops" or its interaction with the small
  drums may have allowed what the cards first did not (e.g. a stop that waits on the mill). Not found;
  the gaps below are where it would be.
- **(C) Losses with cards.** None stated. To be tested, not assumed: e.g. whether the drum's coupling to
  the small drums allowed choices that a single card sequence did not.

## 4. Gaps (next reading)

Vol XIII forward pages near p 140 (images 73–80); Vol II for 6–10 Feb 1836 ("central drum changed for
small drums"); Vol II p 120 and the text of pp 147–148; BAB/A/035 and the general arrangements A/018–A/033
at full resolution; Bromley 1987 and his 1980 reports (unavailable). Side finding, checked (`sources/notes/n003-dating-check.md`): six N/003 entries are
1835 events copied onto the 1836 sheet a year late — Barrels May (racks and central wheels), Aug ("Each
variable to have a barrel") and Oct (incompatible cases, 24), Selectors June (adjustable snail, 23),
Carriage June (circular chain, probable) and July (superposition of motion, Vol XIII p 119); April General
Plans undetermined (A/033 unread). In the other direction three N/002 entries are 1836 events. So the
"one barrel per variable" plan is of July 1835, under drum control, not of August 1836. No date the
repository relies on changes.

## 5. Status

Open. No model built. A model is warranted for reading (A) once the gaps above are read; it would be
the existing card-level semantics with a fixed recommencing sequence, compared in power with the dated
configurations of `expressiveness.md`.
