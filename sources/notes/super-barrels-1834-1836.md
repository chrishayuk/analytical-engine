# The "super barrels" of 1834–1836 (Babbage's drums) and their replacement by cards

Read by a coding agent from the Science Museum Group images, November 2026.
**No person has checked these readings.** They are AI-agent readings of
manuscript images; every quotation below should be treated as provisional
until a person has compared it with the image.

**The question this note serves** (not answered here): did the change from
"super barrels" to punched cards in mid-1836 change what could be ordered at
the level of the whole calculation (the application level)? The only
secondary claim in hand is Bromley 1990, p 76 (quoted in
`docs/priority-register.md` §C5):

> The calculation performed was directed by 'super' barrels that initiated
> transfers of numbers between the store and mill and started the sequences
> of operations of the subsidiary barrels. The super barrels also included
> looping and branching capabilities. (In mid-1836 the super barrels were
> replaced by strings of Jacquard punched cards.)

Bromley cites no sheet. This note collects the primary evidence, 1834 –
August 1836, without assuming that the cards kept or increased what the
earlier device could do.

**Terminology found.** The word "super" (super barrel, super-barrel) occurs
in **no** source read here or in any earlier note of this repository.
Babbage's own words for the device above the barrels are: "G.t Barrel"
(Vol XIII p 15, 26 Feb 1835, once), "large drum" (Vol XIII history), "great
drum" / "G.t Drum" (Vol II pp 5, 8, 14; Vol XIII p 140; N/002), with "small
drums" (one to each barrel) between it and the barrels. Below, "great drum"
is used for Bromley's "super barrel" **as a working identification**, not
as a reading of any page.

Conventions: diplomatic transcription; Babbage's spelling kept;
`[?word]` doubtful; `[illegible ~n words]`; `~~struck~~`; `⟨interlined⟩`;
`.n`, `.t` for raised endings. Regions are x, y, w, h in stored pixels of the
zoom image. Vol XIII's history (images 86–94) is stored inverted and was
turned 180° to read.

---

## 0. Method and depth

Search of the repository first (`sources/notes/*.md`, `sources/references.md`,
`docs/`) for barrel, super, great drum, drum, directive, general plan, cards,
Jacquard, studs, cases. Then images, only through `scripts/smg_cache.py`
(`crop`, which fetches missing 512 px tiles once at the default
`SMG_DELAY` of 2.5 s); crops saved to the session scratchpad, outside the
repository. About 40 regions were viewed. Catalogue records BAB/A/004–045
were fetched as JSON (`collection.sciencemuseumgroup.org.uk/documents/
aa110000(134+n)`) for titles and dates only.

Depth key: **FR** = read from a full-resolution crop (shown at 0.55–0.7);
**OV** = read from a whole-opening view at 0.25–0.3 (legible for large
writing, not for small); **prior** = quoted from an earlier note of this
repository, not re-read.

| Source | Zoom | Date on page | Depth |
|---|---|---|---|
| Vol XIII (BAB/S/1/13) image 9, pp 14–15 | `228/970` | "26 Feb 1835"; addition "6 Nov 1835" | OV whole; FR p 14 top (0,0,2450,1300), p 14 middle (50,1600,2400,450), p 15 top (2400,0,2466,1300) |
| Vol XIII image 72, pp 134–135 | `229/33` | – | OV only (to fix the page offset) |
| Vol XIII image 75, pp 140–141 | `229/36` | "24 July" [1835]; p 141 "25 July" | OV whole; FR p 140 in three bands (0,0,2500,1000; 0,950,2500,1150; 0,2050,2500,1076), p 141 top (2500,0,2493,950) |
| Vol XIII history, image 90 | `229/51` | early 1835 (written 1836) | prior (`platforms-1835-1836.md` §2.1(a)) |
| Vol XIII history, image 89 | `229/50` | Feb–Mar 1835 (written 1836) | FR top of left page, turned (2470,1500,2530,1650) |
| Vol XIII history, image 87, left page (turned) | `229/48` | May–Oct 1835 | OV (2450,0,2550,3126 at 0.4); FR head (2450,2350,2519,700) and foot (2450,250,2519,900) |
| Vol XIII history, image 87, right page | `229/48` | Nov 1835 – Mar 1836 | prior (`platforms-1835-1836.md` §2.4) |
| Vol XIII history, image 86 | `229/47` | 10 Mar – 1 Aug 1836 | OV whole (turned); FR right page of turned view (0,2150,2550,976; 0,1150,2550,1050) |
| Vol II (BAB/S/1/02) image 3, pp 4–5 | `322/959` | p 5 "6 Nov 1835" | OV whole; FR p 5 (2450,150,2378,1000; 2450,1100,2378,1150); p 4 OV only |
| Vol II image 5, pp 8–9 | `322/961` | "24 Nov", "28 Nov", "30 Nov" 1835 | OV whole; FR p 8 lower (300,1400,2150,1550), p 9 (2450,100,2378,1850) |
| Vol II images 6, 7, 8 (pp 10–15) | `322/962`–`964` | 30 Nov 1835 | OV only |
| Vol II file 78, pp 146–147 | `323/34` | "25 June 1836"; "1 July 1836" | OV whole; FR p 146 foot (250,2400,2200,350) |
| Vol II file 79, pp 148–149 | `323/35` | p 149 "6 July 1836" | OV only |
| Vol II file 80, pp 150–151 | `323/36` | "9 July 1836"; "12 July" | OV whole; FR p 150 text (200,950,2300,1450) |
| Vol II pp 172–189 (July–Aug 1836) | `323/47`–`323/55` | 25 July – 11 Aug 1836 | prior (`sketchbooks-control.md` §2) |
| Vol II pp 75–95 (Feb–Mar 1836) | `322/996`–`323/6` | 24 Feb – 22 Mar 1836 | prior (`sketchbooks-control.md` §1) |
| BAB/A/035 "Method of governing barrels et cetera. No. 1", 12 Sep 1836 | `214/349` (8668 × 12226) | notes of 24 Aug 1837, 13 July 1839 | top strip (0,0,8668,1536 at 0.17); notes (3300,300,2000,3000 at 0.45, read inverted). The drawing itself **not read** |
| History sheets N/001, N/002, N/003 | `223/677`, `223/685`, `223/687` | 1834–1836 | prior (`N001.md`–`N003.md`) |

