import Babbage.DivNoCarry

/-!
# Overshoot detection from local state (H-OD)

A model of the decision rule of `scripts/f_overshoot.py` (`docs/f-overshoot-hypothesis.md`):
after a subtraction without carriage, whether a borrow would leave the top cage can be
read from the wheels' state, cage by cage, before any borrow is turned. **This proves the
rule is correct arithmetic; it says nothing about whether Babbage's mill decided this way.**

Wheels of `n` cages (`Mill.Wheel`, cage 0 the lowest), figures 0–9; `a` the minuend, `b`
the subtrahend.

* `subFig`, `warn`: cage `i` after the subtraction without carriage stands at
  `(a_i − b_i) mod 10` (in `Nat`, `(a_i + 10 − b_i) % 10`) and is warned when `a_i < b_i`
  (it passed from 0 to 9). `subRows_eq_subFig`: these are the figures `DivNoCarry`'s nine
  rows leave (offset `k = 0`).
* `gen`, `prop`, `bor`, `overshoot`: generate `g_i = w_i`; propagate `p_i` = the cage stands
  at 0 and is not warned (`prop_iff`: `a_i = b_i`); `bor_0 = false`,
  `bor_{i+1} = g_i ∨ (p_i ∧ bor_i)`; overshoot `= bor_n`.
* `overshootTop`, `overshootTop_eq`: the form of `f_overshoot.py` (some warned cage with
  only unwarned cages at 0 above it, to the top) equals `overshoot`.
* `overshoot_iff` (main theorem): `overshoot a b n = true ↔ val a n < val b n`.
* `borrowRound`, `borrowed`, `borrowCarriage_spec`, `no_overshoot_exact`: executing the borrows as
  rounds of carriage (each warned cage turns the cage above back one tooth, a turn from 0
  to 9 setting a new warning; a warning in the top cage passes a borrow above the axis,
  counted in `over`) leaves no warning after `n` rounds, figures 0–9, and
  `val result + val b = val a + 10 ^ n · over`; `over = 1` exactly when `overshoot`, else
  0. So without overshoot the result is `val a − val b` exactly; with it, the tens'
  complement `10 ^ n + val a − val b`.
* `ex_*`: the cases 04000/04900, 09889/04900, 00089/04900, 50000/49999, 10000/10001, by
  computation.

**Not modelled:** the order of the cages within a round of borrowing (each cage is turned
only by the warning below it, as `Mill.carryRound`); the mechanism that would read zeros
and warnings; the warnings `DivNoCarry` does not model are defined here from the figures
(`a_i < b_i`), not from tooth turns.
-/

namespace Babbage.Overshoot

open Babbage.Mill

/-! ## The subtraction without carriage, and the decision -/

/-- Cage `i` after the subtraction without carriage: `(a_i − b_i) mod 10`. -/
def subFig (a b : Wheel) : Wheel := fun i => (a i + 10 - b i) % 10

/-- Cage `i` is warned: it passed from 0 to 9 in the subtraction. -/
def warn (a b : Wheel) (i : Nat) : Bool := decide (a i < b i)

/-- Generate: the cage owes a borrow of its own. -/
def gen (a b : Wheel) (i : Nat) : Bool := warn a b i

/-- Propagate: the cage stands at 0 and is not warned, so a borrow from below passes on. -/
def prop (a b : Wheel) (i : Nat) : Bool := subFig a b i == 0 && !warn a b i

/-- A borrow chain from generate and propagate flags: `c_0 = false`,
`c_{i+1} = g_i ∨ (p_i ∧ c_i)`. -/
def chain (g p : Nat → Bool) : Nat → Bool
  | 0 => false
  | i + 1 => g i || (p i && chain g p i)

/-- The borrow into cage `i` (`bor a b n` the borrow out of the top of `n` cages). -/
def bor (a b : Wheel) : Nat → Bool := chain (gen a b) (prop a b)

/-- The decision: the subtraction overshoots. -/
def overshoot (a b : Wheel) (n : Nat) : Bool := bor a b n

/-- The form of `f_overshoot.py`: some warned cage with only unwarned cages at 0 above it,
to the top. -/
def overshootTop (a b : Wheel) (n : Nat) : Bool :=
  (List.range n).any fun i =>
    warn a b i && (List.range n).all fun j => !decide (i < j) || prop a b j

