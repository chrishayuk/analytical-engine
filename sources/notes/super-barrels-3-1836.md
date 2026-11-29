# The drums ("super barrels"), third survey: Vol II pp 68–145, February – June 1836

Read by a coding agent from the Science Museum Group images, 29 November 2026.
**No person has checked these readings.** They are AI-agent readings of
manuscript images; every quotation below is provisional until a person has
compared it with the image.

This note continues `super-barrels-1834-1836.md` (first survey) and
`super-barrels-2-1835-1836.md` (second survey) for the track
`docs/super-barrels.md`. It takes up the first two gaps of the second survey:
**Vol II pp 122–145** (23 May – 25 June 1836), read in full, and **Vol II pp
68–119** (February – May 1836), scanned for drums, the governing of the
barrels, the "great wheel", store and mill drums, and what orders the
operations. The questions are at drum level only; matters inside the mill
(counting apparatus, running up, conditional arms on the mill barrels) are
recorded where they bear on the drums but are labelled **[mill]** and kept
apart. It assumes neither that the drums were less powerful than the cards
nor that Bromley (1990, p 76) is wrong.

Conventions as in the earlier surveys: diplomatic transcription; Babbage's
spelling kept; `[?word]` doubtful; `[illegible ~n words]`; `~~struck~~`;
`⟨interlined⟩`; `.n`, `.t`, `.l` for raised endings. Regions are x, y, w, h
in stored pixels of the zoom image. S = stated; I = implied; NF = not found.

---

## 0. Method and depth

Images only through `scripts/smg_cache.py` `crop()` (Python import), which
fetches missing 512 px tiles once at the default `SMG_DELAY`; no `fill`, no
change of delay. Each opening was assembled once from its tiles with
`crop(path, 0, 0, width, height)` and saved in the session scratchpad; all
viewing crops and downscales were made locally from that copy (no further
requests). Twenty openings were new to the cache (`323/13`–`323/20`,
`323/22`–`323/33`, 60 tiles each); the rest were already cached.

Depth key: **FR** = read from a full-resolution crop (shown at 0.6–1.6);
**OV** = whole page at 0.42 (ordinary ink writing legible; pencil and small
figures often not); **prior** = from an earlier note, not re-read.