Vol XIII page offset found here: image 72 is pp 134/135 and image 75 is
pp 140/141 (left page = 2·image − 10 in this stretch), against image 9 =
pp 14/15 and image 13 = pp 22/23 (left = 2·image − 4) at the front.

**"Vol 1" and "S.B. Vol 1" in 1835–36 are Vol XIII.** `references.md`
leaves "S.B. Vol 1 p 140" (N/002, July 1835) unresolved. Two pages settle it:
Vol II p 5 (6 Nov 1835) refers to "fig. A p. 14 Vol 1", and Vol XIII p 14
carries a sketch labelled "fig A" with "← 6 Nov 1835" beside it; and Vol
XIII p 140 is headed "24 July" with "G.t Drum", which is N/002's July 1835
"Great Drum 24 S.B. Vol 1 p 140". The Vol XIII history itself calls p 14–15
"this book".

---

## 1. Readings, in date order

### 1.1 Vol XIII pp 14–15 (image 9), 26 Feb 1835, with an addition of 6 Nov 1835 — "G.t Barrel"

p 14, head "26 Feb 1835" (FR). Sketches: a barrel (rectangle with square
studs at scattered positions); a barrel with many horizontal rings and
studs on its edge; a stepped barrel, labelled "fig A", with "← 6 Nov 1835";
a drum "64" with stops on its rim. Across the middle, enclosed by a line
(FR):

> Plan for stopping out any cases not deemed necessary by brass slips —
> 6 Nov 1835 added to above

p 15 (FR top, OV rest): a ruled table, columns headed "Op. 1", "Op. 2",
"3", "4", "5", "6", "Op. 7" [?the "Op." heads uncertain], rows numbered
1–11 then "⋮ 120", with dots in some cells (a stud pattern); below, a large
circle labelled **"G.t Barrel"** with "K" at its top and stops at its rim;
other sketches of gearing. No sentence explains the table.

Reading. On 26 Feb 1835 the device above the barrels is drawn and called a
"Great Barrel". The table beside it, operations against numbered rows (to
120), looks like a layout of studs; what the rows are (positions, variables,
steps) is **not stated**. The "brass slips" for stopping out cases were
added in November 1835 (cf. §1.6).

### 1.2 Vol XIII history, images 90 and 89 (written from 21 May 1836, about early 1835) — the three levels

Image 90 (prior, `platforms-1835-1836.md` §2.1(a)), after "24 Jan.y 1835
General plan is dated …":

> After this the several cases of the actions of each ⟨fig.⟩ axis were made
> and their vertical motion found and notations made
> The general view of the directive part was now imagined. barrels with
> fixed studs corresponding to all the cases for each axis were proposed
> according as these barrels stood at any part.r case so when pushed inward
> they bolted the necessary axes to travelling platforms ~~and part~~ which
> being raised the circular motions were given by other means at the right
> times
> ~~The~~ barrels were brought to the right case by

Image 89, continuing (FR, turned):

> drums with adjustable stops. — These adjust⟨ments⟩ were made from the
> operations required by the algebraic formula — And these drums one of
> which belonged to each ~~[?axi]~~ barrel were called into action by a large
> drum with adjustable stops which advanced a tooth at each operation~~s~~
> Thus the large drum decided ~~[?]~~ when any ⟨given⟩ operation was to be
> performed and what quantities were to be concerned in the operation — The
> small drum acting on the barrels decided the nature of the operation and
> which of the 4 variables to which they belonged were to be acted upon.
> ~~The first~~ ⟨The⟩ sketches ⟨in this book⟩ p. 14 & 15 relate to this
> The several arrangements of this gen.l plan and the locking cost much
> time

