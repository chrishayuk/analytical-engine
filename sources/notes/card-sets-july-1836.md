# Card sets passing different numbers of times, 30–31 July 1836 (Vol II pp 170–191; BAB/F/064x, F/065x, F/067x)

Read by a coding agent from the Science Museum Group images, 29 November 2026.
**These are an AI agent's readings. No person has checked them.** Every
quotation is provisional until a person has compared it with the image.

The goal is to establish the semantics of the card arrangement of 30–31 July
1836: several sets of cards that pass different numbers of times. The
semantics should be clear enough to build an executable dated configuration
beside `1836-03`, `1837-12` and `1838-05` (`src/sketch.rs`,
`docs/expressiveness.md`, `docs/semantics.md`). Section 1 gives the
readings. Section 2 answers questions (a)–(g). Section 3 gives the candidate
semantics, kept apart from the readings.

Conventions are those of `super-barrels-3-1836.md`: diplomatic
transcription; Babbage's spelling kept; `[?word]` doubtful; `~~struck~~`;
`⟨interlined⟩`; `.n`, `.t` for raised endings. Regions are x, y, w, h in
stored pixels of the zoom image. **S** = stated; **I** = implied; **NF** =
not found. **FR** = read from a full-resolution crop (scale given); **OV** =
overview at 1/4 (ink legible, pencil and small figures often not);
**prev** = 1536 px preview already in `sources/downloads/smg/S/sk/`, not
re-fetched.

**The main new finding.** The sheet that p 178 cites as "No 5 Not.n 31 July"
is found. It is the right-hand notation on the opened sheet of **BAB/F/064x**
(`217/461`). Its corner reads "31 July 1836 / To page 178 / No 5". It is
the job for which the arrangement was designed. It is the coefficients of
a recurring series: B = Aa, C = Ba + Ab, D = Ca + Bb + Ac, … (F/067x, Aug
1836). One set of 9 cards passes once for B, twice for C, three times for
D, and four times for E. The notation shows each pass, card by card.

---

## 0. Images

Images were fetched only through `scripts/smg_cache.py` `crop()` (Python
import), at the default delay, with no `fill`. Each image was put together
once with `crop(path, 0, 0, W, H)` into the session scratchpad. All
viewing crops were then cut locally from that copy. New to the cache:
`323/49`–`323/54`, `323/56`, `217/460`, `217/461`, `217/465`, `217/475`.

| Image | Zoom path | What | Depth, regions (x,y,w,h @ scale) |
|---|---|---|---|
| Vol II image 94, pp 178–179 | `323/50/Scribbling_Book_Volume_II__1835_November_1837_February.ptif` (4831 × 2908) | 30 July – 1 Aug 1836 | FR: 250,1880,2200,520 @0.7; 250,2350,2200,560 @0.7; 400,2280,2100,260 @0.75; 1900,2120,600,200 @1.3; 250,2700,2200,208 (enhanced); 2700,60,2100,560 @0.72; 2550,40,1550,380 (enhanced); 2550,560,2250,500 @0.7; 2550,1000,2250,480 @0.7; 3500,960,1300,250 @1.2; 2600,1150,900,180 @1.4; 2550,950,700,260 @1.2; 2560,60,800,1100 @0.5; 2560,1300,2270,600 @0.45 |
| BAB/F/064x cover | `217/460/Babbage_Papers__Product_of_two_Polynomials_1836_Jul_31.ptif` (5019 × 6399) | "31 July", "64x" | OV |
| BAB/F/064x opened | `217/461/Babbage_Papers__Product_of_two_Polynomials_1836_Jul_31.ptif` (7863 × 6392) | No 4 (30 July), left; **No 5 (31 July 1836, "To page 178")**, right | OV whole; FR: 6900,0,963,380 @1.0; 3900,0,3000,400 @0.5; 0,0,3900,400 @0.5; 3950,250,2000,820 and 5900,250,1963,820 @0.75 (group 1); 3950,1000,2000,1360 and 5900,1000,1963,1360 @0.6 (group 2); 3950,2330,2000,2020 and 5900,2330,1963,2020 @0.5 (group 3); 3950,4300,2000,2092 and 5900,4300,1963,2092 @0.5 (group 4); 3880,300,570,6092 @0.25 (marked column); 0,2330,3950,2020 @0.3 (No 4, group 3) |
| BAB/F/065x opened | `217/465/Babbage_Papers__Product_of_two_Polynomials_1836_Jul_30.ptif` (7863 × 6392) | No 3, left; a draft of "30 July", right | OV; FR 0,0,1200,400 @0.6; 3000,3900,1000,1600 @0.5 |
| BAB/F/067x opened | `217/475/Babbage_Papers__Product_of_two_Polynomials_1836_Aug.ptif` (7994 × 6525) | the formulae B = Aa … | OV; FR 100,550,3700,1250 @0.4 |
| Vol II image 93, pp 176–177 | `323/49/…` (4817 × 2905) | 27–28 July | FR 300,850,2150,850 @0.6; 2550,60,2250,360 @0.6 |
| Vol II images 96–98, pp 182–187 | `323/52`, `323/53`, `323/54` | 2–6 Aug | OV |
| Vol II image 100, pp 190–191 | `323/56/…` (4867 × 2917) | after 11 Aug | OV; FR 2550,60,2250,1150 @0.6; 2550,1150,2250,1700 @0.5 |
| Vol II images 90–92, 95, 99, pp 170–175, 180–181, 188–189 | `323/46`–`48`, `323/51`, `323/55` | 22 July – 11 Aug | prev (`v2_000000NN_large.jpg`); `323/51` was also fetched, OV |