Page–image mapping (checked against the dates on the pages). Vol II
(BAB/S/1/02, zoom `…/Scribbling_Book_Volume_II__1835_November_1837_February.ptif`):
`322/(956 + image)` up to `322/999` (image 43), then `323/(image − 44)`.
Two openings are photographed twice, with and without loose slips:
pp 100–101 (images 53–54, `323/9`, `323/10`; slip "31 March") and **pp
108–109 (images 58–59, `323/14`, `323/15`; slips "15 April 1836" and "16
April")**. So pp 110/111 = image 60 (`323/16`), pp 120/121 = image 65
(`323/21`), pp 122/123 = image 66 (`323/22`), and pp 144/145 = image 77
(`323/33`), as the second survey's header implies.

| Pages | Image | Zoom | Dates on page | Depth |
|---|---|---|---|---|
| 68–69 | 37 | `322/993` | 18, 20 Feb 1836 | OV; FR p 69 (2600,980,2250,750) |
| 70–81 | 38–43 | `322/994`–`322/999` | 22 Feb – 1 Mar | OV (prior FR in `running-up-designs-1836.md`) |
| 82–99 | 44–52 | `323/0`–`323/8` | 4–24 Mar | OV; FR p 83 (2500,600,1600,1000), p 84 (1100,1180,1350,800), p 93 (2550,650,2250,450) |
| 100–101 | 53–54 | `323/9`, `323/10` | 24–31 Mar | OV |
| 102–105 | 55–56 | `323/11`, `323/12` | 3–7 Apr | OV |
| 106–107 | 57 | `323/13` | "9 Ap" | OV |
| 108–109 | 58–59 | `323/14`, `323/15` | 10, 11, 15, 16 Apr | OV |
| 110–111 | 60 | `323/16` | 18, 19, 28, 29 Apr | OV |
| 112–113 | 61 | `323/17` | "9 Ap", "9 May 1836" | OV |
| 114–115 | 62 | `323/18` | 9, 10 May 1836 | OV |
| 116–117 | 63 | `323/19` | "11 May" | OV |
| 118–119 | 64 | `323/20` | [May 1836] | OV |
| 120–121 | 65 | `323/21` | 23 May | prior (second survey) |
| 122–123 | 66 | `323/22` | "24 May" | OV; halves at 0.6 |
| 124–125 | 67 | `323/23` | 27, 30 May 1836 | OV; FR p 124 (300,1500,2150,1100), p 125 (4000,350,850,1500) |
| 126–127 | 68 | `323/24` | 31 May | OV |
| 128–129 | 69 | `323/25` | 1 June; "June" | OV; FR p 128 label (1650,1250,700,350), table (1450,1720,900,980); FR p 129 (3550,50,1300,450; 2550,760,2300,300; 2550,1000,2300,450; 2550,1200,2300,900; 3700,760,900,160 at 1.6) |
| 130–131 | 70 | `323/26` | 2 June; "6 June 1836" | OV |
| 132–133 | 71 | `323/27` | "7 June 1836" | OV |
| 134–135 | 72 | `323/28` | "8 June" | OV |
| 136–137 | 73 | `323/29` | 10 June (and "13 Aug" added) | OV |
| 138–139 | 74 | `323/30` | 10 June 1836; 24 June; 13 Aug | OV |
| 140–141 | 75 | `323/31` | 13, 15 June 1836 | OV; FR p 140 pencil (1100,2550,1200,300) |
| 142–143 | 76 | `323/32` | 17, 21 June | OV; FR p 142 head (1100,50,1300,300), p 143 foot (3400,2250,1450,600) |
| 144–145 | 77 | `323/33` | 22, 23 June | OV; FR p 144 (250,50,2200,1300; 250,1250,2200,1450), p 145 foot (2550,2050,2300,750) |

About 45 page views and 25 detail crops were looked at.

---

## 1. Readings, in page order

### 1.1 p 69, 20 Feb 1836 — a tooth on "the drum of Mill"

FR (`322/993` 2600,980,2250,750):

> 20 Feb.y
> Decided that tables should be made by means of the ordinary sectors and
> not by means of platforms Nine or ten of the sectors are to be put into
> gear by axes segment or some other mechanical contrivance which is acted
> on by the tooth on the drum ⟨of Mill⟩ which sectors are to be put out one
> by one as the making of the table proceeds

(Already quoted for platforms in `platforms-1835-1836.md` §5.1.)

Reading. Four days after p 65 gave up the great central drum, a **"drum of
Mill"** has a tooth that acts (through an axis segment or other contrivance)
on the sectors used in table making; the sectors are put out "one by one as
the making of the table proceeds". This is the mill drum ordering steps
**inside** an operation (multiplication by table), progressively, not on a
result. It agrees with p 120's later "Drums of Mill always indicate
operations".

### 1.2 pp 70–107 (22 Feb – 9 Apr 1836): scanned for drums

OV, each page. These pages were read closely before for running up and
counting (`running-up-designs-1836.md`, `counting-running-up-1836.md`,
`next-running-up-1836-1837.md`, `sketchbooks-control.md`); the scan here
looked only for drums, the great wheel and what orders operations.
**No occurrence of "drum" or "great wheel" was seen in pp 70–107.** What
bears on the questions:

- p 84 (7 March) [mill], prior FR (`repetition-count-1836-1842.md` §1):
  "When any operation is to be terminated … after a given ⟨variable⟩ number
  of repetitions, let the number of rep.ns be put on an axis having a
  carriage connected with it … a running up will take place at end and thus
  the op.n be suspended". The count and its end are mill apparatus; no
  drum is named.
- p 93 (16 March), prior FR: "Decided that whenever transfers are made from
  Mill to Store or from Store to Mill the two central wheels should be used
  together as one wheel". The central wheels are the transfer path between
  store and mill.
- p 94 (22 March) [mill], prior: running up chooses barrel cycle Neg. or Pos.
- p 102 (3 April) [mill], prior: the rack for q−p "throws into gear" teeth
  that end the stepping.
- p 104 (6 April): "In order to save the time of backing the type sector I
  proposed that the engine when it was required to print f e d c b a should
  previously to putting it on the printing axis step it up …"; "NB today
  made a notation to do six differences at two turns of 16 each". Backing
  here is of the type sector (printing), not a drum.

### 1.3 pp 108–119 (10 Apr – May 1836)

p 108 (`323/14`, `323/15`; OV): "Old … Two rods and collars 12 / 60 × 6 =
360"; "New / Uniformity of direction / Gathering up 12 stepp. axes / 4
pinions in each engaging … 464 / Lifting Sec.r 2 saved"; "10 Ap. It is now
possible to step down from Mill through one central wheel to any store or
other part of Mill"; (pencil) "11 Ap. It is also found that the two grouped
⟨fixed⟩ [?] axes can be stepped down without the cent. wh.l". Loose slips:
"15 April 1836" (gearing "N.o 2", "N.o 3") and "16 April" (wheels, x = a −
…). p 109: "Group 1 2", "Mill 1 2", wheels.

p 110 ("18 Ap. 1836", OV): digit tables; "to lock at successive times in the
Mill"; sketches of wheel trains.

p 111 (OV):

> 19 Ap 36 Gave up the plan of shortening the Mult. by doing without the
> short cycles of 12 — Because to mult. by any fig of Mult.r it requires
> three things to be stepped down viz product tail of product and mult.r
> which if done in one turn ⟨would⟩ req. 3 axes and also 3 stepp. pin.s ⟨pair⟩
> which leaves no connection for carriage[?]

> 28 Apr. Barrels of Mill — cycles occupy for
> | | A | B | C | D | E | F |
> | Mult.n | 17 | 15 | 13 | 13 | 15 | 17 |
> | Div.n | 16 | 11 | 13 | 13 | 11 | 16 |
> | Square Root | 6 | 10 | 8 | 7 | 10 | |
> Probably a few more in sq. root —
> totals 39 36 34 33 36 33[?]; + 4 = 43
> a barrel of 10 inches × 3 1/7 = 31.4 … × 2 = 63 Vertical[s] − 43 = 20 to
> dispose of for various uses —

Reading [mill]. Six **mill barrels A–F**, each with a number of "verticals"
(positions) per operation; a 10-inch barrel gives 63 verticals, 43 used, 20
spare. The extent of a barrel is reckoned in verticals against the
operations it must hold. This is the barrel level, not the drums.

pp 112–115 (9–10 May, OV): workings; p 114 "Old plan / Steps q−1, q−d−1,
q′−r, q′+d−r" and "New plan", "difference of No of turns of two methods";
p 115 "No of turns for Mult." and "for Div.", "= No of minutes". Timing of
mill operations; nothing on drums.

p 116 (OV): "2.5 = diam. of old … 7.850 per turn … 120 inches per min";
"New … 6.28 inches per set of 10 figs"; "5″ or a cycle of 16 supposing fig
wh. to move when in motion at 120 inches per min / or 12 cycles of 16 per
minute". Speeds.

p 117 ("11 May", OV), sequences of operations written for formulae:

> To put into Mill a b c d … to send out a+b−c+d
> — mult. ab / sending out ab / Bring in a+b−c+d, ab / Divide
> Rec. a & b — Mult a by b / send out ab / Rec. a b −c d / Take in ab
> Rec. a b / Mult. / give off / Rec. a, d.o b, give off / Rec. (a+c), d.o b
> / Mult / give off / Rec. ab, d.o −cd, give off / Rec. ab−cd, d.o (a+c)b,
> Div. give off

Reading. Formulae such as (a+b−c+d)/ab and (ab−cd)/((a+c)b) are written as
**fixed lists of transfers and operations** ("Rec.", "Mult", "give off",
"Div."): the content a store drum (transfers) and a mill drum (operations)
would hold. No step depends on a result.

pp 118–119 (OV): series for π²/6 grouped in pairs; p 119: "(a) 1/1² + 1/2²
+ 1/3² + … requires 1 Div.n + 2 turns / (b) 5/(1.2)² + 25/(3.4)² + 61/(5.6)²
+ … require 1 Div.n + 4 turns / but the 2nd series is equally exact with the
first if only half the No of terms are used / k terms of (a) would require k
Div.n + 2k / k/2 terms of (b) = k terms of (a) req. k/2 Div.n + 4k". The
number of terms is a quantity of the job, reckoned for cost; nothing counts
it in the machine.

### 1.4 pp 122–123, "24 May" [1836]

OV and halves at 0.6. p 122: "Barrel B" (a barrel with steps 2, 3, 4); a
dial marked "Div.n" "Mult.n" "Sq. Root 18" "17" "30" with "−15", "15";
"Zero App.s", "Mult 5 +4, 9, 10, 11, 12 −4"; "24 May" and three ruled
tables headed "Advance / Single tooth", "Both barrel / Single tooth",
"Both barrel / without ~~barrel~~ [?] / Single tooth", with "Running up(s)"
rows, "Time of action = 10", figures 9, 12, 15 2/3, 3/3. p 123: "Barr." and
sketches of barrels and levers. **No drum.** [mill] timing of barrel
actions including running up.

### 1.5 pp 124–125, 27–30 May 1836

p 124 (FR lower part):

> 27 May 1836 [table 1–10: 1 move 1; 2–3, 2; 4–6, 4; 7; 8 −1; 9–10 −2]
> Four sectors capable of being separately put into gear having 1, 2, 3, 4
> teeth respectively and capable when geared of acting successively will
> give all the comb.ns 1, 2, …, 10
> 30 May Cycles ~~common to Mult & Div.n~~
> For Mult. barrel B: 7 not recur. / 4 recurring for mult.n / 2 recur.d,
> 2 recur.d } for step up and down / 2 final — 17
> Root barrel B 4 Not Recurring
> For Div.n barrel B: 3 Not R.g / 2 Recurring Step down / 2 R.g Step up /
> 4 Div.n / 4 final — 15

