import Babbage.Mill

/-!
# Division without table: a subtraction and an addition without carriage

The bands of the chart of division without table (BAB/F/021–024, `scripts/f_div.py`,
rules `docs/f-div-rules.md` T-D1–T-D3) where a subtraction overshoots: "Carriage
prevented", then "Receive addition of Divisor without carriage". As in `Mill.lean`,
nothing here subtracts or adds numbers: in each of nine rows every cage of the divisor's
giving wheel not at 0 turns back one tooth, its retaining wheel's cage turns forward one
tooth, and the remainder's cage `k` higher (T-D2, the fixed offset `k = q − p`) turns back
one tooth (subtraction, T-D1) or forward one tooth (addition). Carriage is prevented
(T-D3): no warning is acted on, so no borrow or carry passes between cages. The warnings
the turns would set are therefore not modelled.

* `subRows_cage`: after the subtraction without carriage, each cage `j` of the remainder
  in the divisor's reach is `(a_j − d_{j−k}) mod 10` (in `Nat`, `(a_j + 10 − d_{j−k}) % 10`);
  the cages outside its reach are untouched.
* `give_off_retain_div`: the divisor's giving wheel ends at zero and the retaining wheel
  holds the divisor (as `Mill.give_off_retain`).
* `sub_nocarry_add_nocarry`: subtracting the divisor without carriage, then adding it
  without carriage (given off by the wheel that retained it), restores every cage of the
  remainder exactly; the divisor is back on the wheel that first gave it, the other at zero.
* `ex_0089`, `ex_0890`, `ex_4000`: the chart's cases 0089 − 4900, 0890 − 4900 and
  4000 − 4900 on five cages, by computation.

**How it follows the Python.** As in `Mill.lean`, a row is given cage by cage: each cage
of the remainder is turned only by one cage of the giver (the one `k` below), so the order
in which `Mill.give` visits the cages does not matter; argued, not proved against the loop.
The nine rows are iterated (`iter … 9`). The wheel the addition gives from is the one that
retained the divisor in the subtraction (in the Python the divisor's figures are copied
afresh, `A = list(self.A)`, which is the same figures).
-/

namespace Babbage.DivNoCarry

open Babbage.Mill

/-- The wheels engaged: the divisor's giving wheel `g`, its retaining wheel `a`, and the
remainder `b` (Axis B). -/
structure DivS where
  g : Wheel
  a : Wheel
  b : Wheel

/-- Whether remainder cage `j` is in the reach of the divisor's `p` cages, offset `k`. -/
def reach (p k j : Nat) : Prop := k ≤ j ∧ j - k < p

instance (p k j : Nat) : Decidable (reach p k j) := by unfold reach; infer_instance

/-- One row without carriage, the remainder's cages turned by `t` (`bwd` to subtract,
`fwd` to add): every divisor cage `i < p` not at 0 turns back a tooth, its retaining
cage forward a tooth, and the remainder's cage `i + k` by `t`. No warning is acted on. -/
def row (t : Nat → Nat) (p k : Nat) (s : DivS) : DivS where
  g i := if i < p ∧ s.g i ≠ 0 then bwd (s.g i) else s.g i
  a i := if i < p ∧ s.g i ≠ 0 then fwd (s.a i) else s.a i
  b j := if reach p k j ∧ s.g (j - k) ≠ 0 then t (s.b j) else s.b j

/-- "Suffer Subtraction", carriage prevented: one row. -/
abbrev subRow := row bwd
/-- "Receive addition of Divisor without carriage": one row. -/
abbrev addRow := row fwd

/-- The wheel that retained the divisor gives it off next; the emptied giver retains. -/
def swap (s : DivS) : DivS := ⟨s.a, s.g, s.b⟩

