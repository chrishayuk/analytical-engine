import Babbage.GrowthStore
import Babbage.CardSets

/-!
# Fixed schedules against December 1837: growth bounds over straight-line decks

`CardSets.lean` shows that a run of K passes of the card sets of 31 July 1836
(either mechanism) is a run of a fixed straight-line deck (`unroll_equiv`,
`unroll_halts`), one that every configuration accepts (`unroll_accepted`, in
particular `c1836`, which has no combinatorial and no backing card). This file
composes the one-card bounds of `Growth.lean` (`step_inv`) and
`GrowthStore.lean` (`step_invS`) over such decks, and separates December 1837
from them.

**Conventions.** Normal halting (the run passes its last card; an error is not
an ending, rule 14a). Numbers are any `Arith` with a `Sized` size; the
separations are for whole numbers (`intArith`, size `natAbs`). The input n is
placed before the first card (rule 15): in fixed store columns and, where the
configuration has them, on the combinatorial wheels. Both separations use one
initial state, `dblInit n` (n in v0, 1 in v1, n on the wheels, every other
column 0), given alike to the deck of December 1837 and to the 1836 deck (and,
as its store, to the run of the card sets). A 1836 deck has no card that reads
the wheels, so it sees n through v0 only; the 1837 witnesses read n from the
wheels and ignore v0.

**Bounds** (`fwd_bound`: a run in which every card goes on to the next card
passes each card at most once, so a halting run applies the one-card bound at
most L times):

* `straight_le_pow`: a deck accepted by `c1836`, every repetition count a
  number card (`ConstReps`), number cards of size ≤ K, from numbers within
  X ≥ 2: everything given off when it halts is at most
  X ^ ((3 ^ (K + 1)) ^ L), a power of the input fixed by the deck.
* `straight_le_tw`: the same with repetition counts also from the store:
  at most `tw (3L) (X + 2L)`, a tower of 2s of height fixed by the deck.
* `sets_le_pow`, `sets_le_tw`: the same for a run of any fixed number of
  passes of the card-set pass machine (any mechanism: the sets or the lever),
  through `unroll_halts`.
* `empty37_le_pow`, `empty37_le_tw`: the same bounds hold for every deck
  accepted by **December 1837** started with **nothing on the wheels**: its
  combinatorial card cannot stand before a counted backing to card 0, so a
  counted backing finds empty wheels and errs, and a halting run passes no
  backing card at all.

**Separations.**

* `sep_numcards` (counts from number cards, in both configurations):
  `dblDeck`, accepted by December 1837 and with no repetition card, halts from
  `dblInit n` with the single result 2ⁿ for every n ≥ 1 (`dbl_halts`); no deck
  accepted by `c1836` with `ConstReps` gives 2ⁿ among its results, on halting,
  from `dblInit n` for every n ≥ 1 (`no_two_pow_1836`).
* `sep_store` (counts from the store allowed, in both): `towerDeck` (December
  1837) halts from `dblInit n` with the single result 2↑↑n for every n ≥ 1
  (`tower_halts_dbl`); no deck accepted by `c1836` gives 2↑↑n among its
  results, on halting, from `dblInit n` for every n ≥ 1 (`no_tet_1836`),
  whatever its counts.
* `sets_no_two_pow`, `sets_no_tet`: so no run of a fixed number of passes of
  the card sets of July 1836 gives those functions either, started with the
  store of `dblInit n`.
* `sep_wheels_only`, `no_tet_1836_wheels_only`, `sets_no_tet_wheels_only`: the
  earlier form, from `towerInit n` (n on the wheels and in no column). The 1836
  side never sees n there, so these show a difference of input access only.

**What the separations rest on.** The input n on the wheels as well as in v0.
The three input conventions (store only; store and wheels; wheels only) are
set out in `docs/card-sets-1836.md` §3.6.1. With the input
in store columns only (wheels empty), December 1837 obeys the same bounds
(`empty37_le_pow`, `empty37_le_tw`), so under that convention these bounds do
not separate it from a straight-line deck. And the 1836-07 runs are cut after a
number of passes fixed by the deck; a pass machine itself never halts.

Not proved: anything about the historical machinery; that `src/cardsets.rs`
or `src/sketch.rs` implement the models (tested); that the bounds are tight.
-/

namespace Babbage

open Babbage.CardSets Babbage.Drum

variable {V : Type}

theorem Inv.mono {A : Arith V} {S : Sized A} {K X Y : Nat} {s : State V}
    (h : Inv A S K X s) (hXY : X ≤ Y) : Inv A S K Y s :=
  ⟨by have := h.two; omega, by have := h.lits; omega, fun j => Nat.le_trans (h.store j) hXY,
    Nat.le_trans h.wheels hXY, fun v hv => Nat.le_trans (h.out v hv) hXY⟩