p 125 (FR right): "27 May … Div.n", positions 1–19 of a division barrel
with jumps: "4 is blank and is at 0 10", "5 7 & 12 10", "6 10", "7 5 (to 18
in 13)", "8 6 (to 18 in 13)", "9 7 ([?from] 12 [?times] in 10) 3", "10 (to 9
in 10) 13 3", "11 (to 10 in 10) 8 3", "12 (to 11 in 10) 13* 3", "13 (to 16 in
10) (to 18 in 13)", "*13 to 18", "15 to 12 10", "17 (to 10 in 10)", "18 to
19 13", "19 to 1 13". Left: elimination for three equations ax+by+cz=d …

Reading [mill]. The mill barrel's verticals are divided into **"not
recurring", "recurring" and "final" cycles**; the division barrel's
positions carry jumps ("to 18 in 13", "19 to 1"). Recurrence and jumps are
at the **barrel** level. No drum on these pages.

### 1.6 pp 126–127, 31 May

p 126 (OV): x = (ab+cd)/(p+q²) with an arrow to a toothed arc; "Multip.n of
60 by 60 required a contrivance for throwing the action of either counting
App. on the barrels"; elimination; workings with "R" under 9999 (running
up). p 127: workings 999999 − 123 …, (ab−cd)/(a+c). [mill]. No drum.

