# The great drum ("super barrel"), second survey: July 1835 – July 1836

Read by a coding agent from the Science Museum Group images, 29 November 2026.
**No person has checked these readings.** They are AI-agent readings of
manuscript images; every quotation below is provisional until a person has
compared it with the image.

This note continues `super-barrels-1834-1836.md` (the first survey) for the
track `docs/super-barrels.md`. It takes up the gaps listed there: Vol XIII's
forward pages near p 140 (images 73–80), Vol II for 6–16 February 1836
(the "central drum"), Vol II p 120 and pp 146–148, and the general
arrangement drawings of Series A. The question it serves is unchanged: did
the move from the drums to cards (mid-1836) change what could be ordered at
the level of the whole calculation? It assumes neither that the drum was
less powerful than the cards nor that Bromley (1990, p 76) is wrong. The
dating of N/003 and other dated sources is being handled separately and is
not taken up here.

Conventions as in the first survey: diplomatic transcription; Babbage's
spelling kept; `[?word]` doubtful; `[illegible ~n words]`; `~~struck~~`;
`⟨interlined⟩`; `.n`, `.t`, `.l` for raised endings. Regions are x, y, w, h
in stored pixels of the zoom image. S = stated; I = implied; NF = not found.
"Great drum" stands for Bromley's "super barrel" only as a working
identification (see Q13).

---

## 0. Method and depth

Images only through `scripts/smg_cache.py` `crop` (which fetches missing
512 px tiles once, at the default `SMG_DELAY` of 2.5 s); no `fill`. Crops
saved to the session scratchpad, outside the repository, and viewed there.
Catalogue titles and zoom paths for BAB/A/018–A/035 were taken from the SMG
search API with `scripts/fetch-catalogue.py` (output kept in the
scratchpad, not committed). About 29 image regions were viewed, within the
budget of about 50.

Depth key: **FR** = read from a full-resolution crop (shown at 0.4–1.0);
**OV** = whole opening or sheet at 0.12–0.3 (legible for large writing
only); **prior** = from an earlier note, not re-read.

Page–image mapping used. Vol XIII (BAB/S/1/13): zoom `229/(image − 39)`;
left page = 2·image − 10 in this stretch (first survey), confirmed here for
images 73–80 = pp 136/137 … 150/151. Vol II (BAB/S/1/02): zoom
`322/(956 + image)` up to `322/999`, then `323/(image − 44)`. An inserted
leaf (images 31–32) puts p 60 on image 33 (`322/989`) and pp 64/65 on image
35 (`322/991`); pp 120/121 are image 65 (`323/21`); pp 146/147 image 78
(`323/34`); pp 148/149 image 79 (`323/35`).

