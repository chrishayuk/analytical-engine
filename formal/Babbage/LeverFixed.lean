import Babbage.Straight

/-!
# The lever of July 1836 (`1836-07-L`) for fixed-column inputs and normal termination

Question: with inputs in fixed store columns, repetition counts from number
cards, and normal termination, does the lever (`CardSets.lean`'s `lever`,
`linst`) compute a function that no deck of the first cards (`c1836`)
computes?

**Normal termination for a lever deck.** The pass machine (`prun`) has no halt:
like a drum it runs until stopped or until the mill fails. So "normal
termination" has to be supplied. The only reading this file treats is that the
run is stopped after a number P of passes **fixed by the deck** (for No 5, the
K calculations written on the cards: P = K(K+1)/2). Under that reading:

* `lever_in_1836`: **no, the lever adds nothing.** For every lever deck F and
  every P, the unrolled deck `unroll F lever linst (0, 0) P` is accepted by
  `c1836` (indeed by every configuration), it keeps counts from number cards if
  F's do (`lever_constReps`), and from every store and wheels it does what P
  passes of the lever do: when the passes give the store and results `s`, it
  halts with exactly those; when they err, so does it. So every function
  (store ↦ results) computed this way by the lever is computed by a deck of
  the first cards, and inputs in fixed columns are a special case.
* `lever_no_two_pow`: hence the bounds of `Straight.lean` apply: no lever deck,
  for a fixed number of passes with counts from number cards, gives 2ⁿ from
  `dblInit n` for every n ≥ 1; December 1837 does (`dbl_halts`).

**What is open, and why.**

* *Endless tables.* If the lever's output is the table it gives off while
  running on (no termination), the comparison is with drums and other
  non-halting decks, table against table. `window_not_computed` separates the
  lever from every fixed deck only for the whole store as input. For inputs
  confined to fixed columns (the rest zero), whether some lever table is given
  off by no drum (counts from number cards, no Model D) is not settled: the
  lever can write and later read an unbounded window of columns, which a drum,
  with finitely many named columns, could only imitate by coding many numbers
  into a few, and with the four operations and no test the drum's cycle is a
  fixed partial polynomial-and-exact-division map, for which no such coding is
  known. Neither a construction nor an impossibility proof is given here.
* *A number of passes given by the data.* No page gives a lever whose stop is
  set by a number in the store; that would be a different mechanism and is
  not modelled.
* Under the store reading of rule 3a with Model D the question is moot for
  fixed inputs: the drums alone simulate every counter machine
  (`DrumTrap.lean`, `drum_trap_iff`).
-/

namespace Babbage.CardSets

open Babbage Babbage.Drum

variable {V : Type} {C M : Type}

/-- If the mechanism never completes a card into a repetition whose count is a
column, the unrolled deck has counts from number cards only. -/
theorem unroll_constReps (F : List C) (adv : M → M) (inst : M → C → DStep) (m0 : M)
    (h : ∀ m c, c ∈ F → ∀ o x b n, inst m c = DStep.rep o x b n → ∃ v, n = .num v) :
    ∀ P, ConstReps (unroll F adv inst m0 P) := by
  intro P
  induction P with
  | zero => intro i o c b n hi; simp [unroll] at hi
  | succ P ih =>
    intro i o c b n hi
    rw [unroll] at hi
    by_cases hlt : i < (unroll F adv inst m0 P).length
    · rw [List.getElem?_append_left hlt] at hi
      exact ih i o c b n hi
    · rw [List.getElem?_append_right (by omega)] at hi
      rw [List.getElem?_map] at hi
      cases hc' : F[i - (unroll F adv inst m0 P).length]? with
      | none => rw [hc'] at hi; cases hi
      | some c' =>
        rw [hc'] at hi
        have he : toCard (inst (sched adv m0 P) c') = Card.rep o c b n := Option.some.inj hi
        generalize hx : inst (sched adv m0 P) c' = x at he
        cases x with
        | rep o' x' b' n' =>
          simp only [toCard, Card.rep.injEq] at he
          obtain ⟨_, _, _, rfl⟩ := he
          exact h _ _ (List.mem_of_getElem? hc') _ _ _ _ hx
        | op => simp [toCard] at he
        | result => simp [toCard] at he

/-- A lever card's repetition count is a number card. -/
def LCard.constCount : LCard → Prop
  | .rep _ _ _ n => ∃ v, n = .num v
  | _ => True

theorem lever_constReps (F : List LCard) (hF : ∀ c ∈ F, c.constCount) (P : Nat) :
    ConstReps (unroll F lever linst (0, 0) P) := by
  refine unroll_constReps F lever linst (0, 0) (fun m c hc o x b n he => ?_) P
  have := hF c hc
  cases c with
  | rep o' c' b' n' =>
    simp only [linst, DStep.rep.injEq] at he
    obtain ⟨_, _, _, rfl⟩ := he
    obtain ⟨v, rfl⟩ := this
    exact ⟨v, rfl⟩
  | op => simp [linst] at he
  | result => simp [linst] at he

/-- **A fixed number of passes of the lever is a deck of the first cards.** For
every lever deck F (non-empty) and every number of passes P, the unrolled deck
is accepted by `c1836`, keeps counts from number cards if F's do, and from every
store and wheels halts with the store and results of P passes of the lever when
they succeed, and errs when they err. -/
theorem lever_in_1836 (A : Arith V) (F : List LCard) (hF : 0 < F.length) (P : Nat) :
    let d := unroll F lever linst (0, 0) P
    Accepts c1836 d ∧ ((∀ c ∈ F, c.constCount) → ConstReps d) ∧
    ∀ (st : Nat → V) (w : Option Nat),
      (∀ s, prun A F lever linst (P * F.length) ⟨(0, 0), 0, st, []⟩ = some s →
        run A d (P * F.length + 1) ⟨0, st, w, []⟩ = .halt ⟨P * F.length, s.store, w, s.out⟩) ∧
      (prun A F lever linst (P * F.length) ⟨(0, 0), 0, st, []⟩ = none →
        run A d (P * F.length) ⟨0, st, w, []⟩ = .err) := by
  refine ⟨unroll_accepted c1836 F lever linst (0, 0) P, fun h => lever_constReps F h P,
    fun st w => ⟨fun s hs => unroll_halts A F lever linst (0, 0) P st w [] hF s hs, fun hn => ?_⟩⟩
  rw [lever_unroll A F P st w [] hF _ (Nat.le_refl _), hn]; rfl

/-- So the lever, for a fixed number of passes with counts from number cards,
does not give 2ⁿ from `dblInit n` for every n ≥ 1 (December 1837 does,
`dbl_halts`). -/
theorem lever_no_two_pow (F : List LCard) (hF : 0 < F.length) (hc : ∀ c ∈ F, c.constCount)
    (P : Nat) :
    ¬ ∀ n, 1 ≤ n → ∃ s, prun intArith F lever linst (P * F.length)
      ⟨(0, 0), 0, (dblInit n).store, []⟩ = some s ∧ (2 : Int) ^ n ∈ s.out :=
  sets_no_two_pow F lever linst (0, 0) P hF (lever_constReps F hc P)

end Babbage.CardSets