("adjust⟨ments⟩": the ending is written small above the line; read
"adjustments" [?]. "⟨in this book⟩" is interlined small above "p. 14".)

Reading. This is the one place where Babbage himself describes the whole
directive part of early 1835. Three levels:
1. **Barrels** with **fixed** studs, one set of studs ("case") for each
   thing an axis can do; set to a case, a barrel pushed inward bolts axes to
   travelling platforms.
2. **Small drums**, one to each barrel, with **adjustable** stops; they set
   their barrel to a case, so deciding "the nature of the operation and
   which of the 4 variables" of the barrel's group is acted on.
3. **A large drum** with **adjustable** stops, advanced **one tooth at each
   operation**; it decides "when any given operation was to be performed and
   what quantities were to be concerned".
The adjustments of the drums "were made from the operations required by the
algebraic formula".

### 1.3 Vol XIII p 140 (image 75), "24 July" [1835] — "G.t Drum": how a calculation runs

FR. Top left "24 July", heading "G.t Drum" over a ruled grid: columns
numbered 1–10 along the foot, rows numbered 1–9 up the left side with the
top two rows labelled "[?Bar] 10", "[?Bar] 11" (the first letters could be
"Var" or "Bar"); short vertical strokes in some cells. Beside and below:

> As many rings as Variables v_r
> ~~Each hor.l band~~ Each Vertical space is an operation
> Each operation at its end tells the G.t Drum to move
> Each operation at its commencement tells certain Variables they are
> wanted this is know[n] by their Drums being placed in certain states
> No 1 [margin: v₁ v₂ v₃ v₄]  G.t Drum has told v₃ v₅ v₁₀ that they are
> wanted — by means of their Drums —
> These Drums then fall to their stops — carrying the barrels which are
> geared with them to the cases required for the op.n v₅ − v₃ ⟨(car. att.)⟩
> This bolts all necessary axes to platforms and put in gear necessary axes
> [?&c.]
> Driving part acts and axes revolve and operation is executed
> a detent is raised by end of each

p 141 (FR top), continuing:

> op.n
> Then G.t Drum move another step —
> G.t Drum calls into action ⟨for⟩ mult.n
> Mult.n takes [?its] [illegible ~1 word] and at end as before
> After all op.ns are done G.t Drum backs and recommences —

Below, "25 July": mechanism sketches and series algebra; no control text.