/-- After `m` rows, cage by cage, for a turn `t` that adds `e` teeth modulo 10
(`e = 9` for `bwd`, `e = 1` for `fwd`). -/
theorem row_iter (t : Nat → Nat) (e : Nat) (ht : ∀ x, t x = (x + e) % 10)
    (p k : Nat) (s : DivS) (hg : ∀ i, i < p → s.g i < 10)
    (ha : ∀ i, i < p → s.a i < 10) (hb : ∀ j, reach p k j → s.b j < 10) (m : Nat) :
    (∀ i, (iter (row t p k) m s).g i = if i < p then s.g i - m else s.g i) ∧
    (∀ i, (iter (row t p k) m s).a i =
      if i < p then (s.a i + min m (s.g i)) % 10 else s.a i) ∧
    (∀ j, (iter (row t p k) m s).b j =
      if reach p k j then (s.b j + e * min m (s.g (j - k))) % 10 else s.b j) := by
  induction m with
  | zero =>
    refine ⟨fun i => ?_, fun i => ?_, fun j => ?_⟩
    · by_cases hi : i < p <;> simp [iter, hi]
    · by_cases hi : i < p
      · simp [iter, hi, Nat.mod_eq_of_lt (ha i hi)]
      · simp [iter, hi]
    · by_cases hj : reach p k j
      · simp [iter, hj, Nat.mod_eq_of_lt (hb j hj)]
      · simp [iter, hj]
  | succ m ih =>
    obtain ⟨h1, h2, h3⟩ := ih
    refine ⟨fun i => ?_, fun i => ?_, fun j => ?_⟩
    · simp only [iter, row]
      rw [h1 i]
      by_cases hi : i < p
      · have := hg i hi
        simp only [hi, ↓reduceIte, true_and]
        split <;> (try simp only [bwd]) <;> omega
      · simp [hi]
    · simp only [iter, row]
      rw [h1 i, h2 i]
      by_cases hi : i < p
      · have := hg i hi
        simp only [hi, ↓reduceIte, true_and]
        split <;> (try simp only [fwd]) <;> omega
      · simp [hi]
    · simp only [iter, row]
      rw [h1 (j - k), h3 j]
      by_cases hj : reach p k j
      · have hj' : j - k < p := hj.2
        have := hg (j - k) hj'
        simp only [hj, hj', ↓reduceIte, true_and]
        split
        · rw [ht]
          rename_i hne
          have hlt : m < s.g (j - k) := by omega
          rw [Nat.min_eq_left (Nat.le_of_lt hlt), Nat.min_eq_left (by omega)]
          rw [Nat.mod_add_mod, Nat.mul_succ, Nat.add_assoc]
        · rename_i hz
          have hle : s.g (j - k) ≤ m := by omega
          rw [Nat.min_eq_right hle, Nat.min_eq_right (by omega)]
      · simp [hj]

theorem bwd_eq (x : Nat) : bwd x = (x + 9) % 10 := rfl
theorem fwd_eq (x : Nat) : fwd x = (x + 1) % 10 := rfl

/-- **The divisor's give off with retain.** After the nine rows of either band the giving
wheel stands at zero and the retaining wheel, at zero before, holds the divisor. -/
theorem give_off_retain_div (t : Nat → Nat) (e : Nat) (ht : ∀ x, t x = (x + e) % 10)
    (p k : Nat) (s : DivS) (hg : Fig p s.g) (ha : Zero p s.a)
    (hb : ∀ j, reach p k j → s.b j < 10) :
    Zero p (iter (row t p k) 9 s).g ∧ (∀ i, i < p → (iter (row t p k) 9 s).a i = s.g i) := by
  have ha' : ∀ i, i < p → s.a i < 10 := fun i hi => by rw [ha i hi]; omega
  have R := row_iter t e ht p k s hg ha' hb 9
  refine ⟨fun i hi => ?_, fun i hi => ?_⟩
  · rw [R.1 i]; have := hg i hi; simp only [hi, ↓reduceIte]; omega
  · rw [R.2.1 i]; have := hg i hi; simp only [hi, ↓reduceIte]; rw [ha i hi]
    rw [Nat.min_eq_right (by omega), Nat.zero_add, Nat.mod_eq_of_lt this]

/-- **Each cage after the subtraction without carriage.** Cage `j` of the remainder in the
divisor's reach is `(a_j − d_{j−k}) mod 10`, written in `Nat` as `(a_j + 10 − d_{j−k}) % 10`;
every other cage is untouched. No borrow passes between cages. -/
theorem subRows_cage (p k : Nat) (s : DivS) (hg : Fig p s.g) (ha : Fig p s.a)
    (hb : ∀ j, reach p k j → s.b j < 10) (j : Nat) :
    (iter (subRow p k) 9 s).b j =
      if reach p k j then (s.b j + 10 - s.g (j - k)) % 10 else s.b j := by
  rw [(row_iter bwd 9 bwd_eq p k s hg ha hb 9).2.2 j]
  by_cases hj : reach p k j
  · have := hg (j - k) hj.2
    simp only [hj, ↓reduceIte]
    rw [Nat.min_eq_right (by omega)]
    omega
  · simp [hj]

/-- The same in `Int`: `(a_j − d_{j−k}) emod 10`. -/
theorem subRows_cage_int (p k : Nat) (s : DivS) (hg : Fig p s.g) (ha : Fig p s.a)
    (hb : ∀ j, reach p k j → s.b j < 10) (j : Nat) (hj : reach p k j) :
    ((iter (subRow p k) 9 s).b j : Int) = ((s.b j : Int) - s.g (j - k)) % 10 := by
  rw [subRows_cage p k s hg ha hb j]
  have := hg (j - k) hj.2
  simp only [hj, ↓reduceIte]
  omega

/-- **Subtraction without carriage, then addition without carriage, restores the
remainder.** For figures 0–9 and any offset `k`: the divisor (on `g`, its other wheel `a`
at zero) is subtracted without carriage; the wheel that retained it then gives it off
into the remainder without carriage. Every cage of the remainder is as it was (those
outside the divisor's reach were never turned), the divisor is back on `g`, and `a` is at
zero. -/
theorem sub_nocarry_add_nocarry (p k : Nat) (s : DivS) (hg : Fig p s.g) (ha : Zero p s.a)
    (hb : ∀ j, reach p k j → s.b j < 10) :
    let s2 := iter (addRow p k) 9 (swap (iter (subRow p k) 9 s))
    (∀ j, s2.b j = s.b j) ∧ (∀ i, i < p → s2.a i = s.g i) ∧ Zero p s2.g := by
  intro s2
  have ha' : Fig p s.a := fun i hi => by rw [ha i hi]; omega
  let s1 := iter (subRow p k) 9 s
  have R1 := row_iter bwd 9 bwd_eq p k s hg ha' hb 9
  obtain ⟨z1, r1⟩ := give_off_retain_div bwd 9 bwd_eq p k s hg ha hb
  have hg1 : Fig p (swap s1).g := fun i hi => by
    show s1.a i < 10
    rw [r1 i hi]; exact hg i hi
  have ha1 : Zero p (swap s1).a := z1
  have hb1 : ∀ j, reach p k j → (swap s1).b j < 10 := fun j _ => by
    show s1.b j < 10
    rw [R1.2.2 j]; split
    · exact Nat.mod_lt _ (by omega)
    · rename_i h; exact absurd (by assumption) h
  have R2 := row_iter fwd 1 fwd_eq p k (swap s1) hg1 (fun i hi => by rw [ha1 i hi]; omega)
    hb1 9
  obtain ⟨z2, r2⟩ := give_off_retain_div fwd 1 fwd_eq p k (swap s1) hg1 ha1 hb1
  refine ⟨fun j => ?_, fun i hi => ?_, z2⟩
  · show (iter (addRow p k) 9 (swap s1)).b j = s.b j
    rw [R2.2.2 j]
    show (if reach p k j then (s1.b j + 1 * min 9 (s1.a (j - k))) % 10 else s1.b j) = s.b j
    rw [R1.2.2 j]
    by_cases hj : reach p k j
    · have hd := hg (j - k) hj.2
      have hx := hb j hj
      simp only [hj, ↓reduceIte]
      rw [r1 (j - k) hj.2]
      simp only [Nat.min_eq_right (Nat.le_of_lt_succ hd)]
      omega
    · simp [hj]
  · rw [r2 i hi]; exact r1 i hi

/-! ## The chart's cases, by computation (five cages of the remainder, divisor 49, k = 2)

Figures are listed top cage first, as written (`Mill.setW`). -/

/-- The start of a band: the divisor 49 on its giving wheel, its other wheel at zero. -/
def start (B : List Nat) : DivS := ⟨setW [4, 9], fun _ => 0, setW B⟩

/-- The remainder's five cages after the subtraction without carriage, top cage first. -/
def afterSub (B : List Nat) : List Nat :=
  (List.range 5).reverse.map (iter (subRow 2 2) 9 (start B)).b

/-- The remainder's five cages after the subtraction and the addition, both without
carriage. -/
def afterBoth (B : List Nat) : List Nat :=
  (List.range 5).reverse.map
    (iter (addRow 2 2) 9 (swap (iter (subRow 2 2) 9 (start B)))).b

/-- 0089 − 4900 without carriage: 0, 6, 1, 8, 9; adding 4900 back restores 00089. -/
theorem ex_0089 : afterSub [0, 0, 0, 8, 9] = [0, 6, 1, 8, 9] ∧
    afterBoth [0, 0, 0, 8, 9] = [0, 0, 0, 8, 9] := by decide

/-- 0890 − 4900 without carriage: 0, 6, 9, 9, 0. -/
theorem ex_0890 : afterSub [0, 0, 8, 9, 0] = [0, 6, 9, 9, 0] ∧
    afterBoth [0, 0, 8, 9, 0] = [0, 0, 8, 9, 0] := by decide

/-- 4000 − 4900 without carriage: 0, 0, 1, 0, 0. -/
theorem ex_4000 : afterSub [0, 4, 0, 0, 0] = [0, 0, 1, 0, 0] ∧
    afterBoth [0, 4, 0, 0, 0] = [0, 4, 0, 0, 0] := by decide

end Babbage.DivNoCarry
