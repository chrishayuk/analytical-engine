# Carriage drawings of 1834–1835, and how the January 1836 charts were made

Read by a coding agent from the Science Museum Group images (CC BY-NC-SA
4.0, The Babbage Papers at the Science Museum, London) and the public
texts cited, 29 November 2026. **No person has checked these readings.**

**The questions.**

- **Q1.** Could the mill of 1834 – January 1836 know that a subtraction
  would overshoot (4000 − 4900 on F/024: the top cages give 4 − 4 = 0, the
  overshoot only in the borrow from below) *before* the borrows are
  executed? The previous reading (`overshoot-detection-1834-1836.md`)
  found the overshoot learned only from the running up. Read here: the
  carriage drawings not read there (A/003, A/004, A/006, A/014, A/022),
  Sketch Book Vol I p 119 if catalogued, Vol XIII history images 89–94.
- **Q2.** Were the charts of January 1836 (F/018–F/029) expected traces
  written to *specify* machinery, rather than traces of a mechanism
  already fully specified?

**Method and conventions** as in `overshoot-detection-1834-1836.md`:
images only through `scripts/smg_cache.py` (`crop`, `info`), fetched in
the foreground in batches; crops in the session scratchpad
(`archive5/`), not in the repo. Regions x, y, w, h in full-resolution
pixels of the stored image. (a) on the page, verbatim; (b) what it means;
(c) hypotheses, labelled. `[?x]` uncertain; `~~x~~` struck; `⟨x⟩`
interlined. **Depth:** FR = full-resolution crops this session; overview =
a reduced mosaic of the full-resolution tiles; FR-earlier = an earlier
note, cited, not re-read. **Stated / implied / speculative** are kept
apart: *stated* = written on the source; *implied* = follows directly
from what is drawn or written; *speculative* = this note's hypothesis.

No 1536 px previews could be fetched this session (a direct request
outside `smg_cache.py` was refused), so "overview" below means a mosaic
built from full-resolution tiles and reduced.

---

## Q2 (a). The Science Museum Group's wording on Series F

Catalogue record BAB/F, "Notations of the Analytical Engine" (document
`aa110000014`, fetched this session into
`sources/downloads/smg/F/seriesF.json`), content description, in full:

> These 388 notations describe how the Analytical Engine functions. They
> are meant to accompany the mechanical details of the engine given in
> the Series A drawings.
>
> Most of the notations, except in the earliest part of the series, are
> 'walk throughs' or 'traces' of micro-programs for the different
> versions of the Analytical Engine. They explain the complex algorithms
> that Babbage planned to use to perform the various arithmetic
> functions of addition, subtraction, multiplication, division,
> extraction of square root and sub-tabulation. The notations allow us to
> infer much of the functional arrangement and most of the sequence
> control of the various plans of the Analytical Engine.
>
> There are many variations of the Analytical Engine's algorithms. The
> basic techniques evolved rapidly throughout the first phase of
> Babbage's work on the engine. Many of the plans represent evolving
> ideas for the arithmetic algorithms and their control mechanisms that
> are reflected in the logical structure of the machine, rather than
> major mechanical innovations. However, algorithmic and mechanical
> innovations did proceed in parallel with, and interact with, one
> another.
>
> The notations are created and arranged in sets, consisting of large
> sheets of paper, or multiple sheets glued together, folded to a
> convenient size.

Arrangement: "The series is arranged numerically in date order. … each
area between the folds is called a page …". Date range of the series
1835-03-16 to 1846-10-03.

The record says **nothing more specific about "the earliest part of the
series"**: it does not say what the earliest notations are instead of
traces. The Series L record (`aa110000020`, `L.json`) adds: "Earlier
examples of user program 'traces' are found amongst the earliest Series
F notations." Read together, the two records imply (implied, not stated
in one place) that the earliest F notations include traces of *user*
programs (extended calculations) rather than of arithmetic
micro-programs. Neither record says whether the traces were drawn before
or after the mechanism was designed; "are meant to accompany the
mechanical details … given in the Series A drawings" describes their
relation, not their order of making.

## Q2 (b, part). The "Notations" column of the history sheets

From `N001.md`–`N003.md` (FR-earlier; not re-read):

| Sheet | Period | "Notations" column | Notation entries elsewhere on the sheet |
|---|---|---|---|
| N/001 fair copy | Sep–Dec 1834 | column 10 "Notations": **no entry** | none |
| N/001 pencil draft | Sep 1834 – Dec 1836 | the draft has no "Notations" column (16 columns; the last headed "[illegible] Mult.") | **Feb 1835**, last column: "Notation for Div.n 5 & 21" [8] (days 5 and 21; figure 8 = number of the drawing "or notation"); Feb 1836, last column: "[?Positive] [?wires] to [?]… 4 29"; "Lifting [?wires] for [?]… 27 30"; "Do Do 24 31" (not called notations) |
| N/002 | 1835 | column "Notations": **no entry** in any month ("The columns Notations and Division have no entries") | none |
| N/003 | 1836 | column 11 "Notations": **no entry** in any month | **Aug 1836**, Miscellaneous Contrivances: "[?3] Notation of Formulæ 11" |

So the only "notation" entries of Sept 1834 – 1836 are **"Notation for
Div.n" (5 and 21 Feb 1835, draft only)** and **"Notation of Formulæ" (11
Aug 1836)**. The January 1836 charts (F/013–F/033) are **not entered** on
the history sheets at all. The back of the draft says "Figures at the end
of each column denote the number of the drawing ⟨or notation⟩ referred
to": i.e. notations were numbered in the same sequence as drawings
(stated); "Notation for Div.n" is no. 8 of that sequence.

## Q2 (b). Babbage's own statements on how and why he drew notations

### "On a method of expressing by signs the action of machinery", Phil. Trans. 116 (1826), 250–265

Read from the archive.org text of the JSTOR scan
(`archive.org/details/jstor-107813`, `107813_djvu.txt`), checked for
OCR line by line in the passages quoted; "Communicated January 17, 1826,
Read March 16, 1826". Pages as printed in the running heads.

p 250 (opening):

> In the construction of an engine, on which I have now been for some
> time occupied, for the purpose of calculating tables and impressing the
> results on plates of copper, I experienced great delay and
> inconvenience from the difficulty of ascertaining from the drawings the
> state of motion or rest of any individual part at any given instant of
> time : and if it became necessary to enquire into the state of several
> parts at the same moment the labour was much encreased. …
> The difficulty of retaining in the mind all the cotemporaneous and
> successive movements of a complicated machine, and the still greater
> difficulty of properly timing movements which had already been
> provided for, induced me to seek for some method by which I might at a
> glance of the eye select any particular part, and find at any given
> time its state of motion or rest, its relation to the motions of any
> other part of the machine, and if [p 251] necessary trace back the
> sources of its movement through all its successive stages to the
> original moving power.

p 258:

> It is one of the great objects of the notation I am now explaining, to
> point out a method by which, at any instant of time in this course or
> cycle of operations of any machine, we may know the state of motion or
> rest of every particular part ; to present a picture by which we may,
> on inspection, see not only the motion at that moment of time, but the
> whole history of its movements, as well as that of all the
> cotemporaneous changes from the beginning of the cycle.

pp 260–261:

> The advantages which appear to result from the employment of this
> mechanical notation, are to render the description of machinery
> considerably shorter than it can be when ex-[p 261]pressed in words. …
> to those who become skilful in their use, they will supply the means of
> writing down at sight even the most complicated machine, and of
> understanding the order and succession of the movements of any engine
> of which they possess the drawings and the mechanical notation. In
> contriving machinery, in which it is necessary that numerous wheels and
> levers, deriving their motion from distant parts of the engine, should
> concur at some instant of time, or in some precise order, for the
> proper performance of a particular operation, it furnishes most
> important assistance; and I have myself experienced the advantages of
> its application to my own calculating engine, when all other methods
> appeared nearly hopeless.