| Source | Zoom | Date on page | Depth |
|---|---|---|---|
| Vol XIII image 73, pp 136–137 | `229/34` | "22 July" [1835] | OV |
| Vol XIII image 74, pp 138–139 | `229/35` | "23 July", "24 July" [1835] | OV; FR p 138 table (1150,750,1350,1300) |
| Vol XIII image 75, pp 140–141 | `229/36` | 24–25 July 1835 | prior (first survey §1.3) |
| Vol XIII image 76, pp 142–143 | `229/37` | "27 July 1835", "28 July" | OV; FR p 143 (2550,750,2443,1500) |
| Vol XIII image 77, pp 144–145 | `229/38` | "29 July" [1835] | OV |
| Vol XIII image 78, pp 146–147 | `229/39` | "30 July" [1835] | OV |
| Vol XIII image 79, pp 148–149 | `229/40` | "1 Aug" [1835] | OV |
| Vol XIII image 80, pp 150–151 | `229/41` | "1 Aug"; "29 Sep.ber 1835" | OV |
| Vol II image 34, pp 62–63 | `322/990` | 9 Feb 1836 | OV (p 63 prior FR, `bolting-plates-sources.md` §3.9) |
| Vol II image 35, pp 64–65 | `322/991` | "10 Feb", "11 Feb", "16 Feb" [1836] | OV; FR p 64 top (300,100,2200,1500); FR p 65 (2550,350,2300,1000; 2550,650,2300,700 at 1.0) |
| Vol II image 36, pp 66–67 | `322/992` | [10–18 Feb 1836] | OV |
| Vol II image 65, pp 120–121 | `323/21` | "23 May" [1836] | OV; FR p 120 top (250,0,2250,1050); FR p 121 (2500,300,2350,1300) |
| Vol II image 78, pp 146–147 | `323/34` | "25 June 1836"; "1 July 1836" | OV each page at 0.45 (p 146 foot prior FR) |
| Vol II image 79, p 148 | `323/35` | "[?6] July" [1836] | OV at 0.45 |
| BAB/A/035, 12 Sep 1836 | `214/349` | 12 Sep 1836; notes 1837–39 | OV whole (0.12); FR "Plan of Barrel" note, central wheel V note, labels and a note of 20 June 1838 (three regions, turned) |
| BAB/A/033, Sketch 12, Apr 1836 | `214/342` | 15 Apr 1836 | OV whole (0.12, sheet stored upside down); FR legend (3000,3150,3200,2300 at 0.35, turned) and left ruled strip (750,250,900,5000 at 0.25, turned) |
| BAB/A/021, Sketch No. 8, 31 July 1835 | `212/669` | 31 July 1835 | OV whole (0.12) only |
| BAB/A/018–020, 022–032 | see §1.9 | 1835–36 | titles only (catalogue) |

---

## 1. Readings, in date order

### 1.1 Vol XIII pp 136–139 (images 73–74), 22–24 July 1835 — the days before "G.t Drum"

p 136, "22 July" (OV): sketches of a circular arrangement, "R" wheels and
ranks of "C" wheels. p 137 (OV): series x³/(x+1)⁴, and a time estimate:
"10000 terms ⟨of table⟩ each 6 min" [?], "60000", "days", "costing"; "20
sets of Dif[?]". This is an estimate of how long a table of 10000 terms
would take; the number of terms is a quantity of the job, not something
counted by the machine on the page.

p 138, "23 July" (OV): a circle of ten numbered wheels; a ruled table (FR):

> 1 | 1–2 3–4 5–6 9–10 / Car. did gear with 2, 4, 6, 10
> 2 | C=C=C=C=0 ~~[?7–8]~~ ~~through Centr. [?]~~
> 3 | Car. gear with 3, 5, 7, 9 ~~[?7–8]~~
> 4 | 2–3 ~~4–5~~ 6 to 7 8 to 9
> 5 | C=C=C=C=0 [?C]
> 6 | Car. gear with 2, 4, 6, 10
> 7 |
> 8 |

with "[?Bundle] of differences [?Line] [?]" and Δ¹ Δ² Δ³ below. p 139,
"24 July" (OV): the circular arrangement with Δ¹…Δ¹⁰ wheels, "R" wheels,
"Rack", and "Δⁿ to Δⁿ⁻¹ to Centre to Δ … to Δ"; arrows pairing Δ's.

Reading. On the eve of the "G.t Drum" page Babbage writes out a **fixed
numbered cycle** of steps for adding differences in pairs (odd and even
orders alternately, carriages between): the kind of sequence the great
drum's "vertical spaces" would hold. Nothing on these pages depends on a
result.

### 1.2 Vol XIII pp 142–143 (image 76), 27–28 July 1835 — cases; "one barrel and one drum" for each variable

p 142, "27 July 1835" (OV): a toothed wheel B with arms; "Plan for
governing the printing part by Hawke's bells this having every possible
combination" [several words OV only]; a table headed A B D C E F with
entries "Gathers up", "Moves circ.", "Moves [?]"; "Two arms … fixed to B
which are only pulled by D when B is at the zero point"; "28 July".

p 143 (FR):

> N.o
> 1 — Give to Cen.
> — D.o to Group
> — Give to Cent. & Group & [margin: 3, 3]
> Receive from Centre +
> D.o — D.o −
> D.o — Group +
> D.o — D.o −
> Same 4 with carriages
> Give off through central and step down
> — — Group & d.o
> [left margin "14"]
> reduce Car. to zero
> connect Car. with central wh.l for rec.g
> Connect Car. with Cent. wh. and give off