Vol II image n is `323/(n−44)` for n ≥ 44 (`counting-running-up-1836.md`).

---

## 1. Readings

### 1.1 Vol II p 178 (image 94, `323/50`), 31 July 1836 — FR

The top half of the page, headed "30 July", is complement arithmetic
(`sketchbooks-control.md` §2). Below a ruled line:

> 31 July 36
> In backing cards for Dev.n of series the first card or rather the plate
> with holes which pushes the card must have a lever behind it which at
> each backing advances laterally one hole whenever the first card acts
> this lever must advance with it thus (see No 5 Not.n / 31 July) making it
> [?be] alternately received on each variable in the
> first appropriated to the great letters
> The same effect might be had by throwing two cards at certain
> variable intervals but the first seems ⟨best⟩.
> ⟨Two sets of cards one before the other with
> different times of movement would do the
> same thing⟩

Notes on the reading:

- "31 July)" is written at the left margin, at the start of the line after
  "No 5 Not.n" (1900,2120,600,200 @1.3).
- "[?be]" is a word written over another. "first appropriated to the great
  letters" is fainter, and its first word is doubtful ("first" or "fixst").
- The last sentence is smaller and written on a slant in the space at the
  foot. It is an addition. Nothing further is written below it (enhanced
  crop of the foot).
- The sketch at the left is a ladder-like strip (a chain of cards) curving
  round a guide, with an arrow, ending in a spiral.

### 1.2 Vol II p 179 (image 94), 31 July 1836 — FR

> are set to have 9 cards.
> The 1st time No 3 passes a card of the 2nd set is to
> act and then pass to a blank this will give the
> zero marked at 3 in the Not.n for each of
> the Calc.ns
> The first set passes ~~[?]~~ once and backs —
> It then passes twice
> [ditto line] thrice times
> four
> The 3rd set of cards acts at ⟨the⟩ 2nd 3rd &c. passages of the
> groups of the 1st and puts on the 0/B in 12 & 15 the 0/B in 21 & 24.
> It does not recede —
> Or conditional arms may be interposed between the
> wires and their work and these may be governed
> by studs on a revolving barrel

Notes on the reading:

- **"are set to have 9 cards."** begins the page, and its subject is not on
  the page. The enhanced crop (2550,40,1550,380) shows nothing before
  "are". The foot of p 178 ends with "same thing". So the subject is lost,
  or it is understood from p 178: the sets of cards. The 9 fits No 5,
  where each pass of the first set is 9 cards (§1.3).
- "once" is written over an illegible word. A long horizontal line before
  "thrice" stands for "It then passes".
- "groups of the" is written in the left margin, at the start of the next
  line, before "the 1st". The order of the words is therefore uncertain:
  "passages of the groups of the 1st", or "passages of the 1st".
- **"the 0/B"**: each of the two is a small letter-like sign above a
  triple bar, over a "B" (3500,960,1300,250 @1.2). The upper sign is most
  like "0" in both. The earlier reading "c/B … d/B"
  (`sketchbooks-control.md`) is possible but less likely. Read against No
  5 (§1.3), "0 over B" is how the notation writes one column: a 0 at one
  card, then a great letter received at a later card. That is just what
  rows 12 & 15 and 21 & 24 hold. The second sign may differ from the
  first ([?]).