(b) The 1826 paper gives **two uses**: describing an existing machine
("writing down at sight", drawn from "the drawings"; the clock and the
hydraulic ram are worked examples of machines already built), and
**contriving** machinery whose parts must "concur at some instant of
time, or in some precise order" — design, before the machine exists, in
which the notation is the means of *timing* movements ("the still
greater difficulty of properly timing movements which had already been
provided for"). Stated: the notation was used while contriving. Not
stated: that numbers (the state of each figure wheel) were written on
it. The 1826 notation records **motion and rest of parts**, not the
values on the wheels; the 1836 charts add the figures, which the 1826
paper does not have.

### Passages from the Life of a Philosopher (1864)

Read from the archive.org text (`passagesfromlife00babb_djvu.txt`),
pages from the printed running heads.

p 89 (the narrative of 1834–1836 in "Difference Engine No. 1", in the
third person, introducing the letter of 20 Jan 1836):

> … By patient inquiry, aided by extensive drawings and notations, the
> projected Analytical Engine had acquired such powers, that it became
> necessary, for its further advancement, to simplify the elements of
> which it was composed.

pp 104–105 (Babbage's letter of 1852 to the Earl of Derby, printed in
the chapter):

> Secondly, I have invented and brought to maturity a system of signs for
> the explanation of machinery, which I have called Mechanical Notation,
> by means of which the drawings, the times of action, and the trains for
> the transmission of force, are expressed in a language at once simple
> and concise. Without the aid of this language I could not have invented
> the Analytical Engine ; nor do I believe that any machinery of equal
> complexity can ever be contrived without the assistance of that or of
> some other equivalent language.

p 113 (Chapter VIII, of the workshops at Dorset Street):

> The complicated relations which then arose amongst the various parts of
> the machinery would have baffled the most tenacious memory. I overcame
> that difficulty by improving and extending a language of signs, the
> Mechanical Notation, which in 1826 I had explained in a paper printed
> in the "Phil. Trans." By such means I succeeded in mastering trains of
> investigation so vast in extent that no length of years ever allotted
> to one individual could otherwise have enabled me to control. By the
> aid of the Mechanical Notation, the Analytical Engine became a reality
> : for it became susceptible of demonstration.

pp 142–143 (Chapter IX, "Of the Mechanical Notation"):

> Soon after I had commenced the Difference Engine, my attention was
> strongly directed to the imperfection of all known modes of explaining
> and demonstrating the construction of machinery. It soon became
> apparent that my progress would be seriously impeded unless I could
> devise more rapid means of understanding and recalling the
> interpretation of my own drawings. …
>
> II. The actual time and duration of every motion throughout the action
> of any machine can be ascertained almost instantly by a system of signs
> called the Notations of Periods. …
>
> I have called this system of signs the Mechanical Notation. By its
> application to geometrical drawing it has given us a new demonstrative
> science, namely, that of proving that any given machine can or cannot
> exist ; and if it can exist, that it will accomplish its desired
> object.

pp 145–146:

> Finally, to whatever degree of simplicity I may at last have reduced
> the Analytical Engine, the course [p 146] through which I arrived at it
> was the most entangled and perplexed which probably ever occupied the
> human mind. Through the aid of the Mechanical Notation I examined
> numberless plans and systems of computing, and I am sure, from the
> nature of its self-necessary verifications that it is impossible I can
> have been deceived.

(b) Stated (1852, 1864, looking back): the notations were a means of
**invention** ("Without the aid of this language I could not have
invented the Analytical Engine"), of **examining plans** ("I examined
numberless plans and systems of computing") and of **demonstration**
("proving that any given machine can or cannot exist ; and if it can
exist, that it will accomplish its desired object"). The 1852 letter
also says the drawings are among the things notated ("by means of which
the drawings, the times of action, and the trains … are expressed"):
the notation is made *from* the drawings. Neither text says whether a
particular notation was drawn before or after the drawings of the parts
it times, and **neither says anything about the numbers written on the
1836 charts** (whether worked out first, or read off the motion).
Implied: in Babbage's account a notation is both a check on a design
and a means of making one; nothing he wrote, of those read here,
settles the order of making for F/018–F/029.

## Q2 (c). Internal evidence on F/018–F/029: were the numbers worked out first?

**Read this session (FR, from tiles already cached):** the column
"Figures upon Axis B" of F/021–024 (`216/280`, `282`, `286`, `288`;
x 6700–7200, whole height, reduced to 0.4 for a strip, band 1 of F/021 at
1.0), and the columns "Figs on Axis A" and "Figs on Axis C" of F/026
(`216/292`, x 2380–2680 and 4800–5100, y 1000–6369, at 0.4). Everything
else from earlier notes (FR-earlier).

(a) On the page:

- **F/021–024, "Figures upon Axis B".** Under the head of *each* sheet,
  above band 1, the number standing on the axis when the sheet begins:
  F/021 "09889 / 49" (dividend and divisor), F/022 "06189 / 49", F/023
  "06990 / 49", F/024 "04000" (no divisor written). At the foot of each
  band (row 15) the result: F/021 04989, 00089, 06189; F/022 00089,
  00890, 06990; F/023 00890, 08900, 04000; F/024 00100, 04000, 40000.
  All in a regular copperplate, evenly spaced; **no figure struck,
  overwritten or erased, no working figures, no pencil** in these
  columns. The numbers stand in the column of figures only; no figure
  is written in the motion columns beside the arrows except the
  decimal "lifts" (.45, 1.1, .6) and the B/U/L labels.
- **F/026, "Figs on Axis A" / "Figs on Axis C".** Head row: "Lowest
  pos.n 000" in both (the wheels set to zero). Band ends: A 100, 100,
  500; C 000, 300, 300. The same clean hand; no correction.
- **Corrections found on the January 1836 sheets** (all FR-earlier):
  - F/015 (Table division, 8 Jan 1836), platform labels in the ′R column:
    "B ~~[?8]~~ 4", "U ~~[?8]~~ 4", "B ~~[illeg.]~~ 3", and ″S2 "U
    ~~[illeg.]~~ 4", ′R "U ~~[illeg.]~~ 3"; a faint pencil writing in the
    ′S′S column, band (5), not read (`f-rechecks-and-heldout.md` §4).
  - F/018–019 (Multiplication, 11 Jan): the cycle numbers in ink, "the
    '1' lighter [?pencil]" (`F018.md` §3). No struck figure reported.
  - F/021–024 (13 Jan): none in the numbers; an ink blot over Axis A
    rows 10–11 with a dotted trail (F/021 band 1).
  - F/026–029 (15 Jan): "[?pre]vented" written over the band rule in
    D-Carriage c (bands 2–3), "Put back" across V1 Ver/Cir; QA Ver "U" with
    an ink blot over the figure, "B [?7]" blotted (`F021-F033-inputs.md`).
  - F/032 (Ordinary cycle of 16, 18 Jan): "the row numbers 2–15 are in
    ink over fainter pencil numbers 1–14 written one place to the left
    (renumbered)"; title "Give off from A and ~~reserve~~ retain"; on the
    figure-wheel columns "a vertical word struck through
    [?'~~Reserve~~']" replaced by "Receive"/"Retain".

(b) What this shows:

- **Stated on the sheets:** the operands are written at the head of each
  sheet before band 1 ("09889 / 49"), and each later sheet begins with
  the number left by the previous one; results stand at the foot of
  each band. The numbers are a fair copy: nothing on F/021–024 or F/026
  shows a number being found on the sheet (no trial figures, no
  correction).
- **The corrections that exist are to the machinery, not to the
  numbers:** which platform a bolt takes (F/015 B 8 → 4), what a wheel
  does ("reserve" → "retain"/"receive", F/032), how many rows a cycle
  has (F/032 renumbered 1–14 → 2–15), and the words for carriage
  ("[?pre]vented" over the rule). That is, while the sheets were being
  written, Babbage (or the draftsman) was still changing *which part
  does what, and when*, but not *what number results*.
- **Implied, not stated:** the arithmetic of each band (the remainders,
  the root's trial figures) was known to whoever wrote the sheet, and
  was not discovered by the notation. A clean column of results next to
  corrected motion columns is what one expects if the numbers were
  worked first (as in Vol II's working of December 1835) and the
  motions were then written to produce them; it is also what one expects
  of a fair copy made from a finished rough notation. **The sheets alone
  cannot decide between these.** No rough draft of F/018–F/029 was found
  in the sources read; the "Notations" column of the history sheets
  records none.
- **Speculative:** the overshooting bands ("Carriage prevented") are
  exactly where the known numbers overshoot (12/12, per
  `docs/f-overshoot-hypothesis.md`) while, so far as any source of
  1834 – Jan 1836 read here or in the previous note says, no part
  existed that could find the overshoot before carriage. That fits
  charts written from the numbers to specify what the mill must do, with
  the "how it knows" left open — but it is an argument from absence.

---

## Q1. The carriage drawings and history images

### A/014, "Carriage No. 8 … Method of carrying", 13 Oct 1835 (`212/661/Carriage_No.ptif`, 11390 × 8014)

**Depth:** upper 5120 px fetched first (220 tiles) and read as a mosaic at
0.13; FR crops: label slip 4600,0,1100,540 at 0.8; title 230,3000,2400,1200
at 0.5 (the pencil beside it 450,3450,900,450 at 1.0, contrast raised);
the figure wheel with its Add./Sub. marks 2400,1400,1700,1600 at 0.5;
"Addn No 5" and "Process of giving off" 5800,700,5400,1900 at 0.4.

(a) On the sheet:

- Paper slip pasted above the sheet: "Method of Addition / by Reducing
  Fig. wh.ls / to Zero & of Carrying / Oct 183[5]" (the last figure under a
  wafer); archival pencil "BAB (A) 14", "E 1905".
- Left half, red: "Carr.e N.o 8"; black: "Fig. 1 / Method of Carrying /
  13 Oct.r 1835. / The locking levers were drawn / in plan in Oct.r
  1836." Faint pencil to the left: "[?Method of carrying] / by Vertical
  Chain".
- Plan, Fig. 1: a "Long pinion"; wheels T, O, G ("±·55" [?]), E ("±·65"),
  "±·6", and a figure wheel lettered **D** "±·275 / −·55" with **two
  rings of figures, offset by one place**: read round the rim "4 5", "3
  4", "5 6", "6 7", "7 8", "8 9", and at the bottom **"0 / 9" with the
  words "Sub.n / Add.n"**, then "1 0", "2 1". At the right of the wheel
  two pieces lettered **"Add.n h."** and **"Subt.n i."**, each a tooth or
  arm at the wheel's rim, and a long lever "e" pivoted below them, ending
  at a wheel "±·3". A double-headed arc arrow between the 0 and the 2 [?]
  of the outer ring. Below: elevations of cylindrical axes with helical
  (slanting) collars, a "Driving wheel" and dimensions.
- Right half, red: "Add.n N.o 5"; black: "Fig. 2 / Method of Addition by
  reducing fig.e wheel to Zero. / Jan.y 1835." A figure wheel with 0–9
  twice round it and two latches. Beside it:

  > Process of giving off.
  > 1 – Axis moves vertically from the neutral position to the level of
  > the intended wheel.
  > 2 – It then moves circularly in the direction of the arrow from the
  > lined to the dotted position.
  > 3 – It then returns by vertical motion to the neutral position
  > 4 – It then moves circularly to the position of rest.

- Later additions on the same sheet: "The framing plates are ⅛ wider
  apart (see drawing N.o 32 dated 15 April 1836)"; "26 July 1836 / Plan
  for Reversing Motion of Central Wheels" (small); "Unit of space or
  distance of Pitch line from fig to fig is ·6305 [?] / Unit of angle
  36° = 10°" [?] (small, not read at FR).

(b) What it shows (implied from the drawing; no legend explains it):

- The figure wheel of Carriage No 8 carries **two zero positions**, one
  for subtraction and one for addition, one figure apart ("0 / 9" with
  "Sub.n / Add.n"), and two warning pieces **h (Add.n) and i (Subt.n)**
  at the rim, acting on the lever e. This is the arrangement written in
  Vol XIII on 5 Oct 1835 ("Two different zero points one for add.n one
  for sub.n"; "lever moves vert.y … for add.n / for neutral / for
  sub.n"), drawn eight days later. The warning is **set by this wheel
  passing its own zero** while it adds or subtracts; the lever e then
  passes it on (by the vertical chain of the pencil note) as the
  carriage.
- Nothing on the upper half of the sheet is labelled warning, wire,
  anticipat-, or running up; nothing shows a part that reads the state
  of the wheel above (a 0 or 9) before carriage. The carriage is the
  chain of levers e acting on the next wheel; whether a carry passing
  into a wheel at 9 (addition) or 0 (subtraction) is passed on further
  is a property of the vertical chain, not drawn here as a separate
  reading.
- For 4000 − 4900: the top wheels (4 − 4) do not pass their zero, so no
  warning is set at them; only the borrow from the hundreds cage, made
  by the chain, would carry out of the top. **No mechanism on this
  sheet could tell the overshoot before the chain acts.**

### Vol XIII history, image 89 (`229/50`), Feb – March 1835

**Depth:** fetched this session (70 tiles); stored image turned 180°;
left page of the turned view (stored x 2470–5000) whole at 0.42; its foot
(stored 2470,60,2530,1000) at 0.7. The right page of the turned view is
blank except a cut line at the top edge.

(a) On the page (after the barrels-and-drums passage and "5 March p 21
… locking plates", quoted in `platforms-1835-1836.md` §2.1):

> The several arrangements of this gen.l plan and the locking cost much
> time
> …
> 7 March a plan for finding which is largest of two numbers
> 16 March Plan to extract the square root page 35 & 39
> 22 March Proposed making ~~[?lowe]~~ highest fig. of ⟨one⟩ carrying
> axis give notice to lowest carr. wh.l of another carrying axis — This
> was a considerable improve.t

Earlier on the same page (turned view, top): "Thus the large drum decided
when any ⟨given⟩ operation was to be performed and what quantities were
to be concerned in the operation — The small drum acting on the barrels
decided the nature of the operation and which of the 4 variables to which
they belonged were to be acted upon. The first sketches in p. 14 & 15
relate to this".

(b)
- **"7 March [1835] a plan for finding which is largest of two numbers"**
  is the only entry of 1834 – early 1836 found in any source read (here
  or in the previous note) that names a *comparison* of two numbers as a
  thing the engine does. The entry cites no page; by the page numbers of
  its neighbours (p 21 on 5 March, pp 35 and 39 on 16 March) the sketch
  would be on Vol XIII pp 22–34 [implied, not stated]. How it finds the
  larger is **not said** on this page.
- **22 March 1835**: the "notice" (the warning) is passed from the
  *highest* figure wheel of one carrying axis to the *lowest* carriage
  wheel of another: carriage joined across two axes (double-length
  numbers). Notice still goes from a wheel that has passed zero to the
  wheel above; nothing here reads ahead.

### Vol XIII history, image 90 (`229/51`, 4970 × 3103), Dec 1834 – Feb 1835

**Depth:** fetched this session (70 tiles); turned 180°; whole at 0.3;
FR crops of the left page of the turned view, top (stored
2470,2103,2500,1000) and foot (stored 2470,0,2500,1300), at 0.6. The
right page is blank but for its first line, "drums with adjustable stops
on which the" [cut at the top edge].

(a) On the page:

> About this time it occurred to me that carriage which requires a
> complicated mechanism might be seperated from add.n which requires a
> very simple one and that it might be successively applied to any number
> of add.n wheels Thus if carr. could be attached to central wh.s it
> might act as carriage to any fig. axis — This was a most important
> improvement
> Previous to 29 Dec subsidiary central wheels had been imagined one
> carrying axis being attached to each
> ~~A general~~ Hollow central wheels were proposed and reject-ed several
> times, ultimately ⟨[?re]⟩ and adopted
> 24 Jan.y 1835 General plan is dated this contains a group of 1 Fig Ax.
> with 4 Var.s 1 Mail [?] Ax. with 2 Mail wh.s — 1 Add.n Ax. 1 Carry.
> Ax. — It was intended to have 28 Fig Ax. — 4 Var. in each — 4 Add.
> Axes — 4 Carry. Axes — 4 mail axes — altogether 124 Var.
> After this the several cases of the actions of each ⟨fig.⟩ axis were
> made and their vertical motion found and notations made
> The general view of the directive part was now imagined. barrels with
> fixed studs … [continues as quoted in `platforms-1835-1836.md` §2.1]

("Mail" read as written; perhaps "mill" [?].)

(b)
- **Q1.** Dec 1834: carriage is **separated** from the figure wheels and
  put on the central wheels or on a "carrying axis", applied in turn to
  any figure axis. This is the step that makes carriage a stage of its
  own (the history sheet N/001: "Plan of separating Carr.e from fig. whs.
  was certainly imagined before Feb. 1835 … certainly before 29 Dec.br").
  It is what later allows "Carriage prevented" to be an option. Nothing
  here about reading the warnings before carriage.
- **Q2. Stated (Babbage, written 1836 about early 1835):** "After this the
  several cases of the actions of each fig. axis were made and their
  vertical motion found and notations made". The order is: the general
  plan (24 Jan 1835) → the cases of each axis's actions worked out →
  their vertical motions *found* → notations made → the directive part
  (barrels with studs "corresponding to all the cases for each axis")
  imagined. The notations here come **after** the cases were worked and
  **before** the controlling barrels were designed: they record what
  each axis must do, as a specification for the barrels. This is the
  nearest statement found to "notations written to specify machinery",
  and it concerns early 1835, not January 1836.

### Vol XIII history, image 91 (`229/52`), Nov – Dec 1834 — **feelers to compare divisor and dividend before subtracting**

**Depth:** fetched this session (70 tiles); turned 180°; whole at 0.3; FR
crops (stored regions, turned for reading): left page top
2470,1950,2500,1153 and middle 2470,350,2500,1650 at 0.6; right page top
0,1600,2470,1503 at 0.75 and lower 0,800,2470,900 at 0.6.

(a) Left page (history in the main hand, ink):

> These were put together in a plan and several sections, dated 27
> Nov.ber ~~Add.n [?]~~
> 29 Dec Drawing of fig. axis and cages
> Reduction of fig wh.l to zero
> NB this reduction is in fact a mode of adding which I only found out
> some time after — Add.n may take place by always commencing motion at
> ~~[?one]~~ the same point and terminating at an uncertain point Or — by
> commencing at an uncertain and terminating at a certain place
>
> During the time M.r Jarvis was drawing plan dated 27 Nov. I was
> occupied in designing a plan for long Div.n
> 1st I proposed that feelers should try the 1st fig. both of Div.r and
> dividend if the former were smallest subtract and proceed as before if
> the latter advance one fig to the right and proceed as before
> If the 1st fig of each are equal feel the 2nd and so on untill an
> inequality take place — and then as before
> at each sub.n register one for the quotient
>
> Multiplication was previously decided on and the N.o of turns of the
> handle found to be equal to the sum of the digits

Right page (a later insertion, smaller hand, a struck heading
"~~Plan of general arrangement~~"):

> The plan of inclined planes for carr. was essentially the same as that
> of the wires and also the chain all three being means of making a
> continuous line of conn.n from any fig. to any other with the power of
> interrupting it at any point — 6 June I contrived a diff. plan in
> which a small circular motion was given to all above provided levers
> interposed by wires allowed of it. This admits of a connection by
> circ. motion 3 July I app.d the plan [?II] to carr. this gives carr.
> all the way up by increasing the [?] of the wheels but it only gives
> the sum of the [?] whereas the ~~last~~ ⟨first⟩ plan gave the nth
> power. — 14 July a plan by which circular motion could be transmitted
> up for carr. without increase of [?] but the multitude of gearing and
> other difficulties were in the way another was 29 Jan. 1836
> (Cambridge) in Vol. 2
>
> Reason why latter is best In this case the engine will gradually pick
> up the several n.os at various times and thus the work ⟨or wheels
> driven⟩ done will gradually increase instead of becoming greatest at
> the first instant and then gradually [?less]. Also as the Ad.n of all
> figs terminates at the same instant it is always possible to destroy
> the whole momentum by a dead lock
>
> for the history of modes of division see ~~[?]~~ page 37 of this book
> (other end)
> The 21 Nov 1834 seems to have been the first indication of the
> possibility of using the change of the N.o in an axis from positive to
> negative as a mode of dividing.

(b)
- **Q1, stated (written 1836, of Nov–Dec 1834):** Babbage's *first*
  plan for long division used **feelers** to compare the divisor and the
  dividend **figure by figure from the top**, before subtracting: if
  the divisor's figure is smaller, subtract; if larger, "advance one fig
  to the right" (do not subtract here); if equal, "feel the 2nd and so
  on untill an inequality take place". For 4000 vs 4900: first figures
  4 = 4, second 0 < 9, so the divisor is larger and **no subtraction is
  made** — the overshoot is known before any borrow. This is a
  comparison of the two operands, not a reading of warnings and zeros
  left by a subtraction without carriage; but it is a mechanism (stated
  as proposed, not as drawn) that tells 4000 − 4900 would overshoot
  before carriage. [Implied: the comparison as written ("if the former
  were smallest subtract") judges the aligned leading figures; read
  literally it compares the divisor with the dividend's figures in the
  same places.]
- The same page puts **21 Nov 1834** as "the first indication of … using
  the change of the N.o in an axis from positive to negative as a mode
  of dividing" (N/001 fair copy, Nov 1834, Misc. Contrivances, says the
  same). The feeler plan and the sign-change plan are the two methods of
  1834. The charts of January 1836 (and Vol II, Nov 1835 – Mar 1836)
  use the second ("untill a running up"), with no feelers.
- **Q1, carriage:** inclined planes, wires and chain are "all three …
  means of making a continuous line of conn.n from any fig. to any other
  **with the power of interrupting it at any point**". That is the power
  needed for "Carriage prevented" (interrupt the line), stated as a
  property of the 1834–35 carriages. Nothing here says the line is read
  before it is completed.
- The insertion's last entry is "another was 29 Jan. 1836 (Cambridge) in
  Vol. 2", i.e. the inserted leaf of Vol II read in the previous note.

### Vol XIII history, image 92 (`229/53`, 4946 × 3103), Sept – Nov 1834 — **"Plan to make the Eng. foresee that carriage must happen"**

**Depth:** fetched this session (70 tiles); turned 180°; whole at 0.3;
FR crops (stored regions, turned): left page top 2446,1500,2500,1603 and
foot 2446,0,2500,1550 at 0.6; right page 0,700,2446,2400 at 0.6.

(a) Left page (ink, main hand; leaf number "173" [?] in the corner, archival):

> Another plan for adding in which a blank tooth was left in driver
> during passage of which ~~[?the]~~ the driver was lifted out of gear.
> [beside, smaller:] this is drawn 27 Nov 1834 but contrived before
>
> Carriages  The complication and the many springs were disadvantages in
> the old mode of carriage and when fig. axes had 30 or 40 fig. it became
> necessary to take two turns for carr. — Also if ~~The first plan~~
> mult.n is to be made the time consumed in it being equal to the sum of
> the digits is very great
> 1st Plan was to hoard the ⟨notices of⟩ carriages untill ten add.ns
> and then to add ~~those~~ carr. all at once — Plan is partly drawn
> dated about 9th Oct. Probably several varia-tions were discussed;
>
> 2 Plan to make the Eng. foresee that carriage must happen in
> consequence of carr. to any number of nines and to act upon this at
> once
> 1st by inclined planes two designs dated 16 and 19 Oct. the inclined
> planes enabling a lift to take place from lowest to highest fig.
>
> 3 Communication from bottom to top by wires in which folding arms occur
> with screw Drawing dated 25 Oct.
> 4 Imp.d do 7 Nov.r

Right page (ink, one entry; pencil working below):

> Before ~~this~~ 18 Sept 1834 A plan was imagined for spiral carrying see
> page 180[?1] of scribbling book

Pencil, undated: "999 / 9999 / 10998" (an addition, with "999" to its
left); a column "111 / 222 / 333 / 444 / 555 / 666 / 777 / 888 / 999 /
999" joined by ruled lines to a second column "~~999~~ / 999 / 999 [an
x before it] / 888 / 777 / 666 / 555 / 444 / 333 / 222 / 111 / 000 /
999".

(b)
- **Stated (written 1836, of October 1834):** "**Plan to make the Eng.
  foresee that carriage must happen in consequence of carr. to any
  number of nines and to act upon this at once**", realised first "by
  inclined planes two designs dated 16 and 19 Oct." [1834], "the inclined
  planes enabling a lift to take place from lowest to highest fig.";
  then "Communication from bottom to top by wires … Drawing dated 25
  Oct." and improved 7 Nov. These are the history sheet's Carriage Nos 2
  (16 Oct, inclined plane), 3 (19 Oct), 4 (wire, 25 Oct; = **A/004**,
  "Carriage No 4", 25 Oct 1834) and 5 (7 Nov). So **anticipating
  carriage — foreseeing a carry that runs through a chain of nines and
  executing it at once — is the stated purpose of the vertical-chain
  carriages of October–November 1834**, two years before "By Anticip.
  Wh." (Nov 1836). The previous note's summary point 3 ("Anticipating
  carriage: not before November 1836") is wrong as to the idea; what
  dates from Nov 1836 is the anticipating *wheel*.
- **What it foresees:** "carriage … in consequence of carr. to any number
  of nines": a carry entering a run of 9s (in addition) passes through
  all of them. The statement is about addition. For subtraction the
  equivalent run is of **0s** (a borrow passes through every 0). The page
  does not mention subtraction, zeros, or using the foresight to decide
  anything (e.g. to prevent carriage). The lift "from lowest to highest
  fig." is a continuous connection made through the 9s at once; the next
  page (image 91) says the planes, wires and chain all make "a continuous
  line of conn.n from any fig. to any other **with the power of
  interrupting it at any point**".
- **Implied for 4000 − 4900 (not stated):** after a subtraction without
  carriage (F/024 band 1 gives 0 1 0 0 in the four cages, top cage
  4 − 4 = 0 and a borrow pending from the hundreds cage, 0 − 9), a
  vertical chain set by the warnings would connect the hundreds cage's
  borrow through the zero above it to the top; whether the top would
  receive a borrow — the overshoot — is decided by that chain of warnings
  and zeros *before* any figure wheel moves, if the chain is set up
  first and run afterwards. The 1834 carriages are described as doing
  exactly this kind of set-up for 9s. **Whether the line's arrival at the
  top could be felt, and carriage then prevented, is not stated.**
- **1st plan, "hoard the notices of carriages untill ten additions and
  then to add carr. all at once", drawn "about 9th Oct" [1834]** = the
  history sheet's Carriage No 1 "By reversing or hoarding" and drawing
  **A/003**, "Sketch of a plan for reserving [= reserving, i.e. holding
  back] the carriages". The *notices* (warnings) are kept separate from
  the carriage, and the carriage done later in one operation — the
  distinction the question asks about, between the warning and the
  movement of the figure wheels, is stated here for October 1834.
- The pencil columns: the ruled lines appear [?] to join 111 to 888,
  222 to 777, … (nines' complements), and the right column runs a
  number down through 000 to 999 (a running up through zero).
  Speculative reading; undated; not read further.

### Vol XIII history, image 93 (`229/54`), the opening, Sept – Oct 1834

**Depth:** fetched this session (70 tiles); turned 180°; whole at 0.3
only (large clear hand).

(a) Left page, head: "Sketch of the history of the new Engine — 25 June
1835". The first idea: a circular arrangement of the axes round a central
wheel; connecting the central wheels by long axes and pinions "to perform
mult.n by 10"; "The great power of the new Eng. led me to think a
complete re-ex.n of all the elements of the old Eng. worth undertaking";
"The first step was to simplify the mode of adding fig. to fig." (a plan
dated Sept 1834; "Add.n limited by lifting out of gear on an inclined
plane fixed under Cent. wh.", "this put out of gear during motion");
"2.d Mode of adding by snail. It put out of gear by a gathering up wheel
not during motion. It took about 1½ the time of the former … drawn with
date about 1st Oct. 1834". Right page: printing, "a direct check upon
the person using it", "about the end of April 1835".

(b) The history was begun 25 June 1835 (this heading), so its entries
for 1834 – June 1835 (images 89–93) were written within a year of the
events. Nothing on carriage on this opening; the carriage entries follow
on image 92 (above). Order of the history: images 93 → 92 → 91 → 90 → 89
→ 88 … (the book read from the back, inverted).

### Vol XIII history, image 94 (`229/55`), Sept 1834 (written 21 May 1836)

**Depth:** fetched this session (70 tiles); turned 180°; whole at 0.3; FR
crop of the right page of the turned view (stored 0,1100,2446,2000) at
0.6. The left page has only a pencil oval with "N.o 2 [?]" and a struck
figure.

(a)

> Sketch of the History of the New Calc Engine —
> The first sketch I can find is in G.t Scribbling book ⟨is at the⟩ page
> opposite to 1801* This is the circular arrangement of 4 adding axes
> and is followed in the next page by a date 18 Sep.t 1834 which relates
> to Div.n ⟨The 2.nd sketch in this page has the⟩ multiplying pinions
> ⟨of⟩ these plans
> The drawings made ~~[?]~~ seem to have been done ~~[?]~~ after the 1st
> and before the 18 Sep. ~~1835~~ 1834
> I took a general view of the power of the new arrangement examined
> generally modes of mult.n and division (by the simple subtraction and
> feeling wires) and finding its great power then had two general
> drawings made these seem to have been done between 1 and 18 Sep. and
> certainly not later
> This paragraph was written 21 May 1836 C.B.
> * Not the year 1801

(b) **Stated:** in September 1834 division was examined "by the simple
subtraction and feeling wires" — two methods from the start: repeated
subtraction (with its running up), and **feeling wires**, which on
image 91 are the feelers that compare divisor and dividend figure by
figure before subtracting. This paragraph is dated 21 May 1836, four
months after the division chart; image 93's heading shows the history
proper was begun on 25 June 1835. The "G.t Scribbling book" (the "page
opposite to 1801", "page 1801 of scribbling book" on image 92) is not
among the volumes catalogued (`sources/references.md`: Vol XI "never
received"); **not read**.

### Vol XIII forward pp 36–37 (image 20, `228/981`): checked for "the history of modes of division … page 37 … (other end)"

**Depth:** fetched this session (70 tiles); whole at 0.3.

(a) p 37 (numbered top right): an ink sketch without words — a vertical
axis crossed by five horizontal bars, each with small crossed boxes, a
toothed segment at the top bar, frame members below. p 36: algebra (x =
(a − b)/cd, v₁ … v₁₂₀, (ab + ac + bc + bd)/(cd + bc)), a list of
operations "v.i + 1, v.i − 1, − v.i, + v.i, × v.i, ÷ v.i, v.i ×, v.i ÷,
√v.i" with "× v.i add carr. [?]" beside it, and 12009² = 144216081
worked.

(b) Forward p 37 is not a history of division. The history's reference
("see page 37 of this book (other end)") is more likely to the back
section, which the catalogue says is "numbered from p. 1 again" — see
below. Nothing here on carriage beyond "add carr." [?].

### Vol XIII forward pp 22–23 (image 13, `228/974`, 4928 × 3144), "7 March" [1835] — **the plan for finding which is the larger of two numbers**

**Depth:** fetched this session (70 tiles); whole at 0.3; FR: p 22
0,0,2400,2000 at 0.55; p 23 2450,0,2478,1300 and 2450,1200,2478,1000 at
0.6.

(a) p 22, head "7 March". An ink sketch: two vertical axes lettered **A**
and **B**; on each, at two levels, a horizontal arm or bar with a sloped
(inclined) piece; a small upright lever **b** at the upper level and **a**
at the lower; a cord or band running from a pulley at the top right down
to a pulley at the foot and round to the left, with a weight or block
"M N" on it and a long arm to the right. Beside it:

> [?if] B > A b rises
> A > B a rises

(the ">" signs are written as small angled strokes; "[?if]" a small mark
before the first "B"). Then the working:

> 02800
> 436
> — 98440
> Subt. 9
> T.   T.
> − 984400
> 436
> 2314 × 436 = 1008904 (worked)

p 23 (numbered), "Snail 1 top snail for Division" and "Snail 2", columns
"A." and "Sn.": 436 into 9000000 [struck working]; "feel on A and S" /
"436000 / 900000"; "felt on A. and S.n 4360 / 464 / D.o 436 / 028";
"435 / 90000 / 436 / 464000"; "feel on A and 2Sn 436 / 028000 R. 1 / D.o
436 / − 592000 R. 1"; on the right "Snail 2 … 456 [?] / 436000 / +
464000 / Reg. 1", "Reg 1 … 028 / 436", "90000 / 436 / 464 / 436 /
02800". Struck: "~~The — sign informs that Mult. Pin must be dropped~~".
At the foot:

> The fact of — occurring informs us that 1S has had one subtr. too much
> cons.y 2Sn has had the right no of subtrs. and the Register 2 is
> correct

(b)
- **Stated (7 March 1835):** a mechanism of two axes A and B with levers
  a and b, in which "B > A b rises" and "A > B a rises": the **comparison
  of two numbers by a mechanism**, the history's "7 March a plan for
  finding which is largest of two numbers" (image 89). The drawing shows
  inclined pieces on each axis at two levels and a cord over pulleys;
  how the numbers are set on A and B, and whether the comparison runs
  over all figures or the top figures, is **not written**.
- The working beside it is an overshooting subtraction: 2800 − 4360 →
  "— 98440" (the result below zero in complement form, five places).
  Babbage put the comparison and an overshoot side by side on the same
  page. [Implied: the comparison was meant to know, before subtracting,
  when the divisor (shifted) is larger than the remainder.]
- **p 23 (same opening, March 1835):** division with two snails
  ("Snail 1", "Snail 2") fed in parallel; when Snail 1 goes negative,
  "The fact of — occurring informs us that 1S has had one subtr. too
  much consequently 2Sn has had the right no of subtrs." — the overshoot
  learnt from the sign **after** the subtraction, repaired by keeping a
  copy one step behind. So in the same week Babbage had both a
  comparison *before* subtracting (p 22) and a detection by the sign
  *after* (p 23).
- For 4000 − 4900: a comparison of the whole numbers (4000 vs 4900)
  would give "B > A" before any subtraction. **Stated as a plan, March
  1835; whether it was kept is not known from these pages.** The
  January 1836 charts do not use it (no column for such a comparison;
  F/021–024's arrows the same in every band — previous note).

### Vol XIII forward pp 24–25 (image 14, `228/975`), March 1835 [continuing p 23]

**Depth:** fetched this session (70 tiles); whole at 0.3 only.

(a) p 24: the division 1008904 ÷ 436 worked in two columns side by side,
cycles headed "7T.", "8T.", "9T.", "10T." [?]. The **left column**
subtracts 436 until the remainder goes negative, each negative written
with a minus ("− 7009", "− 52504", "− 97384", "− 664"), with "R. 1" against
each subtraction and the count ("2", "3", "1", "4") under a double rule;
in the margin "feel on 3Sn sub." and side workings "136904 / 436 /
93304", "06104 / 436 / 01744 [?]", "01744 / 436 / 01308". The **right
column** ("3S" [?] at its head) holds the same numbers one subtraction
behind: 1008904 → 572904 → 136904 → 933[04] … 06104 → 01744 → 01308 …
→ 000. p 25: "D = Divisor", "(2d)(3d)(1d)(4d) = Dividend 2314 [?]",
"6T. = (2d − 2d)", "7T. = (2d − 1d)", "4360 … = 9564000", and a
triangular table of "d + k", "2d + k", … "9d + k" with arrows, "D − d",
"D − 2d", … "D − 9d" in columns numbered 1–10. No words on carriage.

(b) The two-snail method of p 23 carried through: the **overshoot is
found by the sign after the subtraction ("— occurring")** and the copy
one step behind supplies the right remainder; quotient figures 2, 3, 1,
4. The dividend 1008904 is **2314 × 436, multiplied out on p 22** before
the division was traced: the operands were constructed from a chosen
quotient. (Q2: here, in March 1835, the numbers of a traced division are
demonstrably worked out first — the product on p 22, the trace on pp
23–24.)

### A/003, "Sketch of a plan for reserving the carriages" (`212/680/Fig.ptif`, 8496 × 11564, stored with the writing running vertically)

**Depth:** fetched in full this session (391 tiles); whole at 0.12; FR
crops turned 90° clockwise to read: title block 4700,2600,1400,3300 at
0.5; the struck duplicate title 900,1300,1200,2600 at 0.5; "Notation"
table 4100,5900,1900,2000 at 0.45 (and 4200,6200,1700,1300 at 0.55);
"Designed 7 Nov.r 1834" 4600,8200,700,1600 at 0.5; Fig. 2's figure wheel
1700,8200,2000,2300 at 0.4 and its labels 2050,9250,900,550 at 0.8. The
paper slip at the lower left of the photograph was not found in the
crops tried (not read).

(a) On the sheet:

- Fig. 1 (upper half): red "Carriage N.o 1"; black "Sketch of a plan
  for ˣreserving the carriages / Designed about October 9 – 1834"; pencil
  "ˣ Afterwards called Hoarding Carriages". The same two lines are also
  written, struck through, upside down at the other end of the sheet
  ("~~Sketch of a plan for reserving the carriages~~ / ~~Designed about
  October 9 – 1834~~"). Drawing: two toothed wheels (one with square
  teeth, grey-shaded alternate teeth on its rim), arms and a link; three
  small pitch circles at the top corner with figures (not read).
- Fig. 2 (lower half): red "Carriage N.o 5"; black "Designed 7 Nov.r
  1834." A figure wheel numbered 0–9 against a pointer (◆ above 9),
  with two arcs drawn at its rim: from 1 to 0, **"Rec.g Add.n"**
  (receiving addition), and from 2 to 3, **"Suffer Sub.n"** (suffering
  subtraction), arrows in opposite senses; a hooked lever **c** at
  7–8, pieces **a**, **b** near 5, a long inclined bar **d** (green
  wash) under the wheel, a blue-washed piece and a red-washed lever
  below, toothed wheels to the right. Elevation of axes below, with
  red-hatched sections.
- A table headed **"Notation."** with three columns, "Screw axis",
  "Screw", "Carry.g axis", ruled in rows, read top to bottom:

  | Screw axis | Screw | Carry.g axis |
  |---|---|---|
  | long down arrow | down arrow, "Raise the wires." | dotted line with a down head |
  | | | down arrow, "Bolt." |
  | up arrow | up arrow, "Lower the wires" | dotted line with a down head |
  | | | long down arrow, "Carry." |
  | | | down arrow, "Put back stop d." |

(b)
- **Q1, stated:** Carriage No 1 (9 Oct 1834) is the plan for
  **reserving** — "afterwards called Hoarding" — **the carriages**: the
  history (image 92) says it was "to hoard the notices of carriages
  untill ten add.ns and then to add carr. all at once". The warnings
  ("notices") are distinguished from, and kept apart from, the motion of
  the figure wheels that carries. What reads the hoarded notices, and
  whether a chain of 9s (or 0s) is treated, is **not written on the
  sheet**; the Fig. 1 drawing has no legend.
- **Carriage No 5 (7 Nov 1834)** gives a cycle in its own notation:
  **raise the wires → bolt (the carrying axis) → lower the wires →
  carry → put back stop d.** The wires are raised *before* the carry
  and lowered again before it; the carry is a separate motion of the
  carrying axis. The table does not say what the raised wires feel.
  The figure wheel is marked for both "Rec.g Add.n" and "Suffer Sub.n",
  so the carriage was meant for subtraction as well as addition from
  November 1834. [Implied: the order raise wires / bolt / lower wires /
  carry is the same as Vol II pp 17 and 23 (Dec 1835) and the timing
  diagram of Vol XIII image 81 (Oct 1835) — a stage in which the wires
  are set or read between the addition and the carriage.]
- **Q2:** this is a **notation drawn on a mechanism drawing in November
  1834**, ten months before the earliest dated F sheet (BAB/F starts
  16 March 1835). It is a short timing table (the 1826 kind: motions and
  rests of named parts), with no numbers on wheels.
- For 4000 − 4900: **no mechanism on this sheet is described as telling
  that a subtraction will overshoot.** Hoarding (No 1) holds the notices
  so that they could be inspected before carriage; the "Plan to make the
  Eng. foresee that carriage must happen in consequence of carr. to any
  number of nines" (Nos 2–4, image 92) is the stated step that does so.
  Neither speaks of the top of the number or of preventing carriage.

### A/004, Carriages No 2, 3, 4 (`212/681/…Fig_C_Carriage_No.ptif`, 8442 × 11532, stored upside down)

**Depth:** fetched in full this session (391 tiles); whole at 0.12; FR
crops turned 180°: Carriage No 4 title and objections 4900,2200,3300,1800
at 0.45; the line across the middle 1100,3000,3700,800 at 0.45; Carriage
No 2 date 900,4400,1300,1100 at 0.5; Carriage No 3 title, timing list and
labels 2300,8100,3000,1800 at 0.42 and 3300,9300,2400,1100 at 0.45;
Carriage No 4 timing list 5600,7300,2200,1000 at 0.45; the inset Fig. 9
4000,0,4300,1500 at 0.4. Fig. 1 (plan, a figure wheel and carrying arms)
and Fig. 2 (elevation of an axis with figures "9 8 7" on its wheels and
inclined pieces) were seen at 0.12 only.

(a) On the sheet:

- **Carriage N.o 2** (red), "Designed 16 October 1834." Figs. 4–6: an
  axis in elevation with a column of inclined (zig-zag) pieces ("Fig. 7"
  [?], two vertical strips with chevrons), "… o are fixed to frame.", a
  ring (Fig. 6).
- **Carriage N.o 3** (red), "Designed 19 Oct.r 1834." Timing:

  > Raise Carrying Axis in [—/80]
  > Move through [—]
  > Return upper incl.d planes in [—]
  > Lower Carr.g Axis in 4/80
  > Carry in 8/80
  > Return the lower inc.d planes 3½/80
  > [total] 24/80 = ,3
  >
  > Objection. The perpendicular distance between the carrying arms.

  Labels to a small diagram: "Carrying tooth", "fixed bridge", "tooth to
  rest in bridge when Carr.g tooth is raised", "this has vert.l mot.n but
  not circular".
- Across the middle of the sheet: "When a figure passes from 8 to 9 **by
  carriage** its carrying arm is raised, which cannot be permitted during
  the time of carriage."
- **Carriage N.o 4** (red), "Designed 25 Oct.r 1834." Timing:

  > Rake of screw = 4 inches
  > First arm clear ———— 4½ degrees.
  > Raising the wires .25 Requires 22½
  > Raising Carrying teeth .5 —— 45
  > Carrying .4 —— 36
  > 108 = ,3

  and:

  > Objections.
  > 1. When a figure ⟨is⟩ changed from 8 to 9 the interposing piece i is
  > brought in a line with the stops; but if a figure passed from 8 to 9
  > by carriage, the stop below would be raised and therefore in the way
  > of the piece i.
  > 2. The perpendicular distance between the carrying arms.
  > Correction. The piece i must be below the sector which lifts the
  > wire.

- Inset, Fig. 9 (pencil title): "Method of moving a wheel tooth by
  tooth" — a crank with ten radii numbered 1–9, a roller, lines to points
  1–9, "Form of Curve described by the point".
- Archival: "BAB [A] 4", "E. – 1905".

(b)
- **Q1, stated:** in Carriage No 4 (25 Oct 1834) a figure wheel that
  **stands at 9** brings an **"interposing piece i … in a line with the
  stops"**. That is: the state of each wheel (9 or not) sets a piece in
  the vertical chain *before* the carriage, so that a lift from below
  passes through every wheel at 9 at once ("the inclined planes
  enabling a lift to take place from lowest to highest fig.", image 92).
  This **is** a mechanism that distinguishes the *setting* of the chain
  by the wheels' figures from the *movement* of carriage, and that would
  read a chain of 9s before the carry is executed. The order on the
  sheet: raise the wires (22½°) → raise the carrying teeth (45°) → carry
  (36°).
- The first objection is exactly the difficulty of anticipation: a wheel
  that *becomes* 9 by a carriage (rather than standing at 9 after the
  addition) is not set in the chain in time. In 1834 the chain is set by
  figures standing at 9 after the addition; a carry that creates a new 9
  is the case it must exclude ("cannot be permitted during the time of
  carriage").
- **For subtraction (implied, not stated):** the sheet speaks only of 8
  → 9 (addition). The subtractive analogue is a wheel standing at **0**
  (a borrow passes through it). A wheel at 0 after a subtraction without
  carriage would, by the same logic, set its piece i, and a borrow from
  below would pass through every such wheel to the top. In 4000 − 4900
  done without carriage (F/024: cages 0 1 0 0 with a borrow pending from
  the hundreds cage only [the borrow arises where 0 − 9 was done]), the
  thousands cage stands at 0 and would pass the borrow out of the top.
  So a 1834-type chain could, *if* its top were felt, tell the overshoot
  before the borrows are executed. **That last step is speculative:
  no sheet says the top of the chain is felt, or that carriage is then
  prevented.**
- Nothing on A/004 is labelled warning, anticipat-, or running up.
  "Wire(s)" occurs ("Raising the wires", "sector which lifts the wire").

---

## Not read (gaps)

- **A/006** ("Addition No. 4. Carriage No 6", 27 Nov 1834), **A/022**
  ("Carriage 9. Gearing … of Sketch No. 8", 31 July 1835) and the **lower
  third of A/014** (y > 5120): not fetched; the run was stopped.
- **Sketch Book Vol I p 119** ("Superposition of Motion applied to
  Carr.e", N/003, July 1836): no catalogued volume matches. BAB/S/1/01 is
  the "Tool Book" (1840–42). Vol XIII's own history dates "Superposition
  of Motion applied to carriage" to 3 July [1835] and its forward pages
  run Feb 1835 – Aug 1836, so Vol XIII may be the "Sk. B. Vol 1"
  (speculative); its p 119 (image ≈ 61, `229/22`) was queued but not read.
- The "G.t Scribbling book" p 180[1] (spiral carrying, before 18 Sept
  1834; the first sketch of the new engine): not in the catalogue as
  read.
- "the history of modes of division see page 37 of this book (other
  end)": forward p 37 is a wordless sketch; the back-section p 37 was
  not located.
- Vol XIII pp 26–34 (between the 7 March comparison and the 16 March
  square root): not read.

---

## Summary

**Q1.** Yes in idea, not in the January 1836 mill as charted. Three
things found that the previous note did not have:

1. **Feelers comparing divisor and dividend before subtracting** (Vol
   XIII history image 91, of Nov–Dec 1834): "feelers should try the 1st
   fig. both of Div.r and dividend if the former were smallest subtract
   … if the latter advance one fig … If the 1st fig of each are equal
   feel the 2nd and so on untill an inequality take place". Sept 1834:
   division examined "by the simple subtraction and feeling wires"
   (image 94). 7 March 1835: "a plan for finding which is largest of two
   numbers" (image 89), drawn on Vol XIII p 22: axes A and B, "B > A b
   rises / A > B a rises", beside the overshooting subtraction 2800 −
   4360 → "— 98440". Such a comparison tells 4000 < 4900 before any
   subtraction.
2. **Foreseeing a chain of carriages** (image 92, of Oct 1834): "Plan to
   make the Eng. foresee that carriage must happen in consequence of
   carr. to any number of nines and to act upon this at once", by
   inclined planes (16, 19 Oct 1834) and wires (25 Oct, 7 Nov). A/004
   (Carriage No 4, 25 Oct 1834): a wheel at 9 brings "the interposing
   piece i … in a line with the stops" before the carry; the objection is
   a wheel that becomes 9 "by carriage". Hoarding the "notices of
   carriages" and adding them "all at once" (Carriage No 1, A/003, 9 Oct
   1834, "afterwards called Hoarding Carriages") separates the warnings
   from the movement of the figure wheels.
3. **The 1835–36 practice** (Vol XIII p 23–24, March 1835; Vol II Nov
   1835 – Mar 1836; F/021–029) learns the overshoot from the sign or the
   running up *after* subtracting.

Stated: comparison by feelers (1834–35) and foresight of chains of 9s
(1834). Implied: the same chain would pass a borrow through 0s. Not found
anywhere: a sheet saying the chain's arrival at the top is felt and
carriage then prevented, or any such part in the January 1836 charts.

**Q2.** Babbage's own accounts make notations a tool of contriving and
examining plans (1826: "In contriving machinery … it furnishes most
important assistance"; 1852: "Without the aid of this language I could
not have invented the Analytical Engine"; 1864: "I examined numberless
plans and systems of computing"). Vol XIII image 90 (early 1835): "the
several cases of the actions of each fig. axis were made and their
vertical motion found and notations made" — before the barrels that
were to produce them were designed. A notation table is already on a
mechanism drawing of 7 Nov 1834 (A/003). In March 1835 a traced
division's dividend was made by multiplying the chosen quotient first
(2314 × 436 = 1008904, Vol XIII pp 22–24). F/021–029's number columns
are a clean fair copy with no corrections; the corrections on the January
sheets are to the machinery (platform numbers, "reserve" → "retain",
renumbered rows). The history sheets' "Notations" columns are empty for
1834–1836. Nothing found that states how F/018–F/029 were made.

---

## Table Q1

| Date | Source | Mechanism (as written) | Could it tell that 4000 − 4900 overshoots before carriage? |
|---|---|---|---|
| Sept 1834 (written 21 May 1836) | Vol XIII image 94 | division "by the simple subtraction and feeling wires" | Feeling wires: yes in principle (see Nov 1834); not described here |
| 9 Oct 1834 | A/003, Carriage No 1; Vol XIII image 92 | "reserving the carriages", "afterwards called Hoarding"; "hoard the notices of carriages untill ten add.ns and then … add carr. all at once" | Notices held apart from the figure wheels, so inspectable; nothing written reads them. Not stated |
| 16, 19 Oct 1834 | A/004, Carriages No 2, 3; image 92 | inclined planes; "Plan to make the Eng. foresee that carriage must happen in consequence of carr. to any number of nines" | Foresees chains of 9s (addition); for 0s in subtraction implied only; top not said to be felt |
| 25 Oct 1834 | A/004, Carriage No 4 | wheel at 9 brings "interposing piece i … in a line with the stops"; raise wires → raise carrying teeth → carry | Sets the chain from the figures before the carry; same as above |
| 7 Nov 1834 | A/003, Carriage No 5 | "Notation": raise the wires → bolt → lower the wires → carry → put back stop d; wheel marked "Rec.g Add.n" / "Suffer Sub.n" | Not stated |
| Nov–Dec 1834 (written 1836) | Vol XIII image 91 | feelers compare divisor and dividend figure by figure from the top; subtract only if the divisor is smaller | **Yes**: 4 = 4, then 0 < 9, so no subtraction. A proposal, not a drawing |
| Dec 1834 | Vol XIII image 90; N/001 | carriage separated from addition, on central wheels | No |
| 7 March 1835 | Vol XIII p 22, image 89 | axes A, B: "B > A b rises / A > B a rises"; "a plan for finding which is largest of two numbers" | **Yes** for whole numbers, if set on A and B; how is not written |
| March 1835 | Vol XIII pp 23–24 | two snails; "The fact of — occurring informs us that 1S has had one subtr. too much" | No: after the subtraction |
| 22 March 1835 | Vol XIII image 89 | highest figure of one carrying axis "give notice" to the lowest of another | No |
| 13 Oct 1835 | A/014, Carriage No 8 (upper part) | figure wheel with two zeros "Sub.n / Add.n", pieces "Add.n h", "Subt.n i", lever e; "by Vertical Chain" | Not as drawn: the warning is set by a wheel passing its own zero |
| 30 Nov 1835 – 22 Mar 1836 | Vol II, F/021–029, F/033 (previous note) | running up; "Carriage prevented" written as words | No: overshoot learned after |

## Table Q2

| Source | Date | What it says about how the notations were made |
|---|---|---|
| Phil. Trans. 116, pp 250–261 | 1826 | For "properly timing movements"; "In contriving machinery … it furnishes most important assistance"; also for "writing down at sight" a machine from "the drawings" |
| A/003, Carriage No 5 | 7 Nov 1834 | A "Notation" timing table drawn on the mechanism drawing itself (wires, bolt, carry) |
| N/001 draft back page | 1834–36 | "Figures at the end of each column denote the number of the drawing ⟨or notation⟩": notations numbered with the drawings |
| N/001 draft | Feb 1835 | "Notation for Div.n 5 & 21" [8]: the only "notation" entry for 1834–35 |
| Vol XIII image 90 | early 1835 (written 1835–36) | "the several cases of the actions of each fig. axis were made and their vertical motion found and notations made", before the controlling barrels were designed |
| Vol XIII pp 22–24 | March 1835 | 2314 × 436 = 1008904 multiplied out first, then the division traced: the operands were made from the answer |
| N/001–N/003 "Notations" columns | Sept 1834 – Dec 1836 | Empty. N/003 Aug 1836, Misc.: "[?3] Notation of Formulæ" |
| F/015, F/032 (FR-earlier) | 8, 18 Jan 1836 | Corrections to the machinery (struck platform numbers, "~~reserve~~ retain", rows renumbered) |
| F/021–024, F/026 number columns | 13–15 Jan 1836 | Clean fair copy; operands at the head of each sheet, results at the band ends; no working, no corrections |
| SMG catalogue, BAB/F | — | "Most of the notations, except in the earliest part of the series, are 'walk throughs' or 'traces' of micro-programs …"; "meant to accompany the mechanical details … in the Series A drawings"; nothing on the earliest part |
| SMG catalogue, BAB/L | — | "Earlier examples of user program 'traces' are found amongst the earliest Series F notations." |
| Babbage, letter of 1852 (Passages pp 104–105) | 1852 | "Without the aid of this language I could not have invented the Analytical Engine" |
| Passages p 113, pp 143, 145–146 | 1864 | "the Analytical Engine became a reality : for it became susceptible of demonstration"; "proving that any given machine can or cannot exist"; "I examined numberless plans and systems of computing" |
