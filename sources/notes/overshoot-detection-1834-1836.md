# How could the mill know a subtraction will overshoot? Carriage warning, anticipation, running up and "carriage prevented", 1834 – early 1836

Read by a coding agent from the Science Museum Group images (CC BY-NC-SA
4.0, The Babbage Papers at the Science Museum, London), 28–29 November 2026.
**No person has checked these readings.**

> **Correction, 29 Nov 2026** (`carriage-drawings-and-chart-method-1834-1836.md`):
> anticipating carriage as an **idea** dates from October 1834 (Vol XIII
> history image 92, "Plan to make the Eng. foresee that carriage must
> happen in consequence of carr. to any number of nines"; A/004, 25 Oct
> 1834). What is of November 1836 is the anticipating wheel. And a
> comparison of divisor and dividend by feelers before subtracting is
> proposed for Nov–Dec 1834 (history image 91).


**The question.** In the chart of division without table (F/021–024,
13 Jan 1836; `docs/f-div-rules.md`, `docs/f-div-f021.md`) a subtraction
that overshoots (89 − 4900, 890 − 4900, 4000 − 4900) is done with
"Carriage prevented", and the next band adds the divisor back "without
carriage". In 4000 − 4900 the top cages give 4 − 4 = 0; the overshoot is
only in the borrow from the cage below. How could the mill know, before or
during the subtraction, that it will overshoot? What did Babbage write,
1834 – early 1836, on (1) the carriage warning, (2) anticipating carriage,
(3) what is felt in a running up, and (4) "carriage prevented", "without
carriage", "Sign changed", "complement" in division?

**Method.** Tiles only through `scripts/smg_cache.py` (`crop`); crops in
the session scratchpad, not in the repo. Regions x, y, w, h in
full-resolution pixels of the stored image. Vol II = BAB/S/1/02, image n =
`322/(956+n)` (n ≤ 43), page p on image ⌊p/2⌋+1. Vol XIII = BAB/S/1/13,
images 81–95 = `229/42`–`229/56`; its history (images 86–94) is stored
upside down and was turned 180°. Fetched this session (foreground, 70
tiles each): Vol XIII images 81, 82, 83, 88 (`229/42`, `43`, `44`, `49`);
the info.json of drawings A/004 and A/014 only. Conventions as in
`next-running-up-1836-1837.md`: (a) on the page, verbatim, with regions
and reading depth; (b) what it means; (c) hypotheses, labelled. `[?x]`
uncertain; `~~x~~` struck; `⟨x⟩` interlined; `.n` raised endings.
**Depth:** FR = full-resolution crops at scale ≥ 0.4 this session;
overview = the whole spread reduced to 0.22–0.3; FR-earlier = an earlier
note, cited, not re-read.

**Read:** Vol II pp 10–67 (every spread at overview; the passages quoted
at FR); Vol XIII images 81–83, 87, 88; F/033 (FR of the carriage group and
memoranda); F/021–024 and N/001–003 from the earlier notes.
**Not read:** the carriage drawings A/003, A/004, A/006, A/014, A/022
(catalogue titles and dates only); Vol XIII history images 89–94
(1834 – early 1835, read only at preview in `platforms-1835-1836.md`);
Sketch Book Vol I p 119.

---

## Summary

1. **Nothing found that detects an overshoot before the borrows are
   made.** In every source read, 1834 – March 1836, the overshoot is
   known by the **running up itself** — the borrow (or carry) coming out
   of the top of the number — and is repaired **afterwards** by adding
   the divisor (or "complement") back: Vol II p 15 (30 Nov 1835) "subtr.
   … untill a running up when add complement"; p 47 (31 Dec 1835)
   "Continue untill a running up occurs when add complement from other
   Ax."; p 94 (22 March 1836) "Carriage is ⟨in some cases⟩ to be
   prevented **when running up occurs**". No page says how the mill could
   know in advance, and no page describes a warning on the top wheel that
   precedes the carriage.