and on the right:

> a > b
> central rec. a and b becomes ~~[?b−a]~~ or b+a

> Plan for each variable to have one barrel and one Drum and the cases of
> the carriages to be included in one of the ~~4~~ var. of each group

("~~4~~" read as struck [?]; "b becomes" uncertain.)

Reading. This is the page of the history's "Each var. to have a barrel each
barrel a Drum" (first survey §1.4). The cases a variable's barrel can be
set to are **transfers** (give to centre or group; receive from centre or
group, + or −; with or without carriages; step down; zero the carriage).
The small "a > b … b+a" note concerns what the centre receives; it does not
say that anything is chosen by comparing a and b.

### 1.3 Vol XIII pp 144–151 (images 77–80), 29 July – 1 Aug 1835 (and 29 Sep 1835)

OV only. p 144, "29 July": "Of carriages incompatible", "N.o 1 of A", lists
"Rec. add.n conn. car. in groups / — Sub. / — Add.n conn. car. thro' centr.
Wh. / — Sub.n / Give off from 1 to 3 & Carr. / 2 4 & Carr. / ~~Step~~ 1 to 2
in next cage with carr. / 3 to 4 with carr."; p 145 the same for "N.o 2 of
A", with "give zero", "Rec. add.", "Sub." in the margin. pp 146–147, "30
July": counts "40 = 4 × 10 … 130 Variables", "20 for table / 2 for Reg.
Div.n / 1 for Quotient / 1 Div.r / 24"; series. pp 148–151, "1 Aug":
mechanism sketches only; p 150 "29 Sep.ber 1835 working 1st day of return
from Ireland" [?].

Reading. No further text on the great drum's working in images 73–80. The
pages after p 140–141 list cases (what barrels do), not how the drum
proceeds.

### 1.4 Vol II p 64, "10 Feb" [1836]

FR (top). Sketches only: a lever with a sliding piece, a disc with a radial
arm carrying a rack-like rod [?], and a timing diagram along a line marked
"16", "12", "28", "16", with three labels at the first step read
"Gov.t [?]", "Rec. S[?]", "Rec. A[?]". Below, "11 Feb": more sketches. **No
sentence.** The history's "10 Central drum changed for small drums all
round" therefore does not refer to text on p 64; its text is on p 65.

### 1.5 Vol II p 65, "16 Feb" [1836] — the great central drum given up

FR (two crops; the second at 1.0):

> 16 Feb
> About this time I gave up the gr.t central Drum under the engine and
> substituted small drums governed by one great wheel. ⟨or by radial ones
> from a central wh.l⟩ each of the 4 div.ns of Mill having one drum and
> each ~~for~~ add.l ax to have a drum —
> This plan diminishes the [?ht] of the eng. and gives much greater extent
> to the drums —

("gr.t": "gr" with a raised "t", read "great". "[?ht]": two letters with a
raised ending, read "height" [?]; "length" is possible. "⟨or by radial ones
from a central wh.l⟩" is written small between the lines, under
"substituted small drums".) Below: "For divi.n" and the p = 4, q = 6 working
(prior, `running-up-designs-1836.md` §1.3).