theorem chain_iff (g p : Nat → Bool) (n : Nat) :
    chain g p n = true ↔ ∃ i, i < n ∧ g i = true ∧ ∀ j, i < j → j < n → p j = true := by
  induction n with
  | zero => simp [chain]
  | succ n ih =>
    simp only [chain, Bool.or_eq_true, Bool.and_eq_true, ih]
    constructor
    · rintro (h | ⟨hp, i, hi, hg, hj⟩)
      · exact ⟨n, by omega, h, fun j h1 h2 => by omega⟩
      · refine ⟨i, by omega, hg, fun j h1 h2 => ?_⟩
        by_cases hjn : j = n
        · subst hjn; exact hp
        · exact hj j h1 (by omega)
    · rintro ⟨i, hi, hg, hj⟩
      by_cases hin : i = n
      · subst hin; exact Or.inl hg
      · exact Or.inr ⟨hj n (by omega) (by omega), i, by omega, hg,
          fun j h1 h2 => hj j h1 (by omega)⟩

/-- **The two forms agree.** The borrow recursion and the "warned cage with only unwarned
zeros above it" form of `f_overshoot.py` are the same decision (for any wheels). -/
theorem overshootTop_eq (a b : Wheel) (n : Nat) : overshootTop a b n = overshoot a b n := by
  apply Bool.eq_iff_iff.mpr
  rw [overshoot, bor, chain_iff]
  simp only [overshootTop, List.any_eq_true, List.mem_range, Bool.and_eq_true,
    List.all_eq_true, Bool.or_eq_true, Bool.not_eq_true', decide_eq_false_iff_not,
    Nat.not_lt, gen]
  constructor
  · rintro ⟨i, hi, hw, hj⟩
    refine ⟨i, hi, hw, fun j h1 h2 => ?_⟩
    rcases hj j h2 with h | h
    · omega
    · exact h
  · rintro ⟨i, hi, hw, hj⟩
    refine ⟨i, hi, hw, fun j h2 => ?_⟩
    by_cases h1 : i < j
    · exact Or.inr (hj j h1 h2)
    · exact Or.inl (by omega)

theorem warn_iff (a b : Wheel) (i : Nat) : warn a b i = true ↔ a i < b i := by
  simp [warn]

/-- For figures 0–9, a cage propagates exactly when its two figures are equal. -/
theorem prop_iff (a b : Wheel) (i : Nat) (ha : a i < 10) (hb : b i < 10) :
    prop a b i = true ↔ a i = b i := by
  simp only [prop, subFig, warn, Bool.and_eq_true, beq_iff_eq, Bool.not_eq_true',
    decide_eq_false_iff_not, Nat.not_lt]
  omega

theorem lex (x y X Y P : Nat) (hX : X < P) (hY : Y < P) :
    X + x * P < Y + y * P ↔ x < y ∨ (x = y ∧ X < Y) := by
  rcases Nat.lt_trichotomy x y with h | h | h
  · have : (x + 1) * P ≤ y * P := Nat.mul_le_mul_right _ h
    rw [Nat.succ_mul] at this
    constructor
    · intro; exact Or.inl h
    · intro; omega
  · subst h; omega
  · have : (y + 1) * P ≤ x * P := Nat.mul_le_mul_right _ h
    rw [Nat.succ_mul] at this
    constructor
    · intro; omega
    · rintro (h' | ⟨h', _⟩) <;> omega

/-- **Main theorem.** For wheels of `n` cages with figures 0–9, the decision from local
state after the subtraction without carriage is true exactly when the minuend is less
than the subtrahend. -/
theorem overshoot_iff (a b : Wheel) (n : Nat) (ha : Fig n a) (hb : Fig n b) :
    overshoot a b n = true ↔ val a n < val b n := by
  induction n with
  | zero => simp [overshoot, bor, chain, val]
  | succ n ih =>
    have ih := ih (fun c hc => ha c (by omega)) (fun c hc => hb c (by omega))
    have hp := prop_iff a b n (ha n (by omega)) (hb n (by omega))
    simp only [overshoot, bor] at ih ⊢
    simp only [chain, Bool.or_eq_true, Bool.and_eq_true, gen, warn_iff, hp, ih]
    rw [val_succ', val_succ']
    rw [lex _ _ _ _ _ (val_lt (fun c hc => ha c (by omega)))
      (val_lt (fun c hc => hb c (by omega)))]

/-- The decision is the trichotomy's answer, in the form of `f_overshoot.py`. -/
theorem overshootTop_iff (a b : Wheel) (n : Nat) (ha : Fig n a) (hb : Fig n b) :
    overshootTop a b n = true ↔ val a n < val b n := by
  rw [overshootTop_eq]; exact overshoot_iff a b n ha hb