- **"recede"** is written over another word, perhaps "reacts" or "recedes"
  (2600,1150,900,180 @1.4). "It does not recede" is the most likely
  reading.
- The sketch at top left is a chain of cards bent round a prism (a square
  with dotted holes), with a bundle of horizontal wires pressing on it from
  the left.
- After a ruled line, headed "1 Aug.t": "p q", "b + (p₁ − q₁) x",
  "Store p − q, p₁ − q₁, x", "Mill", and complement sums. This is not about
  cards.

### 1.3 BAB/F/064x, opened sheet (`217/461`): notations No 4 (30 July) and No 5 (31 July 1836) — FR

The sheet is ruled in columns, with two notations side by side. The cover
(`217/460`) reads "31 July" and "64x". The catalogue (BAB/F/064, record
110000580) calls it "Product of two polynomials, dated 31 July 1836,
originally numbered 64x".

**The header of the right half** (6900,0,963,380): "31 July 1836", "To page
178", and "No 5" at the far right. **This is the "No 5 Not.n 31 July" of p
178.** Above the first five columns of the right half is a horizontal bar
carrying five holes, "▮0 0 0 0 0", with a shaded block at the first hole
(3900,0,3000,400 @0.5). It looks like a drawing of the plate and its lever.
The columns of the right half, from left to right, are:

1. a narrow unlabelled column, with vertical strokes "|";
2. five columns under the five holes (called G1–G5 below);
3. "Comp" (call it Comp1);
4. "a", "b", "c", "d", "e" (the small letters);
5. two blank columns;
6. "C.A";
7. an unlabelled column;
8. "Comp" (Comp2);
9. a blank column;
10. "Mult", for the mill;
11. the row numbers.

**The groups.** Ruled lines divide the rows into groups. The groups are
numbered 1–9, 1–18 and 1–27, and then 1–24, where the paper ends. Each
group is one "Calc.n", the computing of one coefficient. **Group k is the
same 9-card pattern written out k times.** The fourth group is cut off by
the foot of the sheet, not by design: its rows reach only 24, and by the
pattern it would need 36.

**One pass of 9 cards (card r of the pass), as the notation shows it.** It
is read from groups 2–4, pass j of group k. The great letters are kept in
G1…Gk, the newest in G1 and A in Gk.

| r | What is written |
|---|---|
| 1 | Only at the start of a group: C.A column "0", and "A" entered with a bracket mark, "A⌐", in column G_k (group 1 G1, group 2 G2, group 3 G3, group 4 G4). |
| 2 | Comp1 receives "C.a" (or "C.b", "C.c" in passes 2 and 3); that small-letter column goes to "0"; Mult receives "a" (b, c). |
| 3 | The great-letter column G_j goes to "0" (pass 1: G1); Comp2 receives "C.C" (or the letter concerned); Mult receives "C" (B, A). |
| 4 | G1 goes to "0"; Mult "+a". |
| 5 | G1 receives the running sum: "Ca", then "Ca+Bb", then "D" (group 3); Mult "0". |
| 6 | Only in passes j ≥ 2: G_j receives the great letter of the pass before (group 3: "C" in G2 at row 15, "B" in G3 at row 24); C.A column "0". |
| 7 | The unlabelled column receives the great letter; Comp2 "0". |
| 8 | C.A receives "C.C" (and so on); the unlabelled column "0". |
| 9 | Comp1 "0"; the small-letter column restored ("0 a", "0 b"). |

The details of the complement transfers in rows 2 and 7–9 are as written.
They follow the rules of 25 July and 11 Aug (p 172; p 188, 2*, 2**): a
store-to-store transfer gives the complement of each digit, and a second
transfer restores the number. Their meaning beyond that is not needed here.

What the notation computes (S, column G1): group 1 gives B; group 2 gives
Ba, then C; group 3 gives Ca, then Ca+Bb, then D; group 4 gives Da, then
Da+Cb, then Da+Cb+Bc. These match F/067x (§1.5). Each group k also moves
every great letter one column to the right. For example, group 3 puts C
into G2 (rows 12 → 15) and B into G3 (rows 21 → 24), and the next group
begins with A in G4. So at the start of group k the columns hold G1 =
newest, …, Gk = A (I, from the entries).