("⟨(car. att.)⟩" is written small above "v₃"; perhaps "carriage
attached" [?]. "[?&c.]" at the line end could be another short word.)

Reading. The great drum is a grid of **rings = variables** and **vertical
spaces = operations**. It steps once per operation, the step being caused by
**the end of the operation** (a detent raised). At each step it tells the
variables wanted, through their own drums; these set the barrels to the
case (here a subtraction v₅ − v₃). A multiplication is "called into
action" by the great drum and runs to its own end. When all the operations
are done, the great drum **backs and recommences** — the whole formula is
gone through again. Nothing on the page makes the drum's next step depend on
a result.

### 1.4 Vol XIII history, image 87, left page (May – Oct 1835)

FR head and foot (turned). Head:

> 9 May to 15th May
> Sketches were then made of various new modes of multiplying as it was
> found that in order to mult. each cage must have 10 racks
> 21 May 1836 [ringed:] This must be 1835 C.B. May 18[blot]
> The plan of racks remained in discussion for some time

Foot:

> 18 June Lifters drawn 15 June.
> 1[?8] June — 2 Central Wh.ls — and one rack p
> 23 Adjustible snail for feeling in division
> 3 July Superposition of Mo.n applied to carriage ⟨in racks or another
> circular having store either side connected by racks⟩
> 23 July Circular plan again ⟨partly⟩ adopted ⟨[?] Drawing⟩ — 27 July 1835
> 24 G.t Drum expl.[?]
> 27 Discussed the Hawkes bell for printing NB a similar principle is used
> in the new counting part
> — Each var. to have a barrel each barrel a Drum
> 31 July The circular plan was fully adopted Drawing dated 31 July 1835
> 24 Oct 1st Plan to prevent incompatible cases in barrels

Reading. "24 [July 1835] G.t Drum" is p 140 (§1.3). "Each var. to have a
barrel each barrel a Drum" is undated, between 27 and 31 July 1835: a
change from one barrel per group of four variables (§1.2, §1.5) to one per
variable. "24 Oct [1835] 1st Plan to prevent incompatible cases in barrels".

**Consequence for N/003 (implied, not stated).** N/003, the history sheet
for **1836**, has under Barrels: "Discussions about two central wheels and
Rack … May & June", "Each variable to have a barrel & each barrel a Drum"
(Aug), "Plan to prevent incompatible Motions in Barrels 24" (Oct), and under
Carriage "Superposition of Motion applied to Carr.e Sk. B. Vol 1 p 119"
(July, 3). The same four items stand here under **1835**, in a run that
Babbage first headed "21 May 1836" and then corrected, "This must be 1835".
The N/003 entries for May–Oct 1836 on barrels are therefore probably
**copied a year late** from this page. They should not be used as evidence
of barrel work in 1836 without another source.

### 1.5 Vol II p 5 (image 3), 6 Nov 1835 — "Obs.ns on Drums"

FR.

> 6 Nov 1835
> If Eng. has on barrels and Drums all possible cases the chief evil will
> be the danger of error in setting but if the Drums are formed as at p. 14
> ⟨Vol 1⟩ then by inserting steps of brass any cases may be stopped [?out]
> and [cut at the page edge]
> If small drums and barrels which have each a number of cases on them
> Divisible by 4 or by 2 are respectively reduced to 1/4 and 1/2 the size,
> then ⟨the⟩ drums which have 4 repetitions of cases will have but one
> ⟨set⟩ and if the barrels are raised one step as in fig. A p. 14 Vol 1 they
> ~~[?for]~~ will act like 4 diff[erent] barrels
> The advantages are 1st the diminished size of Drums & Barr.
> 2nd The circumstance that each var. has as it were a separate barr. for
> the great drum will at same time give notice of ⟨the⟩ case wanted to the
> small drum and ~~of the~~ which of the four var. it governs by means of
> raising the barrel. This can be done at the same time because the barr.
> does not act untill it has finished its circ.[?] motion[?s] [?cons.]
> The time of moving barr. may be less
> There is an inconvenience that any case stopped out on barr. applies to
> all four var. at once but this does not seem great

Below: subtraction "0000 / 2431 / 7569 / 8679"; a sketch of a hook and
lever.

p 4, facing (OV only; pencil, a later "Mem.a for Description", date not
seen): "… Had not the circumstance of only one hole in the cards being
required to order the store better be mentioned as an example of the
attention given to such matters …" [several words uncertain at OV]. It
mentions cards, so it was written after mid-1836 on a blank page; it is not
evidence for 1835.

Reading. In Nov 1835 the **great drum** gives notice to a **small drum** of
the case wanted, and which of four variables it governs, by raising the
(stepped) barrel. Cases can be **stopped out** by inserted brass steps; the
chief risk of the scheme is "error in setting".

### 1.6 Vol II pp 8–9 (image 5), 24–30 Nov 1835 — the great drum's grid and a variable's cases

p 8, under "28 Nov" (FR): heading "great Drum" over a grid of about 14 × 10
squares; rows labelled at the right v₁ to v₁₀ (bottom to top), and
"Var.les" further right; inside, figures "1 2 3 4" in the lowest rows and "1
2 3 4 5 6 7 8 9 10" across a middle row, with single "1"s on a diagonal.
A rod with a pointer at the lower left of the grid. Below left (FR):

> each var. has only 2 cases
> 1 Rec. Add.n
> 2 Give off to Central

p 9 (FR): a circle with "Pl[?an] of Drum" written in it, stops round the
rim; a toothed sector with numbered steps "1 2 3 4 5 6 7 8 9 10 11 12".

> × This must have 2 stops on each side to prevent the possibility of the
> cross arm getting beyond reach and the ends of the cross arm might be
> rollers
> No 1 in Group
> contrivance for throwing out of gear when variable whose axes move in
> opp.s dir. both gear at same time  30 Nov

Two lists of cases (FR; layout as columns of short entries):

> Car. / Zero Sub. / d.o Ad.n / Change / Give to Centre / d.o / Rec Sub. /
> Add. / D.o from lower / D.o d.o d.o / Rec. Subtr. / Ad. from Group left /
> D.o D.o d.o right

> Rec. ad.n from Centr. / — neg. — / d.o — from another gr[oup] / do neg /
> ~~Ad from Car. Trans from Car.~~ / — from Pinion / Give off to Centr. /
> — pinion / — to both / Zero

Reading. The great drum is drawn (28 Nov) as a grid of variables against
steps. A store variable, in this scheme, "has only 2 cases": receive by
addition, or give off to the central wheel. The lists on p 9 are the cases
a barrel can be set to (receive from centre positive or negative, from
another group, from a pinion; give off to centre, pinion or both; zero;
"Change"). These are **transfers between a variable and the centre (the
mill side)**, and zeroing.

### 1.7 Vol II p 14 (image 8), 30 Nov 1835 (prior FR; OV here)

> Great Drum and axes of variable
> G.t Drum below travelling platforms

A sketch of axes with stepped studs. Nothing on control.

### 1.8 Vol XIII history, image 87, right page, Nov 1835 – Mar 1836 (prior)

> 6 Nov 1835 Obs.ns on Drums
> 28 Obs. on Drum
> To prevent incompatible motions. Spider
> …
> 6 Feb. Plans to make drums act without spring but with teeth cut out
> 1st Plan of raising axes by sectors moved by central drums see drawing
> 27 Feb
> 10 Central drum changed for small drums all round
> …
> 1 March 1st plan of Zero Apparatus applied to barrels
> 7 March Running up applied to any op.

(N/003, Feb 1836: "[?Central] Drum charged for Eight Drums all round 10".)

Reading. "6 Nov" and "28" are Vol II pp 5 and 8 (§1.5–1.6). The "central
drum" of Feb 1836 moves the sectors that raise axes (A/030–031); whether it
is the great drum or a separate driving drum of the mill is **not stated**
(see §3, alternative readings).

### 1.9 Vol II p 146 (file 78), 30 June 1836 — the proposal

FR:

> 30 June — Suggested Jacards loom as a substitute for the Drums —

p 147, head "1 July 1836" (OV): "A sin θ + B" series; sketches labelled
"Jacards loom": strips with one or two rows of holes; an octagon with a hole
at each corner (a prism); two rollers under a band.

### 1.10 Vol XIII history, image 86, right page (turned), 30 June – 1 Aug 1836

FR:

> 30 June 1 July ~~[?Insun]~~ Proposed to apply the principle of the Jacard
> loom to the engine instead of the drums It is to govern the barrels of
> the mill and also the store Axes —
> Advantages are It is easier to punch paste board than to screw on a
> multitude of studs
> When once a formula has been made ~~it will~~ and verified it need never
> be made again untill worn out
> The change from one formula to another when both have been previously
> made is done in very short time
> There will be no backing of the drums as the Jacard paste board will
> circulate
> Every formula ever put into the engine will be preserved
> The ~~[?insts]~~ ⟨extent⟩ of formulae ~~is~~ is almost unbounded.
> July was chiefly occupied in improving the print[?ed] notations of
> operations
> 1 Aug Made arrangements by which the mill was taught the use of the
> algebraic signs + and — viz like signs producing + unlike ones — in
> Mult. and div.

(Right margin water-stained; "preserved" and "unbounded" are clear;
"print[?ed]" uncertain.) The left page (10 March – 20 June 1836, OV) has
counting apparatus, stepping by long pinions, the double engine of 60
figures, "10 June Counting app. acting by conditional arms"; **no drum,
barrel or card entry**.

Reading. Cards replace **the drums**, not the barrels. The cards are to
govern "the barrels of the mill and also the store Axes". The six
advantages are all about **setting up, changing, keeping and length** of
formulae; none is a new kind of order. "No backing of the drums" implies
that the drums were backed (run back) to begin again — matching p 140's
"G.t Drum backs and recommences" — and that the cards will instead go round.

### 1.11 Vol II p 149 (file 79), 6 July 1836 (OV)

> No of Verticals in Barrels

A table: barrels A, B, C, D, E, F against Mult, Div.n, Sq Root, Add.n,
Subt.n, Diff, Step.s, with counts (e.g. Mult 16, 20, 16 … ), totals, "B.C.D.
70 Div.n", "4 Mult without table" [read at OV only; figures not checked].

Reading. A week after the card proposal the **mill barrels** (A–F) remain,
each with verticals for the arithmetical operations. Cards sit above them.

### 1.12 Vol II p 150 (file 80), 9 [10] July 1836

FR:

> 9 July 1836 Sunday ⟨[?this was] 10 July⟩
> This day I had for the first time a general but very indistinct
> conception of the possibility of making an engine work out algebraic
> developments ⟨I mean without any reference to the value of the letters⟩
> My notion is that as the cards (Jaquards) of the Calc. engine direct a
> series of operations and then recommence with the first so it might
> perhaps be possible to cause the same cards to punch others equivalent to
> any given number of repetitions. But these hole[s] might perhaps be
> ⟨small⟩ pieces of formulae previously made by the first cards. And
> possibly some mode might be found of arranging such detached parts
> according to the powers of [?some] number and of collecting similar ones

(10 July 1836 was a Sunday, which fits the correction.) p 151 (OV), "12
July": "Barrel E … Commencements for each Oct. No 1 / Ultimates which
must …", columns "Com.", "Antic.", "Ult.", "Penult.", rows Mult, Div.n, Sq.
R., Diff., Add., Step. up, Step. down; "Barrel D / Square Root".

Reading. **Stated:** ten days after the proposal, the cards "direct a series
of operations and then recommence with the first" — the same cycle as the
great drum of July 1835. A **given number of repetitions** is not something
the cards do: Babbage imagines cards punching **other cards** "equivalent to
any given number of repetitions".

### 1.13 Vol II pp 172–189, 25 July – 11 Aug 1836 (prior, `sketchbooks-control.md` §2)

- p 172, 25 July: "Every horizontal line in the notation ⟨of formula⟩
  represents a card."
- p 176, 27 July: "after the cards are once made … it will be better to
  verify the cards by assuming such constants …"; "Card for Eng." divided
  "Upper fig Wheels | Mill | Lower fig Wheels".
- pp 178–179, 31 July: "In backing cards for Dev.n of series the first card
  … must have a lever behind it which at each backing advances laterally one
  hole …"; "Two sets of cards one before the other with different times of
  movement would do the same thing"; "The first set passes once and backs —
  It then passes twice / thrice times / four"; "The 3rd set of cards acts at
  the 2nd 3rd &c. passages of the groups of the 1st …"; "Or conditional arms
  may be interposed between the wires and their work and these may be
  governed by studs on a revolving barrel".
- p 188, 11 Aug: "Every horizontal line in the Not.n of Formulae denotes a
  Card"; "Any vari. … may be brought down from the Store into Mill by a
  card".

Reading. Within a month the cards acquire **backing** and **several sets**
that pass different numbers of times — repetition of groups, with the
number of passages built into the arrangement of sets, not taken from a
result. A barrel with studs reappears as one way of governing "conditional
arms" between card wires and their work.

### 1.14 BAB/A/035, "Method of governing barrels et cetera. No. 1", 12 Sep 1836

Catalogue title and date only, plus two later notes on the sheet (read
inverted at 0.45): "… The arrows were altered to suit the explanation at
page 214 Vol 3 scribbling book 24 August 1837"; and

> It is desirable that the barrels might be changed for others of larger or
> smaller size without changing the Red.g Apparatus (in order to meet the
> case of new artificial methods to be discovered). If the axis of Reducing
> Appar.s [is] horizontal and the axis of Wh. F is connected by bevel wheel
> with Q and if the barrels advance in right lines this may be done
> 13 July 1839

Reading. Outside the period (1837, 1839), but it shows that even after the
cards, the **mill barrels** were fixed per method and that making them
**exchangeable** was still a wish in 1839. The 1836 drawing itself (what
governs the barrels) was **not read**.

### 1.15 Series A titles, 1834 – Sep 1836

No BAB/A drawing from A/004 (Oct 1834) to A/034 (Apr 1836) has barrel or
drum in its catalogue title. A/012 (16 May 1835) is "Sketch of a method of
multiplication by means of the directive power stepping". A/035 (12 Sep
1836) is the first titled for barrels. (Titles only; the general
arrangements A/018–A/021, A/026, A/027, A/033 may show drums or barrels
without naming them; not checked.)