/-- `DivNoCarry`'s nine rows of subtraction without carriage, the subtrahend `b` on the
giving wheel and the minuend `a` on the remainder, offset 0, leave every cage below `n` at
`subFig a b`. -/
theorem subRows_eq_subFig (n : Nat) (a b : Wheel) (ha : Fig n a) (hb : Fig n b) (j : Nat)
    (hj : j < n) :
    (iter (DivNoCarry.subRow n 0) 9 ⟨b, fun _ => 0, a⟩).b j = subFig a b j := by
  rw [DivNoCarry.subRows_cage n 0 ⟨b, fun _ => 0, a⟩ hb (fun _ _ => show (0 : Nat) < 10 by omega)
    (fun j hj => ha j hj.2) j]
  have : DivNoCarry.reach n 0 j := ⟨Nat.zero_le _, by omega⟩
  simp [this, subFig]

/-! ## Executing the borrows (carriage after a subtraction) -/

/-- The wheel being borrowed through, its warnings, and the borrows passed above the top. -/
structure BorS where
  f : Wheel
  w : Nat → Bool
  over : Nat

/-- One round of borrowing: each warned cage turns the cage above it back one tooth, a
turn from 0 to 9 setting a new warning there; the old warnings are cleared. A warning in
the top cage passes a borrow above the axis, counted in `over`. -/
def borrowRound (n : Nat) (s : BorS) : BorS where
  f c := if 0 < c ∧ c < n ∧ s.w (c - 1) = true then bwd (s.f c) else s.f c
  w c := decide (0 < c ∧ c < n ∧ s.w (c - 1) = true ∧ s.f c = 0)
  over := if 0 < n ∧ s.w (n - 1) = true then s.over + 1 else s.over

/-- The state after the subtraction without carriage, before any borrow is turned. -/
def start (n : Nat) (a b : Wheel) : BorS :=
  ⟨subFig a b, fun c => decide (c < n ∧ a c < b c), 0⟩

/-- A warning as a number. -/
def wn (w : Nat → Bool) : Wheel := fun c => if w c then 1 else 0