**Rows 12 & 15 and 21 & 24 are p 179's "0/B in 12 & 15, the 0/B in 21 &
24":**

- In group 2, G2 has 0 at row 12 and B at row 15.
- In group 3, G2 has 0 at 12 and C at 15, and G3 has 0 at 21 and B at 24.

These are cards 3 and 6 of the second and third passes. **The zero at row
3** (G1 at row 3 of each group, in the first pass only) **is "the zero
marked at 3 in the Not.n for each of the Calc.ns"**. In later passes, row
3 zeroes G_j, not G1.

**Vertical strokes** in the narrow first column stand at rows 5 and 9 of
group 2 and at rows 5, 9 and 18 of group 3 (strip 3880,300,570,6092 @0.25).
There are none in groups 1 and 4. **Their meaning is not determined.**

**No 4 (left half, "4", "30 July")** is the same computation, without the
hole bar and without the "A⌐" marks. The great letters there are in the
leftmost columns (headed "A"). It has three groups (9, 18 and 27 rows),
with the same entries a row or so apart (OV; group 3 FR at 0.3).

### 1.4 BAB/F/065x, opened sheet (`217/465`): No 3, and a draft of 30 July — OV

- **The left half** is headed "3". It has four groups of 7, 14, 21 and 28
  rows: the same series worked with a **7-card** pass (B; Ba, C; Ca,
  Ca+Bb, D; Da, Da+Cb, Da+Cb+Bc[?], …). Beside rows 8–13 and 15–20 of its
  fourth group is a column of tallies, "1 1 2 1 1 1" (3000,3900,1000,1600
  @0.5). **Their meaning is not determined.**
- **The right half** is headed "30 July". It has groups of 8 and 16 rows
  (an **8-card** pass), unfinished. There is one "|" at row 5 of its second
  group, as in No 5.

So between Nos 3 and 5 the pass grew from 7 cards to 8 to 9, and the
arrangement for backing was added in No 5 (I).

### 1.5 BAB/F/067x (`217/475`), "Aug 1836" — FR

The headings are "A B C D E F G H I" and "a b c d e f g h i". The sheet
has three things:

- A list:

  > B = Aa / C = Ba + Ab / D = Ca + Bb + Ac / E = Da + Cb + Bc + Ad /
  > F = Ea + Db + Cc + Bd + Ae / Fa + Eb + Dc + Cd + Be + Af