### 1.16 History sheets (prior)

- N/002, Feb 1835, Barrels Drums & Cards: "Barrels to bolt axes to
  travelling platforms, Drums to govern Barrels".
- N/002, July 1835: "Great Drum 24 / S.B. Vol 1 p 140" (= Vol XIII p 140).
- N/002, April 1835, Miscellaneous: "To prevent incompatible motions /
  Spider 18". (Vol XIII's history has "To prevent incompatible motions.
  Spider" after "28 Obs. on Drum", i.e. Nov 1835; the two dates disagree.)
- N/003, Feb 1836: "[?Central] Drum charged for Eight Drums all round 10".
- N/003, June 1836, Principles (pale): "Cards first suggested".
- N/003, July 1836: "Two or three sets of cards one before the other. Vol 2
  p 173 — 30" (the passage is pp 178–179).
- N/003, May/June, Aug, Oct 1836 barrel entries: probably 1835 entries
  copied a year late (§1.4).
- N/001 fair copy: no Barrels-column entry for 1834–36 except a "2" with an
  arrow (Feb 1835); Sep 1836 Gen. Plans "Barrel & [?Rack] App. 12 [?35]"
  (= A/035).

---

## 2. Answers by question

S = stated on the page; I = implied (an inference from what is stated);
NF = not found in the sources read.