Reading. **Stated:** the "great central Drum under the engine" was given up
"about this time" (the history dates it 10 Feb), and small drums were
substituted, **governed by one great wheel** (or by radial arms from a
central wheel). One drum to each of the **four divisions of the mill**, and
one to each **additional axis**. **Stated reasons:** it "diminishes the
[?height] of the engine" and "gives much greater extent to the drums". This
settles the first survey's alternative 2: the "central drum" of 10 Feb is
**the great drum** (Babbage's "gr.t central Drum"), not only a driving drum
of the mill. N/003's "Eight Drums all round" (first survey §1.16) would fit
four mill divisions plus four additional axes, but the number eight is not
on p 65.

What did **not** change, on this page: nothing is said about how the drums
step, what tells them to move, or about repetition or choice. The
"greater extent" is of the drums (more room for steps or stops), the same
kind of gain as the cards' "extent of formulae" of July.

### 1.6 Vol II p 120, "23 May" [1836] — store drums and mill drums

FR:

> 23 May — Decided that the great operations should be completed in the
> mill their results put in Store and all the numbers in mill rubbed out
> before proceeding to another operation
> Also
> Every number is put in Store and Drums of Store only cause giving off or
> receiving from Central wh.l
> Drums of Mill always indicate operations
> Additions and subtractions may be performed in the mill without going
> into Store at each operation —

(The history sheet N/003 gives this as "Decided on absolute independence of
Mill & Store Vol 2 p 120 — 23", May.)

p 121, "23 May" (FR, text):

> A wh. with stop at 30 joined to one with every other tooth wanting.
> This wh.l shifts by one tooth by setting decimal by hand
> Put −P on this wheel then stop will act at 30−P. Let arm K make one
> revol.n it will subtr. one if a tooth is opp. to it but if no tooth is
> opp. then after this it will still stand at 30−P
> Put P+d−1 on this wh.l
> Give an arm with two teeth in it which gather up 2 at each turn

p 120 below (OV): "Counting App.s", "Rack for counting", "wanted for
Mult.n q−1 / q−d−1", "wanted for Div.n q−p / q+d−p", "For Sq. root q/2".

Reading. **Stated:** in May 1836 the drums are of two kinds: **"Drums of
Store"**, which "only cause giving off or receiving from Central wh.l", and
**"Drums of Mill"**, which "always indicate operations". This is the
division of labour of 1835 (great drum: when and which quantities; small
drums: the nature of the operation) now split between store and mill. Each
operation is completed in the mill and its result put in store "before
proceeding to another operation". The counting apparatus on pp 120–121 is
set from digit counts (p, d, q) and a hand-set decimal; it belongs to the
mill's operations, not to the drums.

### 1.7 Vol II pp 146–148, 25 June – [?6] July 1836

p 146 (OV, 0.45): "25 June 1836", difference tables "Δ⁶u_z = 6",
"Δ⁶u_z = aΔ¹u_z", columns Δ⁶ … Δ¹ with constants a, b, c …, and tables of
"A sin θ + B", "A sin 2θ", with figures; at the foot (prior FR) "30 June —
Suggested Jacards loom as a substitute for the Drums —".

p 147, "1 July 1836" (OV, 0.45): "A sin θ + B / A sin(θ+h) + B / A
sin(θ+2h) + B"; "A(sin(θ+h) − sin θ) = A 2 (sin h/2) cos θ" [?];
"Jacards loom" under a strip with one row of holes; two more strips with
scattered holes; two rollers under a band; a band over one small and two
large rollers; an octagon with a hole at each corner (a prism); "Elimination
between Ax² + Bxy + Cy² + Dx + Ey + F = 0 / A′ B′ C′ D′ E′ F′ = 0", "8 12
16". **No sentence on how the cards act.**

p 148 (OV, 0.45): letters "a b c d e f g / a′ b′ … g′"; fractions
"(aa′ − bb′)/(aa′ + bb′)" and longer; "ax + by = c / a′x + b′y = c′ … y =
(a′c − ac′)/(a′b − ab′)"; "x′ = a + bx / x″ = a + bx′ = a + ba + bbx / x″ =";
then "[?6] July": strips with holes in a column, a stepped series of
rectangles with "0 0 0" above (cards one behind another [?]), two rollers,
an octagon with notched corners, wires with heads. **No sentence.**

Reading. The pages round the proposal are about **formulae that are
tabulated** (difference tables, A sin θ + B for successive θ) and
**formulae that are iterated** (x′ = a + bx, x″ = a + bx′): the same formula
gone through again and again. That is the job the great drum's "backs and
recommences" did, and that the cards' "will circulate" and "direct a series
of operations and then recommence with the first" (10 July) continue.
pp 147–148 give the shape of the cards (strips with rows of holes, a
prism, a band on rollers) but **no text** on what a card governs.

### 1.8 BAB/A/035, "Method of governing barrels et cetera. No. 1", 12 Sep 1836

OV whole (0.12), turned; FR of three regions. Large "Plan of Barrel"
(lower left; FR):

> [Note: To en]quire whether it would be advisable to let the b[arrel have]
> dead locking when fully in; but, at all those per[iods …]
> [… fu]ll ⟨in⟩ it shall immediately be raised by fixed cams [… to]
> lock.
> [This barrel ha]s 80 positions
> [… ]ins. diameter

(left ends cut by the crop; restored words in brackets are guesses.)
Centre: wheel "V", "8¼ ins dia.r 33 Teeth", with a note (FR): "[Wh]ether a
central wheel or arms will [lif]t the locking tooth with simpler
[mecha]nism than the levers. Whether this should be altered to a
[hori]zontal position of the axes for the purpose of doing without the
balance weights." Round V, small wheels "+7", "−7"[?], "21 teeth", "8
teeth" etc. Labels (FR): "Part of Barrel governing Reducing Apparatus";
"[Part] of Barrel to govern [L]ifting Sectors"; note "The rotary sectors are
all to be put back by a backing plate, in the same time the barrel would
put them back: by which contrivance the number of bands is lessened 20 June
1838". Also "Barrel", "Reducing Apparatus" along the left edge (OV).

Reading. The first drawing titled for barrels after the cards (Sep 1836)
shows **one mill barrel with 80 positions**, governing the reducing
apparatus and the lifting sectors, moved through a central wheel V and
small wheels. **No drum and no card** appear in what was read; what sets
the barrel to a position is not legible at OV. The "central wheel or arms"
echoes p 65's "one great wheel … or by radial ones from a central wh.l", but
here it lifts a locking tooth; the identity is **not** shown.

### 1.9 Series A general arrangements, 1835–1836 (catalogue and what was read)

Catalogue titles (SMG search API) and zoom paths:

| No. | Title (catalogue) | Zoom |
|---|---|---|
| A/018 | Sketch No. 5. Two parts each. 1835 July 4. General arrangement. | `212/665` |
| A/019 | Sketch No. 7. Two parts each. July 4 1835. General arrangement. | `212/666` |
| A/020 | Figure 1. Sketch 7*, circular arrangement. | `212/668` |
| A/021 | Gearings, et cetera of Sketch No. 8 dated July 31 1835. Arrangement. | `212/669` |
| A/022 | 'Carriage 9. Gearing et cetera of Sketch No. 8' | `212/670` |
| A/023 | Gearing et cetera of Sketch dated July 31 1835. Plan, once part of Drawing 22. | `212/671` |
| A/024 | No. 1 lifters for the purpose of division by table … | `212/672` |
| A/025 | Figure 1 Sketch No. 9, arrangement. Examination of stepping by long pinion shifting a whole cage. | `212/673` |
| A/026 | Sketch No. 10*, circular, arrangement. Shows 26 variables. | `212/674` |
| A/027 | Sketch No. 11, circular, arrangement. Shows 27 variables. | `212/675` (and `212/676`) |
| A/028 | Elevation and formulae for gear trains. Uses differentials for speed adding. | none listed |
| A/030 | Sketch of sectors for giving vertical motion to axes … | `212/679` |
| A/031 | Sketch of sectors for giving vertical motion to axes, arrangement. | `214/339` |
| A/032 | Figure 1. First method of stepping by long pinions, elevation. | `214/340` |
| A/033 | Sketch 12. Stepping by the method designed 15 April 1836. Circular arrangement, 27 variables. | `214/342` |
| A/035 | Method of governing barrels et cetera. No. 1 … | `214/349` |

**A/033, "Sketch 12", 21 April 1836** (OV whole; FR legend). The legend
(FR, sheet turned):

> Sketch 12.  21 April 1836.
> Stepping by the method designed 15 April 1836.
> Axes for stepping between top and bottom cages.
> For two distinct machines of 30 figures each.
> ′S2 gears with ″S2  ⁱᵛS2 gears with ‴S3.
> For Square Root.
> ″S2 gears with ‴S2.
> For a Single machine of 60 figures.
> ′S3 gears with ″S3, ⁱᵛS2 with ″S3 and ″S2 with ′S2.

(the accents on the S's are uncertain). In plan: a great central wheel, the
mill's axes in groups round its upper half, store variables (red circles)
round the rest, two arrows labelled "Give off from Store" and "[Give off
from] Mill" (the second word half read), and "Table in N.o 2"[?] at each
side. A ruled strip at the left edge (pencil) has faint entries
"[?]", "Vertical motion"; not legible at the scale read. **No drum is
drawn or named** in what was read; the sheet is a plan of the wheelwork two
months after the great drum was given up.

**A/021, "Gearing &c of Sketch N.o 8 Dated 31 July 1835"** (OV whole only;
heading read at OV). A segment of the circular arrangement: rows of wheels
along an arc, pencilled "14", "15 teeth" etc. [?], two frames with rollers at
the foot. **No drum, barrel or stop-wheel is identifiable** at the scale
read. It is the gearing of the plan "fully adopted" on 31 July 1835, a week
after the "G.t Drum" page, and shows where the drum's work was done
(transfers between variables and centre), not the drum.

---

## 2. Answers by question

### Q7. Partial repetition (of part of a formula) or counted repetition at drum level

| Point | S/I/NF | Source and words |
|---|---|---|
| Whole-formula repetition | S (first survey) | Vol XIII p 141: "After all op.ns are done G.t Drum backs and recommences —" |
| The formulae in view are tabulated or iterated whole: difference tables, A sin θ + B for θ, θ+h, θ+2h; x′ = a + bx, x″ = a + bx′ | S (formulae on the page); I (that the drum's cycle served them) | Vol XIII p 138 (cycle of differences, 23 July 1835); Vol II pp 146–148 (25 June – July 1836) |
| Repetition of **part** of a formula by a drum | NF | none of Vol XIII pp 136–151, Vol II pp 64–67, 120–121, 146–148 |
| A **counted** number of repetitions by a drum | NF | as above. Counting on pp 120–121 is the mill's counting apparatus (digit counts p, d, q; a stop "at 30−P"), not the drums |
| Size of a job by number of terms | S, as an estimate only | Vol XIII p 137: "10000 terms … each 6 min" [?]; no mechanism counts terms |

### Q8. An arithmetic-result signal (running up, sign, zero) reaching a small or great drum

| Point | S/I/NF | Source and words |
|---|---|---|
| Signal to the great drum: end of each operation | S (first survey) | Vol XIII p 140: "Each operation at its end tells the G.t Drum to move"; "a detent is raised by end of each op.n" |
| Running up, sign or zero reaching any drum | NF | none in the pages read |
| Zero setting **of** the drum and barrel (not a signal from a result) | S (prior) | Vol II p 60, 6 Feb 1836: "The Barrel and Drum may be reduced to zero after each turn by a zero app.s" |
| Comparison "a > b" | S (words); NF (as a signal) | Vol XIII p 143: "a > b / central rec. a and b becomes … b+a" — about what the centre receives; nothing follows from it |
| Mill-level conditional action on a setting: "it will subtr. one if a tooth is opp. to it but if no tooth is opp. then … it will still stand at 30−P" | S (mill counting apparatus, set "by hand" and from P, d) | Vol II p 121 (23 May 1836). Not a drum, and not a result of an operation |

### Q9. Waiting for an operation to complete vs choosing the next operation by its result

| Point | S/I/NF | Source and words |
|---|---|---|
| Waiting: the drum advances only when an operation ends | S | Vol XIII p 140 (above); history: "advanced a tooth at each operation" |
| Waiting, May 1836: each operation finished and its result stored before the next | S | Vol II p 120: "the great operations should be completed in the mill their results put in Store and all the numbers in mill rubbed out before proceeding to another operation" |
| Choosing the next operation by a result, at drum level | NF | – |
| The distinction drawn by Babbage in words | NF | No page read contrasts the two. The sources show the first (completion) at drum level; the second appears only in the mill (Mar 1836, `c1836-control.md`, `running-up-designs-1836.md`) |

### Q10. How a calculation ends under drum control

| Point | S/I/NF | Source and words |
|---|---|---|
| End of one pass: after the last operation the drum "backs and recommences" | S | Vol XIII p 141 |
| End of the whole calculation (stopping the engine after so many values) | NF | no stop, count of values or bell at drum level in the pages read |
| Cards will not back but "circulate" | S | Vol XIII history image 86 (1 July 1836, first survey §1.10) |
| Cards "direct a series of operations and then recommence with the first" | S | Vol II p 150 (10 July 1836, first survey §1.12) |
| Reading | I | Under the drum, as under the first cards, a formula is run again and again; when the run as a whole stops is not stated (by an attendant, or a count elsewhere, is not found) |

### Q11. The February 1836 change: what and why

| Point | S/I/NF | Source and words |
|---|---|---|
| What: the great central drum given up; small drums substituted, governed by one great wheel (or radial arms from a central wheel); one drum to each of the 4 divisions of the mill and one to each additional axis | S | Vol II p 65 (16 Feb 1836): "About this time I gave up the gr.t central Drum under the engine and substituted small drums governed by one great wheel. ⟨or by radial ones from a central wh.l⟩ each of the 4 div.ns of Mill having one drum and each … add.l ax to have a drum —" |
| Date | S | history: "10 Central drum changed for small drums all round" [Feb 1836]; p 65 "About this time", under "16 Feb" |
| Why | S | p 65: "This plan diminishes the [?ht] of the eng. and gives much greater extent to the drums —" |
| A change in what can be ordered (repetition, choice) | NF | p 65 says nothing on stepping, signals, repetition or choice |
| Drums in the same week: set by "taking out a tooth instead of inserting a stud"; zeroed after each turn | S (prior) | Vol II p 60 (6 Feb 1836) |
| Result by May 1836: "Drums of Store only cause giving off or receiving from Central wh.l"; "Drums of Mill always indicate operations" | S | Vol II p 120 (23 May 1836) |

### Q12. What the first card arrangements (June–August 1836) kept from the drums, or removed

| Point | S/I/NF | Source and words |
|---|---|---|
| Replaced: "the Drums" | S | Vol II p 146: "Suggested Jacards loom as a substitute for the Drums" |
| Kept: the two jobs of the May 1836 drums — store (give off / receive) and mill (operations) | S (the cards' two targets); I (that these are the store-drum and mill-drum jobs of p 120) | history image 86: cards "to govern the barrels of the mill and also the store Axes"; Vol II p 176 (prior): "Card for Eng." divided "Upper fig Wheels / Mill / Lower fig Wheels"; Vol II p 120 |
| Kept: the mill barrels | S | Vol II p 149 (6 July: barrels A–F, prior); A/035 (Sep 1836, a barrel of 80 positions) |
| Kept: the cycle — "direct a series of operations and then recommence with the first" | S | Vol II p 150 |
| Removed: backing — "There will be no backing of the drums as the Jacard paste board will circulate" | S | history image 86 |
| Removed: the limit of drum size — "The extent of formulae is almost unbounded" | S | history image 86. The Feb 1836 change had already sought "much greater extent to the drums" (p 65) |
| Removed: setting by studs/teeth on a drum — "easier to punch paste board than to screw on a multitude of studs" | S | history image 86 |
| A capability of the drums lost with the cards | NF | – |
| A capability added in the first weeks (counted or partial repetition) | S from 31 July 1836 (backing of cards; sets passing 1, 2, 3, 4 times), not at the proposal | Vol II pp 178–179 (prior) |

### Q13. "Super barrel": the great drum alone, the drums together, or something else; Babbage's terms that would fit "super"

| Point | S/I/NF | Source and words |
|---|---|---|
| "Super" in Babbage's words | NF | not in any page read (both surveys) |
| Babbage's terms for the top level | S | "G.t Barrel" (Feb 1835); "large drum"; "great drum"/"G.t Drum" (1835); "gr.t central Drum under the engine" (Feb 1836) |
| A term for a level above the small drums after Feb 1836 | S | "one great wheel" governing the small drums, "or … radial ones from a central wh.l" (Vol II p 65) |
| The great drum alone fits "initiated transfers … and started the sequences of operations of the subsidiary barrels" | S/I | p 140–141 ("G.t Drum has told v₃ v₅ v₁₀ that they are wanted"; "G.t Drum calls into action for mult.n") |
| But Bromley's "replaced in mid-1836" fits the **drums** as they then were: since Feb 1836 there was no single great drum, only small drums (store and mill) under a great wheel | S (Vol II pp 65, 120, 146) | "a substitute for the Drums" (plural), 30 June 1836 |
| Reading | I | "Super barrels" (plural) matches best **the drums as a system** — the great drum of 1835 and, from Feb 1836, the store and mill drums under one great wheel — all of which the cards replaced. The great drum alone fits the 1835 description but not the 1836 replacement. The **mill barrels** do not fit "replaced by cards" (they remained) but are the only level with looping and branching in the sources read (first survey, alternative 1). No reading is confirmed; Bromley cites no sheet |

---

## 3. Alternative readings kept apart

1. **"[?ht]" on p 65.** Height (a drum under the engine makes it taller;
   small drums round it do not) or length. The first fits "under the
   engine". Not decisive for control.
2. **"one great wheel" (p 65).** (a) A new top-level device that steps the
   small drums together (a successor of the great drum's stepping); (b) a
   driving wheel only, with the sequence held in the small drums. p 65
   does not say which; p 120 ("Drums of Mill always indicate operations")
   suggests the sequence is in the drums (b), but this is not stated.
3. **Super barrels.** (a) The great drum of 1835; (b) all the drums,
   1835–June 1836 (favoured above for "replaced in mid-1836"); (c) the mill
   barrels (fits looping and branching, not the replacement).
4. **How a whole run ends.** (a) An attendant stops the engine; (b) a count
   of values or a stop not found yet; (c) the table's own end (a set
   number of rows). Nothing read decides.

---

## 4. Negative findings

- Vol XIII pp 136–151 (22 July – 1 Aug 1835): no further text on the great
  drum's working besides pp 140–141; lists of cases (transfers) only.
- Vol II pp 64–67 (10–18 Feb 1836): the only drum text is p 65.
- No drum passage, 1835–36, reacts to a running up, sign, zero or
  comparison; none repeats part of a formula or a counted number of times;
  none says how a whole calculation ends.
- Vol II pp 147–148 (1–6 July 1836): card sketches without any sentence.
- The word "super" does not occur.

---

## 5. Gaps

- **Vol II pp 122–145** (23 May – 25 June 1836): not read. They lie between
  the store/mill drums of p 120 and the card proposal of p 146 and may
  show why the drums were given up.
- **Vol II pp 68–119** (Feb – May 1836) were read earlier for running up
  and counting, not for drums: the store and mill drums of p 120 may be
  described there.
- **The general arrangements A/018–A/020 and A/022–A/032**
  were not read as images (titles only); A/033 was read for its legend only (the pencil strip at its left edge is not legible at 0.25); A/021 was read at OV only (gearing; no drum seen). A/018–A/020, A/026 and A/027 (Sketches 5, 7, 7*, 10*, 11, July 1835 – early 1836) remain the most likely to show the great drum "under the engine"; none was fetched (each is about 400 tiles).
- **BAB/A/035**: what sets the barrel to one of its 80 positions (card,
  drum or wheel) not read; the elevation (right half) not read at FR.
- **Vol XIII image 90 right page** and **N/001's pencil draft** (first
  survey gaps) not taken up.
- Bromley 1987 and his 1980 reports: unavailable.
- All readings are an AI agent's from images and have not been checked by
  a person.