- A bracketed table:

  > B = (1 Aa 0 0 0 / C = (2 Ba 1 Ab 0 0 / D = (3 Ca 2 Bb 1 Ac 0 /
  > E = (4 Da 3 Cb 2 Bc 1 Ad

  The small figures are the index of the great letter (A = 1).

- A triangular table under "B C D E": "Aa 0 0 0 / Ab Ba 0 0 / Ac Bb Ca 0
  / Ad Bc Cb Da".

So the job is the recurrence B = Aa, and from then on each coefficient is
the sum of every earlier great letter times a small letter: the next
coefficient is Σ (great letter)(small letter), over k terms for the k-th.
These are the coefficients of A/(1 − ax − bx² − cx³ − …), a recurring
series (I; the formula A/(1 − …) is not on the sheet). The catalogue title
"Product of two polynomials" fits the shape of the terms.

### 1.6 The pages around it, Vol II pp 170–191

| Pages, date | Depth | What bears on the question |
|---|---|---|
| pp 170–171, 22 July | prev | Nothing on control. |
| p 172, 25 July | prev | "Every horizontal line in the notation ⟨of formula⟩ represents a card"; complements store to store (rules 3–5). |
| p 173, 27 July | prev | A strip "Shift" with pairs "Aa / Ba Ab / Bb / Ac …" and "3" marks above some compartments. It looks like a first try at the same sequence of products. No sentence about card sets. |
| p 174–175, 27 July | prev | "a/(1+x) = a − ax + ax² − …"; a card with two rows of holes, "Mult". |
| p 176, 27 July | FR | "When very complicated formula are worked by Engine after the cards are once made ~~it will be~~ as for instance for the development of any function in a series it will be better to verify the cards by assuming such constants that the coeff. of the series may all be some very simple numbers as unity or all be in geom. progress. or in arithmetical". "Card for Eng.": Upper fig Wheels / Mill / Lower fig Wheels. |
| p 177, 28 July | FR | "100 Variables each 3 sectors each sector 2 levers 600 / Mill 23 in all +1 for backing 24 / 624": one lever is counted for backing the cards. |
| pp 178–179, 30 July – 1 Aug | FR | §1.1–1.2. |
| pp 180–181, 7 Aug | prev (FR available) | Division by complements; "Rec + on No 1 / Rec — on No 1 / Give Off & Retain on No 1 …". No card control. |
| pp 182–183, 2 Aug 1836 | OV | Complements, "(10⁵ − a) b"; "+PQ may be divided by +P −P"; "Case the Quot.t in + −". No card control. |
| pp 184–185, 3–6 Aug | OV | Signs by complements, "N° 3 / N° 1" columns of 9-filled numbers; 6 Aug the anecdote of the elm. No card control. |
| pp 186–187, Aug | OV | The series "1 + x/1⁴ A + x/2⁴ B + x/3⁴ C + …", "1 + x/(1)⁴ + x²/(1.2)⁴ + …" (each term from the one before); complex quotients (A + B√−1)/(a + b√−1). No card control. |
| pp 188–189, 11 Aug | prev (p 188 FR earlier) | "Of the Notation of Formulae": "Every horizontal line in the Not.n of Formulae denotes a Card"; complements of complements. |
| pp 190–191, after 11 Aug | OV, p 191 FR | Rules 9–14. Rule 9: "If the variable so employed is to be retained … another card must pass directing the Var. to be restored by backing its central wh." (this "backing" is of a wheel, not of cards). **Rule 13**: "Any Var. P may be ordered ⟨by card⟩ ~~out of Store~~ into Mill for the purpose of ⟨being⟩ Mult.d by 10ⁿ which is done by n Steppings up ⟨counted by n cards⟩ ~~There follow n succeeding cards which count the number of times stepped up or down as n is positive or negative~~". **Rule 14**: "Any var. P may be ordered by cards into Mill ⟨and⟩ multiplied by any given number as 123 thus 1st Card orders P into the Mill on one Axis for giving off & retaining and on another for Stepping up / 2nd Card is blank to permit Stepping up … 5 Card orders stepping up … 9 & 10th Cards order 123P into Store and reduce fig wheel in Mill to zero". |

---

## 2. Answers

**(a) How is a set's repetition count supplied?**

- **NF.** None of these pages says how the first set knows to pass once,
  twice, three times or four times.
- **S** that the count grows: "The first set passes once and backs — It then
  passes twice / thrice times / four" (p 179, 31 July 1836, `323/50`
  2550,560,2250,500).
- **NF** for each of these sources: a number on an axis, a number from the
  store, a lever position, or a count computed by the mill.
- **I**: the counts are fixed by the job and its arrangement. In No 5 the
  first set passes k times for the k-th coefficient, because that
  coefficient has k products (F/064x; F/067x).
- **I**: two devices on the page carry position state from pass to pass,
  and either could be the counter. One is the lever that "at each backing
  advances laterally one hole". The other is the 3rd set, which "does not
  recede", so its position counts passages. Neither is said to stop the
  backing.
- **S** that, about two weeks later, a count in the mill was given by the
  number of cards: "n Steppings up ⟨counted by n cards⟩" (p 191, after 11
  Aug 1836, `323/56` 2550,60,2250,1150). That concerns stepping, not the
  backing of cards.

**(b) How do the sets interact?**

- **S**: "Two sets of cards one before the other with different times of
  movement would do the same thing" (p 178, added). The "same thing" is
  what the lever does: moving the reception to the next great-letter
  variable.
- **S**: "The 1st time No 3 passes a card of the 2nd set is to act and then
  pass to a blank this will give the zero marked at 3 in the Not.n for each
  of the Calc.ns" (p 179). So the 2nd set acts with card No 3 of the first
  set on the first passage of each calculation, and then moves to a blank.
- **S**: "The 3rd set of cards acts at the 2nd 3rd &c. passages of the
  groups of the 1st and puts on the 0/B in 12 & 15 the 0/B in 21 & 24. It
  does not recede" (p 179). In No 5 these rows are cards 3 and 6 of the
  2nd and 3rd passes (§1.3). There the 3rd set's cards give the varying
  great-letter column (G_j) that card 3 gives off and card 6 receives on.
- **I**: "one before the other" means a card of set 2 or 3 stands in front
  of (or with) the current card of set 1, and adds orders to it. The
  orders are variable orders: which column gives off or receives.
- **NF**: how two cards' holes combine when both are present (union of
  holes, or one overriding the other).
- **NF**: whether the 2nd set's "blank" lasts the rest of the calculation,
  and how the 2nd set gets back to an acting card for the next calculation.

**(c) Can counts be computed during the run?**

**NF.** No page here puts a computed number in charge of the number of
passages. The growing count is a property of the arrangement. "The first
set passes once … twice … thrice … four" reads as a fixed schedule.

**(d) How does execution advance, and how does it end?**

- **S**: the first set "passes once and backs", then passes twice, and so on
  (p 179).
- **I** that backing returns the set to its own first card: each pass in
  No 5 repeats cards 1–9, and "In backing cards … the first card"
  (p 178).
- **S**: the lever "at each backing advances laterally one hole" (p 178).
  "whenever the first card acts this lever must advance with it" can be
  read two ways (§3, alternative L1/L2).
- **S**: the 3rd set "does not recede". It only goes forward, one card at a
  time, at the passages where it acts.
- **NF**: the 2nd set's backing.
- **NF**: how the run ends. No 5 has four calculations, and the paper ends
  in the fourth. There are five great-letter holes (A–E), and F/067x lists
  letters to I.

**(e) Is "passes once, twice, thrice, four" a count that grows by one in
each outer cycle (triangular nesting)? What drives the growth?**

- **Yes, S + I.** The page gives the series once, twice, thrice, four. No 5
  shows groups of 9, 18, 27 and (cut off) 36 cards, one group to each
  coefficient B, C, D, E. No 3 shows groups of 7, 14, 21 and 28. That is
  two-level nesting, with the inner count equal to the outer index.
- **What drives the growth: NF.** The page gives the series, not a
  mechanism. **I**: the job drives it (the k-th coefficient has k terms).
  The mechanism that makes the set stop backing after k passes is not
  described.

**(f) Does any result of the mill affect card movement in these pages?**

**NF.** The "conditional arms … interposed between the wires and their work
… governed by studs on a revolving barrel" (p 179) are governed by a
barrel, not by the mill (S). "Conditional" means that the barrel decides
whether a wire's motion reaches its work. Nothing on pp 170–191, or on
F/064x, F/065x or F/067x, makes a mill result move cards.

**(g) What is the purpose?**

- **S**: "In backing cards for Dev.n of series" (p 178).
- **S** that the job is the development of a series. p 176 (27 July)
  speaks of "the development of any function in a series" worked by
  cards. No 5 and F/067x give the recurrence B = Aa, C = Ba + Ab,
  D = Ca + Bb + Ac, …
- **I**: the arrangement exists so that one set of 9 cards does every
  product of the sum. On pass j of calculation k, that product is great
  letter G_j times small letter j. Each pass needs different variables, so
  something must change the variable addresses from pass to pass. That is
  the lever, or the extra sets, or the barrel.
- **I**: the same 9 cards also shift the great letters one column to the
  right in each calculation. This is a moving window over the store, and
  that is why the addresses must step.

---

## 3. Candidate formal semantics

Each rule is marked **S** (stated on the pages), **I** (implied by the pages
or by No 5), or **MC** (a modelling choice, made by no page). Where the
readings diverge, the alternatives are kept apart.

### 3.0 What every candidate shares

| # | Rule | Kind |
|---|---|---|
| C1 | A deck has a **first set** F of m cards (m = 9 in No 5) of operation and variable orders, read one after another from its first card. | S (p 172, 188: "Every horizontal line … denotes a card"; p 179 "set to have 9 cards") |
| C2 | Execution is in **calculations** k = 1, 2, … In calculation k, F is passed k times (passes j = 1 … k). After each pass F backs to its first card. | S (once, twice, thrice, four; "passes once and backs"); "to its first card" I |
| C3 | After the last pass of calculation k, F backs again and calculation k + 1 begins. | I (No 5 groups follow one another, each beginning at card 1) |
| C4 | k and j are machine state, outside the store. No store number and no mill result changes them. | NF of the contrary (a), (c), (f); taken as a rule, as in `semantics.md` rule 10 |
| C5 | The variable addressed by some orders of F depends on j (and, for row 1 and the small letters, on k): on pass j, card 3 gives off G_j and card 6 receives on G_j (j ≥ 2). | I (No 5 rows 12 & 15, 21 & 24; p 179 "0/B in 12 & 15 … 21 & 24") |
| C6 | The run ends after a number K of calculations fixed before it starts (K = 4 in No 5, by its five great-letter columns), or it is stopped from outside, as the endless table decks are. | **MC** (NF) |

The candidates differ in how C2's count and C5's addressing are produced.

### 3.1 Candidate L, the lever (p 178's "first" and preferred scheme)

- **L-a (S):** the card-pushing plate carries a lever, which advances
  laterally one hole at each backing. A variable hole of a card is shifted
  by the lever's position: the card addresses base column + (position − 1).
- **L-b (I):** the shift applies only to the great-letter columns, "each
  variable in the first appropriated to the great letters". The other
  holes are not shifted.
- **L-c, two readings of "whenever the first card acts this lever must
  advance with it":**
  - **L1 (MC):** it describes the coupling. The lever rides with the plate,
    and so moves when the plate moves. Position = j. Some unstated motion
    returns it to 1 at each new calculation.
  - **L2 (MC):** it adds a second advance when card 1 acts. The text does
    not say what that would serve.

  Neither reading says how the lever returns to the first hole (NF). As a
  modelling choice, the lever resets to 1 at the start of each calculation.
- **L-d (NF / MC):** the stopping of backing after k passes is not given
  by the lever. Model choices:
  - **(i)** a counter compares j with k, where k increments per
    calculation; this is a machine of 1836 with no source for the
    comparison;
  - **(ii)** the lever's own travel limits it, so that backing stops when
    the lever reaches a stop set at hole k, and the stop advances one hole
    per calculation (MC).
- **L-e (NF):** the small letters (a, b, c at cards 2 and 9) also step with
  j in No 5, and so does card 1's A in G_k, which steps with k. The page
  does not say what moves them. As a modelling choice, they are shifted
  by the same lever (for j) and by a calculation counter (for k).

As a deck interpreter: `for k in 1..=K { lever = 1; for j in 1..=k { run F
with indexed holes offset by (j−1) [and row 1 offset by (k−1)]; if j < k
{ back F; lever += 1 } } back F }`.

### 3.2 Candidate S, sets one before the other (p 178 addition; p 179)

- **S-a (S):** besides F there are a 2nd set S2 and a 3rd set S3, standing
  "one before the other" with "different times of movement".
- **S-b (I):** at a card time, the orders in effect are those of F's
  current card together with those of the current card of each auxiliary
  set that is in position. The holes combine as a union (MC; NF how they
  combine).
- **S-c (S):** S2 acts with card 3 of F on the first pass of each
  calculation ("the 1st time No 3 passes"), then moves to a blank card,
  which acts with nothing.
  - **S-c1 (MC):** S2 never backs. It is a long tape whose cards
    alternate, one acting card then one blank card per calculation, moving
    one card at each of its "times".
  - **S-c2 (MC):** S2 is a set of two cards (act, blank) that backs to its
    first card at each new calculation.
- **S-d (S):** S3 acts at cards 3 and 6 of passes 2, 3, …, k of each
  calculation. It does not recede. It moves forward one card at each
  passage where it acts.
- **S-e (I):** S3 is therefore a non-receding tape. Its cards, in order,
  address G2 (calc 2, pass 2); G2, G3 (calc 3); G2, G3, G4 (calc 4); … The
  triangular schedule is written into S3 in advance: the counts are
  "fixed in the cards' arrangement".
- **S-f (NF / MC):** how F knows to stop backing. Model choices:
  - **(i)** a mark on S3's (or S2's) card orders "do not back" at the
    last pass of a calculation. With this, all control is in the
    arrangement, and the run is a pure unrolling;
  - **(ii)** a counter as in L-d(i).
- **S-g (NF / MC):** the small-letter stepping and card 1's G_k (L-e)
  would need further sets or further holes on S3. The page does not say.

With S-f(i), the deck has no state beyond the positions of the three sets.
Its behaviour is the same as the straight-line deck obtained by writing out
every pass. That is just what No 4 and No 5 do on paper.

### 3.3 Candidate B, the barrel (p 179, last sentence)

- **B-a (S):** "conditional arms" between the wires and their work decide
  whether a wire's motion reaches its work. They are governed by studs on
  a revolving barrel.
- **B-b (MC):** the barrel turns one step per passage of F, or per
  calculation. Its studs enable or disable chosen wires at chosen
  passages. NF: the rate, and which wires.
- **B-c (I):** a barrel has a finite circumference, so its pattern repeats.
  A barrel version gives a periodic overlay, and so a bounded K unless the
  pattern is periodic in a way the triangular schedule is not. This is a
  consequence of the mechanism, not stated.
- **B-d (S, f):** the barrel is governed by its own rotation, not by the
  mill.

### 3.4 What the candidates do and do not change (argued, not proved)

- **In all three, no number in the store or the mill reaches the control.**
  Every count is fixed before the run, either in the arrangement or by K.
  A deck of this configuration with K finite is therefore equivalent to a
  straight-line deck, of length m·K(K+1)/2. With K open, it is an endless
  table generator, like the drum and first-card decks (`drum.rs`). It adds
  no computational power over `1836-03` (with fixed counts). What it adds
  is **economy of cards** and **addressing that changes with the pass**.
  The pass-dependent addressing (lever offset) is a capability no earlier
  configuration has. It is the ancestor of the "Advance / Back" letter
  cards of L/023 (7 June 1838).
- **It nests two levels** (calculation, pass), with the inner count equal
  to the outer index. `docs/expressiveness.md` says the counted nesting
  found in Dec 1837 – May 1838 is one level, inside an endless loop. This
  arrangement nests further, but with counts fixed by the arrangement,
  not by the wheels.
- **Backing here is not conditional on anything computed.** It is always
  done, except at the end of a calculation, where it is decided by the
  schedule (NF of the mechanism).

### 3.5 A proposed configuration (for the builder; not code)

Key `1836-07`, 31 July 1836, source Vol II pp 178–179 and BAB/F/064x
No 5. Recommended reading: **S with S-c1, S-d, S-e and S-f(i)**. It is the
one that needs no unstated mechanism beyond "a card that says do not
back", and it reproduces No 5 exactly. The alternative to keep beside it
is **L with L1, L-d(ii) and L-e (MC)**, which reproduces No 5 with an
indexed address. The two differ only in how the schedule is stored, not
in what they compute.

The test deck is No 5:

- the store has A, a, b, c, d;
- the expected table is B = Aa, C = Ba + Ab, D = Ca + Bb + Ac,
  E = Da + Cb + Bc + Ad.

With unit or geometric constants it is the check that p 176 recommends:
"assuming such constants that the coeff. of the series may all be some
very simple numbers as unity or all be in geom. progress".

---

## 4. Negatives (looked for, not found)

- A count of passages put on an axis, on wheels, or taken from the store
  (pp 170–191; F/064x, F/065x, F/067x).
- A count computed by the mill, or any mill result acting on the cards.
- How the first set stops backing after k passes.
- How the lever returns to its first hole.
- How the 2nd set returns to an acting card.
- What moves the small-letter addresses (a, b, c) from pass to pass.
- How the run ends.
- "Two or three sets of cards one before the other" on p 173: it is on pp
  178–179, as `sketchbooks-control.md` already corrected.

## 5. Gaps

- The words before "are set to have 9 cards." (p 179) are not on the page.
- The upper sign of each "0/B" (p 179) is not certain. It may be 0 in both,
  or other letters.
- The vertical strokes in No 5 (rows 5, 9 of group 2; rows 5, 9, 18 of
  group 3) and the "1 1 2 1 1 1" tallies of No 3 are unexplained. They may
  record card counts or the times at which the extra sets move. They were
  read only at 0.25–0.5, and should be read at full scale.
- The right half of F/065x ("30 July", 8-card passes) and the left half of
  F/064x (No 4) were read in overview only, beyond group 3 of No 4.
- F/061x (26 July), F/062x and F/063x (29 July), "Product of two
  polynomials", are unread. By their dates they would be Nos 1–2 of the
  series, or drafts. They may show where the number of passes was first
  arranged.
- "Mill 23 in all +1 for backing" (p 177, 28 July) shows a single lever
  for backing three days before p 178. Its mechanism is not on that page.
- Vol II pp 180–181 were read only from the preview, and pp 182–187 and 190
  only in overview.