### Q1. Barrels against the great drum: the distinction as documented

| Point | S/I/NF | Source |
|---|---|---|
| Three levels: barrels (fixed studs, one case per action of an axis) ← small drums (one per barrel, adjustable stops) ← large drum (adjustable stops, one tooth per operation) | S | Vol XIII history images 90/89 (§1.2) |
| The large drum decides **when** an operation is done and **which quantities**; the small drum decides **the nature of the operation** and which of the barrel's 4 variables | S | image 89 (§1.2) |
| Called "G.t Barrel" in Feb 1835, "large drum"/"great drum" thereafter; "super" never | S (names); NF ("super") | Vol XIII p 15; image 89; Vol II pp 5, 8, 14; Vol XIII p 140 |
| Great drum's grid: rings = variables, vertical spaces = operations | S | Vol XIII p 140 (§1.3); Vol II p 8 grid v₁–v₁₀ (§1.6) |
| One barrel per variable from late July 1835 (earlier, one per group of four) | S | Vol XIII image 87 (§1.4); Vol II p 5 (§1.5) |
| Separate mill barrels (A–F) for multiplication, division, root etc. | S for July 1836 (Vol II p 149); I for 1835 ("G.t Drum calls into action for mult.n", p 141) | §1.11, §1.3 |

### Q2. What the great drum could order, and on which signals