### 1.7 p 128, 1 June [1836] — "Drums of Mill"

OV (text), FR (label and table):

> 1 June — When the machine is used as a double machine for Mult.n
> ~~the head~~ and the two Cent.l wheels are always move⟨d⟩ one while
> communicating with Store — the head of p is first brought into Mill then
> head of q subtracted[?] from it — and in the 3 turn tail of p is brought
> in and in the 4 turn tail of q sub.d from it ∴ the same verticals as those
> for the single machine answer for the double.

Below: an arc (half circle) with three arms "R" over "Count.g App.s",
"Barrel of A", "for Bar. B", "for Bar. C", with marks "Rot." [?Root] "Div"
"Mult" against the first; to the right the label (FR):

> Drums of
> Mill

and under it a ruled band diagram (FR), top to bottom:

> Restore by backing [?barrel]
> Subtraction
> Addition
> Differences
> Square root
> Division
> Multiplication ⟨[?Set off by teeth in central]⟩
> Subtraction
> Addition

Reading. **Stated:** a heading "Drums of Mill" beside a drawing of arms over
the counting apparatus and barrels A, B, C, and a band diagram naming one
band for each mill operation. **Implied, not stated:** that the band
diagram is a mill drum's surface laid out by operation, so that the drum
"indicates operations" (p 120) by bringing the band of the operation wanted
before the barrels. The first band, "Restore by backing [?barrel]", is read
two ways (§3). Nothing on the page says what moves the drum from band to
band, or that a result moves it.

### 1.8 p 129, [June 1836] — store-drum studs and the size of the drums

FR:

> June [a ruled drawing: four sloping bands "N.o 4, N.o 3, N.o 2, N.o 1"]
> one set of studs for giving off
> one — — receiving
> both are short time operations
> App. to throw out sectors of Store acting at end of [unfinished]
> Suppose each stud of Store [?surface] is one inch long
> Sup. 200 operations on each variable
> 4 there are four vars on each [?axis]
> 800 inches
> [× 7, ÷ 2, ÷ 11:] 255 inches of ~~circumference~~ diameter
> [÷ 4:] 64 [?rings] each 4 inches diam = one [?ring] 255 [?in]
> [÷ 4:] 16 = inch [?ht] of spiral
> Let Drums be 30 inches high

then the series (a + bn + cn² + … + ℓnⁱ)/(b + b′n + … + ·nⁱ⁺²), A + (A)(a+bn)/(c+dn)
+ (B)(a+bn)/(c+dn), x/1 + x⁴/4 + x⁹/9 + … (pencil).

("[?surface]": a short word after "Store", read "surface" or "drum" [?];
the first divisor line, 800 × 7 / 22 ≈ 255, is the circumference-to-diameter
step; "[?rings]" may be struck. The 64 and 16 lines are read with low
confidence.)

Reading. **Stated:** the store's studs are of two kinds, "one set of studs
for giving off / one … receiving", "both … short time operations" (the two
cases of p 120's store drums); a **sizing**: if each stud is one inch long,
200 operations on each variable and four variables on each [?axis] need
**800 inches** of stud track, a drum of about **255 inches diameter**; laid
instead as a spiral on drums of 4 inches diameter it comes to 64 turns,
"16 … inch [?height] of spiral"; then "Let Drums be 30 inches high". The
four sloping bands "N.o 1–4" at the head of the page fit **four variables'
stud tracks wound as spirals on one drum** (I).

So in June 1836, three to four weeks before the card proposal, Babbage
reckons how large the store drums must be to hold a formula of **200
operations per variable**. No conclusion about the drums is written on the
page; the arithmetic shows that the extent of a formula is bought with drum
size (I). This bears on the "extent of formulae … almost unbounded" given
for cards (history image 86) and on p 65's "much greater extent to the
drums"; it is **not** a stated reason for giving the drums up.

### 1.9 pp 130–131, 2 and 6 June 1836

p 130 (OV):