theorem step_run_lt {A : Arith V} {d : Deck} {s s' : State V} (h : step A d s = .run s') :
    s.pc < d.length := by
  cases hc : d[s.pc]? with
  | none => simp [step, hc] at h
  | some c => exact (List.getElem?_eq_some_iff.mp hc).1

/-- Every card from a state satisfying `P` goes on to the next card, to a state
satisfying `P`. -/
def Forward (A : Arith V) (d : Deck) (P : State V → Prop) : Prop :=
  ∀ s s', P s → step A d s = .run s' → P s' ∧ s'.pc = s.pc + 1

/-- **A run that only goes forward.** If each card multiplies the bound by at
most `g`, a halting run from `s` ends within `g` applied once per card from
`s.pc` to the end. -/
theorem fwd_bound {A : Arith V} {S : Sized A} {K : Nat} {d : Deck} (g : Nat → Nat)
    (hg : ∀ x, x ≤ g x)
    (hstepI : ∀ X (s s' : State V), Inv A S K X s → step A d s = .run s' → Inv A S K (g X) s')
    (P : State V → Prop) (hF : Forward A d P) :
    ∀ n (s : State V) X (s' : State V), P s → Inv A S K X s → run A d n s = .halt s' →
      Inv A S K (it g (d.length - s.pc) X) s' := by
  intro n
  induction n with
  | zero => intro s X s' _ _ h; simp [run] at h
  | succ n ih =>
    intro s X s' hP hi h
    simp only [run] at h
    cases hstep : step A d s with
    | err => rw [hstep] at h; cases h
    | halt t =>
      rw [hstep] at h; cases h
      rw [(step_halt_eq hstep).1]
      exact hi.mono (it_infl hg _ _)
    | run t =>
      rw [hstep] at h
      obtain ⟨hPt, hpc⟩ := hF s t hP hstep
      have hlt := step_run_lt hstep
      have := ih t (g X) s' hPt (hstepI X s t hi hstep) h
      rw [hpc] at this
      rwa [show d.length - s.pc = (d.length - (s.pc + 1)) + 1 by omega, it_succ']

/-- A card that is not a backing card goes on to the next card; only a
combinatorial card changes the wheels. -/
theorem step_next {A : Arith V} {d : Deck} {s s' : State V}
    (hb : ∀ t b, d[s.pc]? ≠ some (Card.back t b)) (h : step A d s = .run s') :
    s'.pc = s.pc + 1 ∧ (s'.wheels = s.wheels ∨ ∃ src, d[s.pc]? = some (Card.set src)) := by
  cases hc : d[s.pc]? with
  | none => simp [step, hc] at h
  | some card =>
    cases card with
    | back t b => exact absurd hc (hb t b)
    | set src =>
      refine ⟨?_, Or.inr ⟨src, rfl⟩⟩
      simp only [step, hc] at h
      split at h
      · cases h; rfl
      · cases h
    | op o a b dst =>
      simp only [step, hc] at h
      split at h
      · cases h; exact ⟨rfl, Or.inl rfl⟩
      · cases h
    | rep o c b n =>
      simp only [step, hc] at h
      split at h
      · cases h
      · split at h
        · cases h; exact ⟨rfl, Or.inl rfl⟩
        · cases h
    | result c =>
      simp only [step, hc] at h
      cases h; exact ⟨rfl, Or.inl rfl⟩

theorem forward_straight {A : Arith V} {d : Deck} (hacc : Accepts c1836 d) :
    Forward A d (fun _ => True) := by
  intro s s' _ h
  refine ⟨trivial, (step_next (fun t b hc => ?_) h).1⟩
  have := hacc _ _ hc
  simp [c1836] at this

/-- December 1837, the wheels empty: they stay empty until a combinatorial card,
and no counted backing to card 0 can stand after one. -/
def Empty37 (d : Deck) (s : State V) : Prop :=
  s.wheels = none ∨ ∃ j src, j < s.pc ∧ d[j]? = some (Card.set src)

theorem forward_empty37 {A : Arith V} {d : Deck} (hacc : Accepts c1837 d)
    (hno : ∀ (i t : Nat), d[i]? ≠ some (Card.back t false)) : Forward A d (Empty37 d) := by
  intro s s' hP h
  have hb : ∀ t b, d[s.pc]? ≠ some (Card.back t b) := by
    intro t b hc
    cases b with
    | false => exact hno _ _ hc
    | true =>
      rcases hP with hw | ⟨j, src, hj, hs⟩
      · simp [step, hc, hw] at h
      · obtain ⟨_, ht, ht0, hgrp⟩ := hacc _ _ hc
        have ht0 : t = 0 := by simpa [c1837] using ht0
        have := hgrp rfl rfl j _ (by omega) hj hs
        simp [isSet] at this
  obtain ⟨hpc, hw⟩ := step_next hb h
  refine ⟨?_, hpc⟩
  rcases hw with hw | ⟨src, hs⟩
  · rcases hP with hP | ⟨j, src, hj, hs⟩
    · exact Or.inl (hw.trans hP)
    · exact Or.inr ⟨j, src, by omega, hs⟩
  · exact Or.inr ⟨s.pc, src, by omega, hs⟩

/-! ## The bounds -/

/-- **A straight-line deck, counts from number cards**: at most a fixed power of
the input. -/
theorem straight_le_pow {A : Arith V} (S : Sized A) {K X : Nat} {d : Deck}
    (hacc : Accepts c1836 d) (hl : LitsLe A S K d) (hc : ConstReps d) {s : State V}
    (hs : Inv A S K X s) {n : Nat} {s' : State V} (hrun : run A d n s = .halt s') :
    ∀ v ∈ s'.out, S.sz v ≤ X ^ ((3 ^ (K + 1)) ^ d.length) := by
  have h := fwd_bound (grow K) (le_grow K) (fun X s s' hi h => step_inv S hl hc hi h)
    _ (forward_straight hacc) n s X s' trivial hs hrun
  intro v hv
  refine Nat.le_trans (h.out v hv) ?_
  rw [← it_grow]
  exact it_le_it (le_grow K) X (Nat.sub_le _ _)

/-- **A straight-line deck, counts from number cards or the store**: at most a
tower of 2s of height fixed by the deck. -/
theorem straight_le_tw {A : Arith V} (S : Sized A) {K X : Nat} {d : Deck}
    (hacc : Accepts c1836 d) (hl : LitsLe A S K d) {s : State V}
    (hs : Inv A S K X s) {n : Nat} {s' : State V} (hrun : run A d n s = .halt s') :
    ∀ v ∈ s'.out, S.sz v ≤ tw (3 * d.length) (X + 2 * d.length) := by
  have h := fwd_bound growS le_growS (fun X s s' hi h => step_invS S hl hi h)
    _ (forward_straight hacc) n s X s' trivial hs hrun
  intro v hv
  exact Nat.le_trans (h.out v hv)
    (Nat.le_trans (it_le_it le_growS X (Nat.sub_le _ _)) (it_growS_le _ _))

theorem no_always_back_1837 {A : Arith V} {d : Deck} (hacc : Accepts c1837 d) {s : State V}
    (h0 : s.pc = 0) {n : Nat} {s' : State V} (hrun : run A d n s = .halt s') :
    ∀ (i t : Nat), d[i]? ≠ some (Card.back t false) := fun _ _ hi =>
  never_halts_from_start (backward_of_accepts hacc) hi s h0 ⟨n, s', hrun⟩

/-- **December 1837 from empty wheels, counts from number cards**: the bound of
`straight_le_pow`. -/
theorem empty37_le_pow {A : Arith V} (S : Sized A) {K X : Nat} {d : Deck}
    (hacc : Accepts c1837 d) (hl : LitsLe A S K d) (hc : ConstReps d) {s : State V}
    (hs : Inv A S K X s) (h0 : s.pc = 0) (hw : s.wheels = none) {n : Nat} {s' : State V}
    (hrun : run A d n s = .halt s') :
    ∀ v ∈ s'.out, S.sz v ≤ X ^ ((3 ^ (K + 1)) ^ d.length) := by
  have h := fwd_bound (grow K) (le_grow K) (fun X s s' hi h => step_inv S hl hc hi h)
    _ (forward_empty37 hacc (no_always_back_1837 hacc h0 hrun)) n s X s' (Or.inl hw) hs hrun
  intro v hv
  refine Nat.le_trans (h.out v hv) ?_
  rw [← it_grow]
  exact it_le_it (le_grow K) X (Nat.sub_le _ _)

/-- **December 1837 from empty wheels, counts from the store allowed**: the
bound of `straight_le_tw`. -/
theorem empty37_le_tw {A : Arith V} (S : Sized A) {K X : Nat} {d : Deck}
    (hacc : Accepts c1837 d) (hl : LitsLe A S K d) {s : State V}
    (hs : Inv A S K X s) (h0 : s.pc = 0) (hw : s.wheels = none) {n : Nat} {s' : State V}
    (hrun : run A d n s = .halt s') :
    ∀ v ∈ s'.out, S.sz v ≤ tw (3 * d.length) (X + 2 * d.length) := by
  have h := fwd_bound growS le_growS (fun X s s' hi h => step_invS S hl hi h)
    _ (forward_empty37 hacc (no_always_back_1837 hacc h0 hrun)) n s X s' (Or.inl hw) hs hrun
  intro v hv
  exact Nat.le_trans (h.out v hv)
    (Nat.le_trans (it_le_it le_growS X (Nat.sub_le _ _)) (it_growS_le _ _))

/-! ## The card sets of July 1836: a fixed number of passes -/

/-- **A fixed number of passes of the card sets** (any mechanism), counts from
number cards: at most a fixed power of the input. -/
theorem sets_le_pow {A : Arith V} (S : Sized A) {C M : Type} (F : List C) (adv : M → M)
    (inst : M → C → DStep) (m0 : M) (P : Nat) (hF : 0 < F.length) {K X : Nat}
    (hl : LitsLe A S K (unroll F adv inst m0 P)) (hc : ConstReps (unroll F adv inst m0 P))
    (st : Nat → V) (w : Option Nat) (hs : Inv A S K X ⟨0, st, w, []⟩) (s : PState M V)
    (h : prun A F adv inst (P * F.length) ⟨m0, 0, st, []⟩ = some s) :
    ∀ v ∈ s.out, S.sz v ≤ X ^ ((3 ^ (K + 1)) ^ (P * F.length)) := by
  have hr := unroll_halts A F adv inst m0 P st w [] hF s h
  have := straight_le_pow S (unroll_accepted c1836 F adv inst m0 P) hl hc hs hr
  rwa [unroll_length] at this

/-- The same, counts from number cards or the store. -/
theorem sets_le_tw {A : Arith V} (S : Sized A) {C M : Type} (F : List C) (adv : M → M)
    (inst : M → C → DStep) (m0 : M) (P : Nat) (hF : 0 < F.length) {K X : Nat}
    (hl : LitsLe A S K (unroll F adv inst m0 P))
    (st : Nat → V) (w : Option Nat) (hs : Inv A S K X ⟨0, st, w, []⟩) (s : PState M V)
    (h : prun A F adv inst (P * F.length) ⟨m0, 0, st, []⟩ = some s) :
    ∀ v ∈ s.out, S.sz v ≤ tw (3 * (P * F.length)) (X + 2 * (P * F.length)) := by
  have hr := unroll_halts A F adv inst m0 P st w [] hF s h
  have := straight_le_tw S (unroll_accepted c1836 F adv inst m0 P) hl hs hr
  rwa [unroll_length] at this

/-! ## Every deck has a bound on its number cards -/

def litSz {A : Arith V} (S : Sized A) : Src → Nat
  | .num v => S.sz (A.lit v)
  | .col _ => 0

theorem litsLe_exists {A : Arith V} (S : Sized A) (d : Deck) :
    LitsLe A S (((d.flatMap srcs).map (litSz S)).sum) d := by
  intro i card hc v hv
  have hm : Src.num v ∈ d.flatMap srcs :=
    List.mem_flatMap.mpr ⟨card, List.mem_of_getElem? hc, hv⟩
  have := le_sum_of_mem (List.mem_map_of_mem (f := litSz S) hm)
  simpa [litSz] using this

/-! ## Polynomial against exponential -/

theorem sq_lt_two_pow' : ∀ m, (m + 5) * (m + 5) < 2 ^ (m + 5) := by
  intro m
  induction m with
  | zero => decide
  | succ m ih =>
    have h1 : (m + 1 + 5) * (m + 1 + 5) = (m + 5) * (m + 5) + 2 * (m + 5) + 1 := by
      rw [show m + 1 + 5 = (m + 5) + 1 by omega, Nat.add_mul, Nat.mul_add, Nat.mul_one,
        Nat.one_mul]; omega
    have h2 : 5 * (m + 5) ≤ (m + 5) * (m + 5) := Nat.mul_le_mul_right (m + 5) (by omega)
    rw [h1, show m + 1 + 5 = (m + 5) + 1 by omega, Nat.pow_succ]
    omega

theorem sq_lt_two_pow (t : Nat) (ht : 5 ≤ t) : t * t < 2 ^ t := by
  obtain ⟨m, rfl⟩ : ∃ m, t = m + 5 := ⟨t - 5, by omega⟩
  exact sq_lt_two_pow' m

/-- For every a and e there is an n ≥ 1 with (n + a)^e < 2^n. -/
theorem exists_pow_lt_two_pow (a e : Nat) : ∃ n, 1 ≤ n ∧ (n + a) ^ e < 2 ^ n := by
  let t := a + e + 5
  refine ⟨2 ^ (t + 1), Nat.one_le_two_pow, ?_⟩
  have ha : a < 2 ^ (t + 1) :=
    Nat.lt_of_lt_of_le Nat.lt_two_pow_self (Nat.pow_le_pow_right (by omega) (by omega))
  have hx : 2 ^ (t + 1) + a ≤ 2 ^ (t + 2) := by rw [Nat.pow_succ 2 (t + 1)]; omega
  have hsq := sq_lt_two_pow t (by omega)
  have he : (t + 2) * e < 2 ^ (t + 1) := by
    have h1 : (t + 2) * e ≤ (t + 2) * t := Nat.mul_le_mul_left _ (by omega)
    have h2 : (t + 2) * t ≤ 2 * (t * t) := by
      rw [Nat.add_mul]
      have : 2 * t ≤ t * t := Nat.mul_le_mul_right t (by omega)
      omega
    rw [Nat.pow_succ]; omega
  calc (2 ^ (t + 1) + a) ^ e ≤ (2 ^ (t + 2)) ^ e := Nat.pow_le_pow_left hx e
    _ = 2 ^ ((t + 2) * e) := by rw [← Nat.pow_mul]
    _ < 2 ^ (2 ^ (t + 1)) := Nat.pow_lt_pow_right (by omega) he

/-! ## The witnesses of December 1837 -/

/-- `× v1 2 > v1; back counted; result v1`: 2ⁿ, n on the wheels. -/
def dblDeck : Deck := [.op .mul (.col 1) (.num 2) 1, .back 0 true, .result 1]

/-- The input n in v0 and on the wheels, 1 in v1. -/
def dblInit (n : Nat) : State Int :=
  ⟨0, fun j => if j = 0 then (n : Int) else if j = 1 then 1 else 0, some n, []⟩

theorem dblDeck_accepted : Accepts c1837 dblDeck := by
  intro i card h
  match i, h with
  | 0, h | 2, h => simp [dblDeck] at h; subst h; trivial
  | 1, h =>
    simp [dblDeck] at h; subst h
    refine ⟨rfl, by omega, Or.inr rfl, fun _ _ j card' _ hj hj' => ?_⟩
    match j, hj with
    | 0, _ => simp [dblDeck] at hj'; subst hj'; rfl
  | i + 3, h => simp [dblDeck] at h

theorem dblDeck_constReps : ConstReps dblDeck := by
  intro i o c b n h
  match i, h with
  | 0, h | 1, h | 2, h => simp [dblDeck] at h
  | i + 3, h => simp [dblDeck] at h

theorem dbl_loop (w : Nat) : ∀ (x : Int) (st : Nat → Int), st 1 = x →
    ∃ n st' wh, run intArith dblDeck n ⟨0, st, some (w + 1), []⟩ =
      .halt ⟨3, st', wh, [x * 2 ^ (w + 1)]⟩ := by
  induction w with
  | zero =>
    intro x st h1
    refine ⟨4, upd st 1 (x * 2), some 0, ?_⟩
    simp [run, step, dblDeck, fetch, intOp, upd, h1]
  | succ w ih =>
    intro x st h1
    obtain ⟨n, st', wh, h⟩ := ih (x * 2) (upd st 1 (x * 2)) (by simp [upd])
    refine ⟨2 + n, st', wh, ?_⟩
    rw [run_add]
    have e : x * 2 * 2 ^ (w + 1) = x * 2 ^ (w + 1 + 1) := by
      rw [Int.pow_succ 2 (w + 1), Int.mul_assoc, Int.mul_comm 2]
    rw [← e]
    simpa [run, step, dblDeck, fetch, intOp, h1] using h

/-- **December 1837, counts from number cards**: `dblDeck` halts from `dblInit n`
with the single result 2ⁿ, for every n ≥ 1. -/
theorem dbl_halts (n : Nat) (hn : 1 ≤ n) :
    ∃ k st' wh, run intArith dblDeck k (dblInit n) = .halt ⟨3, st', wh, [(2 : Int) ^ n]⟩ := by
  obtain ⟨w, rfl⟩ : ∃ w, n = w + 1 := ⟨n - 1, by omega⟩
  obtain ⟨k, st', wh, h⟩ := dbl_loop w 1 (dblInit (w + 1)).store (by simp [dblInit])
  have e : dblInit (w + 1) = ⟨0, (dblInit (w + 1)).store, some (w + 1), []⟩ := rfl
  exact ⟨k, st', wh, by rw [e]; simpa using h⟩

theorem dblInit_inv (K n : Nat) : Inv intArith intSized K (n + (K + 2)) (dblInit n) where
  two := by omega
  lits := by omega
  store := by
    intro j; simp only [dblInit, intSized]
    split
    · simp
    · split <;> simp <;> omega
  wheels := by simp [dblInit]
  out := by simp [dblInit]

/-- **December 1837, counts from the store**: `towerDeck` halts from `dblInit n`
(n in v0 and on the wheels, 1 in v1) with the single result 2↑↑n, for every
n ≥ 1. The deck reads n from the wheels and never reads v0 (it uses v1 and v3
only), so this is `tower_halts` from the store of `dblInit n`. -/
theorem tower_halts_dbl (n : Nat) (hn : 1 ≤ n) :
    ∃ k st' wh, run intArith towerDeck k (dblInit n) =
      .halt ⟨6, st', wh, [((tet n : Nat) : Int)]⟩ := by
  obtain ⟨w, rfl⟩ : ∃ w, n = w + 1 := ⟨n - 1, by omega⟩
  obtain ⟨k, st', wh, h⟩ := loop w 1 (dblInit (w + 1)).store [] (by simp [dblInit])
  have e : dblInit (w + 1) = ⟨0, (dblInit (w + 1)).store, some (w + 1), []⟩ := rfl
  exact ⟨k, st', wh, by rw [e, tet_eq_exp2]; simpa using h⟩

theorem towerInit_inv' (K n : Nat) : Inv intArith intSized K (n + (K + 2)) (towerInit n) where
  two := by omega
  lits := by omega
  store := by intro j; simp only [towerInit, intSized]; split <;> simp <;> omega
  wheels := by simp [towerInit]
  out := by simp [towerInit]

/-! ## The separations -/

/-- **No straight-line deck with counts from number cards gives 2ⁿ.** For every
deck accepted by `c1836` with `ConstReps`, there is an n ≥ 1 such that every
number it gives off, if it halts from `dblInit n`, has size less than 2ⁿ. -/
theorem no_two_pow_1836 {d : Deck} (hacc : Accepts c1836 d) (hc : ConstReps d) :
    ∃ n, 1 ≤ n ∧ ∀ k s', run intArith d k (dblInit n) = .halt s' →
      ∀ v ∈ s'.out, v.natAbs < 2 ^ n := by
  let K := ((d.flatMap srcs).map (litSz intSized)).sum
  obtain ⟨n, hn, hlt⟩ := exists_pow_lt_two_pow (K + 2) ((3 ^ (K + 1)) ^ d.length)
  refine ⟨n, hn, fun k s' hrun v hv => ?_⟩
  have := straight_le_pow intSized hacc (litsLe_exists intSized d) hc (dblInit_inv K n) hrun v hv
  exact Nat.lt_of_le_of_lt this hlt

/-- **Separation, counts from number cards.** A deck of December 1837 with no
repetition card computes n ↦ 2ⁿ (n ≥ 1, input in v0 and on the wheels, normal
halting), and no deck of 1836 (`c1836`: the straight-line decks, to which every
run of the card sets of July 1836 unrolls) whose counts are number cards does:
for each, some n ≥ 1 at which it does not halt with 2ⁿ among its results. -/
theorem sep_numcards :
    (Accepts c1837 dblDeck ∧ ConstReps dblDeck ∧
      ∀ n, 1 ≤ n → ∃ k st' wh, run intArith dblDeck k (dblInit n) =
        .halt ⟨3, st', wh, [(2 : Int) ^ n]⟩) ∧
    ∀ d, Accepts c1836 d → ConstReps d →
      ¬ ∀ n, 1 ≤ n → ∃ k s', run intArith d k (dblInit n) = .halt s' ∧ (2 : Int) ^ n ∈ s'.out := by
  refine ⟨⟨dblDeck_accepted, dblDeck_constReps, dbl_halts⟩, fun d hacc hc H => ?_⟩
  obtain ⟨n, hn, hb⟩ := no_two_pow_1836 hacc hc
  obtain ⟨k, s', hr, hm⟩ := H n hn
  have := hb k s' hr _ hm
  simp [Int.natAbs_pow] at this

theorem tw_strict : ∀ k x y, x < y → tw k x < tw k y := by
  intro k
  induction k with
  | zero => intro x y h; exact h
  | succ k ih =>
    intro x y h
    show it _ (k + 1) x < it _ (k + 1) y
    rw [it_succ', it_succ']
    exact ih _ _ (Nat.pow_lt_pow_right (by omega) h)

/-- **No straight-line deck gives 2↑↑n**, whatever its repetition counts. For
every deck accepted by `c1836`, there is an n ≥ 1 such that every number it
gives off, if it halts from `dblInit n` (n in v0 and on the wheels), has size
less than 2↑↑n. -/
theorem no_tet_1836 {d : Deck} (hacc : Accepts c1836 d) :
    ∃ n, 1 ≤ n ∧ ∀ k s', run intArith d k (dblInit n) = .halt s' →
      ∀ v ∈ s'.out, v.natAbs < tet n := by
  let K := ((d.flatMap srcs).map (litSz intSized)).sum
  let J := 3 * d.length
  let Cc := K + 2 + 2 * d.length
  let p := J + 1 + Cc
  refine ⟨J + p + 1, by omega, fun k s' hrun v hv => ?_⟩
  have h := straight_le_tw intSized hacc (litsLe_exists intSized d) (dblInit_inv K _) hrun v hv
  have hp : J + p + 1 + Cc ≤ tw p 1 :=
    Nat.le_trans (by have := two_mul_le_two_pow p; omega) (pow_le_tw p)
  have h3 : tw J (J + p + 1 + Cc) ≤ tw (J + p) 1 := by
    rw [← tw_comp]; exact tw_mono J _ _ hp
  rw [tet_eq_tw]
  show intSized.sz v < 2 ^ tw (J + p) 1
  have : intSized.sz v ≤ tw (J + p) 1 := by
    refine Nat.le_trans h (Nat.le_trans ?_ h3)
    exact tw_mono J _ _ (by omega)
  exact Nat.lt_of_le_of_lt this Nat.lt_two_pow_self

/-- **Separation, counts from the store allowed** (rule 3a as `src/sketch.rs`
reads it, in both configurations). `towerDeck` (December 1837) computes
n ↦ 2↑↑n (n ≥ 1, input in v0 and on the wheels, normal halting); no deck
accepted by `c1836` does from the same initial state `dblInit n`: for each,
some n ≥ 1 at which it does not halt with 2↑↑n among its results. -/
theorem sep_store :
    (Accepts c1837 towerDeck ∧
      ∀ n, 1 ≤ n → ∃ k st' wh, run intArith towerDeck k (dblInit n) =
        .halt ⟨6, st', wh, [((tet n : Nat) : Int)]⟩) ∧
    ∀ d, Accepts c1836 d →
      ¬ ∀ n, 1 ≤ n → ∃ k s', run intArith d k (dblInit n) = .halt s' ∧
        ((tet n : Nat) : Int) ∈ s'.out := by
  refine ⟨⟨towerDeck_accepted, tower_halts_dbl⟩, fun d hacc H => ?_⟩
  obtain ⟨n, hn, hb⟩ := no_tet_1836 hacc
  obtain ⟨k, s', hr, hm⟩ := H n hn
  have := hb k s' hr _ hm
  simp at this

/-! ## The card sets of July 1836, for a fixed number of passes -/

/-- **No fixed number of passes of the card sets gives 2ⁿ** (counts from number
cards; any mechanism, so the sets and the lever alike; the store of `dblInit n`
as the input). -/
theorem sets_no_two_pow {C M : Type} (F : List C) (adv : M → M) (inst : M → C → DStep) (m0 : M)
    (P : Nat) (hF : 0 < F.length) (hc : ConstReps (unroll F adv inst m0 P)) :
    ¬ ∀ n, 1 ≤ n → ∃ s, prun intArith F adv inst (P * F.length) ⟨m0, 0, (dblInit n).store, []⟩ =
      some s ∧ (2 : Int) ^ n ∈ s.out := by
  intro H
  refine (sep_numcards.2 _ (unroll_accepted c1836 F adv inst m0 P) hc) fun n hn => ?_
  obtain ⟨s, hs, hm⟩ := H n hn
  exact ⟨_, _, unroll_halts intArith F adv inst m0 P _ (some n) [] hF s hs, hm⟩

/-- **No fixed number of passes of the card sets gives 2↑↑n**, whatever the
counts (any mechanism; the store of `dblInit n`, n in v0, as the input). -/
theorem sets_no_tet {C M : Type} (F : List C) (adv : M → M) (inst : M → C → DStep) (m0 : M)
    (P : Nat) (hF : 0 < F.length) :
    ¬ ∀ n, 1 ≤ n → ∃ s, prun intArith F adv inst (P * F.length) ⟨m0, 0, (dblInit n).store, []⟩ =
      some s ∧ ((tet n : Nat) : Int) ∈ s.out := by
  intro H
  refine (sep_store.2 _ (unroll_accepted c1836 F adv inst m0 P)) fun n hn => ?_
  obtain ⟨s, hs, hm⟩ := H n hn
  exact ⟨_, _, unroll_halts intArith F adv inst m0 P _ (some n) [] hF s hs, hm⟩

/-! ### Convention (a), stated as a theorem: the input in the store only -/

/-- `dblInit n` with the wheels empty: n in v0, 1 in v1, nothing on the wheels. -/
def storeInit (n : Nat) : State Int := { dblInit n with wheels := none }

theorem storeInit_inv (K n : Nat) : Inv intArith intSized K (n + (K + 2)) (storeInit n) where
  two := by omega
  lits := by omega
  store := (dblInit_inv K n).store
  wheels := by simp [storeInit]
  out := by simp [storeInit, dblInit]

/-- **Store only: December 1837 does not give 2ⁿ either.** No deck accepted by
`c1837` with counts from number cards halts with 2ⁿ among its results for every
n ≥ 1 when started from `storeInit n` (n in v0, the wheels empty), under normal
halting. A consequence of `empty37_le_pow`. It rests on normal halting: under
Model D, with counts from the store, December 1837 simulates counter machines
(`trap37_halts`). -/
theorem no_two_pow_1837_empty {d : Deck} (hacc : Accepts c1837 d) (hc : ConstReps d) :
    ¬ ∀ n, 1 ≤ n → ∃ k s', run intArith d k (storeInit n) = .halt s' ∧ (2 : Int) ^ n ∈ s'.out := by
  intro H
  let K := ((d.flatMap srcs).map (litSz intSized)).sum
  obtain ⟨n, hn, hlt⟩ := exists_pow_lt_two_pow (K + 2) ((3 ^ (K + 1)) ^ d.length)
  obtain ⟨k, s', hr, hm⟩ := H n hn
  have := empty37_le_pow intSized hacc (litsLe_exists intSized d) hc (storeInit_inv K n) rfl rfl hr _ hm
  have := Nat.lt_of_le_of_lt this hlt
  simp [intSized, Int.natAbs_pow] at this

end Babbage

/-! ## Input on the wheels only: a difference of input access, not of growth

The results below start from `towerInit n` (`GrowthStore.lean`): 1 in v1, every
other column 0, n on the combinatorial wheels and in **no** store column. A deck
accepted by `c1836` has no card that reads the wheels, so from `towerInit n` it
never sees n: its run is the same for every n. These theorems therefore show
only that December 1837 can read its control state and 1836 cannot; they say
nothing about growth. The separation of growth is `sep_store`, from `dblInit n`
(n also in v0). -/

namespace Babbage

open Babbage.CardSets Babbage.Drum

/-- **Wheels only** (the 1836 deck never sees n). For every deck accepted by
`c1836`, there is an n ≥ 1 such that every number it gives off, if it halts from
`towerInit n` (n on the wheels, no column holding n), has size less than 2↑↑n.
A difference of input access, not of growth. -/
theorem no_tet_1836_wheels_only {d : Deck} (hacc : Accepts c1836 d) :
    ∃ n, 1 ≤ n ∧ ∀ k s', run intArith d k (towerInit n) = .halt s' →
      ∀ v ∈ s'.out, v.natAbs < tet n := by
  let K := ((d.flatMap srcs).map (litSz intSized)).sum
  let J := 3 * d.length
  let Cc := K + 2 + 2 * d.length
  let p := J + 1 + Cc
  refine ⟨J + p + 1, by omega, fun k s' hrun v hv => ?_⟩
  have h := straight_le_tw intSized hacc (litsLe_exists intSized d) (towerInit_inv' K _) hrun v hv
  have hp : J + p + 1 + Cc ≤ tw p 1 :=
    Nat.le_trans (by have := two_mul_le_two_pow p; omega) (pow_le_tw p)
  have h3 : tw J (J + p + 1 + Cc) ≤ tw (J + p) 1 := by
    rw [← tw_comp]; exact tw_mono J _ _ hp
  rw [tet_eq_tw]
  show intSized.sz v < 2 ^ tw (J + p) 1
  have : intSized.sz v ≤ tw (J + p) 1 := by
    refine Nat.le_trans h (Nat.le_trans ?_ h3)
    exact tw_mono J _ _ (by omega)
  exact Nat.lt_of_le_of_lt this Nat.lt_two_pow_self

/-- **Wheels only** (the earlier form of `sep_store`). `towerDeck` (December
1837) halts from `towerInit n` (n on the wheels only) with the single result
2↑↑n for every n ≥ 1; no deck accepted by `c1836` halts from `towerInit n` with
2↑↑n among its results for every n ≥ 1. The 1836 side never sees n (no 1836
card reads the wheels), so this shows a difference of input access, not of
growth. -/
theorem sep_wheels_only :
    (Accepts c1837 towerDeck ∧
      ∀ n, 1 ≤ n → ∃ k st' wh, run intArith towerDeck k (towerInit n) =
        .halt ⟨6, st', wh, [((tet n : Nat) : Int)]⟩) ∧
    ∀ d, Accepts c1836 d →
      ¬ ∀ n, 1 ≤ n → ∃ k s', run intArith d k (towerInit n) = .halt s' ∧
        ((tet n : Nat) : Int) ∈ s'.out := by
  refine ⟨⟨towerDeck_accepted, fun n hn => (tower_halts n hn).2⟩, fun d hacc H => ?_⟩
  obtain ⟨n, hn, hb⟩ := no_tet_1836_wheels_only hacc
  obtain ⟨k, s', hr, hm⟩ := H n hn
  have := hb k s' hr _ hm
  simp at this

/-- **Wheels only**, card sets: no fixed number of passes (any mechanism) gives
2↑↑n for every n ≥ 1 from the store of `towerInit n`, which does not hold n
(1 in v1, 0 elsewhere): the run never sees n. A difference of input access. -/
theorem sets_no_tet_wheels_only {C M : Type} (F : List C) (adv : M → M) (inst : M → C → DStep)
    (m0 : M) (P : Nat) (hF : 0 < F.length) :
    ¬ ∀ n, 1 ≤ n → ∃ s, prun intArith F adv inst (P * F.length) ⟨m0, 0, (towerInit n).store, []⟩ =
      some s ∧ ((tet n : Nat) : Int) ∈ s.out := by
  intro H
  refine (sep_wheels_only.2 _ (unroll_accepted c1836 F adv inst m0 P)) fun n hn => ?_
  obtain ⟨s, hs, hm⟩ := H n hn
  exact ⟨_, _, unroll_halts intArith F adv inst m0 P _ (some n) [] hF s hs, hm⟩

end Babbage
