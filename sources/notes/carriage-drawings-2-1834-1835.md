# Carriage drawings, second reading: A/006, A/022, A/014 (lower third), Vol XIII image 61 and pp 26–35

Read by a coding agent from the Science Museum Group images (CC BY-NC-SA
4.0, The Babbage Papers at the Science Museum, London), 29 November 2026.
**No person has checked these readings.** This note continues
`carriage-drawings-and-chart-method-1834-1836.md` (hereafter "the first
note") and reads the items listed there under "Not read (gaps)".

**The questions** (as in the first note):

- **Q1.** Does any mechanism of 1834 – early 1836 detect an overshooting
  subtraction (4000 − 4900: a borrow leaving the top wheel) *before* the
  borrows are made — a chain carrying a borrow through 0s whose top is
  felt so that carriage can be prevented, or a comparison of the two
  numbers before subtracting? (`docs/f-overshoot-hypothesis.md`, H-OD.)
- **Q2.** Were the January 1836 charts expected traces written to
  specify machinery (arithmetic worked first, mechanism designed to it)?
  (`docs/h-et.md`, H-ET.)

**Method and conventions** as in the first note: images only through
`scripts/smg_cache.py` (`info`, `tile`, `crop`), one request every 2.5 s
(default `SMG_DELAY`), fetched in a single background run in this order:
image 61, A/006, A/014 rows y ≥ 5120, A/022, Vol XIII images 15–19
(pp 26–35; image n = the catalogue's nth multimedia entry, so image 13 =
`228/974` = pp 22–23 as in the first note). The
`fill` command was not used, so `sources/smg-cache.json` was not
rewritten. No request was refused. Crops were saved in the session
scratchpad, not in the repo. Regions are x, y, w, h in full-resolution
pixels of the stored image. (a) on the page, verbatim; (b) what it means;
(c) hypotheses, labelled. `[?x]` uncertain reading; `~~x~~` struck;
`⟨x⟩` interlined. **Depth:** FR = full-resolution crops; overview = a
mosaic of the full-resolution tiles reduced (scale given). *Stated* =
written on the source; *implied* = follows directly from what is drawn or
written; *speculative* = this note's hypothesis.

---

## A/006, "Addition No. 4. Carriage No 6", 27 Nov 1834 (`212/683/Addition_No_4_Carriage_No.ptif`, 11440 × 6730)

**Depth:** fetched in full (322 tiles); whole at 0.12; FR crops: paper slip
1100,0,900,600 at 0.8; sheet number 0,500,1300,700 at 0.6; date at the top
right 10700,500,740,400 at 0.8; title block 7300,1300,900,5000 turned 90°
at 0.4–0.5; plan, right part, 8500,2000,2940,3300 at 0.33; labels of axes E,
F, N 10200,2900,1240,1300 at 0.6 and 9800,3300,1300,1200 at 0.5; the
"wires" elevation 2600,4800,1600,1900 at 0.4; "Another method"
6100,5600,1300,1100 at 0.5. The left and middle elevations (axes C, B, A, F,
D, E, H, G, L, K, M, P) were seen at 0.12 only: they carry letters, no
words.

(a) On the sheet:

- Paper slip pasted above the sheet, with two wafers:
  > 3.rd Add.n by Circular / Inclined Plane / Detail of Group.s of Carr.n
  ("Group.s" and "Carr.n" [?]: the endings are superscript and partly lost.)
- Top left "6" (ink) and archival pencil "BAB [A] 6"; top right "27 Nov.r
  1834".
- Title, written up the sheet between the elevations and the plan: red
  "Addition N.o 4 / Carriage N.o 6"; black
  > Designed 27 November 1834.
  > The distance between the framing plates is increased. See designs
  > dated 29 Dec.r 1834 and 24 Jan.y 1835.
- Plan (right): axes lettered **C** (a large gear with ten broad teeth and
  a hatched centre), **B** ("Axis" [?] in small writing; a figure wheel
  with the figures **0–9** round its rim, a ◆ pointer to its right, at 0),
  **A** (a gear with a ring of ten slots, an arrow round it; a piece **h**
  at its rim), **D** (a three-armed piece with arms **a**, **c**, **d**),
  **F** "**Carrying axis**", **E** "**Axis for lifting wires**", **N**
  "**Spiral axis for registering**", **P** (a small roller), **w** (a small
  circle between F and E), **G**, **H**, **I**, **K**, **L**, **M**; red
  and black pitch circles; a long curved lever from the region of w to P.
- Elevations (left): three pieces each lettered **w** on short axes, with
  the word **"wires"** written beside them; an axis **E** in elevation
  with a diagonal (inclined) slot through a cylinder (the "circular
  inclined plane" of the slip [implied]); "Another method of fixing the
  sockets" written across an axis A.

(b) What it shows:

- **Q1.** Carriage No 6 has its own **axis for lifting wires (E)**, a
  **carrying axis (F)** and a **spiral axis for registering (N)**. The
  wires are those of Carriage Nos 4 and 5 (A/004, A/003: "Raising the
  wires", "Raise the wires … Lower the wires … Carry"); here they are
  lifted by an axis with a circular inclined plane. The sheet is the
  wire-carriage of late 1834 drawn in detail for one group. **Nothing on
  the sheet is labelled subtraction, warning, anticipat-, running up,
  top, or prevent**; the figure wheel B is marked 0–9 once, with one
  pointer. What the lifted wires feel, and what is done with it, is **not
  written**. For 4000 − 4900: not stated; nothing drawn could be read as
  feeling the top of the number.
- "Spiral axis for registering" [implied]: registering is a separate
  axis, as hoarding (A/003) kept the notices apart from the carry. What is
  registered (notices of carriage, or figures) is not written.
- **Q2.** No notation or timing table on this sheet (unlike A/003). The
  later references ("29 Dec.r 1834 and 24 Jan.y 1835") tie the sheet to
  the "Drawing of fig. axis and cages" (29 Dec) and the "General plan"
  (24 Jan 1835) of the Vol XIII history (first note, images 90–91).
  Nothing on how notations were made.

## A/014, lower third (y ≥ 5120), "Carriage No. 8", 13 Oct 1835, with additions of 1836 (`212/661/Carriage_No.ptif`)

**Depth:** the 138 tiles of rows y ≥ 5120 fetched (the sheet is now complete
in the cache); y 4900–8014 whole at 0.12; FR: the note at the foot,
middle, 3500,6650,2900,900 at 0.5; left 400,6600,2100,800 at 0.5; right
7500,6650,3100,550 at 0.5; labels "Subtraction"/"Addition"
2500,5500,1700,800 at 0.6; "Form of long wire" 4400,4600,1100,700 at 0.7
(straddles the first note's limit); the elevations 0,5000,2600,1600 and
5000,5000,3200,1700 at 0.35.

(a) On the sheet:

- In an elevation, two gaps measured on one piece, each marked with small
  arrows: **"i. Subtraction."** (upper) and **"h. Addition."** (lower);
  beside them, to the left, a piece **a** with a gap marked "·55" [?] and a
  small "S" [?]. (These are the "Add.n h." and "Subt.n i." of the plan,
  read in the first note.)
- Beside a vertical strip (middle): "**Form of long wire / and method of /
  guiding it / Designed 30 Nov.r 1836**".
- Foot, left:
  > In consequence of the new form given to the long pinions (see drawing
  > 32) the vertical position of the driving wheel must be altered.
- Foot, middle (boxed):
  > The greatest vertical motion is 1[?·]1 inches therefore if the wires
  > are lifted in ½ a unit of time their velocity will not be greater than
  > that of the Axes. It is in consequence decided that the wires should
  > lift in one unit or a little less and descend in ½ a unit and that
  > carriage should commence at the same time as the descent of the wires
  > the addition drawn in blue being made to the long wires to ensure the
  > descent of the short ones. 2 Nov.r 1836
- Foot, right:
  > The axis C* was introduced in August 1836 for the purpose of
  > separating the directive of the sign wheels from that of the figure
  > wheels.
- Elevations: motions "±·2 / ±·4", "±·6 / ±1·1" written on axes and a
  sliding piece; "To be 3 11/16" [?] with a dimension arrow (left).
  Archival "E.–1905" at the foot right.

(b) What it shows:

- **The lower third is mostly of 1836** (30 Nov, 2 Nov, Aug 1836): later
  than the January 1836 charts. It belongs to the "vertical chain" /
  "long wire" carriage of Carriage No 8 as revised in late 1836, the
  months of the anticipating carriage ("By Anticip. Wh.", Nov 1836, first
  note).
- **Q1, stated (2 Nov 1836):** the wires are **lifted, and carriage begins
  as they descend**: "carriage should commence at the same time as the
  descent of the wires". The wires are set (lifted) in a stage of their own
  before the carry, as in Carriage No 5 (A/003, 1834) — the same order:
  raise wires, then carry. The note concerns timing and speed only. It
  does **not** say what the lifted wires feel, nor that the top of the
  chain is felt, nor that carriage is ever prevented. The pair "i.
  Subtraction" / "h. Addition" are two lifts of one piece (two zero
  points, first note) — **set by the wheel passing its own zero**, not by
  reading ahead.
- **Axis C\***, August 1836: "separating the directive of the sign wheels
  from that of the figure wheels". A sign wheel directed separately from
  the figure wheels is where an overshoot (a change of sign) would show.
  This is August 1836, after the charts, and says nothing about knowing
  the sign before carriage. [Speculative: it fits the redesign of running
  up of Feb–Mar 1836 that `docs/h-et.md` reading (d) mentions.]
- For 4000 − 4900: **no mechanism on the lower third is described as
  telling the overshoot before the borrows.**
- **Q2:** nothing on notations. "It is in consequence decided that …":
  a timing decision made by calculation (vertical motion, velocity) and
  written on the drawing; not a notation.

## A/022, "Carriage 9. Gearing &c of Sketch No. 8", 31 July 1835 (`212/670/Carriage_9__Geraing__c_of_Sketch_No.ptif`, 11050 × 8074)

**Depth:** fetched in full (352 tiles); whole at 0.12; FR: title
6600,1100,700,2800 turned at 0.45; date at the top right 9900,400,1150,400
at 0.8; the rack note 5600,5900,1600,500 at 0.6; the plan of the upper left
2400,1000,3200,3500 at 0.3; the right half 7400,1400,3650,5600 at 0.18 with
contrast raised (pencil circles only, no writing).

(a) On the sheet:

- Top left "22"; top right "August ~~31 July~~ 1835"; archival "E.–1905".
- Title (written upside down relative to the stored image, near the
  middle): red "Carriage 9"; black "**Gearing &c of Sketch N.o 8 dated 31
  July 1835.**"
- Plan: geared wheels lettered **T**, **D** (with a red inner ring of
  slots), **O**, **E**, **G**, **R**; arms and bell-cranks with screw
  adjustments; small arrows on several wheels; below, a train of about
  twenty spur wheels and pinions; a large toothed arc numbered at
  intervals (4, 5, 6, 7 read) with "**612 Teeth. / 61·2 Inches diam.r**".
  The right half: pencil and red construction circles, no letters or words.

(b) What it shows:

- **Gearing** (the driving train) for Sketch No 8, the "Carriage No 8"
  family that A/014 draws on 13 Oct 1835. A large central wheel of 612
  teeth (61·2 in.) [implied: one of the large central wheels to which
  carriage was attached after Dec 1834, first note image 90].
- **Q1:** **nothing** on the sheet is labelled warning, wire,
  anticipat-, subtraction, running up, or prevent. No mechanism here bears
  on knowing an overshoot. Negative.
- **Q2:** nothing.

## Vol XIII, image 61 (`229/22`, 3709 × 3126): the page queued as "p 119"

**Depth:** fetched in full (56 tiles); whole at 0.3; FR: date
200,80,700,350 at 1.0; top 100,50,2400,1000 at 0.5; drawings
250,1050,2300,2000 at 0.45; the corner for a page number 1900,50,700,400 at
0.8 (contrast); the pasted slip 2500,0,1200,1900 at 0.6 and its writing
2780,120,700,500 and 2850,1600,700,450 at 1.2 (contrast; also mirrored).

(a) On the page:

- Left page, top left, ink: "**[?2] July**" (the figure could be 2 or 3).
  **No page number** at the top corners of the left page; the right
  (outer) half of the photograph is a pasted slip, not a page.
- Ink sketches, **no words**: a disc divided in quadrants with two sets of
  three concentric arcs (a spiral or cam track) in opposite quadrants; a
  circle with ten ticks round its rim (a wheel of ten places); an
  elevation of two axes joined by long horizontal bars with stepped ends;
  a small elevation of an axis with a collar; a disc with two small
  circles and a third tangent at its rim, an arrow beside it (a pinion
  driven by the disc); a slanted bar on a horizontal line; two
  elevations of an axis with stepped collars and side pieces.
- The slip (pasted on with three wafers): pencil sketches of axes and
  collars, and pencil writing that is **seen through the paper, mirrored**,
  probably from the slip's back. Mirrored and with contrast raised:
  "[?Plan] [?3] / app.d [?] / [?]) to [?carriage] / [?] [?]"; at the foot
  "[?]  [?]". **Not legible**; these readings are guesses.

(b) What it shows:

- **The page number "119" is not confirmed**: no number is visible, and the
  neighbouring images (60, 62) were not fetched. The first note's guess
  (image ≈ 61) stands untested.
- A dated sketch ("[?2] July"), in the part of Vol XIII that runs Feb 1835 –
  Aug 1836; the year is not on the page. The history (first note, image 91)
  has "6 June I contrived a diff. plan in which a small circular motion
  was given to all above … 3 July I app.d the plan [?II] to carr. this
  gives carr. all the way up by increasing the [?] of the wheels"; N/003
  has "Superposition of Motion applied to Carr.e" referring to Vol I p
  119. [Speculative: a July sketch of a disc with spiral tracks and a
  pinion at its rim, and a slip whose mirrored writing may contain
  "app.d … to [?carriage]", could be the "3 July … app.d the plan to
  carr." of 1835 — that is, the "superposition of motion" carriage. The
  date figure, the page number and the slip's words are all uncertain.]
- **Q1:** wordless; nothing that could be read as comparing numbers,
  feeling the top, or preventing carriage. Negative.
- **Q2:** nothing.

## Vol XIII forward pp 26–35 (images 15–19, `228/976`–`228/980`), March 1835

Between the 7 March comparison (p 22) and the 16 March square root (pp 35,
39). Dates on these pages: p 28 "9 March 1835", p 31 "13 March 1835" and
"25 March", p 35 "16 March". So the run is March 1835 throughout.

**Depth:** all five images fetched in full (70 tiles each); each page
whole at 0.42; FR: p 26 in three bands (0,50,2464,900; 0,750,2464,900;
0,1500,2464,700) at 0.55; p 27 head 2464,50,2464,900 at 0.5 and
3300,80,1600,600 at 0.9; p 28 words 50,1050,1300,800 at 0.6 and the
vertical note at 1.0; **pp 30–31 in full at 0.6, the hard lines at
0.75–1.6**; p 34 notes 80,1480,1000,650 at 0.9 and 1000,950,1400,300 at
0.8. pp 32, 33, 35 at 0.42 only.

### p 26 (`228/976`, left), undated — multiples of the divisor that "give notice"

(a) Numbered paragraphs 1–5, a ruled column on the right, ink:

> 1  d   D = (0d)(1d)(2d) + k  … D¹ D² | D³ D⁴ D⁵ [each with a D or d
> under it]
> [?let] D² − d give notice  … D² − d
> the D¹ & D² to be reduced to zero
> ~~D³~~ & D⁴ put in gear with d
> 2  … [D⁰, 0 written above figures] | D … D − d · D⁵
> 3  throw D³ in gear with d ~~and D⁴ with D⁵~~ [?]
>    D⁰ D⁰ | D − d   D − 2d  D⁵ − d
> 4  D − 2d giving notice puts D¹ and D² in to gear with D⁵
>    D − d   D − d | D − 2d   D − 3d
> 5  D[?⁰] − d now gives notice

with a sketch: a stack of small pieces on a lever, a long arm to a notched
piece marked "10" bearing on a wheel, a cam-shaped piece against a second
wheel. Beside it:

> three cases
> rec. add.n
> — sub.n
> reduc.e to zero

(b) Several copies of the dividend (D¹ … D⁵) are kept on separate axes and
the divisor d is subtracted from them **in staggered stages**, so that the
copies hold D − d, D − 2d, D − 3d at once. The copy that has gone one
subtraction too far "**gives notice**" (stated: "D − 2d giving notice puts
D¹ and D² in to gear with D⁵"), and the notice sets which copies are put in
gear next. This is the multi-snail division of pp 23–24 (first note)
worked as a schedule of gearing. **Q1:** the overshoot is learnt from the
notice of a copy that has already been over-subtracted; but because a
copy one step behind still holds the right remainder, the overshoot is
known *before* the kept copy is touched. [Implied, not stated: a
detection "before the borrows" of the kept number, bought by subtracting
in parallel on a spare copy. It is not a reading of warnings or the top
of a chain.] "three cases: rec. add.n / — sub.n / reduc.e to zero" lists
what a figure wheel must do; nothing on preventing carriage.

### p 27 (`228/976`, right, numbered "2[?7]")

(a) "3 ) 1234 / 3 / 1231 / 3 / 1201 / 3" (3 subtracted from successive
places); "11" over "**Unreduce to zero**" [?] with "0 / 1 / 2"; "**Does**"
[?] with "0 / 9 / 9 / 9"; faint pencil "[?Copy]" at the top right; a
wheel with ten blocks round part of its rim and a pointer; elevations of
an axis with collars; a large cam and small pinion sketches (left).

(b) Too fragmentary to interpret with confidence. The column "0 9 9 9"
beside "0 1 2" [speculative: figures of a wheel reduced from 0 by one
unit becoming 9, i.e. a borrow through 0s] is the nearest thing in this
run to a chain of 9s/0s, but no word says what it is for.

### pp 28–29 (`228/977`)

(a) p 28: wheel and lever sketches labelled "**1.st Mover**", "**1
Mover**", "**to drive Fig Ax.**", "**9 March 1835**", and, written up
beside a lever, "**to throw all / out of gear**". p 29 (numbered "29"):
algebra "c = p(a + b) + c′", "c′ = p₁(a + 2b) + c″", "c″ = p₂(a + 3b) +
c‴", "a + bx", "1 + x", "a + bx + cx²" with a column 2/1, 3/1 … 8; a
division "1234567" with partial subtractions (12, 30, 42, 35 → 17) and
"0406752" beside it; sketches of a stepped axis and a wheel.

(b) Drives and gearing; a series worked by division. Nothing on carriage
or overshoot.

### pp 30–31 (`228/978`) — **"History of contrivances for Division"**, written by 13 March 1835

(a) p 30, ink, the whole page; numbered in the margin 1–5:

> History of contrivances for Division
> Feelers & Snails —
> 1  Feel on all snails in succession and back feelers if necessary
>    very complicated with curious movements but not fully contrived —
> 2  Always lower feelers ⟨when?⟩ [pencil, interlined above "with"]
>    with 1.st fig of Divisor and 1 fig of dividend are equal
>    this was contrived but caused much loss of time by making in many
>    cases 10 subtr.ns instead of one
> 3  Subsidiary Axis introduced from which sub.n made, and in case a = A
>    sub.n made on sub.y Ax. (A′) and if the remainder become neg. the
>    highest fig on A′ [?A] changed to 9 ~~and~~ and hence lowering of
>    pinion feeler &c
>    This was the first in which the change from pos. to neg. was taken
>    advantage of
>    No Snails feelers on Fig. Ax.
> 4  Besides a and A the axes on which are div.r and dividend — 4 other
>    Axes — E¹ E² E³ E [?⁴] and 3 ~~[?]~~ carriages were used
>    this succeeded one in which ten were used. The circumstance of
>    change through 0 was now used instead of snails
> 5  The change through zero was now applied immediately to the div.d
>    axis and subtract. of Div.r took place regularly the registering axis
>    acting at each sub.n — When a subt.n too much occurred the

p 31 (numbered "31"), continuing:

> running up of 999 &c — through out sub.t and threw in ~~sub.n~~ ⟨add.n⟩
> [?of] D.r ~~of~~ and prevented regis.n — after which it caused lowering
> of feeler and mult. pinion and thus on —
> This only require the axes a and A and the quotient and register Axis
> and only two carriage therefore two divisions or even three might be
> carried on together   13 March 1835
>
> [smaller, later:] 25 March. It is observed that the old mode of
> registering will now do because the carriage ⟨(by a carr. axis)⟩ is
> given up [?] [word order uncertain: written over three short lines
> with a caret]

Below: an axis with a helical collar, a strip with four hatched windows,
four inclined bars in a frame (pencil and ink), a ring, without words.

(b)

- **This is a history of the modes of division, dated 13 March 1835** —
  plausibly what Vol XIII's later history means by "for the history of
  modes of division see page 37 of this book (other end)" (first note,
  image 91), though it is on p 30 of the forward end [speculative; the
  page number does not match].
- **Q1, stated (March 1835), the sequence of methods:**
  1. **Feelers and snails**, feeling all snails in succession — "very
     complicated … not fully contrived".
  2. **Feelers lowered when the first figures of divisor and dividend
     are equal** — "contrived but caused much loss of time by making in
     many cases 10 subtr.ns instead of one". [Implied: when the top
     figures are equal (4000 against 4900) the feelers cannot decide, and
     this method falls back on repeated subtraction.]
  3. **A subsidiary axis**: "in case a = A sub.n made on sub.y Ax. … and
     if the remainder become neg. the highest fig on A′ changed to 9 and
     hence lowering of pinion feeler". **This is a mechanism that settles
     exactly the hard case of 4000 − 4900 (equal top figures) before the
     real dividend is touched: the subtraction is tried on a spare axis,
     and the top figure turning to 9 (the borrow leaving the top) is the
     signal.** It is detection by the *result* of a trial subtraction on a
     copy, not by reading warnings or a chain of 0s before the borrows.
     Stated: "This was the first in which the change from pos. to neg.
     was taken advantage of".
  4. Four further axes E¹–E⁴ and three carriages; "The circumstance of
     change through 0 was now used instead of snails".
  5. **The method kept (13 March 1835):** subtract the divisor from the
     dividend axis itself, register at each subtraction; "When a subt.n
     too much occurred the **running up of 999 &c** — through out sub.t
     and threw in add.n [?of] D.r and **prevented regis.n**". The
     overshoot is learnt from the running up **after** the subtraction,
     the divisor is added back, and **registration** (of the quotient
     figure) is prevented — not carriage. Its advantage: "only require the
     axes a and A and the quotient and register Axis and only two
     carriage", so two or three divisions could run together.
- So in March 1835 Babbage had, and set aside, a
  pre-test (the subsidiary axis, method 3) that would have told 4000 −
  4900 overshoots before the dividend was altered; he chose running up
  and restoring. [Reviewer's note: the page states method 5's advantage
  (fewer axes and carriages, several divisions together); it does not say
  that method 3 was dropped for that reason. The January 1836 charts
  restore, but write "Carriage prevented", not a running up.] This agrees
  with the first note's finding that the 1835–36 practice
  learns the overshoot after.
- "prevented regis.n" (March 1835) is a *prevention* triggered by the
  running up: the nearest wording in 1834–35 to the charts' "Carriage
  prevented", but of registration, after the event.
- **Q2:** this page is a history of *contrivances*, written in the
  course of the work (13 March 1835, with a 25 March addition): the method
  was chosen by comparing the machinery each needs (axes, carriages,
  loss of time), not by working examples. No mention of notations.

### pp 32–33 (`228/979`)

p 32: pencil construction circles only (and show-through). p 33 (numbered
"33"): workshop estimates — "15 by 5", "15 × 5 = 75", "8 × 5 = 40", "per
Ribs", "Planing", "2000 ) 18640 … 9 tons", dimensions "1·5", "2 thick",
"8"; a lever and ring sketch. Nothing on carriage or division.

### pp 34–35 (`228/980`), "16 March" [1835] — square root by subtracting odd numbers

(a) p 34: a ruled frame with chevron (inclined) pieces crossing a vertical
axis; a circle with two blocks; the square root of 2 worked "1·414212[?]"
by the usual digit method (100 − 96, 400 − 281, 11900 − 11296, …); a
table "21 22 23 24 25 / 21 44 69 96 125 / 21 23 25 27 29" (odd numbers and
their running sums) with a note "the 21 to [?subtr.] but there [?was]
[?no] sub.d" [?]; "if 21", "if 22" in the margin; 49² = 2401, 2401² =
5764801 worked. p 35 (numbered "35"), "**16 March**": the same root by
subtracting successive odd numbers 21, 23, 25, 27, 29 from 100 (79, 56,
31, 4), then a negative ("−[?7]5") followed by "+[?9]29" [the
subtraction one too many and its addition back]; repeated for 281, 283
(…"−826 / +283"), 2821 … 2829 ("−7775 / +2829"), 28281 … 28285
("−7555[?4] / +28285 / +3836"); root figures in the left column, ending
"282841"; marks "1 / 1" and "−1" against the counts.

(b) **Q1:** the overshoot in square root (March 1835) is found **after**
the extra subtraction (a negative remainder) and repaired by adding back:
restoring, as in the January 1836 square-root charts. No pre-test.
**Q2, stated by the page itself:** the square-root method was **worked
by hand in figures** on 16 March 1835 (the history's "16 March Plan to
extract the square root page 35 & 39"), with the overshoots and the
additions back written in — the arithmetic of the process worked before
(or as) the mechanism for it was planned. Like pp 22–24 (first note), the
numbers come first on the page; it does not say a notation was made from
them.

---

## Q1, summary of this reading

- **Stated:** wire carriages with a separate stage for lifting the wires
  before carrying — A/006 (27 Nov 1834: "Axis for lifting wires",
  "Carrying axis", "Spiral axis for registering") and A/014's note of 2 Nov
  1836 ("carriage should commence at the same time as the descent of the
  wires"). Two lifts of one piece for "i. Subtraction" and "h. Addition"
  (A/014). An axis C\* "separating the directive of the sign wheels from
  that of the figure wheels" (August 1836).
- **Implied:** the warning/wire setting is a stage before the carry, from
  1834 to late 1836. That is the stage in which an overshoot *could* be
  read; none of these items says it was.
- **Stated, Vol XIII p 30 (by 13 March 1835):** a **pre-test for exactly
  the hard case** — "in case a = A [equal top figures] sub.n made on sub.y
  Ax. (A′) and if the remainder become neg. the highest fig on A′ changed
  to 9 and hence lowering of pinion feeler". A trial subtraction on a
  spare axis tells the overshoot before the dividend is altered. It was
  one of five successive contrivances and was **superseded** the same
  month by the running up on the dividend axis itself: "When a subt.n too
  much occurred the running up of 999 &c … threw in add.n [?of] D.r and
  prevented regis.n" (pp 30–31, 13 March 1835), chosen because it needed
  only axes a, A, the quotient and register axes "and only two carriage".
  p 26 (March 1835): staggered copies D − d, D − 2d, the over-subtracted
  copy "giving notice".
- **Not found:** in the drawings (A/006, A/014 lower third, A/022) or
  image 61, any part that feels the top of a chain of borrows, any
  comparison of the two numbers, any mention of preventing carriage, any
  mention of overshoot or running up. Nowhere in this reading a chain of
  warnings and 0s read before the borrows (H-OD's mechanism). The only
  "prevented" found is of **registration**, after the running up (p 31).
- **Net for H-OD:** Babbage knew in March 1835 how to know an overshoot
  in advance (a trial on a copy; feelers; the 7 March comparison) and
  chose instead, for economy of axes, to learn it from the running up
  and restore. That is what the January 1836 charts do, but it still
  does not explain how they could write "Carriage prevented" in the band
  where the overshoot happens.

## Q2, summary of this reading

- **Not found** in the drawings: none of A/006, A/022, A/014 (lower third)
  or image 61 has a notation, a timing table, or a statement on how
  notations were made. On A/014 a timing ("lift in one unit … descend in ½
  a unit") is *decided* by calculation and written on the drawing on 2 Nov
  1836, without a notation being cited.
- **Vol XIII pp 26–35 (March 1835):** the methods are compared on paper
  by what machinery they need and how much time they lose ("10 subtr.ns
  instead of one"; "only two carriage"), and the square-root process is
  **worked in figures first** (pp 34–35, 16 March 1835, overshoots and
  additions back written in), as the division was on pp 22–24 (first
  note). Consistent with H-ET reading (c) — arithmetic worked before the
  mechanism — but for March 1835, and **nothing here mentions a notation
  or the January 1836 charts**.

---

## Table Q1 (rows to add to the first note's table)

| Date | Source | Mechanism (as written) | Could it tell that 4000 − 4900 overshoots before carriage? |
|---|---|---|---|
| 27 Nov 1834 (refs to 29 Dec 1834, 24 Jan 1835) | A/006, Addition No 4, Carriage No 6 | "3.rd Add.n by Circular Inclined Plane"; "Axis for lifting wires" E, "Carrying axis" F, "Spiral axis for registering" N; pieces w, "wires" | Not stated; the wires are lifted before carrying, what they feel is not written |
| 31 July / Aug 1835 | A/022, Carriage 9, "Gearing &c of Sketch N.o 8" | wheel trains; "612 Teeth. 61·2 Inches diam.r" | No (gearing only) |
| [?2] July [year not written; 1835?] | Vol XIII image 61 (`229/22`) | wordless sketches: disc with spiral tracks, ten-place wheel, pinion; slip with illegible mirrored writing | No |
| 13 Oct 1835 + Aug–Nov 1836 | A/014, Carriage No 8, lower third | "i. Subtraction." / "h. Addition."; "Form of long wire … Designed 30 Nov.r 1836"; "carriage should commence at the same time as the descent of the wires" (2 Nov 1836); "axis C* … separating the directive of the sign wheels from that of the figure wheels" (Aug 1836) | Not as written: warnings set by a wheel passing its own zero; wires lifted then carriage; no reading of the top, no prevention |
| March 1835 (undated page) | Vol XIII p 26 | copies D¹–D⁵ of the dividend, the divisor subtracted in staggered stages; "D − 2d giving notice puts D¹ and D² in to gear with D⁵" | After, on a copy; the kept copy is one step behind, so the overshoot is known before it is touched (implied) |
| by 13 March 1835 | Vol XIII p 30, "History of contrivances for Division", method 2 | "Always lower feelers ⟨when?⟩ … 1.st fig of Divisor and 1 fig of dividend are equal"; "caused much loss of time … 10 subtr.ns instead of one" | Not for equal top figures (the 4000/4900 case): falls back on subtraction |
| by 13 March 1835 | Vol XIII p 30, method 3 | "in case a = A sub.n made on sub.y Ax. (A′) and if the remainder become neg. the highest fig on A′ changed to 9 and hence lowering of pinion feeler" | **Yes**, by a trial subtraction on a subsidiary axis, before the dividend is touched; set aside |
| 13 March 1835 (+25 March) | Vol XIII pp 30–31, method 5 (adopted) | "When a subt.n too much occurred the running up of 999 &c … threw in add.n [?of] D.r and prevented regis.n" | No: running up after; restore; registration (not carriage) prevented |
| 16 March 1835 | Vol XIII pp 34–35 | square root by subtracting odd numbers; "−[?7]5 / +[?9]29" etc. | No: negative remainder after, added back |

---

## Remaining gaps

- Vol XIII image 61's page number: not visible; images 60 and 62 not
  fetched, so whether this is "Vol I p 119" (N/003, "Superposition of
  Motion applied to Carr.e") remains unconfirmed. The back of the pasted
  slip (whose writing shows through mirrored) is not photographed
  separately so far as the catalogue images read show.
- A/006: the elevations were read at 0.12 only (letters, no words seen);
  the figure wheel B and the pieces a, c, d, h, w were not interpreted.
- A/022: the lever pieces (with screw adjustments) were not interpreted.
- The "G.t Scribbling book" p 180[1] (first note): still not located. The
  "history of modes of division … page 37 … (other end)": a history of
  division was found on forward pp 30–31 (13 March 1835), but whether
  it is the passage meant is not established; the back-section p 37 was
  not looked for.
- Vol XIII pp 32, 33, 35 were read at 0.42 only; several figures on p 35
  (the negatives and the additions back) are uncertain; p 27's "Unreduce
  to zero" / "Does" / pencil word are uncertain readings.
- Vol XIII pp 36–39 (the rest of the 16 March square root, "page 35 &
  39"): p 36–37 read in the first note; pp 38–39 not read.
- What the subsidiary axis A′ of method 3 (p 30) looked like: no drawing
  of it identified; the sketches on p 31 are unlabelled.
- No item read here says how the January 1836 charts were made (Q2).