| Order | S/I/NF | Source and words |
|---|---|---|
| Which variables take part in the next operation | S | p 140: "Each operation at its commencement tells certain Variables they are wanted … by their Drums being placed in certain states"; "G.t Drum has told v₃ v₅ v₁₀ that they are wanted" |
| Transfers store ↔ mill | I (strong) | The cases the drums select include "Give off to Central", "Rec. Add.n", "Rec. ad.n from Centr.", "Give off to Centr." (Vol II pp 8–9). The drum orders the case; the case is the transfer |
| Starting a mill operation sequence (subsidiary barrel) | S | p 141: "G.t Drum calls into action ⟨for⟩ mult.n / Mult.n takes … and at end as before" |
| Advance to the next operation | S; signal = **end of the current operation** | p 140: "Each operation at its end tells the G.t Drum to move"; "a detent is raised by end of each op.n / Then G.t Drum move another step"; history: "advanced a tooth at each operation" |
| Repetition: whole formula | S | p 141: "After all op.ns are done G.t Drum backs and recommences"; 1 July 1836: "no backing of the drums" |
| Repetition: a part of the formula, or a counted number of times | NF at drum level | (In the mill, Feb–Mar 1836: barrel verticals repeated, backing of barrels, "To repeat an Op.n any variable No of times", Vol II pp 81, 84 — mill level, `sketchbooks-control.md` §1) |
| Choice on a result (branching) | NF at drum level | No drum passage makes the next step depend on a value, sign, zero or running up. The only signal found is the end of an operation |
| Comparison of two numbers | NF for drums | "7 March [1835] a plan for finding which is largest of two numbers" (Vol XIII image 89) does not say what level uses it |

### Q3. Interaction with the store and mill

| Point | S/I/NF | Source |
|---|---|---|
| The drum acts on store variables only through their own drums and barrels, which bolt axes to platforms and put axes in gear; the driving part then turns them | S | p 140; history image 90 |
| A store variable "has only 2 cases: 1 Rec. Add.n 2 Give off to Central" | S | Vol II p 8, 28 Nov 1835 |
| Fuller case lists (receive ±, from centre, from another group, from pinion; give off to centre/pinion/both; zero; change) | S (as lists; meaning of each not explained) | Vol II p 9 |
| The mill reports back only the end of each operation (detent) | S | p 140–141 |
| No path found by which a number in the mill or store alters the drum's course | NF | – |
| Cards to govern "the barrels of the mill and also the store Axes" | S | Vol XIII history image 86 (§1.10) |

### Q4. Programmability: could the studs be changed, how conveniently; fixed per formula?

| Point | S/I/NF | Source |
|---|---|---|
| Barrels: **fixed** studs (all cases of an axis) | S | history image 90 |
| Drums: **adjustable** stops, set "from the operations required by the algebraic formula" — i.e. set up per formula | S | history image 89 |
| Changing a drum meant screwing on studs: "It is easier to punch paste board than to screw on a multitude of studs" | S | history image 86 (1 July 1836) |
| Cases can be stopped out by inserted brass steps/slips | S | Vol II p 5; Vol XIII p 14 (6 Nov 1835) |
| Setting was error-prone: "the chief evil will be the danger of error in setting" | S | Vol II p 5 |
| A set-up formula was not kept: implied by the card advantages "once made and verified it need never be made again" and "every formula … will be preserved" | I | image 86 |
| Capacity limited by the drum's size (number of vertical spaces); cards make "the extent of formulae … almost unbounded" | I (limit) / S (cards) | image 86; grids of 10 (Vol II p 8, Vol XIII p 140) and 120 rows (Vol XIII p 15) |

### Q5. When and why cards replaced the drums; gained or lost

| Point | S/I/NF | Source |
|---|---|---|
| Date: 30 June 1836 ("Suggested Jacards loom as a substitute for the Drums"); history "30 June 1 July" | S | Vol II p 146; Vol XIII image 86 |
| What was replaced: **the drums**; the barrels of the mill stay, now governed by cards | S | image 86; Vol II p 149 (6 July: barrels A–F) |
| Gains stated: easier punching than screwing studs; a verified formula need not be made again; quick change between formulae; no backing (cards circulate); every formula preserved; extent of formulae almost unbounded | S | image 86 |
| Losses stated | NF | – |
| Control structure in the first weeks: cards "direct a series of operations and then recommence with the first" — the same as the great drum | S (cards); I (same as drum) | Vol II p 150; Vol XIII p 141 |
| Counted repetition: not a card function on 10 July; imagined as cards punching more cards | S | Vol II p 150 |
| By 31 July: backing of cards, several sets passing different numbers of times; studs on a barrel governing conditional arms | S | Vol II pp 178–179 (prior) |
| Gain in control power (looping/branching) as a reason for the change | NF | none of the stated advantages concerns control |

### Q6. Bromley 1990, p 76, claim by claim