2. **The carriage warning** (Vol XIII 5 Oct 1835; F/033 Jan–Mar 1836): a
   wire in the ring of the figure wheel, or the "a 10" ("10s") axis,
   moved when that wheel passes its zero, "giving notice"; **two zero
   points, one for addition and one for subtraction**, chosen by a lever
   (add / neutral / sub). It is set by **each wheel during its own
   motion**. The carriage is executed **afterwards**, as a separate stage
   (Vol II p 17, 1 Dec 1835: "Add nine steps 9 … raise wires … lower wires
   … Carriage 1"; p 23, 5 Dec; p 20 "Subtraction 9 / Carriage 3"; F/033
   "Carry": Axis G turning 180°, "Wire Axis E" raised and lowered; "Reduction
   to zero is supposed to be done after a carriage is completed in all
   cases").
3. **Anticipating carriage: not before November 1836.** The history sheets
   name carriage designs of 1834–35 by their means (reversing or
   hoarding, vertical chain, inclined plane, wire, snail, circular chain,
   superposition of motion); the first "By Anticip. Wh." is November 1836
   (N/001's pencil draft; the same entries are read "By ratchet wh." in
   N/003's fair copy) and drawing A/040, "carrying with anticipation",
   designed Nov 1836. Nothing read here, of 1834 – early
   1836, detects a chain of 9s or 0s in advance.
4. **The closest page is Vol II p 50, 1 Jan 1836**: the subtraction 0 −
   235 done "with Carr." (→ 99765) and "without Car." (→ **00875**, the top
   cages still 0), then the carriages written as a line **"11110"**, one
   unit into every cage up to the top, through the zeros, and applied to
   give 99765. This is exactly the shape of 4000 − 4900 on F/024: without
   carriage the top shows nothing; the overshoot is only in the carriages
   not yet made. The page states no mechanism for reading the "11110"
   before it is executed.
5. **F/021–024**: the carriage columns (′g, T2, T3, ′g3 …) carry the same
   arrows in the overshooting bands as in the others; only the words
   change ("Carry" / "Carriage prevented", "Sign changed", "Receive
   addition of Divisor without carriage"). "Carriage prevented" is written
   both in the overshooting subtraction and in the restoring addition. No
   part moves only in, or just before, an overshooting band.
6. **Complement**: the divisor's complement is made with the table
   ("Make table and complement", p 15; "C 901" against divisor 099, p 20),
   and negative results are written in complement form (p 30, 33, 34, 50).
   "Prepare for complement" is done by "raising wires which put out gear"
   **in the tooth after the nine teeth of subtraction** (p 14).

So, as far as these sources go, the chart's "Carriage prevented" records
an outcome that the 1835–36 mill learnt only by the running up (or, on the
chart, that Babbage knew from the numbers). **No passage found answers how
the mill would know before the borrows are executed.**

---

## Findings as read

### Vol II pp 10–11 (image 6, `322/962`), "30 Nov" [1835]

**Depth:** overview 0.3; FR crops 2450,100,2376,1400 at 0.6; 150,0,2300,1700
and 2450,1400,2376,1544 at 0.55.

(a) p 10 (dated "30 Nov" top left): letters "A B C D E F / a b c d e f",
products P = Aa, P₁ = Ab + Ba, … ; sketches without words: a hub with six
curled arms and a horizontal arm to a bracket; three small elevations of an
arm against a toothed post; a horizontal pair of rods through a frame
ending at a pivoted lever hanging a weight. No word on carriage.

p 11, top right, two registers:

> Reg 1 / 1234 / 1230 / 12·00 / 1000 / 0000
>
> Reg 2 / 1234 / [−] 1 / 001233 / 1 / 001223 / 1 / 001123 / 1 / 000123 / 1 / 99

(the subtrahend 1 is written under a different place each time, moving up
one place; the last result written only as "99", at the left, the top
places). Below: "123 × 345 = 042435", the long multiplication 12·3 × 34·5,
"but we want to step up to top less one cage that is to 29−n in all case
where decimal p.t is below lowest cage"; "if mult.r has p fig. and
Multiplicand q fig. p + q =< 30".

(b) Reg 2 subtracts a 1 at each place in turn, upwards. While the 1 falls on
a place inside the number the result is ordinary; the first time it falls
above the highest digit the borrow runs through the zeros above it and the
top places become 9s ("99"): a **running up**, made **with** carriage, used
(apparently) to find how many digits the number has. Reg 1 reduces the
figures to zero one at a time from the bottom.

### Vol II pp 12–13 (image 7, `322/963`), [30 Nov – early Dec 1835]

**Depth:** overview 0.3; FR crops 2550,300,1300,2650 at 0.6 and
3150,950,1676,900 at 0.7.

(a) p 13, a column of trial subtractions, each followed by adding the 1
back:

> 00100102 / 1 / 00100101 / 1 / 00100102 / 1 / 0010009 2 / 1 / 00100102 /
> 1 / 00100002 / 1 / 00100102 / 1 / 00099102 / 1 / 00100102 / 1 /
> 00090102 / 1 / 00100102 / 1 / 00000102 / 1 / 00100102 / 1 / 99100102

then "let 10 = Mult.r ∴ p = 2 / p−1 = 1", "p = 3", "let p = 15 / p′ = 7".
Beside, over a faint pencil circle with radial strokes: "car. —" / "car +"
/ "for Mult.n"; "Table = 10 / Turns = Tab + p digit in whole ~~[?partly]~~
Mult.er + No of digits in Decimals / 10 + p + number of decimals of Engine
= 10 + p + p′"; "Other plan / Steps up p−1 times + 10 + p times + + Number
of decimals"; "one plan 2p + 9 − p′ … other plan p + 10 + p′".

(b) The same procedure as p 11's Reg 2, worked fully: subtract 1 at one
place, restore it, move up one place. Borrows **are** executed (00099102,
00090102). Only when the 1 is subtracted above the highest significant
figure do the top cages fill with 9s (99100102). The page gives no
mechanism for noticing that; the result is simply written, and the method
is subtract-then-restore, not prevent-then-restore. "car. — / car +" is a
label to a faint circular sketch: carriage for subtraction and for addition
[?], not explained.

### Vol II pp 14–15 (image 8, `322/964`), "30 Nov. 1835" — re-read at full resolution

**Depth:** FR 150,0,2300,900 at 0.65; 2500,750,2326,1550 at 0.6.

(a) p 14, top: "~~10.ts for subt.~~" (struck, beside the date); at left
"~~for subt~~ / Long Division"; then

> 9 teeth for subtr.
> 1 for raising wires which put out gear ⟨to prepare for complement⟩
> 4 for raising gather.g teeth to next cage
> 4 gathering up
> 2 for feeling on snail to put lifters ⟨in gear⟩
> 1 for raising lifters
> 21 [below the line; "22" further down, apart]

p 15: "Step up Div.nd to top this costs 30−q turns / Step up Div.or to 29th
place this costs 29−p turns but both may be done at once in the time of
stepping up the longest / Make table ⟨and complement⟩ this costs 10 turns /
Divide i.e. subtract and register this costs 30 long turns and then gives
⟨30 or⟩ 30 fig.s in quotient …"; then "In the simplest mode of dividing /
step up both to top this takes ½·30−q turns / subtr. ⟨one from other⟩ and
register ditto ditto untill a running up when add complement / sum of
digits in quotient + 2".

(b) In the "Long Division" cycle the **wires that prepare for the
complement are raised in the tooth after the nine teeth of subtraction**,
not before. No tooth for carriage is listed (a struck "10 teeth for subt."
may have been 9 + 1 [?]). Division by table makes "table and complement"
(the divisor's complement is prepared in advance, as a quantity, so that a
running up can be repaired by adding it). The "simplest mode" (no table)
subtracts "untill a running up when add complement": the overshoot is
repaired after it happens; nothing on these pages detects it beforehand.

### Vol II pp 16–17 (image 9, `322/965`), "Dec 1 1835"

**Depth:** overview 0.3; FR 2550,0,2350,1150 at 0.6; 1400,1150,1100,1250 at
0.7; 150,0,2400,400 at 0.6.

(a) p 16: "Dec 1 1835 / May not the product and dividend axes step down and
the Table axes remain permanent and may not more than 30 figures [?be]
thus had in product and Quotient". Gearing sketches ("for Mult."). A count:
"Add & Carry 12 / lock ½ / lower step. ax. 1 / Step down 4½ / raise step.
[?put] in adding 1 / 19"; "Carry from 2[?6]1 4½"; a worked addition
written with its carries on separate lines ("23546814 … 14 6804 / 14 1 /
22446804 / 11 1").

p 17, the cycle of one turn:

> Add nine steps 9  this includes ⅓ for locking centrals
> raise wires { ½ lock figure whe.s and carrying wheels / ½
> lower wires 1  3 unlock central and figure wheels
> Carriage 1  this include ⅓ for locking cent.l / ½ lock figure wheels
> Travelling platforms to neutral point 1 / ½ unlock from travelling and lock to any other
> Raise travelling platform 1
> 15  This is the cycle of one turn for all calculations in which the great
> operations are not required
> See page 23 where this is superseded

(b) On 1 December 1835 the order within a cycle is **addition (nine
steps) → wires raised and lowered → carriage (one unit)**: carriage is a
separate stage after the figure wheels have finished adding. What the
wires do is not said on this page (on p 14 the raised wires "put out gear
to prepare for complement"). Between the end of the addition and the
carriage there is time (the wires' 1½ units) in which the state of every
cage after its own addition is fixed — but the page does not say that
anything is felt in that interval.

### Vol II pp 18–19 (image 10, `322/966`), "2 Dec", "3 Dec" [1835]

**Depth:** overview 0.3; FR 2550,1200,2350,1300 at 0.6.

(a) Sketches of axes and wheels (p 18); printing by a weight wound by the
small steam engine (p 19 upper); "3 Dec / Add.n No 1 = 9 / ~~This must be
1834 No 6~~"; gearing sketches; "Two stepp. axes for Dividend and two
carriages one quot.t / Multiplicand and two carr. one per mult.r [?]".
Nothing on detecting a carriage or a running up.

### Vol II p 20 (image 11, `322/967`), "1835 Dec"

**Depth:** overview 0.3; FR 150,50,2350,1100 and 150,1100,1100,1800 at 0.6.

(a) Top: "in ~~[?Old]~~ ⟨[?C]⟩ plan Mult" [?]; "Tab — 1 2 3 4 5 6 7 8 9 C
/ 099 198 297 3~~9~~6 495 594 693 792 891 901". Then "099 ) 01012345 (
011225707" and a column of working down the left: "099 / 911 / 9 01 /
01012345 / 01012345 [last figures struck] / 099 / 0022345 … / 198 / 02545
… / 198 / 0565000 … / 495 / 07000 … / 693 / 007000 … / 693 / 007 / 0070 /
00700"; at the foot "~~99~~ 100 / 901 / 055 [?]". Middle: "New plan / For
Division":

> Stepp. Up — 9   but in this lifters are placed right
> Vert. mot. of lifter 1
> Subtraction 9
> Carriage 3
> Vert. to mean point 1
> 23

and "~~Old plan of div.~~" with a small sketch.

(b) The table of the divisor's multiples carries a **tenth entry, "C",
the complement of the divisor (1000 − 099 = 901)**, made with the table
(p 15: "Make table and complement"). The first lines "099 / 911 / 9 01"
are consistent with a trial subtraction at the top that overshoots (010 −
099 = −089, written in three places as 911 = 010 + 901) and is then
undone [?: the reading of the arithmetic, not of the figures, is the
uncertain part]; the working then continues from the restored 01012345.
In the "New plan" the order is again **subtraction (9) → carriage (3)**:
carriage after the figure wheels have subtracted.

(c) HYPOTHESIS, not adopted: a complement held ready in the table would
let an overshoot be repaired by one more addition; it is a remedy after
the event, not a detection before it.

### Vol II pp 22–23 (image 12, `322/968`), "4 Dec 1835", "5 Dec"

**Depth:** overview 0.3; FR 100,1150,2400,950 and 2500,1200,2400,1100 at
0.6.

(a) p 22, a list of axes:

> No 1  3 stepping down with 2 Car. each
> 2  2 Gathering Wheels table on 2 of the above 3
> 3  1 Stepping Down without Carr.
> 4  2 Quotient apparatus one on the 3rd Step.d of No 1 the other on No 3
> This gives four fig axes
> Add to this two fig axes one in each side group with Carriage

p 23, "5 Dec", "Ordinary cycle" (with a plan of tables and stepping axes
above):

> Add nine or less 9  this includes ⅓ of teeth for locking central wh.s
>   ½ for locking fig. and car. Wheels
>   ½ for locking figure wheels for carriage
> 4 { Raise Wires — 1  Unlock all the Wheels
>     Lower Wires — 1
>     Carry ——— 1  this includes ⅓ for locking Central wh.s
>   ⅓ lock all the wheels
> Travelling platforms to neutral point 1
> Lock or Unlock to Travell. Platforms ⅔
> Raise travelling Platforms 1
> This supersedes the Cycle in page 17

(b) Axes are of two kinds in December 1835: **with carriage and "without
Carr."** — a property of the axis, fixed in the design, not chosen per
operation. The ordinary cycle repeats p 17's order: add (9) → lock the
figure wheels "for carriage" → raise and lower wires → carry (1). Again
the wires' purpose is not stated; they come between the addition and the
carriage.

### Vol II pp 24–34 (images 13–18, `322/969`–`974`), 5–16 Dec 1835

**Depth:** overview 0.25 of all six spreads; FR crops of p 30
(100,50,2300,1200 at 0.6), p 33 (3300,100,1500,2100 at 0.55) and p 34
(600,50,1900,1000 at 0.6).

(a) p 24 ("5 Dec 1835", "Cycle for compound multiplication having made
table"): the cycle includes "Carry (see page 23)" after "Give off from
Table to Product". pp 25–29: gearing algebra and square roots (no
carriage). p 30 ("7 Dec 1835"): four numbers written vertically, one figure
under another: 999999999 / 99999764 [?] / 00000235 / 99999765 [the last
figure corrected] — the nines' complement and the tens' complement of
235 [?]. p 31 (10–11 Dec): drawings of levers, a toothed sector and arms,
no words beyond "Δ⁴ + Δ³ − Δ² − Δ′". p 33 (15 Dec): division working
written with its overshoots as 9s: "0·02000 / 1001 / 9990", "·2000 / 10·01
/ 999". p 34: "1453 / 8546 / 8547" (nines' and tens' complements of 1453);
"9657 / 9999 / 9656" (adding 9999 = subtracting 1, the carry out of the
top dropped).

(b) In December 1835 Babbage is writing negative results and subtraction
in **complement form** (a result that has gone below zero shows as a run
of 9s at the top). No page here says how the machine notices it.

### Vol II pp 36–45 (images 19–23, `322/975`–`979`), 17–24 Dec 1835

**Depth:** overview 0.25; FR of p 39 top (2500,50,2400,1000 at 0.6).

(a) p 36 (17 Dec, division; read in the earlier note): at the foot "Give
off direct before / Receive do before / Receive do after / Reduce to zero".
p 37: division working, a toothed sector on an arm, gearing. p 38: drawings.
p 39: "Platform lifting pin.s to tab. axes and returning them up untill
after carriage"; "1 add to all 9 and carry / 2 do 8 do / 3 do 7 do / 4 do
6 do" (making the table); "Product is on No 1"; "1 — Driven is direct /
2 — Driven is reverse". pp 40–45 (21–24 Dec): sketches; "For Mult.n on No
of Mill … Lock — centre pinion — carr. pin.s — on platform No 1 … Product
is now on A2 but a cage higher".

(b) Carriage is a stage that platforms wait for ("untill after
carriage"); subtraction is the same train "reversed". Nothing on feeling a
carriage before it happens, or on preventing one.

### Vol II p 50 (image 26, `322/982`), "1 Jan 1836": "with Carr." and "without Car." — the key page

**Depth:** overview 0.22; FR 100,50,2500,1250 at 0.6; the "without Car."
column 1300,250,700,600 at 1.0.

(a) Top left, "1 Jan 1836" ("6" written over "5"):

> with Carr.
> 00235
> 99765

(the two joined by a curved stroke; at the left "0000 / 8175)" and below
"00002935"). Top centre:

> without Car.
> 00235
> 00875
> 11110
> ———
> 99765
> 00235

Below at left: "00008174 / 00008175 ——— Rem. / 99999999 / 00002935 ———
/ 99997064  without / 10002934 [?]" (the last line not understood). The
rest of the page: a division 800 ÷ 52 and series for tan nx (not
carriage).

(b) This is the subtraction 0 − 235 in five cages, done two ways, twelve
days before the division chart F/021–024 (13 Jan 1836):

- **with carriage**: 00000 − 00235 = 99765, the borrows passed upward as
  they arise; the result is the tens' complement, with 9s in the top two
  cages.
- **without carriage**: each figure wheel subtracts on its own, 0−0, 0−0,
  0−2, 0−3, 0−5, giving **00875** — the top two cages show **0**, nothing
  of the overshoot. The line "11110" is then the carriage to be made:
  one unit into every cage from the second to the fifth, *including the
  two cages above the figures, through which the borrow runs as a chain
  of zeros*. Subtracting it figure by figure (0−1, 0−1, 8−1, 7−1, 5−0)
  gives 99765, the same as with carriage. "00235" under it is the
  complement taken back (99765 ↔ 00235).

So on 1 January 1836 Babbage had written out exactly the situation of
4000 − 4900 in F/021–024: a subtraction without carriage that leaves the
top cages at 0, with the overshoot present **only in the carriages not
yet made** — and the carriage line includes the top cage (the leading 1
of 11110), i.e. the borrow reaches the top only after it has run through
the zeros. The page does **not** say how the machine would know, from the
00875 state, that the hoarded carriages would run out of the top; it does
not mention a warning, a lever, a wire or a feeler.

(c) HYPOTHESIS, labelled, not stated on the page: if carriages are held
("hoarded") after a figure-by-figure subtraction, as p 50 writes them,
then whether the carriage will run out of the top is decided by the
hoarded borrows and the chain of 0s above them (here 00 above 875) —
exactly what an anticipating carriage would have to detect. Nothing in
Vol II pp 1–67 describes such detection.

### Vol II pp 46–67 (images 24–34, `322/980`–`990`), 31 Dec 1835 – 9 Feb 1836

**Depth:** overview 0.22 of every spread; FR of p 50 (above), of the
inserted leaf (image 32, `322/988`, 1500,300,2100,2000 at 0.5;
2100,1300,1000,500 at 1.0) and of p 60 (image 33, `322/989`,
200,0,2300,900 and 200,750,2300,1300 at 0.6). pp 46–47 read in the
earlier note (FR-earlier).

(a)
- pp 46–47 (31 Dec 1835), FR-earlier: division without table "Subtract and
  register in Quot.t Ax. / Continue untill a running up occurs when / add
  complement from other Ax."
- pp 48–49, 51–57: series, π, roots of equations, floats; no carriage.
- p 50: above.
- pp 58–59: combinations of letters, a table "A = 3−1 … 30 … 16",
  gearing; an inserted leaf (image 31–32) with a pentagon calculation on
  one side and, on the other, drawings of **a vertical column of linked
  cranked arms, each engaging the next**, two versions, dated "22 March
  1836" and inscribed "Carr.y app.s [?] Cambridge 29 Jan 1836". No text
  says what the arms feel or when.
- p 60, "5 Feb": "To change Carr. from Add.n to Subt.n and reverse" with a
  sketch of an axis with arms; "6 Feb": the drums of the small barrel, a
  wheel with a wanting tooth that "will carry A B only up to the wanting
  tooth", "The Barrel and Drum may be reduced to zero after each turn by a
  zero app.s".
- pp 61–67 (8–9 Feb 1836): drawings of chains of links, sectors, cams;
  "[?] Give off = Short turn / Receive = Short [?] / Do as part of [?] =
  Long turn" (p 63, not read at FR).

(b) Carriage is reversible between addition and subtraction (5 Feb). The
inserted leaf shows a chained carriage apparatus (vertical chain of arms)
dated 29 January and 22 March 1836. **No page in Vol II pp 1–67 speaks of
a warning, of anticipating a carriage, or of knowing beforehand that a
subtraction will run up.** Every division method on these pages detects
the overshoot by the running up itself and repairs it afterwards ("add
complement").

### Vol XIII (BAB/S/1/13) history, image 87 (`229/48`) and image 88 (`229/49`)

**Depth:** image 87 whole at 0.3 (turned 180°), FR crops of the turned
image 50,1950,2450,950 at 0.6; 2500,1550,2469,500 at 0.6; 2500,2000,2469,350
at 0.7. Image 88 fetched this session (70 tiles) and read whole at 0.3
(turned 180°).

(a) Image 88 is the history for 30 March – May 1835 (tables of multiples,
13 April selection of the multiple, 14 April square root, 20 April "applied
tables of Multiples to division", May the system of racks); no carriage
entry. Image 87, left page (May – Oct 1835), the lines on carriage:

> 23 [June] Adjustible snail for feeling in division
> 3 July Superposition of Motion applied to carriage in racks or another
> [?circular] ⟨having store either side connected by racks⟩ [?]

(the interlined words are cramped and only partly read). Right page
(Nov 1835 – March 1836):

> 29 Jan. [1836] Carrying by wires with clearance between ends

and nothing else on carriage between 6 Nov 1835 and 9 March 1836 (the
list is given in full in `platforms-1835-1836.md` §2.4).

(b) The history records carriage designs by their means (racks,
superposition of motion, wires with clearance), not by what they detect.
"Carrying by wires with clearance between ends" (29 Jan 1836) is the
same date as the inserted Vol II leaf "Carr.y app.s Cambridge 29 Jan
1836" with its column of linked arms (above). Neither says anything about
detecting a carriage before it is made.

### Vol XIII image 82 (`229/43`), 5–7 Oct 1835: the warning in subtraction

**Depth:** fetched this session (70 tiles); whole at 0.3; FR 100,0,2000,1500
at 0.6.

(a) Left page, "5 Oct" ("1835" at the head): a figure wheel drawn as a
circle with the figures 8, 9, 0, 1, 2 written round part of its rim
(several struck and rewritten, arrows in both directions near 9 and 0, an
inked-over blot at the 9/8 position); a projection on the rim and, below
the wheel, a lever pivoted at a centre with a triangular piece under the
wheel. Beside: a vertical rod with collars. Under the drawing:

> 1st [?Short] wire in ring of fig. wh.l
> 2 Two different zero points one for add.n one for sub.n
> 3 Thus lever moves vert.y  ⊐ for add.n / for neutral / ⊐ for sub.n

(The first word was read "Snail" in `platforms-1835-1836.md`; at full
resolution it looks more like "Short"; doubtful.) "6 Oct": three axes with
collars, "to make one platform move axes to various ht.s in same time"; a
pencil lever-and-wheel sketch. Right page, "7 Oct": a column of arms on a
vertical rod, toothed racks, a curved arm, a ring with teeth — no words.

(b) This is the **carriage warning** as it stood in October 1835: a wire
(or a piece) carried in the ring of the figure wheel acts at the wheel's
zero point; there are **two different zero points, one for addition
(passing 9 → 0) and one for subtraction (passing 0 → 9)**, and a lever
moved vertically to three positions (addition / neutral / subtraction)
selects which one acts. What it detects is **one wheel passing its own
zero, during its own motion**. Nothing on the page detects the passage of
a borrow that has not yet been made, or a chain of 0s.

### Vol XIII images 81 and 83 (`229/42`, `229/44`), 29 Sept – 24 Oct 1835

**Depth:** fetched this session (70 tiles each); whole at 0.3; FR of
image 81's timing diagram (1550,450,800,900 at 0.9).

(a) Image 81 ("29 Sept", "2 Oct"): sketches of plates, slotted links,
collars on rods, a large pivoted arm; and a small timing diagram:

> W   a.v   c
> 10  [W ↑, a ↑]
> 11  [W ↓]   [c: a bar from 11 to 12]
> 12
> 13  [a ↓]

(rows numbered 10–13, arrows up and down under W and a, a vertical bar
under c). Image 83 ("9, 10 Oct", "13 Oct", "24 Oct"): a cam and slotted
rods, a pawl-like arm, a row of small rollers numbered 7 … 6 joined as a
chain, rollers marked 1–4; "24 Oct The incompatible cases may be completely
excluded by long teeth below the barrels"; a long multiplication.

(b) 2 and 13 October 1835 are the dates of Carriage No 7 and No 8 ("Vert.
chain by wire", drawings 13 and 14; N/002 Oct 1835; A/014 is dated 13 Oct
1835). The pages are the sketches of that period, with almost no words.
If W is "wires" and c "carriage" (not stated), the timing diagram repeats
the order of Vol II p 17 two months earlier: wires raised and lowered,
then carriage. No word about detecting a borrow in advance.

### F/033 "Notation of Carriage", 25 Jan 1836 (additions 23–26 March 1836), image 316

**Depth:** whole at 0.18; FR of the Carry group and its memorandum
(1400,3000,1100,3000 at 0.4), of the two "If fig wheel stands at …"
memoranda (4400,4300,1098,1000 at 0.55) and of the foot (0,6000,5498,959
at 0.45). Column heads and arrows as in `F021-F033-inputs.md` §5 and
`F021-F033-arrows.md` §4 (FR-earlier).

(a) The upper table (25 Jan 1836) has groups "Reduce to Zero preparatory to
Add.n / Sub.n", "Rec. figs thro' upper / lower Cen.", "Rec. fig or Add not
thro' Cent.", "Suff. Sub thro' Up / Low Cent.l", "Suff. Sub.n not thro'
Cent.l", "Change fig. from Add.d to Sub.n", with an "a" axis and an **"a 10"
axis** in several groups. The lower table has the group **"Carry": "Axis
G" Ver, Cir (written in it "28½°", "180°", "Carry" twice) and "Wire Axis
E" Ver** (an up and a down arrow near the head, and again an up and a down
arrow at rows 12–13). Memoranda, read here at FR:

> 26 March The 10s axis need not be neutral while red.g to zero as it is
> not moved far enough to give notice
>
> Mem.m 26 March 1836. The 10s axis must be neutral while changing fig.
> wh. of carriage
>
> [Change fig wheel from Add.n to Sub.n:] If fig wheel stands at 0 a 10
> must be moved before cir. motion of a if at 9 after
>
> [Change fig wheel from Sub.n to Addition:] If fig wh. stands at 9 a 10
> must be moved before cir. mo. of a if at 0 after
>
> NB The bosses on G must have double sets of arms
>
> N.B. Reduction to zero is supposed to be done after a carriage is
> completed in all cases.
>
> Commencement of Cycles altered 23 March 1836

(b) By January–March 1836 the warning is an **"a 10" axis ("the 10s
axis")** beside each figure axis "a", which is **moved when the figure
wheel passes its zero and so "gives notice"**; the zero is different for
addition and subtraction (hence "change fig. wheel from Add.n to Sub.n",
with the 10s axis moved before or after depending on whether the wheel
stands at 0 or 9 — the same idea as Vol XIII 5 Oct 1835, "two different
zero points"). The carriage itself is a separate operation: **Axis G
turns (180°) and a "Wire Axis E" is raised and lowered**; reduction to
zero waits until "a carriage is completed". The notice is given by each
wheel **during its own addition or subtraction**; the borrow is made
afterwards by G and the wires. The sheet has no column for detecting the
running up of the whole number, or for preventing carriage.

### F/021–024, Division without table, 13 Jan 1836: the carriage columns band by band

**Depth:** FR-earlier (`F021-F033-arrows.md` §1, `docs/f-div-f021.md`); not
re-read this session.

(a) In the carriage columns (Carriage b, ′g, ′g1, O2, T2, Carriage ′b, ′g2,
′g3, O3, T3) the arrows are the **same in every band**: ′g a short up
arrow 1.1 (returns rows 15–1/3), T2 and T3 short up arrows .45, ′g1, O2,
′g2, O3 nothing; ′g3 .6 in the bands where the other cage set gives off.
What changes between bands is **words** only:

| Sheet, band | Operation | In the carriage columns |
|---|---|---|
| F/021 1, 2 | subtract, fits | "Suffer Subtraction"; Carriage b "Carry" (short down arrow); Carriage ′b "Zeros" |
| F/021 3 | 89 − 4900, overshoots | "Suffer Subtraction"; Carriage b "Carriage prevented"; "Sign changed" across ′p′p–′g2 |
| F/022 1 | add the divisor back | "Receive addition of Divisor without carriage"; Carriage b "Carriage prevented" |
| F/022 3 | 890 − 4900, overshoots | "Suffer Subtraction", "Sign changed" (′p′p); Carriage ′b "Carriage prevented" |
| F/023 1 | add back | "Receive addition of Divisor without carriage"; Carriage ′b "Carriage prevented" |
| F/023 2, 3 | subtract, fits | Carriage b "Carry" |
| F/024 1 | 4000 − 4900, overshoots | Carriage b "Carriage prevented"; "Suffer Subtraction", "Sign changed" in ′P |
| F/024 2 | add back | Carriage b "Carriage prevented" |

(b) **No column moves only in the overshooting bands, or in the band
before one.** "Carriage prevented" is written both in the overshooting
subtraction and in the restoring addition; "Carry" stands where the
subtraction fits; the T2/T3 and ′g arrows are drawn in every band alike.
The chart records the outcome (which bands overshoot) as words; it shows
no motion that would discover it. The square-root sheets F/026–029 (15 Jan
1836) do the same, with "Sign changed from + to −" in the overshooting
band and "from − to +" in the returning band, and "Carriage prevented" in
D-Carriage c (FR-earlier).

### Vol II pp 84–95, March 1836: running up and "Carriage … prevented" (FR-earlier)

From `counting-running-up-1836.md` and `next-running-up-1836-1837.md` §1,
not re-read:

> [p 91, 12 March] +p Carr Sub.n / −q runs up … −d Carr Sub.n runs up /
> Change Car from − to +
>
> [p 94, 22 March] If in 5 q−p runs up A will be moved and cycle Neg. be
> put in gear … Carriage is ⟨in some cases⟩ to be prevented when running
> up occurs and the ⟨lowest⟩ wheel put back to 0

Here the running up is the carriage **out of the top** of an axis; it is
felt as the movement of A (a lever on a "running up axis") **when it
happens**, and carriage is prevented **"when running up occurs"** — i.e.
after the event, not in anticipation.

### History sheets BAB/N/001–003 and the carriage drawings of 1834–1835

**Depth:** FR-earlier (`N001.md`–`N003.md`); catalogue records fetched this
session (dates, titles); the drawings themselves **not read** (each is
about 370–390 tiles; not fetched).

(a) Carriage entries, with the drawing numbers the sheets give ("Figures at
the end of each column denote the number of the drawing", N/001 draft):

| Date | Entry | Drawing | Catalogue (title, date) |
|---|---|---|---|
| Oct 1834 | "No 1 By reverg [reversing] or hoard[ing]" | 3 | A/003 "Sketch of a plan for reserving [sic] the carriages", 1834 |
| Oct 1834 | "No 2 By vert. chain with Inclin. plane"; "No 3 Vert. chain with Do."; "No 4 Vert. ch. by wire" | 4 | A/004 "… Figure C Carriage No 4", 25 Oct 1834 |
| Nov 1834 | "No 5 Vert. ch. by wire"; "No 6 Vert. ch. by wire" | 3; 7 [?] | A/006 "Addition No. 4. Carriage No 6", 27 Nov 1834 |
| Dec 1834 | "Plan of separating Carr.e from fig. whs. was certainly imagined before Feb. 1835 …" | — | — |
| Jan 1835 | "Carr. by Snail whs." (Groupings) | 9 | — |
| June 1835 | "First idea of circ.r chain" (N/003) | — | — |
| July 1835 | N/002: "Carr. by circular ?"; Vol XIII history: "3 July Superposition of Motion applied to carriage …" (N/003 puts "Superposition of Motion applied to Carr.e Sk. B. Vol 1 p 119" in July 1836) | — | A/022 "Carriage 9. Gearing … of Sketch No. 8", 31 July 1835 |
| Oct 1835 | "No 7 Vert. chain by wire 2"; "No 8 Vert. chain by wire 13" | 13, 14 | A/014 "Carriage No. 8 … Method of carrying", 13 Oct 1835 |
| Oct–Dec 1836 | "No 10–16" circular chain, vert. chain wire; Nov 1836 "By Anticip. Wh." / A/040 "carrying with anticipation" | 37–41 | after the period asked about |

(b) Every carriage design named for 1834 – early 1836 is a **means of
transmitting** the carry (reversing or hoarding, vertical chain, inclined
plane, wire, snail, circular chain, superposition of motion). **None is
called anticipating before November 1836** (N/001 draft: "No 6 By
Anticip. Wh.", "No 7 By Anticip. Wh.", Nov 1836 — read "By ratchet wh." in
N/003's fair copy; A/040 "adding and carrying with
anticipation", designed Nov 1836). The history sheets' carriage entries
cite no notebook page in 1834–35 except "Sk. B. Vol 1 p 119"
(superposition of motion, July 1836 in N/003; not read). What the
drawings A/003, A/004, A/006, A/014, A/022 show about a warning was not
read: **a gap**.

(c) HYPOTHESIS, labelled: "No 1 By reversing or hoarding" (Oct 1834) and
p 50's written-out "11110" both hold carriages back after the figures
have been added or subtracted. A hoarded carriage is in principle
inspectable before it is executed; no page read here says Babbage
inspected it to foresee a running up.

---

## Table

| Date | Source | Mechanism (as written) | What it detects | When | Could it tell that 4000 − 4900 overshoots before carriage? |
|---|---|---|---|---|---|
| Oct 1834 | N/001 (Carriage No 1), A/003 | "By reversing or hoarding" | — (transmission of carries; drawing not read) | — | Not stated. Hoarded carries could in principle be inspected (hypothesis only) |
| Oct 1834 – Oct 1835 | N/001–002, A/004, A/006, A/014 | Vertical chain (inclined plane; by wire), Carriage Nos 2–8 | — (transmission; drawings not read) | — | Not stated |
| 5 Oct 1835 | Vol XIII image 82 | "[?Short] wire in ring of fig. wh.l"; "Two different zero points one for add.n one for sub.n"; lever add / neutral / sub | One figure wheel passing its own zero (9→0 in addition, 0→9 in subtraction) | During that wheel's own addition/subtraction | No: in 4000 − 4900 the top wheels (4 − 4) do not pass zero; only the borrow from below would make them |
| 30 Nov 1835 | Vol II p 14 | "1 [tooth] for raising wires which put out gear to prepare for complement", after "9 teeth for subtr." | Not said | After the subtraction | No (after the event) |
| 30 Nov 1835 | Vol II p 15 | "subtr. … untill a running up when add complement" | Running up (result through zero) | When it happens | No: detection is the running up itself; repaired afterwards |
| 30 Nov – early Dec 1835 | Vol II pp 11, 13 | Trial subtraction of 1 at successive places, with carriage, restored each time; top becomes "99" | The number of digits, by the running up | After carriage | No (uses full carriage, then restores) |
| 1–5 Dec 1835 | Vol II pp 17, 23 | "Add nine steps 9 … raise wires … lower wires … Carriage 1" | Not said (wires between addition and carriage) | Carriage after the addition | Not stated |
| Dec 1835 | Vol II p 20 | Table with "C 901" (complement); "Subtraction 9 / Carriage 3" | — | Carriage after subtraction | No |
| 31 Dec 1835 | Vol II p 47 | "Continue untill a running up occurs when add complement from other Ax." | Running up | When it happens | No |
| 1 Jan 1836 | Vol II p 50 | Subtraction "with Carr." vs "without Car."; carriages written "11110" and applied afterwards | The carriages (borrows) still to be made, including into the top cage | Written after the figure-by-figure subtraction | Shows the situation (top cages 0, overshoot only in the pending carriages) but **no mechanism** to read it |
| 13 Jan 1836 | F/021–024 | "Carriage prevented"; "Receive addition of Divisor without carriage"; "Sign changed" | — (words only; same arrows as other bands) | — | No: the chart states the outcome; no part moves differently |
| 25 Jan – 26 Mar 1836 | F/033 | "a 10" / "10s axis" moved at the zero, "give notice"; Carry: Axis G (180°), "Wire Axis E" | One wheel passing its zero ("notice") | Notice during the wheel's motion; carriage afterwards; "reduction to zero … after a carriage is completed" | No, for the same reason as 5 Oct 1835 |
| 29 Jan 1836 | Vol XIII history; Vol II inserted leaf | "Carrying by wires with clearance between ends"; column of linked arms, "Carr.y app.s [?] Cambridge 29 Jan 1836" | — (transmission) | — | Not stated |
| 12–22 Mar 1836 | Vol II pp 91, 94 (FR-earlier) | "Carr Sub.n runs up"; "If in 5 q−p runs up A will be moved"; "Carriage is ⟨in some cases⟩ to be prevented when running up occurs" | Running up out of the top of an axis, moving lever A | When it occurs | No: prevention follows the running up |
| Nov 1836 (after the period) | N/001 draft ("By Anticip. Wh.", read "By ratchet wh." in N/003), A/040 | "By Anticip. Wh."; "adding and carrying with anticipation" | (Anticipation of carries; not read) | — | Outside 1834 – early 1836; not read |
