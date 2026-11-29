import Babbage.Overshoot

/-!
# One controller for division and square root, conditional on H-OD

A model of `run` in `scripts/f_srt.py` (`docs/f-srt.md`) and proofs that it divides and
extracts square roots. **Everything about the controller here is conditional on H-OD**:
the hypothesis that the controller decides each subtraction by `Overshoot.overshoot`,
the rule of `scripts/f_overshoot.py` (`docs/f-overshoot-hypothesis.md`), which the
sources of 1834 – early 1836 do not support. The controller takes its decision as a
parameter `od`; the main theorems take `H_OD : od = Overshoot.overshoot` as an explicit
hypothesis and carry `_HOD` in their names. The proofs use only that H-OD's decision is
the comparison `R < S · 10 ^ off` (`Overshoot.overshoot_iff`, through `decides_of_HOD`), so
they say the arithmetic is right if the mill decided that way; not that it did.

**Level of the model.** As in `f_srt.py`, operations are cage by cage: the subtraction
without carriage is `Overshoot.subFig` (each cage `(R_c − P_c) mod 10`), the borrows are
`Overshoot.borrowed` (rounds of carriage), the restoring addition is `addFig` (each cage
`(a_c + b_c) mod 10`), D's changes are the counting-wheel carry chains `Mill.restore` and
`Mill.countDown`, a step up is `Mill.cons 0`. Their link to tooth turns is proved
separately: `subRows_eq_subFig_off` (DivNoCarry's nine rows at any offset are `subFig`),
`overshoot_path` (DivNoCarry's subtract-then-add rows restore the remainder),
`warnings_from_teeth` (the warnings the borrows start from are those the tooth turns set).
The controller itself is **the band loop, not a figure-level summary**: `figLoop` is the
`while True` of `run`, one band (subtract, decide, borrow or restore) per step, with 10
bands at most per figure (a tenth success is refused, as `run` refuses a figure above 9);
`ctrl` is the `for` over figures, with the step up refused when the remainder's top cage
is not 0 (as `step_up`).

* (1) `success_path`: without overshoot the borrows leave `R − S · 10 ^ off` exactly, no
  borrow out of the top, the cages below `off` untouched (`borrow_below`, `subFig_below`);
  `subRows_eq_subFig_off` extends `Overshoot.subRows_eq_subFig` from offset 0 to any offset.
* (2) `overshoot_path`: the subtraction overshoots exactly when `R < S · 10 ^ off`, and
  subtracting then adding without carriage restores every cage (by figures, and by
  `DivNoCarry.sub_nocarry_add_nocarry` at the level of tooth turns).
* (3) Retention: division's subtrahend is unchanged by a band (`figure_terminates_HOD`, the
  invariant `S = setN d` of `div_figure`); `bumpD_spec`: the square root's D gains exactly
  2; `nextD_spec`: at a new figure D becomes `(D − 1) · 10 + 1`.
* (4) `figure_terminates_HOD`: with valid alignment `R < 10 · S · 10 ^ off` a figure ends by
  an overshoot after at most 10 subtractions, the figure `R / (S · 10 ^ off)` is 0–9 and the
  remainder is `R mod (S · 10 ^ off)`. `figLoop_spec` is the general form (any subtrahend
  update), used for both operations.
* (5) `divide_correct_HOD`: for `d > 0`, `m ≥ 1` figures, first offset `m − 1`,
  `a < d · 10 ^ m` and `d · 10 ^ m ≤ 10 ^ n`, the controller is not refused, its `m`
  figures read as `a / d`, and the remainder is `(a mod d) · 10 ^ (m − 1)`. Invariant:
  `div_figures`.
* (6) `sqrt_correct_HOD`: for `x < 100 ^ m`, `m ≥ 1` figures, first offset `2 (m − 1)`,
  `n ≥ 2m + 1` cages, the `m` figures read as `isqrt x` and the remainder is
  `(x − isqrt x ²) · 10 ^ (m − 1)`. Invariant (`sqrt_figures`, `sqrt_figure`): at figure `k`
  with root so far `y`, D is `2 · (10 y) + 1`, and after `t` successes `2 (10 y + t) + 1`,
  i.e. `(D − 1) / 2` is the root so far including the figure being counted; each success
  subtracts `(2u + 1) · Q = (u + 1)² Q − u² Q`.
* `ex_div_9889`, `ex_sqrt_40601`: the charts' cases (F/021–024, F/026–029), by `decide`.

**Not modelled / not proved:** the band labels; the refusals of `place` (a subtrahend
figure above the top cage: here such figures are simply not on the `n` cages, and the
theorems' hypotheses make the question not arise) and of a dividend wider than the wheels;
the number of figures and the first alignment are supplied, as in `f_srt.py`; the
mechanism that would read zeros and warnings (H-OD itself); the order of cages within a
row or a round of carriage (as in `Mill.lean`).
-/

namespace Babbage.SRT

open Babbage.Mill
open Babbage.Overshoot (overshoot overshoot_iff borrowed borrowCarriage_spec
  no_overshoot_exact subFig)

/-! ## Values: a few lemmas -/

theorem val_split (f : Wheel) (p : Nat) : ∀ q,
    val f (p + q) = val f p + 10 ^ p * val (fun c => f (c + p)) q
  | 0 => by simp [val]
  | q + 1 => by
    rw [← Nat.add_assoc, val_succ', val_split f p q, val_succ' (fun c => f (c + p)) q,
      Nat.pow_add, Nat.add_comm q p]
    grind

/-- A wheel whose value is below `10 ^ p` has nothing in its cages `p` and above. -/
theorem val_low (f : Wheel) (p n : Nat) (hp : p ≤ n) (h : val f n < 10 ^ p) :
    val f p = val f n := by
  obtain ⟨q, rfl⟩ : ∃ q, n = p + q := ⟨n - p, by omega⟩
  rw [val_split f p q] at h ⊢
  by_cases hz : val (fun c => f (c + p)) q = 0
  · rw [hz]; omega
  · have : 10 ^ p ≤ 10 ^ p * val (fun c => f (c + p)) q := Nat.le_mul_of_pos_right _ (by omega)
    omega

/-- The value read through the top cage, when that cage is at 0. -/
theorem val_top_zero (f : Wheel) (n : Nat) (h : f n = 0) : val f (n + 1) = val f n := by
  rw [val_succ', h]; simp

/-- A step up (`step_up` in `f_srt.py`): 0 into cage 0, every figure one cage higher. -/
theorem val_up (f : Wheel) (n : Nat) (hn : 0 < n) (h : 10 * val f n < 10 ^ n) :
    val (cons 0 f) n = 10 * val f n := by
  obtain ⟨m, rfl⟩ : ∃ m, n = m + 1 := ⟨n - 1, by omega⟩
  have ht := top_zero hn h
  simp only [Nat.add_sub_cancel] at ht
  rw [val_cons, val_top_zero f m ht]; omega

theorem fig_up {f : Wheel} {n : Nat} (hn : 0 < n) (h : Fig n f) : Fig n (cons 0 f) := by
  obtain ⟨m, rfl⟩ : ∃ m, n = m + 1 := ⟨n - 1, by omega⟩
  exact fig_cons (by omega) (fun c hc => h c (by omega))

theorem setN_fig (x n : Nat) : Fig n (setN x) := fun _ _ => Nat.mod_lt _ (by omega)

/-! ## Placing the subtrahend at a cage offset -/

/-- The subtrahend `S` with its lowest figure at cage `off`, zeros below (`place` in
`f_srt.py`). Only the cages below the axis's number of cages are ever read. -/
def place (S : Wheel) (off : Nat) : Wheel := fun c => if off ≤ c then S (c - off) else 0

theorem place_fig {n off : Nat} {S : Wheel} (h : Fig n S) : Fig n (place S off) := by
  intro c hc; unfold place; split
  · exact h _ (by omega)
  · omega

theorem val_place (S : Wheel) : ∀ (off n : Nat), off ≤ n →
    val (place S off) n = 10 ^ off * val S (n - off)
  | 0, n, _ => by
    have : place S 0 = S := by funext c; simp [place]
    simp [this]
  | off + 1, n, h => by
    obtain ⟨n', rfl⟩ : ∃ n', n = n' + 1 := ⟨n - 1, by omega⟩
    have e : ∀ c, c < n' + 1 → place S (off + 1) c =
        (fun c => if c = 0 then 0 else place S off (c - 1)) c := by
      intro c _
      simp only [place]
      by_cases h0 : c = 0
      · simp [h0]
      · simp only [h0, ↓reduceIte]
        by_cases h1 : off + 1 ≤ c
        · rw [ite_eq_left h1, ite_eq_left (by omega)]; congr 1; omega
        · rw [ite_eq_right h1, ite_eq_right (by omega)]
    rw [val_congr e, val_shift, val_place S off n' (by omega),
      show n' + 1 - (off + 1) = n' - off by omega, Nat.pow_succ]
    grind

/-- Below the offset, the subtraction without carriage leaves the cages untouched. -/
theorem subFig_below (R S : Wheel) (off c : Nat) (hR : R c < 10) (hc : c < off) :
    subFig R (place S off) c = R c := by
  simp only [subFig, place, ite_eq_right (show ¬ off ≤ c by omega)]; omega

/-! ## One band, at an offset -/

open Babbage.DivNoCarry (DivS reach subRow addRow swap subRows_cage sub_nocarry_add_nocarry)

/-- The band's starting state in `DivNoCarry`: the subtrahend `S` on its giving wheel (its
lowest `n − off` cages, those that land on the remainder's `n` cages), the retaining wheel
at zero, the remainder `R`. -/
def band0 (S R : Wheel) : DivS := ⟨S, fun _ => 0, R⟩

/-- **The DivNoCarry–Overshoot link at any offset.** `DivNoCarry`'s nine rows of subtraction
without carriage, the subtrahend's `n − off` cages at offset `off`, leave every cage of the
remainder below `n` at `subFig R (place S off)`: the cages below `off` untouched
(`subFig_below`), the others `(R_j − S_{j−off}) mod 10`. (`Overshoot.subRows_eq_subFig` is
the case `off = 0`.) -/
theorem subRows_eq_subFig_off (n off : Nat) (R S : Wheel) (hR : Fig n R) (hS : Fig n S)
    (j : Nat) (hj : j < n) :
    (iter (subRow (n - off) off) 9 (band0 S R)).b j = subFig R (place S off) j := by
  rw [subRows_cage (n - off) off (band0 S R) (fun i hi => hS i (by omega))
    (fun _ _ => show (0 : Nat) < 10 by omega) (fun j hj' => hR j (by have := hj'.2; omega)) j]
  simp only [band0, subFig, place, reach]
  by_cases h : off ≤ j
  · rw [ite_eq_left (show off ≤ j ∧ j - off < n - off by omega), ite_eq_left h]
  · rw [ite_eq_right (show ¬ (off ≤ j ∧ j - off < n - off) by omega), ite_eq_right h]
    have := hR j hj; omega

/-- Adding without carriage, cage by cage (the restoring band, at the level of figures). -/
def addFig (a b : Wheel) : Wheel := fun c => (a c + b c) % 10

/-- **The overshooting path (2).** Under H-OD's decision: the subtraction overshoots exactly
when `R < S · 10 ^ off` (on the `n` cages); subtracting and then adding the placed
subtrahend, both without carriage, restores every cage of the remainder, at the level of
figures (`addFig`) and at the level of tooth turns (`DivNoCarry.sub_nocarry_add_nocarry`:
nine rows of subtraction, then nine of addition from the wheel that retained the
subtrahend), and the subtrahend is back on its giving wheel, the other at zero. -/
theorem overshoot_path (n off : Nat) (R S : Wheel) (hR : Fig n R) (hS : Fig n S)
    (hoff : off ≤ n) :
    (overshoot R (place S off) n = true ↔ val R n < 10 ^ off * val S (n - off)) ∧
    (∀ c, c < n → addFig (subFig R (place S off)) (place S off) c = R c) ∧
    (let s2 := iter (addRow (n - off) off) 9 (swap (iter (subRow (n - off) off) 9 (band0 S R)))
     (∀ j, s2.b j = R j) ∧ (∀ i, i < n - off → s2.a i = S i) ∧ Zero (n - off) s2.g) := by
  refine ⟨?_, fun c hc => ?_, ?_⟩
  · rw [overshoot_iff R _ n hR (place_fig hS), val_place S off n hoff]
  · have := hR c hc; have := place_fig (off := off) hS c hc
    simp only [addFig, subFig]; omega
  · exact sub_nocarry_add_nocarry (n - off) off (band0 S R) (fun i hi => hS i (by omega))
      (fun _ _ => rfl) (fun j hj => hR j (by have := hj.2; omega))

open Babbage.Overshoot (borrowRound start) in
/-- Borrowing never reaches below the lowest cage the subtrahend touched: where the
subtrahend is 0 below `off`, no warning is set there, so those cages keep their figures
through every round. -/
theorem borrow_below (n off : Nat) (a b : Wheel) (hb : ∀ c, c < off → b c = 0) :
    ∀ k, (∀ c, (iter (borrowRound n) k (start n a b)).w c = true → off ≤ c) ∧
      (∀ c, c < off → (iter (borrowRound n) k (start n a b)).f c = subFig a b c)
  | 0 => by
    refine ⟨fun c hc => ?_, fun c _ => rfl⟩
    simp only [iter, start, decide_eq_true_eq] at hc
    by_cases h : c < off
    · rw [hb c h] at hc; omega
    · omega
  | k + 1 => by
    obtain ⟨h1, h2⟩ := borrow_below n off a b hb k
    refine ⟨fun c hc => ?_, fun c hc => ?_⟩
    · simp only [iter, borrowRound, decide_eq_true_eq] at hc
      have := h1 (c - 1) hc.2.2.1; omega
    · simp only [iter, borrowRound]
      rw [ite_eq_right (fun h => by have := h1 (c - 1) h.2.2; omega)]
      exact h2 c hc

/-- **The successful path (1).** Under H-OD's decision, when the subtraction of `S` placed
at offset `off` does not overshoot, executing the borrows (`Overshoot.borrowed`, rounds of
carriage) leaves the remainder at exactly `R − S · 10 ^ off` on its `n` cages, figures 0–9,
no borrow passed above the top, and the cages below `off` untouched. -/
theorem success_path (n off : Nat) (R S : Wheel) (hR : Fig n R) (hS : Fig n S)
    (hoff : off ≤ n) (h : overshoot R (place S off) n = false) :
    (borrowed n R (place S off)).over = 0 ∧ Fig n (borrowed n R (place S off)).f ∧
    10 ^ off * val S (n - off) ≤ val R n ∧
    val (borrowed n R (place S off)).f n = val R n - 10 ^ off * val S (n - off) ∧
    (∀ c, c < off → (borrowed n R (place S off)).f c = R c) := by
  have hP := place_fig (off := off) hS
  obtain ⟨e1, e2⟩ := (no_overshoot_exact n R _ hR hP).1 h
  have hle : ¬ val R n < val (place S off) n := by
    rw [← overshoot_iff R _ n hR hP, h]; simp
  rw [val_place S off n hoff] at e2 hle
  refine ⟨e1, (borrowCarriage_spec n R _ hR hP).2.1, by omega, e2, fun c hc => ?_⟩
  have := (borrow_below n off R (place S off)
    (fun c hc => by simp [place, show ¬ off ≤ c by omega]) n).2 c hc
  rw [borrowed, this]
  exact subFig_below R S off c (hR c (by omega)) hc

/-! ## The odd-number wheel D of the square root

D is a counting wheel of `n` cages: `wheel_inc` and `wheel_dec` of `f_srt.py` are
`Mill.restore` (cage 0 forward a tooth, and while a cage passes 9 to 0 the next forward)
and `Mill.countDown` (back a tooth, the borrow passing on from 0 to 9). -/

theorem restore_spec_val (m : Nat) : ∀ f : Wheel, Fig m f → val f m + 1 < 10 ^ m →
    Fig m (restore f m) ∧ val (restore f m) m = val f m + 1 := by
  induction m with
  | zero => intro f _ h; simp [val] at h
  | succ m ih =>
    intro f hf hv
    have h0 := hf 0 (by omega)
    rw [val_eq_shift, Nat.pow_succ] at hv
    by_cases h9 : f 0 = 9
    · have hv' : val (shift f) m + 1 < 10 ^ m := by omega
      obtain ⟨i1, i2⟩ := ih (shift f) (fig_shift hf) hv'
      simp only [restore, h9, ↓reduceIte]
      refine ⟨fig_cons (fwd_lt _) i1, ?_⟩
      rw [val_cons, i2, val_eq_shift, h9]; simp [fwd]; omega
    · simp only [restore, h9, ↓reduceIte]
      refine ⟨fig_cons (fwd_lt _) (fig_shift hf), ?_⟩
      rw [val_cons, val_eq_shift]; simp only [fwd]; omega

/-- The square root's subtrahend after a successful band: D gains 2 (`wheel_inc(D, 2)`). -/
def bumpD (n : Nat) (D : Wheel) : Wheel := restore (restore D n) n

/-- At a new figure D becomes `(D − 1) · 10 + 1`: back one, a step up (refused if a figure
would leave the top cage), forward one. -/
def nextD (n : Nat) (D : Wheel) : Option Wheel :=
  let D1 := (countDown D n).1
  if D1 (n - 1) ≠ 0 then none else some (restore (cons 0 D1) n)

/-- **Retention, square root (3).** A successful band leaves D larger by exactly 2. -/
theorem bumpD_spec (n : Nat) (D : Wheel) (hD : Fig n D) (h : val D n + 2 < 10 ^ n) :
    Fig n (bumpD n D) ∧ val (bumpD n D) n = val D n + 2 := by
  obtain ⟨f1, v1⟩ := restore_spec_val n D hD (by omega)
  obtain ⟨f2, v2⟩ := restore_spec_val n _ f1 (by omega)
  exact ⟨f2, by rw [bumpD, v2, v1]⟩

/-- **The new figure's D.** From `D ≥ 1` with `10 · D < 10 ^ n`, D becomes `(D − 1) · 10 + 1`. -/
theorem nextD_spec (n : Nat) (D : Wheel) (hn : 0 < n) (hD : Fig n D) (h1 : 1 ≤ val D n)
    (h : 10 * val D n < 10 ^ n) :
    ∃ D', nextD n D = some D' ∧ Fig n D' ∧ val D' n = (val D n - 1) * 10 + 1 := by
  obtain ⟨c1, c2, c3, _⟩ := countDown_spec n D hD
  have hc : (countDown D n).2 = false := by
    cases e : (countDown D n).2
    · rfl
    · have := c1.mp e; omega
  have v1 := c3 hc
  have ht : (countDown D n).1 (n - 1) = 0 := top_zero hn (by rw [v1]; omega)
  have vu := val_up _ n hn (by rw [v1]; omega)
  obtain ⟨f3, v3⟩ := restore_spec_val n _ (fig_up hn c2) (by rw [vu, v1]; omega)
  refine ⟨_, by simp [nextD, ht], f3, ?_⟩
  rw [v3, vu, v1]; omega

/-! ## The controller

The decision is a parameter `od` (minuend, subtrahend, cages ↦ overshoots?). **H-OD** is the
hypothesis `od = Overshoot.overshoot`: the controller decides by the rule of
`f_overshoot.py`. The theorems below take it as a hypothesis named `H_OD`. -/

/-- A decision that is the comparison, on wheels of `n` cages with figures 0–9.
`Overshoot.overshoot_iff` shows H-OD's decision is one (`decides_of_HOD`). -/
def Decides (n : Nat) (od : Wheel → Wheel → Nat → Bool) : Prop :=
  ∀ a b, Fig n a → Fig n b → (od a b n = true ↔ val a n < val b n)

theorem decides_of_HOD (n : Nat) (od : Wheel → Wheel → Nat → Bool)
    (H_OD : od = overshoot) : Decides n od := by
  subst H_OD; exact fun a b ha hb => overshoot_iff a b n ha hb

/-- What one figure leaves: the figure counted, the subtractions made, the remainder, the
subtrahend, and whether it ended by an overshoot (`false`: refused, a figure above 9). -/
structure Fg where
  digit : Nat
  subs : Nat
  R : Wheel
  S : Wheel
  ok : Bool

/-- **One figure, band by band** (the `while True` of `f_srt.py`'s `run`): subtract the
subtrahend placed at `off` without carriage; if `od` says it overshoots, add it back
without carriage and stop; else execute the borrows, count one more and change the
subtrahend by `bump` (the identity for division, `bumpD` for the square root). `fuel`
bands at most; the controller gives 10, so a tenth success is refused, as `f_srt.py`
refuses a figure above 9. -/
def figLoop (od : Wheel → Wheel → Nat → Bool) (n off : Nat) (bump : Wheel → Wheel) :
    Nat → Wheel → Wheel → Nat → Nat → Fg
  | 0, R, S, k, s => ⟨k, s, R, S, false⟩
  | fuel + 1, R, S, k, s =>
    if od R (place S off) n then ⟨k, s + 1, addFig (subFig R (place S off)) (place S off), S, true⟩
    else figLoop od n off bump fuel (borrowed n R (place S off)).f (bump S) (k + 1) (s + 1)

/-- **One figure, in general.** The remainder is `Z · (X − F u)` after `u` successes
counted in the scale of this figure; the subtrahend, in state `Inv u`, placed at `off`, is
worth `Z · (F (u + 1) − F u)`. If `X < F (u + fuel)` the figure ends by an overshoot at the
`v` with `F v ≤ X < F (v + 1)`, after `v − u` successes and `v − u + 1` subtractions, with
the remainder `Z · (X − F v)`. -/
theorem figLoop_spec (od : Wheel → Wheel → Nat → Bool) (n off : Nat) (hod : Decides n od)
    (bump : Wheel → Wheel) (Z X : Nat) (F : Nat → Nat) (Inv : Nat → Wheel → Prop)
    (hZ : 0 < Z) (hoff : off ≤ n)
    (hS : ∀ u S, Inv u S → F u ≤ X → Fig n S ∧
      10 ^ off * val S (n - off) = Z * (F (u + 1) - F u) ∧ F u ≤ F (u + 1))
    (hB : ∀ u S, Inv u S → F (u + 1) ≤ X → Inv (u + 1) (bump S)) :
    ∀ fuel u R S k s, Fig n R → val R n = Z * (X - F u) → F u ≤ X → Inv u S →
      X < F (u + fuel) →
      ∃ v, u ≤ v ∧ v < u + fuel ∧ F v ≤ X ∧ X < F (v + 1) ∧
        (figLoop od n off bump fuel R S k s).ok = true ∧
        (figLoop od n off bump fuel R S k s).digit = k + (v - u) ∧
        (figLoop od n off bump fuel R S k s).subs = s + (v - u) + 1 ∧
        Fig n (figLoop od n off bump fuel R S k s).R ∧
        val (figLoop od n off bump fuel R S k s).R n = Z * (X - F v) ∧
        Inv v (figLoop od n off bump fuel R S k s).S := by
  intro fuel
  induction fuel with
  | zero => intro u R S k s _ _ hu _ hX; simp at hX; omega
  | succ fuel ih =>
    intro u R S k s hR hv hu hI hX
    obtain ⟨hSf, hPv, hmono⟩ := hS u S hI hu
    have hP := place_fig (off := off) hSf
    have hPval : val (place S off) n = Z * (F (u + 1) - F u) := by
      rw [val_place S off n hoff, hPv]
    have hcmp : od R (place S off) n = true ↔ X < F (u + 1) := by
      rw [hod R _ hR hP, hv, hPval, Nat.mul_lt_mul_left hZ]; omega
    by_cases hlt : X < F (u + 1)
    · have e : od R (place S off) n = true := hcmp.mpr hlt
      refine ⟨u, Nat.le_refl _, by omega, hu, hlt, ?_⟩
      simp only [figLoop, e, ↓reduceIte, Nat.sub_self, Nat.add_zero]
      refine ⟨trivial, trivial, trivial, fun c hc => ?_, ?_, hI⟩
      · simp only [addFig]; exact Nat.mod_lt _ (by omega)
      · rw [← hv]; apply val_congr; intro c hc
        have := hR c hc; have := hP c hc
        simp only [addFig, subFig]; omega
    · have e : od R (place S off) n = false := by
        cases h : od R (place S off) n
        · rfl
        · exact absurd (hcmp.mp h) hlt
      have hov : overshoot R (place S off) n = false := by
        cases h : overshoot R (place S off) n
        · rfl
        · have := (overshoot_iff R _ n hR hP).mp h
          rw [← hod R _ hR hP, e] at this; simp at this
      obtain ⟨_, hf', _, hv', _⟩ := success_path n off R S hR hSf hoff hov
      have hv1 : val (borrowed n R (place S off)).f n = Z * (X - F (u + 1)) := by
        rw [hv', hv, hPv, ← Nat.mul_sub]; congr 1; omega
      obtain ⟨v, h1, h2, h3, h4, h5⟩ := ih (u + 1) _ (bump S) (k + 1) (s + 1) hf' hv1
        (by omega) (hB u S hI (by omega)) (by rw [Nat.add_right_comm]; exact hX)
      refine ⟨v, by omega, by omega, h3, h4, ?_⟩
      simp only [figLoop, e, Bool.false_eq_true, ↓reduceIte]
      obtain ⟨a1, a2, a3, a4⟩ := h5
      refine ⟨a1, by rw [a2]; omega, by rw [a3]; omega, a4⟩

/-- **The controller** (`f_srt.py`'s `run`), for `m` figures: each figure by `figLoop` (10
bands at most); after it, if figures remain, the remainder steps up a cage (refused if its
top cage is not 0), the subtrahend becomes `next S` (`none`: refused) and the offset
decreases by `dOff`. Returns the figures, first figure first, and the remainder. -/
def ctrl (od : Wheel → Wheel → Nat → Bool) (n : Nat) (bump : Wheel → Wheel)
    (next : Wheel → Option Wheel) (dOff : Nat) :
    Nat → Wheel → Wheel → Nat → Option (List Nat × Wheel)
  | 0, R, _, _ => some ([], R)
  | j + 1, R, S, off =>
    let r := figLoop od n off bump 10 R S 0 0
    if r.ok = false then none
    else if j = 0 then some ([r.digit], r.R)
    else if r.R (n - 1) ≠ 0 then none
    else match next r.S with
      | none => none
      | some S' => (ctrl od n bump next dOff j (cons 0 r.R) S' (off - dOff)).map
          fun p => (r.digit :: p.1, p.2)

/-- Division: the divisor `d` on its wheel, unchanged; the dividend `a` on the remainder;
the first subtrahend at cage `m − 1`, the offset fixed. -/
def divide (od : Wheel → Wheel → Nat → Bool) (n m a d : Nat) : Option (List Nat × Wheel) :=
  ctrl od n id some 0 m (setN a) (setN d) (m - 1)

/-- Square root: D starting at 1, gaining 2 after each success, `(D − 1) · 10 + 1` at each
new figure; the radicand `x` on the remainder; the first subtrahend at cage `2 (m − 1)`,
the offset decreasing by 1 at each new figure. -/
def sqroot (od : Wheel → Wheel → Nat → Bool) (n m x : Nat) : Option (List Nat × Wheel) :=
  ctrl od n (bumpD n) (nextD n) 1 m (setN x) (setN 1) (2 * (m - 1))

theorem foldl_acc (L : List Nat) : ∀ acc,
    L.foldl (fun acc d => 10 * acc + d) acc = acc * 10 ^ L.length + valW L := by
  induction L with
  | nil => intro acc; simp [valW]
  | cons x L ih =>
    intro acc
    simp only [valW, List.foldl_cons] at ih ⊢
    rw [ih, ih (10 * 0 + x), List.length_cons, Nat.pow_succ]
    grind

theorem valW_cons (t : Nat) (L : List Nat) : valW (t :: L) = t * 10 ^ L.length + valW L := by
  simp only [valW, List.foldl_cons]; rw [foldl_acc]; simp [valW]

/-- Division: one figure. -/
theorem div_figure (od : Wheel → Wheel → Nat → Bool) (n m a d : Nat) (hod : Decides n od)
    (hdlt : d < 10 ^ (n - (m - 1))) (hmn : m ≤ n)
    (j k y : Nat) (R : Wheel) (hkj : k + j + 1 = m) (h1 : y * d * 10 ^ (j + 1) ≤ a)
    (h2 : a < (y + 1) * d * 10 ^ (j + 1)) (hR : Fig n R)
    (hv : val R n = 10 ^ k * (a - y * d * 10 ^ (j + 1))) :
    ∃ v, 10 * y ≤ v ∧ v < 10 * y + 10 ∧ v * d * 10 ^ j ≤ a ∧ a < (v + 1) * d * 10 ^ j ∧
      (figLoop od n (m - 1) id 10 R (setN d) 0 0).ok = true ∧
      (figLoop od n (m - 1) id 10 R (setN d) 0 0).digit = v - 10 * y ∧
      (figLoop od n (m - 1) id 10 R (setN d) 0 0).subs = v - 10 * y + 1 ∧
      Fig n (figLoop od n (m - 1) id 10 R (setN d) 0 0).R ∧
      val (figLoop od n (m - 1) id 10 R (setN d) 0 0).R n = 10 ^ k * (a - v * d * 10 ^ j) ∧
      (figLoop od n (m - 1) id 10 R (setN d) 0 0).S = setN d := by
  have hvd : val (setN d) (n - (m - 1)) = d := by rw [val_setN]; exact Nat.mod_eq_of_lt hdlt
  have hpow : 10 ^ (m - 1) = 10 ^ k * 10 ^ j := by rw [← Nat.pow_add]; congr 1; omega
  have := figLoop_spec od n (m - 1) hod id (10 ^ k) a (fun u => u * d * 10 ^ j)
    (fun _ S => S = setN d) (Nat.pow_pos (by omega)) (by omega)
    (fun u S hS _ => by
      subst hS
      refine ⟨setN_fig _ _, ?_, ?_⟩
      · rw [hvd, hpow]
        have : (u + 1) * d * 10 ^ j - u * d * 10 ^ j = d * 10 ^ j := by
          have : (u + 1) * d * 10 ^ j = u * d * 10 ^ j + d * 10 ^ j := by grind
          omega
        rw [this]; grind
      · exact Nat.mul_le_mul_right _ (Nat.mul_le_mul_right _ (by omega)))
    (fun _ S hS _ => hS) 10 (10 * y) R (setN d) 0 0 hR
    (by rw [hv]; congr 2; grind) (by grind) rfl (by grind)
  obtain ⟨v, a1, a2, a3, a4, a5, a6, a7, a8, a9, a10⟩ := this
  exact ⟨v, a1, a2, a3, a4, a5, by rw [a6]; omega, by rw [a7]; omega, a8, a9, a10⟩

/-- **Division, figure by figure (5).** At figure `k` with `j + 1` figures to come, quotient
so far `y` (`y · d · 10 ^ (j+1) ≤ a < (y + 1) · d · 10 ^ (j+1)`) and the remainder
`10 ^ k · (a − y · d · 10 ^ (j+1))`, the controller gives `j + 1` more figures `fs`, each
0–9, with `Y = y · 10 ^ (j+1) + value fs` satisfying `Y · d ≤ a < (Y + 1) · d`, and leaves
the remainder `10 ^ (m−1) · (a − Y · d)`. -/
theorem div_figures (od : Wheel → Wheel → Nat → Bool) (n m a d : Nat) (hod : Decides n od)
    (hd : 0 < d) (hn : 0 < n) (hm1 : 0 < m) (hcap : d * 10 ^ m ≤ 10 ^ n) :
    ∀ j k y R, k + j + 1 = m → y * d * 10 ^ (j + 1) ≤ a → a < (y + 1) * d * 10 ^ (j + 1) →
      Fig n R → val R n = 10 ^ k * (a - y * d * 10 ^ (j + 1)) →
      ∃ fs R', ctrl od n id some 0 (j + 1) R (setN d) (m - 1) = some (fs, R') ∧
        fs.length = j + 1 ∧ (∀ f ∈ fs, f < 10) ∧
        (y * 10 ^ (j + 1) + valW fs) * d ≤ a ∧ a < (y * 10 ^ (j + 1) + valW fs + 1) * d ∧
        Fig n R' ∧ val R' n = 10 ^ (m - 1) * (a - (y * 10 ^ (j + 1) + valW fs) * d) := by
  have hm : m ≤ n := by
    have : 10 ^ m ≤ 10 ^ n := Nat.le_trans (Nat.le_mul_of_pos_left _ hd) hcap
    exact (Nat.pow_le_pow_iff_right (by omega)).mp this
  have hdlt : d < 10 ^ (n - (m - 1)) := by
    have e : 10 ^ n = 10 ^ (n - m) * 10 ^ m := by rw [← Nat.pow_add]; congr 1; omega
    have h1 : d ≤ 10 ^ (n - m) :=
      Nat.le_of_mul_le_mul_right (by rw [← e]; exact hcap) (Nat.pow_pos (by omega))
    have h2 : 10 ^ (n - m) < 10 ^ (n - (m - 1)) := Nat.pow_lt_pow_right (by omega) (by omega)
    omega
  intro j
  induction j with
  | zero =>
    intro k y R hkj h1 h2 hR hv
    obtain ⟨v, b1, b2, b3, b4, b5, b6, _, b8, b9, _⟩ :=
      div_figure od n m a d hod hdlt hm 0 k y R hkj h1 h2 hR hv
    refine ⟨[v - 10 * y], _, by simp only [ctrl, b5, b6]; rfl, rfl,
      by simp; omega, ?_, ?_, b8, ?_⟩
    · simp only [valW_cons, valW_nil, List.length_nil]; grind
    · simp only [valW_cons, valW_nil, List.length_nil]; grind
    · rw [b9, show m - 1 = k by omega]; simp only [valW_cons, valW_nil, List.length_nil]
      congr 2; grind
  | succ j ih =>
    intro k y R hkj h1 h2 hR hv
    obtain ⟨v, b1, b2, b3, b4, b5, b6, _, b8, b9, b10⟩ :=
      div_figure od n m a d hod hdlt hm (j + 1) k y R hkj h1 h2 hR hv
    obtain ⟨R1, hR1⟩ : ∃ R1, (figLoop od n (m - 1) id 10 R (setN d) 0 0).R = R1 := ⟨_, rfl⟩
    rw [hR1] at b8 b9
    have hlt : 10 * val R1 n < 10 ^ n := by
      rw [b9]
      have e1 : a - v * d * 10 ^ (j + 1) < d * 10 ^ (j + 1) := by
        have : (v + 1) * d * 10 ^ (j + 1) = v * d * 10 ^ (j + 1) + d * 10 ^ (j + 1) := by grind
        omega
      have e2 := (Nat.mul_lt_mul_left (Nat.pow_pos (n := k) (by omega : 0 < 10))).mpr e1
      have e3 : 10 * (10 ^ k * (d * 10 ^ (j + 1))) = d * 10 ^ m := by
        rw [← hkj]; grind
      omega
    have htop : R1 (n - 1) = 0 := top_zero hn hlt
    obtain ⟨fs, R', c1, c2, c3, c4, c5, c6, c7⟩ :=
      ih (k + 1) v (cons 0 R1) (by omega) b3 b4 (fig_up hn b8)
        (by rw [val_up R1 n hn hlt, b9, Nat.pow_succ]; grind)
    refine ⟨(v - 10 * y) :: fs, R', ?_, by simp [c2], ?_, ?_, ?_, c6, ?_⟩
    · rw [ctrl.eq_2]
      simp only [b5, b6, b10, Bool.true_eq_false, ↓reduceIte, Nat.add_one_ne_zero,
        hR1, htop, ne_eq, not_true_eq_false, Nat.sub_zero, c1, Option.map_some]
    · intro f hf
      simp only [List.mem_cons] at hf
      rcases hf with hf | hf
      · omega
      · exact c3 f hf
    · rw [valW_cons, c2]
      have : y * 10 ^ (j + 1 + 1) + ((v - 10 * y) * 10 ^ (j + 1) + valW fs) =
          v * 10 ^ (j + 1) + valW fs := by
        obtain ⟨t, rfl⟩ : ∃ t, v = 10 * y + t := ⟨v - 10 * y, by omega⟩
        rw [show 10 * y + t - 10 * y = t by omega]; grind
      rw [this]; exact c4
    · rw [valW_cons, c2]
      have : y * 10 ^ (j + 1 + 1) + ((v - 10 * y) * 10 ^ (j + 1) + valW fs) =
          v * 10 ^ (j + 1) + valW fs := by
        obtain ⟨t, rfl⟩ : ∃ t, v = 10 * y + t := ⟨v - 10 * y, by omega⟩
        rw [show 10 * y + t - 10 * y = t by omega]; grind
      rw [this]; exact c5
    · rw [valW_cons, c2]
      have : y * 10 ^ (j + 1 + 1) + ((v - 10 * y) * 10 ^ (j + 1) + valW fs) =
          v * 10 ^ (j + 1) + valW fs := by
        obtain ⟨t, rfl⟩ : ∃ t, v = 10 * y + t := ⟨v - 10 * y, by omega⟩
        rw [show 10 * y + t - 10 * y = t by omega]; grind
      rw [this]; exact c7

/-- **Division is correct, conditional on H-OD (5).** If the controller decides by H-OD
(`H_OD : od = Overshoot.overshoot`), then for a dividend `a`, a divisor `d > 0`, `m ≥ 1`
figures with the first subtrahend at cage `m − 1`, valid alignment `a < d · 10 ^ m` (the
first figure at most 9) and enough cages (`d · 10 ^ m ≤ 10 ^ n`), the controller is not
refused and gives `m` figures, each 0–9, reading as the number `a / d`, and leaves the
remainder `(a mod d) · 10 ^ (m − 1)` on its `n` cages. -/
theorem divide_correct_HOD (od : Wheel → Wheel → Nat → Bool) (H_OD : od = overshoot)
    (n m a d : Nat) (hd : 0 < d) (hm : 0 < m) (hcap : d * 10 ^ m ≤ 10 ^ n)
    (ha : a < d * 10 ^ m) :
    ∃ fs R, divide od n m a d = some (fs, R) ∧ fs.length = m ∧ (∀ f ∈ fs, f < 10) ∧
      valW fs = a / d ∧ Fig n R ∧ val R n = (a % d) * 10 ^ (m - 1) := by
  have hn : 0 < n := by
    rcases Nat.eq_zero_or_pos n with h | h
    · subst h
      have : 10 ≤ d * 10 ^ m := by
        have : 10 ≤ 10 ^ m := by
          have := Nat.pow_le_pow_right (show 0 < 10 by omega) hm; simpa using this
        exact Nat.le_trans this (Nat.le_mul_of_pos_left _ hd)
      simp at hcap; omega
    · exact h
  have hod := decides_of_HOD n od H_OD
  obtain ⟨fs, R, c1, c2, c3, c4, c5, c6, c7⟩ :=
    div_figures od n m a d hod hd hn hm hcap (m - 1) 0 0 (setN a) (by omega) (by simp)
      (by rw [show m - 1 + 1 = m by omega]; simpa using ha) (setN_fig _ _)
      (by rw [val_setN, Nat.mod_eq_of_lt (by omega)]; simp)
  simp only [Nat.zero_mul, Nat.zero_add] at c4 c5 c7
  have hq : valW fs = a / d := (Nat.div_eq_of_lt_le c4 c5).symm
  rw [show m - 1 + 1 = m by omega] at c1
  refine ⟨fs, R, c1, by omega, c3, hq, c6, ?_⟩
  rw [c7, hq, Nat.mul_comm]
  have := Nat.div_add_mod a d
  congr 1
  rw [Nat.mul_comm]; omega

/-! ## Square root -/

/-- The integer square root, by counting up (`math.isqrt`). -/
def isqrt : Nat → Nat
  | 0 => 0
  | x + 1 => if (isqrt x + 1) * (isqrt x + 1) ≤ x + 1 then isqrt x + 1 else isqrt x

theorem isqrt_spec (x : Nat) : isqrt x * isqrt x ≤ x ∧ x < (isqrt x + 1) * (isqrt x + 1) := by
  induction x with
  | zero => simp [isqrt]
  | succ x ih =>
    simp only [isqrt]
    split
    · have : (isqrt x + 1 + 1) * (isqrt x + 1 + 1) =
          (isqrt x + 1) * (isqrt x + 1) + 2 * isqrt x + 3 := by grind
      omega
    · omega

theorem isqrt_unique (r x : Nat) (h1 : r * r ≤ x) (h2 : x < (r + 1) * (r + 1)) :
    r = isqrt x := by
  obtain ⟨s1, s2⟩ := isqrt_spec x
  rcases Nat.lt_trichotomy r (isqrt x) with h | h | h
  · have := Nat.mul_le_mul (show r + 1 ≤ isqrt x by omega) (show r + 1 ≤ isqrt x by omega)
    omega
  · exact h
  · have := Nat.mul_le_mul (show isqrt x + 1 ≤ r by omega) (show isqrt x + 1 ≤ r by omega)
    omega

theorem pw1 (k j : Nat) : 10 ^ (k + 2 * j) = 10 ^ k * 100 ^ j := by
  rw [Nat.pow_add, Nat.pow_mul]

theorem pw2 (k j : Nat) : 100 ^ (k + j + 1) = 10 ^ (k + 1) * 10 ^ (k + 1) * 100 ^ j := by
  rw [show k + j + 1 = (k + 1) + j by omega, Nat.pow_add, show (100 : Nat) = 10 * 10 from rfl,
    Nat.mul_pow]

theorem pw3 (k j : Nat) : 10 ^ (2 * (k + j + 1) + 1) = 10 ^ k * 10 ^ k * 100 ^ j * 1000 := by
  rw [show 2 * (k + j + 1) + 1 = k + k + 2 * j + 3 by omega, Nat.pow_add, Nat.pow_add,
    Nat.pow_add, Nat.pow_mul]

theorem pw4 (k : Nat) : 10 ^ (k + 3) = 10 ^ (k + 1) * 100 := by
  rw [show k + 3 = (k + 1) + 2 by omega, Nat.pow_add]

/-- While `u² · 100 ^ j ≤ x < 100 ^ m` (`k + j + 1 = m`), `u < 10 ^ (k + 1)`: the root so far
has at most `k + 1` figures. -/
theorem root_bound (u x k j : Nat) (h : u * u * 100 ^ j ≤ x) (hx : x < 100 ^ (k + j + 1)) :
    u < 10 ^ (k + 1) := by
  rw [pw2] at hx
  rcases Nat.lt_or_ge u (10 ^ (k + 1)) with h1 | h1
  · exact h1
  · have := Nat.mul_le_mul_right (100 ^ j) (Nat.mul_le_mul h1 h1)
    omega

/-- Square root: one figure. At figure `k`, `j` figures after it, the root so far `y`, the
remainder `10 ^ k · (x − y² · 100 ^ (j+1))` and D at `2 · (10 y) + 1`, offset `k + 2 j`: the
figure `v − 10 y` (0–9) with `v² · 100 ^ j ≤ x < (v + 1)² · 100 ^ j`; D ends at `2 v + 1`. -/
theorem sqrt_figure (od : Wheel → Wheel → Nat → Bool) (n x : Nat) (hod : Decides n od)
    (j k y : Nat) (R D : Wheel) (hcap : 2 * (k + j + 1) + 1 ≤ n) (hx : x < 100 ^ (k + j + 1))
    (h1 : y * y * 100 ^ (j + 1) ≤ x) (h2 : x < (y + 1) * (y + 1) * 100 ^ (j + 1))
    (hR : Fig n R) (hv : val R n = 10 ^ k * (x - y * y * 100 ^ (j + 1)))
    (hD : Fig n D) (hDv : val D n = 2 * (10 * y) + 1) :
    ∃ v, 10 * y ≤ v ∧ v < 10 * y + 10 ∧ v * v * 100 ^ j ≤ x ∧ x < (v + 1) * (v + 1) * 100 ^ j ∧
      (figLoop od n (k + 2 * j) (bumpD n) 10 R D 0 0).ok = true ∧
      (figLoop od n (k + 2 * j) (bumpD n) 10 R D 0 0).digit = v - 10 * y ∧
      (figLoop od n (k + 2 * j) (bumpD n) 10 R D 0 0).subs = v - 10 * y + 1 ∧
      Fig n (figLoop od n (k + 2 * j) (bumpD n) 10 R D 0 0).R ∧
      val (figLoop od n (k + 2 * j) (bumpD n) 10 R D 0 0).R n = 10 ^ k * (x - v * v * 100 ^ j) ∧
      Fig n (figLoop od n (k + 2 * j) (bumpD n) 10 R D 0 0).S ∧
      val (figLoop od n (k + 2 * j) (bumpD n) 10 R D 0 0).S n = 2 * v + 1 := by
  have hk3 : 10 ^ (k + 3) ≤ 10 ^ (n - (k + 2 * j)) :=
    Nat.pow_le_pow_right (by omega) (by omega)
  have hkn : 10 ^ (k + 3) ≤ 10 ^ n := Nat.pow_le_pow_right (by omega) (by omega)
  have p4 := pw4 k
  have := figLoop_spec od n (k + 2 * j) hod (bumpD n) (10 ^ k) x (fun u => u * u * 100 ^ j)
    (fun u S => Fig n S ∧ val S n = 2 * u + 1) (Nat.pow_pos (by omega)) (by omega)
    (fun u S hS hu => by
      have hb := root_bound u x k j hu hx
      refine ⟨hS.1, ?_, Nat.mul_le_mul_right _ (Nat.mul_le_mul (by omega) (by omega))⟩
      rw [val_low S _ n (by omega) (by rw [hS.2]; omega), hS.2, pw1]
      have : (u + 1) * (u + 1) * 100 ^ j - u * u * 100 ^ j = (2 * u + 1) * 100 ^ j := by grind
      rw [this]; grind)
    (fun u S hS hu => by
      have hb := root_bound (u + 1) x k j hu hx
      have := bumpD_spec n S hS.1 (by rw [hS.2]; omega)
      exact ⟨this.1, by rw [this.2, hS.2]; omega⟩)
    10 (10 * y) R D 0 0 hR (by rw [hv]; congr 2; grind) (by grind) ⟨hD, hDv⟩ (by grind)
  obtain ⟨v, a1, a2, a3, a4, a5, a6, a7, a8, a9, a10⟩ := this
  exact ⟨v, a1, a2, a3, a4, a5, by rw [a6]; omega, by rw [a7]; omega, a8, a9, a10⟩

theorem Y_step (y v : Nat) (fs : List Nat) (j : Nat) (h1 : 10 * y ≤ v) :
    y * 10 ^ (j + 1 + 1) + ((v - 10 * y) * 10 ^ (j + 1) + valW fs) =
      v * 10 ^ (j + 1) + valW fs := by
  obtain ⟨t, rfl⟩ : ∃ t, v = 10 * y + t := ⟨v - 10 * y, by omega⟩
  rw [show 10 * y + t - 10 * y = t by omega]; grind

/-- **Square root, figure by figure (6).** At figure `k` with `j + 1` figures to come, the
root so far `y` (`y² · 100 ^ (j+1) ≤ x < (y + 1)² · 100 ^ (j+1)`), the remainder
`10 ^ k · (x − y² · 100 ^ (j+1))`, D at `2 · (10 y) + 1` (so `(D − 1) / 2 = 10 y`, the root so
far one cage up) and the offset `k + 2 j`: the controller gives `j + 1` more figures, each
0–9, with `Y = y · 10 ^ (j+1) + value fs` satisfying `Y² ≤ x < (Y + 1)²`, and leaves
`10 ^ (m−1) · (x − Y²)`. -/
theorem sqrt_figures (od : Wheel → Wheel → Nat → Bool) (n m x : Nat) (hod : Decides n od)
    (hcap : 2 * m + 1 ≤ n) (hx : x < 100 ^ m) :
    ∀ j k y R D, k + j + 1 = m → y * y * 100 ^ (j + 1) ≤ x →
      x < (y + 1) * (y + 1) * 100 ^ (j + 1) →
      Fig n R → val R n = 10 ^ k * (x - y * y * 100 ^ (j + 1)) →
      Fig n D → val D n = 2 * (10 * y) + 1 →
      ∃ fs R', ctrl od n (bumpD n) (nextD n) 1 (j + 1) R D (k + 2 * j) = some (fs, R') ∧
        fs.length = j + 1 ∧ (∀ f ∈ fs, f < 10) ∧
        (y * 10 ^ (j + 1) + valW fs) * (y * 10 ^ (j + 1) + valW fs) ≤ x ∧
        x < (y * 10 ^ (j + 1) + valW fs + 1) * (y * 10 ^ (j + 1) + valW fs + 1) ∧
        Fig n R' ∧
        val R' n = 10 ^ (m - 1) * (x - (y * 10 ^ (j + 1) + valW fs) * (y * 10 ^ (j + 1) + valW fs)) := by
  have hn : 0 < n := by omega
  intro j
  induction j with
  | zero =>
    intro k y R D hkj h1 h2 hR hv hD hDv
    rw [← hkj] at hcap hx
    obtain ⟨v, b1, b2, b3, b4, b5, b6, _, b8, b9, _⟩ :=
      sqrt_figure od n x hod 0 k y R D hcap hx h1 h2 hR hv hD hDv
    have hY : y * 10 ^ (0 + 1) + valW [v - 10 * y] = v := by
      simp only [valW_cons, valW_nil, List.length_nil]; omega
    refine ⟨[v - 10 * y], _, by simp only [ctrl, b5, b6]; rfl, rfl,
      by simp; omega, ?_, ?_, b8, ?_⟩
    · rw [hY]; simpa using b3
    · rw [hY]; simpa using b4
    · rw [hY, b9, show m - 1 = k by omega]; simp
  | succ j ih =>
    intro k y R D hkj h1 h2 hR hv hD hDv
    have hcap' := hcap; have hx' := hx
    rw [← hkj] at hcap' hx'
    obtain ⟨v, b1, b2, b3, b4, b5, b6, _, b8, b9, b10, b11⟩ :=
      sqrt_figure od n x hod (j + 1) k y R D hcap' hx' h1 h2 hR hv hD hDv
    obtain ⟨R1, hR1⟩ : ∃ R1, (figLoop od n (k + 2 * (j + 1)) (bumpD n) 10 R D 0 0).R = R1 :=
      ⟨_, rfl⟩
    obtain ⟨D1, hD1⟩ : ∃ D1, (figLoop od n (k + 2 * (j + 1)) (bumpD n) 10 R D 0 0).S = D1 :=
      ⟨_, rfl⟩
    rw [hR1] at b8 b9
    rw [hD1] at b10 b11
    have hb := root_bound v x k (j + 1) b3 hx'
    have hE : 10 ^ (k + 1) = 10 * 10 ^ k := by rw [Nat.pow_succ]; omega
    have p3 := pw3 k (j + 1)
    have hpn : 10 ^ (2 * (k + (j + 1) + 1) + 1) ≤ 10 ^ n :=
      Nat.pow_le_pow_right (by omega) hcap'
    have hlt : 10 * val R1 n < 10 ^ n := by
      rw [b9]
      have e1 : x - v * v * 100 ^ (j + 1) < (2 * v + 1) * 100 ^ (j + 1) := by
        have : (v + 1) * (v + 1) * 100 ^ (j + 1) =
            v * v * 100 ^ (j + 1) + (2 * v + 1) * 100 ^ (j + 1) := by grind
        omega
      have e2 := (Nat.mul_lt_mul_left (Nat.pow_pos (n := k) (by omega : 0 < 10))).mpr e1
      have e3 : (2 * v + 1) * (10 ^ k * 100 ^ (j + 1) * 10) <
          (100 * 10 ^ k) * (10 ^ k * 100 ^ (j + 1) * 10) :=
        Nat.mul_lt_mul_of_pos_right (by omega)
          (Nat.mul_pos (Nat.mul_pos (Nat.pow_pos (by omega)) (Nat.pow_pos (by omega))) (by omega))
      have e4 : 10 * (10 ^ k * ((2 * v + 1) * 100 ^ (j + 1))) =
          (2 * v + 1) * (10 ^ k * 100 ^ (j + 1) * 10) := by grind
      have e5 : (100 * 10 ^ k) * (10 ^ k * 100 ^ (j + 1) * 10) =
          10 ^ k * 10 ^ k * 100 ^ (j + 1) * 1000 := by grind
      omega
    have htop : R1 (n - 1) = 0 := top_zero hn hlt
    have hk3 : 10 ^ (k + 3) ≤ 10 ^ n := Nat.pow_le_pow_right (by omega) (by omega)
    have p4 := pw4 k
    obtain ⟨D', d1, d2, d3⟩ := nextD_spec n D1 hn b10 (by omega) (by rw [b11]; omega)
    obtain ⟨fs, R', c1, c2, c3, c4, c5, c6, c7⟩ :=
      ih (k + 1) v (cons 0 R1) D' (by omega) b3 b4 (fig_up hn b8)
        (by rw [val_up R1 n hn hlt, b9, Nat.pow_succ]; grind) d2 (by rw [d3, b11]; omega)
    refine ⟨(v - 10 * y) :: fs, R', ?_, by simp [c2], ?_, ?_, ?_, c6, ?_⟩
    · rw [ctrl.eq_2]
      simp only [b5, b6, hD1, Bool.true_eq_false, ↓reduceIte, Nat.add_one_ne_zero,
        hR1, htop, ne_eq, not_true_eq_false, d1]
      rw [show k + 2 * (j + 1) - 1 = k + 1 + 2 * j by omega, c1]; rfl
    · intro f hf
      simp only [List.mem_cons] at hf
      rcases hf with hf | hf
      · omega
      · exact c3 f hf
    · rw [valW_cons, c2, Y_step y v fs j b1]; exact c4
    · rw [valW_cons, c2, Y_step y v fs j b1]; exact c5
    · rw [valW_cons, c2, Y_step y v fs j b1]; exact c7

/-- **The square root is correct, conditional on H-OD (6).** If the controller decides by
H-OD (`H_OD : od = Overshoot.overshoot`), then for a radicand `x` of at most `2m` figures
(`x < 100 ^ m`), `m ≥ 1` figures of the root with the first subtrahend at cage `2 (m − 1)`,
and `n ≥ 2m + 1` cages, the controller is not refused and gives `m` figures, each 0–9,
reading as the number `isqrt x`, and leaves the remainder `(x − isqrt x ²) · 10 ^ (m − 1)`. -/
theorem sqrt_correct_HOD (od : Wheel → Wheel → Nat → Bool) (H_OD : od = overshoot)
    (n m x : Nat) (hm : 0 < m) (hcap : 2 * m + 1 ≤ n) (hx : x < 100 ^ m) :
    ∃ fs R, sqroot od n m x = some (fs, R) ∧ fs.length = m ∧ (∀ f ∈ fs, f < 10) ∧
      valW fs = isqrt x ∧ Fig n R ∧ val R n = (x - isqrt x * isqrt x) * 10 ^ (m - 1) := by
  have hod := decides_of_HOD n od H_OD
  have hxn : x < 10 ^ n := by
    have : 100 ^ m ≤ 10 ^ n := by
      rw [show (100 : Nat) = 10 ^ 2 from rfl, ← Nat.pow_mul]
      exact Nat.pow_le_pow_right (by omega) (by omega)
    omega
  have h1n : 1 < 10 ^ n := Nat.one_lt_pow (by omega) (by omega)
  obtain ⟨fs, R, c1, c2, c3, c4, c5, c6, c7⟩ :=
    sqrt_figures od n m x hod hcap hx (m - 1) 0 0 (setN x) (setN 1) (by omega) (by simp)
      (by rw [show m - 1 + 1 = m by omega]; simpa using hx) (setN_fig _ _)
      (by rw [val_setN, Nat.mod_eq_of_lt hxn]; simp) (setN_fig _ _)
      (by rw [val_setN, Nat.mod_eq_of_lt h1n])
  simp only [Nat.zero_mul, Nat.zero_add] at c1 c4 c5 c7
  have hq : valW fs = isqrt x := isqrt_unique _ x c4 c5
  rw [show m - 1 + 1 = m by omega] at c1
  refine ⟨fs, R, c1, by omega, c3, hq, c6, ?_⟩
  rw [c7, ← hq, Nat.mul_comm]

/-! ## Termination of one figure (4) -/

/-- **A figure ends, conditional on H-OD (4)**, for a subtrahend unchanged by its bands
(division). With valid alignment, `R < 10 · S · 10 ^ off` at the start of the figure and
the figure is not refused: it makes at most 10 subtractions (`subs`, one
more than the figure), the figure is `R / (S · 10 ^ off)`, at most 9, the remainder is left
at `R mod (S · 10 ^ off)`, and the subtrahend is unchanged (retention, 3). -/
theorem figure_terminates_HOD (od : Wheel → Wheel → Nat → Bool) (H_OD : od = overshoot)
    (n off : Nat) (R S : Wheel) (hR : Fig n R) (hS : Fig n S) (hoff : off ≤ n)
    (halign : val R n < 10 * (10 ^ off * val S (n - off))) :
    (figLoop od n off id 10 R S 0 0).ok = true ∧
    (figLoop od n off id 10 R S 0 0).digit = val R n / (10 ^ off * val S (n - off)) ∧
    (figLoop od n off id 10 R S 0 0).digit ≤ 9 ∧
    (figLoop od n off id 10 R S 0 0).subs = (figLoop od n off id 10 R S 0 0).digit + 1 ∧
    Fig n (figLoop od n off id 10 R S 0 0).R ∧
    val (figLoop od n off id 10 R S 0 0).R n = val R n % (10 ^ off * val S (n - off)) ∧
    (figLoop od n off id 10 R S 0 0).S = S := by
  have hod := decides_of_HOD n od H_OD
  obtain ⟨P, hP⟩ : ∃ P, 10 ^ off * val S (n - off) = P := ⟨_, rfl⟩
  rw [hP] at halign ⊢
  have := figLoop_spec od n off hod id 1 (val R n) (fun u => u * P) (fun _ S' => S' = S)
    (by omega) hoff
    (fun u S' hS' _ => by
      rw [hS']
      refine ⟨hS, ?_, Nat.mul_le_mul_right _ (by omega)⟩
      rw [hP, Nat.one_mul, Nat.add_mul, Nat.one_mul]; omega)
    (fun _ S' hS' _ => hS') 10 0 R S 0 0 hR (by simp) (by simp) rfl (by simpa [Nat.mul_comm] using halign)
  obtain ⟨v, _, a2, a3, a4, a5, a6, a7, a8, a9, a10⟩ := this
  have hq : val R n / P = v := Nat.div_eq_of_lt_le a3 a4
  refine ⟨a5, by rw [a6, hq]; omega, by rw [a6]; omega, by rw [a7, a6], a8, ?_, a10⟩
  rw [a9, Nat.mod_eq_sub_mul_div, hq, Nat.one_mul, Nat.mul_comm P v]

/-! ## The warnings, from tooth turns

`Overshoot` defines the warnings from the figures (`a_i < b_i`). Here they are set by the
tooth turns of `DivNoCarry`'s rows: a remainder cage turned back from 0 (to 9) is warned. -/

/-- The band's state with the remainder's warnings. -/
structure DivSW where
  s : DivS
  w : Nat → Bool

/-- A row of subtraction without carriage that records warnings: a cage turned back while
at 0 passes to 9 and is warned; a warning stays set (no carriage acts on it). -/
def subRowW (p k : Nat) (x : DivSW) : DivSW where
  s := subRow p k x.s
  w j := x.w j || (decide (reach p k j) && x.s.g (j - k) != 0 && x.s.b j == 0)

theorem iter_subRowW_s (p k : Nat) (x : DivSW) (m : Nat) :
    (iter (subRowW p k) m x).s = iter (subRow p k) m x.s := by
  induction m with
  | zero => rfl
  | succ m ih => simp only [iter, subRowW, ih]

theorem subRowW_w (p k : Nat) (S R : Wheel) (hS : Fig p S) (hR : ∀ j, reach p k j → R j < 10)
    (m : Nat) (hm : m ≤ 9) (j : Nat) :
    (iter (subRowW p k) m ⟨band0 S R, fun _ => false⟩).w j =
      decide (reach p k j ∧ R j < min m (S (j - k))) := by
  induction m with
  | zero => simp [iter]
  | succ m ih =>
    have RI := DivNoCarry.row_iter bwd 9 DivNoCarry.bwd_eq p k (band0 S R) hS
      (fun _ _ => show (0 : Nat) < 10 by omega) hR m
    simp only [iter]
    simp only [subRowW]
    rw [ih (by omega), iter_subRowW_s]
    by_cases hj : reach p k j
    · have hjp : j - k < p := hj.2
      rw [RI.1 (j - k), RI.2.2 j]
      simp only [hjp, hj, ↓reduceIte, band0]
      have := hS (j - k) hjp
      have := hR j hj
      apply Bool.eq_iff_iff.mpr
      simp only [Bool.or_eq_true, decide_eq_true_eq, Bool.and_eq_true, bne_iff_ne, ne_eq,
        beq_iff_eq, true_and]
      omega
    · simp [hj]

open Babbage.Overshoot (start) in
/-- **The warnings from tooth turns.** After the nine rows of subtraction without carriage
at offset `off`, the warnings set by the tooth turns (a cage passing from 0 to 9) are
exactly `Overshoot.start`'s warnings `R_c < (S placed at off)_c`, and the cages are its
figures: the borrows of the successful path start from the state the tooth turns leave. -/
theorem warnings_from_teeth (n off : Nat) (R S : Wheel) (hR : Fig n R) (hS : Fig n S) :
    (∀ c, (iter (subRowW (n - off) off) 9 ⟨band0 S R, fun _ => false⟩).w c =
      (start n R (place S off)).w c) ∧
    (∀ c, c < n → (iter (subRowW (n - off) off) 9 ⟨band0 S R, fun _ => false⟩).s.b c =
      (start n R (place S off)).f c) := by
  refine ⟨fun c => ?_, fun c hc => ?_⟩
  · rw [subRowW_w (n - off) off S R (fun i hi => hS i (by omega))
      (fun j hj => hR j (by have := hj.2; omega)) 9 (by omega)]
    simp only [start]
    apply Bool.eq_iff_iff.mpr
    simp only [decide_eq_true_eq]
    unfold reach place
    by_cases h : off ≤ c
    · rw [ite_eq_left h]
      constructor
      · rintro ⟨h1, h2⟩; omega
      · rintro ⟨h1, h2⟩; have := hS (c - off) (by omega); omega
    · rw [ite_eq_right h]; omega
  · rw [iter_subRowW_s]; exact subRows_eq_subFig_off n off R S hR hS c hc

/-! ## The charts' cases, by computation (with H-OD's decision) -/

/-- The figures and the remainder's cages, top cage first. -/
def readout (n : Nat) (r : Option (List Nat × Wheel)) : Option (List Nat × List Nat) :=
  r.map fun p => (p.1, (List.range n).reverse.map p.2)

/-- 9889 ÷ 49 (F/021–024), five cages, three figures: 201, remainder 04000. -/
theorem ex_div_9889 : readout 5 (divide overshoot 5 3 9889 49) = some ([2, 0, 1], [0, 4, 0, 0, 0]) := by
  decide

/-- √40601 (F/026–029), six cages, three figures: 201, remainder 020000. -/
theorem ex_sqrt_40601 :
    readout 6 (sqroot overshoot 6 3 40601) = some ([2, 0, 1], [0, 2, 0, 0, 0, 0]) := by
  decide

end Babbage.SRT