| Claim | Finding |
|---|---|
| "directed by 'super' barrels" | The device exists (great drum / large drum, once "G.t Barrel"); the name "super barrel" is **NF** in any source read. |
| "initiated transfers of numbers between the store and mill" | **I (strong)**: the drum selects cases, and the cases are receive/give-off to the centre (Vol II pp 8–9; p 140). |
| "started the sequences of operations of the subsidiary barrels" | **S**: "G.t Drum calls into action for mult.n" (Vol XIII p 141). |
| "The super barrels also included looping … capabilities" | Only in the sense of **whole-formula repetition** (**S**, "backs and recommences"). Repetition of a part, or a counted repetition, at drum level: **NF**. Counted repetition is found in the mill's barrels (Mar 1836) and on cards (31 July 1836), not on drums. |
| "… and branching capabilities" | **NF** at drum level. The drum's only input is the end of each operation. Branching on a running up is in the mill's barrels from March 1836 (prior notes). |
| "In mid-1836 the super barrels were replaced by strings of Jacquard punched cards" | **S** for the date and the replacement of **the drums** (30 June 1836). Barrels were not replaced; the mill's barrels continued under the cards. |
| "By late-1834 the basic plans …" (same paragraph) | The directive part (barrels with studs, drums) is dated by Babbage **after** the general plan of 24 Jan 1835 (image 90) and drawn 26 Feb 1835 (Vol XIII p 14). Not found for 1834. |

---

## 3. Alternative readings kept apart

1. **"Super barrel" = great drum, or = the mill barrels?** Bromley's
   "super barrels … started the sequences of operations of the subsidiary
   barrels" fits the great drum (p 141). But he says the super barrels had
   loops and branches; in the sources read only the **mill** barrels have
   those (Feb–Mar 1836). If Bromley meant the mill barrels by "super
   barrels" and the reducing apparatus or zero apparatus by "subsidiary",
   his "replaced by cards" would be wrong for them (the mill barrels
   remained). If he meant the drums, his looping and branching are not
   found. Neither reading is confirmed; he cites no sheet.
2. **"Central drum" (Feb 1836).** (a) The great drum moved to the centre and
   then split into "small drums all round" (eight, N/003); or (b) a driving
   drum of the mill that moves the sectors raising axes (A/030–031,
   "raising axes by sectors moved by central drum"), distinct from the
   directive great drum. The 6 Feb wording favours (b) for that line; the
   10 Feb line is not decisive.
3. **"Backs and recommences" / "no backing of the drums".** (a) Return to
   the start to compute the next value of the same formula (as for a table);
   (b) a reversal used within a formula. The p 141 wording ("After all op.ns
   are done") supports (a).
4. **The p 15 table "Op. 1 … Op. 7" × rows 1–120 beside "G.t Barrel"** may
   be the great barrel's stud layout (rows = steps), or a table of cases
   for one barrel. Not explained on the page.
5. **N/003's 1836 barrel entries** (May–June, Aug, Oct): (a) copies of the
   1835 entries a year late (§1.4; favoured); (b) genuine repeats of the
   same topics in 1836. No 1836 page was found for them.

---

## 4. Negative findings

- No drum or great-barrel passage 1835–36 makes the next step depend on a
  result (sign, zero, running up, comparison).
- No drum passage describes repeating part of a formula, or a set number of
  times.
- The word "super" is not used.
- Vol XIII history, 10 March – 20 June 1836: no entry on drums or barrels
  except "1 March 1st plan of Zero Apparatus applied to barrels" (image 87).
- No Series A title before A/035 (12 Sep 1836) mentions barrels or drums.
- The 1 July 1836 list of the cards' advantages has nothing on looping,
  branching or any new order.

---

## 5. Gaps

- **Vol XIII pp 16–20 and the forward pages of 1835 near p 140** (images
  73–74, 76–80): may hold more on the great drum's working (e.g. what
  "detent", "backs" involve). Not read.
- **Vol XIII image 90's right page** ("drums with adjustable stops on which
  the" — a cut first line) not re-read.
- **Vol II pp 4, 12–13, 16–71** (Nov 1835 – Feb 1836): previews and earlier
  notes searched for bolting, not for drums; the 6 Feb 1836 "drums act
  without spring" and 10 Feb "central drum changed for small drums" pages
  were **not located**.
- **Vol II p 120** (23 May 1836, "absolute independence of Mill & Store")
  not read.
- **Vol II pp 147–148** (1–8 July 1836): the card sketches were seen at OV
  only; any text on how the cards act on barrels not read.
- **BAB/A/035** (Sep 1836, governing barrels) and the general arrangements
  **A/018–A/021, A/026, A/027, A/033** not read at full resolution; they may
  show the drums in place.
- **N/001's pencil draft** (`223/666`) Barrels column not re-read.
- Bromley 1987 ("The Evolution of Babbage's Computers") and his 1980
  reports, which may give his sources, not available (see
  `docs/priority-register.md`).
- All readings are by an AI agent from images; uncertain words are marked
  but not checked by a person.