/-- With no warning a round turns nothing (so further rounds after the last warning are
idle). -/
theorem borrowRound_idle (n : Nat) (s : BorS) (h : ∀ c, s.w c = false) :
    borrowRound n s = s := by
  cases s with
  | mk f w o =>
    have h' : ∀ c, w c = false := h
    simp only [borrowRound, h', Bool.false_eq_true, and_false, false_and, ↓reduceIte,
      decide_false]
    congr
    funext c; simp [h' c]

theorem borrowRound_fig {n : Nat} (s : BorS) (h : Fig n s.f) : Fig n (borrowRound n s).f := by
  intro c hc
  simp only [borrowRound]
  split
  · exact Nat.mod_lt _ (by omega)
  · exact h c hc

/-- A round keeps `val f − 10 · val w − 10 ^ n · over`, written without subtraction. -/
theorem borrowRound_val {n : Nat} (s : BorS) (h : Fig n s.f) :
    val (borrowRound n s).f n + 10 * val (wn s.w) n + 10 ^ n * s.over =
      val s.f n + 10 * val (wn (borrowRound n s).w) n + 10 ^ n * (borrowRound n s).over := by
  cases n with
  | zero => simp [val, borrowRound]
  | succ m =>
    let S : Wheel := fun c => if c = 0 then 0 else wn s.w (c - 1)
    have e1 : val (borrowRound (m + 1) s).f (m + 1) + val S (m + 1) =
        val s.f (m + 1) + 10 * val (wn (borrowRound (m + 1) s).w) (m + 1) := by
      rw [← val_add, ← val_mul, ← val_add]
      apply val_congr
      intro c hc
      have := h c hc
      simp only [borrowRound, S, wn]
      by_cases h0 : c = 0
      · simp [h0]
      · have hc0 : 0 < c := by omega
        by_cases hw : s.w (c - 1) = true
        · simp only [hw, h0, hc, hc0, ↓reduceIte, true_and, decide_eq_true_eq]
          by_cases hz : s.f c = 0 <;> simp [hz, bwd] <;> omega
        · simp [hw, h0]
    rw [val_shift (wn s.w) m] at e1
    rw [val_succ' (wn s.w) m]
    have ho : (borrowRound (m + 1) s).over =
        if s.w m = true then s.over + 1 else s.over := by
      simp [borrowRound]
    rw [ho]
    simp only [wn] at e1 ⊢
    by_cases hw : s.w m = true
    · simp only [hw, ↓reduceIte, Nat.one_mul] at e1 ⊢
      rw [Nat.mul_add, Nat.pow_succ, Nat.mul_add] at *
      rw [Nat.mul_comm (10 ^ m) 10]
      omega
    · simp only [hw, Bool.false_eq_true, ↓reduceIte, Nat.zero_mul] at e1 ⊢
      omega

/-- The start: `val subFig + val b = val a + 10 · val warnings`. -/
theorem start_val (n : Nat) (a b : Wheel) (ha : Fig n a) (hb : Fig n b) :
    val (start n a b).f n + val b n = val a n + 10 * val (wn (start n a b).w) n := by
  rw [← val_add, ← val_mul, ← val_add]
  apply val_congr
  intro c hc
  have := ha c hc
  have := hb c hc
  simp only [start, subFig, wn, hc, true_and, decide_eq_true_eq]
  split <;> omega

/-- The borrows executed: `n` rounds of borrowing from the state after the subtraction
without carriage. -/
def borrowed (n : Nat) (a b : Wheel) : BorS := iter (borrowRound n) n (start n a b)

/-- After `k` rounds: figures 0–9, warnings only in cages `k ≤ c < n`, and the value kept. -/
theorem rounds_inv (n : Nat) (a b : Wheel) (k : Nat) :
    Fig n (iter (borrowRound n) k (start n a b)).f ∧
    (∀ c, (iter (borrowRound n) k (start n a b)).w c = true → k ≤ c ∧ c < n) ∧
    val (iter (borrowRound n) k (start n a b)).f n + 10 * val (wn (start n a b).w) n =
      val (start n a b).f n + 10 * val (wn (iter (borrowRound n) k (start n a b)).w) n +
        10 ^ n * (iter (borrowRound n) k (start n a b)).over := by
  induction k with
  | zero =>
    refine ⟨fun c hc => Nat.mod_lt _ (by omega), fun c hc => ?_, ?_⟩
    · simp only [iter, start, decide_eq_true_eq] at hc; omega
    · simp [iter, start]
  | succ k ih =>
    obtain ⟨hf, hw, hv⟩ := ih
    simp only [iter]
    refine ⟨borrowRound_fig _ hf, fun c hc => ?_, ?_⟩
    · simp only [borrowRound, decide_eq_true_eq] at hc
      have := hw (c - 1) hc.2.2.1
      omega
    · have := borrowRound_val (iter (borrowRound n) k (start n a b)) hf
      omega

/-- **Executing the borrows.** From the state after the subtraction without carriage,
`n` rounds of borrowing leave no warning (so later rounds are idle, `borrowRound_idle`),
figures 0–9, and `val result + val b = val a + 10 ^ n · over`. -/
theorem borrowCarriage_spec (n : Nat) (a b : Wheel) (ha : Fig n a) (hb : Fig n b) :
    (∀ c, (borrowed n a b).w c = false) ∧ Fig n (borrowed n a b).f ∧
    val (borrowed n a b).f n + val b n = val a n + 10 ^ n * (borrowed n a b).over := by
  obtain ⟨hf, hw, hv⟩ := rounds_inv n a b n
  rw [← borrowed] at hf hw hv
  have hw0 : ∀ c, (borrowed n a b).w c = false := fun c => by
    cases h : (borrowed n a b).w c
    · rfl
    · have := hw c h; omega
  refine ⟨hw0, hf, ?_⟩
  have hz : val (wn (borrowed n a b).w) n = 0 := val_zero (fun c _ => by simp [wn, hw0 c])
  have := start_val n a b ha hb
  rw [hz] at hv
  omega

/-- **Corollary.** After the borrows are executed, the borrow passed above the top is the
decision: `over = 1` when the subtraction overshoots, else 0. Without overshoot the result
is `val a − val b` exactly; with it, the tens' complement `10 ^ n + val a − val b`. -/
theorem no_overshoot_exact (n : Nat) (a b : Wheel) (ha : Fig n a) (hb : Fig n b) :
    (overshoot a b n = false →
      (borrowed n a b).over = 0 ∧ val (borrowed n a b).f n = val a n - val b n) ∧
    (overshoot a b n = true →
      (borrowed n a b).over = 1 ∧ val (borrowed n a b).f n = 10 ^ n + val a n - val b n) := by
  obtain ⟨_, hf, hv⟩ := borrowCarriage_spec n a b ha hb
  generalize (borrowed n a b) = r at hf hv ⊢
  have hr := val_lt hf
  have hA := val_lt ha
  have hB := val_lt hb
  have ho := overshoot_iff a b n ha hb
  have h2 : r.over ≥ 2 → 10 ^ n * 2 ≤ 10 ^ n * r.over := Nat.mul_le_mul_left _
  have key : (r.over = 0 ∧ ¬ val a n < val b n) ∨ (r.over = 1 ∧ val a n < val b n) := by
    rcases Nat.lt_or_ge r.over 1 with h1 | h1
    · have e : r.over = 0 := by omega
      rw [e, Nat.mul_zero] at hv; left; exact ⟨e, by omega⟩
    · rcases Nat.lt_or_ge r.over 2 with h3 | h3
      · have e : r.over = 1 := by omega
        rw [e, Nat.mul_one] at hv; right; exact ⟨e, by omega⟩
      · have := h2 h3; omega
  constructor
  · intro h
    have : ¬ val a n < val b n := by rw [← ho, h]; simp
    rcases key with ⟨e, _⟩ | ⟨_, h'⟩
    · rw [e, Nat.mul_zero] at hv; exact ⟨e, by omega⟩
    · exact absurd h' this
  · intro h
    have : val a n < val b n := ho.mp h
    rcases key with ⟨_, h'⟩ | ⟨e, _⟩
    · exact absurd this h'
    · rw [e, Nat.mul_one] at hv; exact ⟨e, by omega⟩

/-! ## The cases, by computation (five cages, figures written top cage first) -/

/-- The decision for minuend `A` and subtrahend `B`, five cages. -/
def dec (A B : List Nat) : Bool := overshoot (setW A) (setW B) 5

/-- The decision in the form of `f_overshoot.py`. -/
def decTop (A B : List Nat) : Bool := overshootTop (setW A) (setW B) 5

/-- The figures after the borrows are executed, top cage first, and the borrow passed
above the top. -/
def executed (A B : List Nat) : List Nat × Nat :=
  let r := borrowed 5 (setW A) (setW B)
  ((List.range 5).reverse.map r.f, r.over)

/-- 04000 − 04900: overshoots (the hundreds cage warns, zeros above it). -/
theorem ex_04000 : dec [0, 4, 0, 0, 0] [0, 4, 9, 0, 0] = true ∧
    decTop [0, 4, 0, 0, 0] [0, 4, 9, 0, 0] = true ∧
    executed [0, 4, 0, 0, 0] [0, 4, 9, 0, 0] = ([9, 9, 1, 0, 0], 1) := by decide

/-- 09889 − 04900: does not overshoot; the borrows give 04989. -/
theorem ex_09889 : dec [0, 9, 8, 8, 9] [0, 4, 9, 0, 0] = false ∧
    decTop [0, 9, 8, 8, 9] [0, 4, 9, 0, 0] = false ∧
    executed [0, 9, 8, 8, 9] [0, 4, 9, 0, 0] = ([0, 4, 9, 8, 9], 0) := by decide

/-- 00089 − 04900: overshoots. -/
theorem ex_00089 : dec [0, 0, 0, 8, 9] [0, 4, 9, 0, 0] = true ∧
    decTop [0, 0, 0, 8, 9] [0, 4, 9, 0, 0] = true ∧
    executed [0, 0, 0, 8, 9] [0, 4, 9, 0, 0] = ([9, 5, 1, 8, 9], 1) := by decide

/-- 50000 − 49999: does not overshoot (a chain of warnings, none reaching the top); the
borrows give 00001. -/
theorem ex_50000 : dec [5, 0, 0, 0, 0] [4, 9, 9, 9, 9] = false ∧
    decTop [5, 0, 0, 0, 0] [4, 9, 9, 9, 9] = false ∧
    executed [5, 0, 0, 0, 0] [4, 9, 9, 9, 9] = ([0, 0, 0, 0, 1], 0) := by decide

/-- 10000 − 10001: overshoots (the units cage warns, a chain of zeros to the top). -/
theorem ex_10000 : dec [1, 0, 0, 0, 0] [1, 0, 0, 0, 1] = true ∧
    decTop [1, 0, 0, 0, 0] [1, 0, 0, 0, 1] = true ∧
    executed [1, 0, 0, 0, 0] [1, 0, 0, 0, 1] = ([9, 9, 9, 9, 9], 1) := by decide

end Babbage.Overshoot