> 2 June — The machine is to be used as two separate machines of 30 figs
> each. With the two central wheels connected whenever Mill and Store
> communicate.
> As two separate machines with more than 30 figs in Product or Dividend.
> As a double machine of 60 figs
> As a double machine with more than 60 figs in Pro: or Div.
> The manner in which it is to be used is to be directed by one barrel
> which is to be set by hand.

Below, a subtraction 00305 − 00201 … 99903 [running up worked].

Reading. A **mode barrel set by hand** chooses among four uses of the
engine. It is set before the work, not by a result, and is not called a
drum. The "two central wheels" are again the store–mill transfer path.

p 131 ("6 June 1836", OV): "A = p + p′a + p″a² +"; "q+1−p"; sketches of
wheels, a disc with triangular teeth "K"; "Groove upon wheel b page 134".
No drum.

### 1.10 pp 132–139, 7–24 June 1836 — counting apparatus and conditional arms [mill]

All OV, the writing being large and clear.

p 132, "7 June 1836 Count.g App.s Mult.n":

> As the wheel a may be moved 60 divisions by the count.g rack it must have
> at least 61 divisions to prevent its being carried completely round by the
> count.g rack.
> As the gathering tooth for the wheel a is put in action by the barrel of A
> (which also directs barrels of B and C to commence Mult.n) the wheel a may
> be gathered up one or more teeth before Mult.n begins and therefore we may
> put q instead of q−1 upon it.
> Suppose the tooth g ~~is ordered to descend by barrel of A and~~ ~~has~~
> its circular motion ~~is~~ ordered by the barrel of A ~~and continued
> during the whole operation~~ let the bringing of a to zero raise a sector
> which stops the circular motion of g after its work is finished. The wheel
> a when at 0 must (see page 135)

p 135 (continuing):

> put certain conditional arms in such a position that if there is no
> stepping of the product the final cycles may be immediately called in: and
> that if there is stepping of product the final cycles may be called in at
> the end of such stepping. It must also put into gear the circular motion
> of the gathering up tooth of the wheel which has q−d upon it and the
> bringing of this wheel to zero in either direction must put certain
> conditional arms in which in conjunction with those put in by the zero of
> the wheel a call in the final cycles. That all these conditional arms will
> be in their working position whenever both the counting wheels are at zero
> is of no consequence as none but the verticals belonging to Mult.n can act
> upon them.
> N.B. As q cannot be less than 1, and as q−d−1 may be ordered to be
> gathered up by the first movem.t of q if we choose, we may substitute q−d
> for q−d−1.
> a moves in every other turn of hand.
> b moves in every turn.

p 134 ("8 June", OV): "wheel b: Mult.n {Second wheel q−d; Divi.n q+1−p First
wheel"; "q−1 for making product / q−d−1 for stepp.g product to right place";
"Div.n q+1−p, q+d−p"; "Root 29/30 −p, p+d−1"; "Reducing teeth".

p 136, "10 June Count.g App.s Division":

> The gathering up teeth of wheel b (page 134) have their circular motion
> ordered by the barrel of A there must be something (levers &c.) for each
> of these teeth to act upon so that whichever is in action calls in its
> appropriate conditional arms which order stepping up or down.
> Let the circular movement of Barrel of A in the n.th turn of hand put
> certain conditional arms before the barrel of C
> When the wheel b is at zero let certain conditional arms be before the
> barrels of B and C which upon their advancing order each of them to go to
> vertical x for unbolting stepping axes and stop.g circular motion ⟨[?barrel]⟩
> but when vertical x advances and meets the conditional arms which have
> been put in by the circular motion of barrel of A it orders barrel of C to
> advance to 11 or 11′ and barrel of C at 11 or 11′ orders barrel of B to
> move to 6 or 8
> The advance of the barrel of B while standing at vertical 6, 7, or 8 may
> order the circular

p 137:

> motion of tooth g (see page 132) to commence which is put out by a coming
> to zero as in Mult.n The wheel a at zero puts conditional arms before
> barrels of A B & C which order in the final cycles
> a moves in every other turn of hand
> b moves in every turn

(then, later, "13 Aug" on p 139, and algebra a³ − b³ …)

p 138, "10 June 1836 Count.g App.s Sq. Root": "L is the first wheel gathered
up and has 30 − P ⟨59 or 60⟩ upon it … If the power is to be stepped up
previous to Sub.n the first movement of the gathering up tooth puts
conditional arms before the barrels of C and D which order in stepping
cycles and when L is at 0 other conditional arms are put in which order
barrels of C and D to go to verticals x for unbolting stepping axes and when
at x order the further movements of C and D / When L is at 0 there are also
conditional arms before the barrel of B which order it to go to vert.l 5 and
the advance of vert.l 5 orders barrels of A to move from 4 to 5 and barrel
of E to move from 4 to 15 and barrel of F move from 1 to 2".

p 139:

> The wheel M is ordered to be gathered up by the running up of power which
> may also put conditional arms before the barrels of C and D. The complete
> gathering up of M orders conditional arms before barrels of A B E C and D.
> and F.
> 24 June. The gathering up teeth are put into circ.r motion by the barrel
> but if the wheels they act on are at zero they go round and do nothing
> because they are in a different plane from the teeth of the wheels.
> Running up may put conditional arms before barrel of C as in the notation
> of 24 June or barrel of D may direct that of C to be moved in the next
> turn.
> 13 Aug.t Take an odd or even No of decimals so that the examining tooth
> for Sq. root may be used to add 1 to q−p+d in division which it may do in
> first turn of hand in division before q is put upon the counting wheel.

Reading [mill]. In June 1836 the **mill barrels A–F** are ordered from one
vertical to another by **conditional arms** that the counting wheels (at
zero) and running up put before them: the counts (q, q−d, q+1−p, 30−P) are
gathered up turn by turn and their zero "calls in the final cycles", or
sends barrels to "vertical x", to "11 or 11′", "6 or 8", "from 4 to 15".
This is counted repetition and choice on a result **inside one operation**,
at the level of the mill barrels. **Neither a drum nor a store, nor the
choice of the next operation of a formula, is named on pp 132–139.** The
barrel of A "directs barrels of B and C to commence Mult.n" (p 132): the
start of an operation is ordered by a mill barrel, after the operation has
been indicated (by the mill drum, on p 120's account).

### 1.11 pp 140–141, 13–15 June 1836 [mill]

p 140 (OV; pencil FR): "13 June 1836"; tables of sector combinations 1–4 and
1–11 headed "Usual" and "Acc." ("accidental"); "~~Accidental includes
usual~~"; "1, 2, 3, 4, 0, 1, 2 … 13 / 1 / 14"; "Sector 1 2 3 4"; arm
sketches labelled "Reverse", "Direct", "D. R."; pencil at foot: "If it is D,
if intended order is D then by taking away arm it remains D" [?]. p 141:
"Mult Usual 9 → 10 … to 17, 12 — 18"; "Stepping Cycle 13, 14 → 18, 17;
15, 16 → 18, 17"; "from 8 to 12 Usual / 8 to 6 Acc.d"; "15 June"; arm
sketches "Step Up / Down". Barrel jumps for the "usual" and the "accidental"
case. Mill barrels; no drum.

### 1.12 pp 142–143, 17–21 June [mill]

p 142: "q+d+1 = p figs in quotient" [?]; "[?Rate] of [?dividend] stepp.g"[?];
digit workings; "21 June"; "q−p+d+1 steppings / (30−q+p−d−1) zeros"; series
"S = A + A(p+q)/(r+s) + B(2p+q)/(2r+s) + C(3p+q)/(3r+s) + …". p 143: "30 −
q + p − 1 = turns previous to bringing from Store a new tail"; "q − p + d + 1
turns to end of 1st process of division"; dials "q−p+1 / 30", "30−q+p−1",
"q−p+d+1"; "Power / saving"; and at the foot (FR):

> It seems not good to make powers by one tabulation but they sh.d be made
> as multiplications. This is only true for [?decimals]

Mill counts and timing; no drum.

### 1.13 pp 144–145, 22–23 June — verticals of barrels A–F; a numbered store sequence for printing

p 144 (FR):

> 22 June No of Verticals ~~20~~ ~~[?Sq.] Mult Div.n~~
> | | A | B | C | | D | E | F |
> | | 16 | 20 | 16 | Mult.n | 16 | 20 | 16 |
> | | 19 | 18 | 18 | Divi.n | 18 | 18 | 19 |
> | | 9 | 19 [?] | 13 | Sq. Root | 20 | 16 | |
> | | | | 1 | Add.n | 1 | | |
> | | | | 1 | Subt.n | 1 | | |
> | | 6 | 6 | 6 | Differences | 6 | 6 | 6 |
> | | 2 | 2 | 2 | for entering Diff.s | 2 | 2 | 2 |
> | | 59 [?] | 65 | 57 | | 64 | 62 | 43 |
> 23 June | 1 | 2 | 3 | 4
> ~~CT~~ | T
> 1 ~~[?]~~ | T+Δ | | e−d / d−c / c−b / b−a / a
> (pencil) Print.g Ax / Store I / II / I CT / CT …

p 145 ("22 June"): complements 10−e, 10−d …; "T, T+Δ¹, T+2Δ¹+Δ², T+3Δ¹+3Δ²+Δ³";
"′T = T + Δ¹ = Δ¹ + Δ² …"; a numbered table 1–6 with "T", "Δ¹", "T+Δ¹",
"R" (running up); and at the foot (FR):

> 1 Receive T on Store
> 2 Give off T from Store to Store and to Print.g Ax ⟨[?T × CT on]⟩
> 3 Put T ⟨in [?print.g ax.]⟩ in gear with Type circle and step up [?T]
> after having reduced type circle to zero

Reading. Three days before p 146 ("25 June 1836", difference tables; "30
June — Suggested Jacards loom as a substitute for the Drums"), the mill
barrels are counted in **verticals per operation** (about 43–65 each), with
**"Differences"** and "for entering Diff.s" now among the operations; and the
printing of a tabular value T is written as a **numbered fixed sequence of
store transfers** ("Receive T on Store", "Give off T from Store to Store and
to Print.g Ax", "Put T … in gear with Type circle"). Nothing is conditional.

---

## 2. Answers by question (drum level)

### Q1. Does any result signal (running up, sign, zero, comparison) reach a drum or choose the next operation?

| Point | S/I/NF | Source and words |
|---|---|---|
| A result signal reaching a store or mill drum | **NF** | pp 68–145 (no page names a drum together with running up, zero or sign) |
| The next operation of a formula chosen by a result | **NF** | formulae written as fixed lists: p 117 (11 May: "Rec. a & b — Mult a by b / send out ab …"), p 145 (22 June: "1 Receive T on Store / 2 Give off T …") |
| [mill] Results (zero of a counting wheel, running up) put conditional arms before **mill barrels**, which then go to other verticals, call in final cycles or stepping cycles | S | pp 132, 135–139 (7–24 June): "the bringing of this wheel to zero … must put certain conditional arms in which … call in the final cycles" (p 135); "Running up may put conditional arms before barrel of C" (p 139, 24 June) |
| [mill] The start of an operation ordered by a mill barrel | S | p 132: "the barrel of A (which also directs barrels of B and C to commence Mult.n)" |
| A mode set before the work, by hand | S | p 130 (2 June): "The manner in which it is to be used is to be directed by one barrel which is to be set by hand" |

### Q2. Any partial or counted repetition at drum level?

| Point | S/I/NF | Source and words |
|---|---|---|
| Repetition of part of a formula by a drum | **NF** | pp 68–145 |
| A counted number of repetitions of a formula by a drum | **NF** | pp 68–145 |
| [mill] Counted repetition inside an operation (count put on a wheel, gathered up, zero ends it) | S | p 84 (7 Mar); pp 132–139 (June): "we may put q instead of q−1 upon it"; "a moves in every other turn of hand / b moves in every turn" |
| [mill] Recurring cycles on mill barrels | S | p 124 (30 May): "For Mult. barrel B: 7 not recur. / 4 recurring for mult.n / 2 recur.d, 2 recur.d } for step up and down / 2 final" |
| Size of a job counted in terms or operations, for cost or drum size only | S | p 119 ("k terms of (a) would require k Div.n + 2k"); p 129 ("Sup. 200 operations on each variable") |

### Q3. How does a whole calculation stop?

| Point | S/I/NF | Source and words |
|---|---|---|
| A stop, count of values or end signal at drum level | **NF** | pp 68–145 |
| "Restore by backing [?barrel]" as the first band of the "Drums of Mill" diagram | S (words); I/uncertain (meaning) | p 128 (1 June). Either the drum's return to its start (the "backs and recommences" of Vol XIII p 141) or a mill operation (restoring a number by backing); see §3 |
| [mill] End of an operation: "the bringing of a to zero raise a sector which stops the circular motion of g after its work is finished" | S | p 132 |

### Q4. Why were the drums given up for cards? Any stated loss or limitation?

| Point | S/I/NF | Source and words |
|---|---|---|
| A stated reason for giving up the drums, in pp 122–145 | **NF** | no sentence about giving up the drums between p 120 (23 May) and p 146 (30 June) |
| A stated loss with cards | **NF** | — |
| A stated sizing of the store drums for long formulae: one-inch studs, 200 operations per variable, four variables, 800 inches of track, ~255 inches diameter, or a spiral; "Let Drums be 30 inches high" | **S** (calculation); I (that drum size limited the extent of formulae) | p 129, June 1836 (`323/25` 2550,760,2300,900 and 3550,50,1300,450) |
| The extent of the mill barrels likewise reckoned in verticals (63 per 10-inch barrel, 43 used; 43–65 by 22 June) | S [barrel level] | p 111 (28 Apr); p 144 (22 June) |
| Store and mill drums still in use in June: "Drums of Mill" with a band per operation; store studs "for giving off / … receiving" | S | p 128 (1 June); p 129 |

So the nearest the pages come to a reason is p 129's arithmetic of **extent**
(how long the stud track must be for 200 operations on each of four
variables). That matches the cards' stated gain "The extent of formulae is
almost unbounded" (history image 86) and p 65's earlier aim of "much greater
extent to the drums", but Babbage draws no conclusion on p 129, and no
limitation of **kind** (what could be ordered) is written anywhere in pp
68–145.

### Q5. What is the "one great wheel" of Vol II p 65 (16 Feb 1836)?

| Point | S/I/NF | Source and words |
|---|---|---|
| "great wheel" governing drums named again in pp 68–145 | **NF** | — |
| "central wheel(s)" in pp 68–145 are the **transfer path** between store and mill | S | p 93 (16 Mar): "transfers … from Mill to Store or from Store to Mill the two central wheels should be used together as one wheel"; p 108 (10 Apr): "step down from Mill through one central wheel to any store or other part of Mill"; p 130 (2 June): "the two central wheels connected whenever Mill and Store communicate"; p 120: store drums "only cause giving off or receiving from Central wh.l" |
| A stepping device that moves all the small drums | NF | no description of how the drums step in pp 68–145 |
| p 128's arc with three arms "R" over "Count.g App.s", "Barrel of A", "for Bar. B", "for Bar. C", beside "Drums of Mill" | S (drawing and labels); I (what it is) | p 128 — a central piece with radial arms to the mill barrels; it echoes p 65's "radial ones from a central wh.l" but is not named |

Reading. The pages do not say. Two things are found: (a) the "central
wheel(s)" of these months carry numbers between store and mill, so they are
not the drums' governor unless p 65 uses the word in another sense; (b) p
128 draws arms from a centre to the mill's barrels next to "Drums of Mill",
which is the closest thing to p 65's "radial ones from a central wh.l", but
with no text. Whether the great wheel stepped the drums (a top-level device)
or only drove them is **not decided** by pp 68–145.

---

## 3. Alternative readings kept apart

1. **The p 128 band diagram.** (a) The surface of a mill drum, one band per
   operation (S label "Drums of Mill" nearby; fits p 120 "Drums of Mill
   always indicate operations"); (b) a list of the operations the mill
   barrels serve, not a drum surface. The label stands beside the arm
   drawing, not on the diagram.
2. **"Restore by backing [?barrel]" (p 128).** (a) The drum (or barrel)
   brought back to its start by backing, as in "After all op.ns are done
   G.t Drum backs and recommences" (Vol XIII p 141): a whole-formula return;
   (b) an arithmetic operation, restoring a number by backing (e.g. after an
   over-subtraction in division), listed among the operations. (b) fits its
   place in a list of operations; (a) fits its place at the head. The last
   word is not read.
3. **p 129's arithmetic.** (a) One store drum carrying the studs of the four
   variables of one axis, 200 operations each, wound as four spirals ("N.o
   1–4"); (b) separate drums per variable. "[?surface]", "[?axis]", "[?rings]",
   "[?ht]" are uncertain readings. Either way the page reckons drum size from
   the number of operations.
4. **The "one great wheel".** As in the second survey: (a) a stepping device
   over the small drums; (b) a drive only. Now also (c) the store–mill
   central (transfer) wheel, if p 65 means that wheel: pp 93, 108, 120, 130
   use "central wheel" only in that sense. Not decided.
5. **The mill barrels and Bromley's "looping and branching".** In June 1836
   the mill barrels jump between verticals on counting-wheel zeros and on
   running up (pp 132–141). If Bromley's "super barrels" include the mill
   barrels, this is looping and branching in the sources; if they mean the
   drums only, it is not at that level. Kept apart, as in the second survey.

---

## 4. Negative findings

- pp 70–107 and 109–119: no occurrence of "drum" or "great wheel" seen (OV).
- pp 122–145: drums named only on p 128 ("Drums of Mill") and p 129 ("Let
  Drums be 30 inches high"; store studs). No page says how a drum steps,
  what tells it to move, or that it backs.
- No passage in pp 68–145 makes a running up, sign, zero or comparison act
  on a drum, or choose the next operation of a formula.
- No partial or counted repetition at drum level.
- No stop or end of a whole calculation.
- No stated reason, loss or limitation of kind for giving the drums up; the
  only related statement is p 129's sizing.
- No description of the "one great wheel".
- The word "super" does not occur.

---

## 5. Gaps

- pp 70–107 were looked at in overview only for this question; they were
  read closely before for other questions (notes cited in §1.2). Pencil
  and small writing at OV may hide a drum mention.
- pp 122–145 were read in full at OV (large ink writing) with FR on the
  pages that bear on drums; small pencil notes on pp 122, 140, 142, 144 are
  partly read.
- Uncertain words on p 128 ("[?barrel]" after "backing"; the interlined
  "[?Set off by teeth in central]") and p 129 ("[?surface]", "[?axis]",
  "[?rings]", "[?ht]") need a person's reading.
- Vol II pp 146–150 (25 June – 10 July) were read in the earlier surveys,
  not here.
- The general arrangements A/018–A/020, A/026, A/027 and the right half of
  A/035 remain unread (second survey §5); they are where a drawn drum, the
  great wheel, or the p 128 arm-and-centre arrangement could be identified.
- All readings are an AI agent's from images and have not been checked by a
  person.
