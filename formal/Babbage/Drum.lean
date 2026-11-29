import Babbage.Machine

/-!
# The drum and the first cards: the same traces

`src/drum.rs` and `docs/super-barrels.md` §5 give the drums of 1835–1836 and
the first cards of June–July 1836 one semantics, from what the sources say:
a fixed sequence of steps; one step per operation; at each step, transfers and
an operation of the mill (or a result given off); after the last step, back to
the first ("After all op.ns are done G.t Drum backs and recommences", Vol XIII
p 141; cards "direct a series of operations and then recommence with the
first", Vol II p 150). `src/drum.rs` runs a drum by reusing the card machine
of `sketch.rs` on the deck's cards followed by an unconditional return to the
first card.

This file checks that reuse. It defines

* `Drum.move`: a drum machine of its own, written from the stated semantics
  and not through `Babbage.step`: a drum is a list of steps (`DStep`: an
  operation, the mill's repeated operation of 7 Mar 1836, or a result); its
  state is a position, a store and the results given off; a move executes the
  step at the position and advances one place, from the last step to the
  first. It has no halt; a failure of the mill (`Arith.op = none`, or a count
  that is not a whole number) is an error (`none`).
* `Drum.deck`: the first-card model, `steps.map toCard ++ [Card.back 0 false]`,
  run by `Babbage.run` of `Machine.lean`.

and proves, for every list of steps, every `Arith`, every store, every state
of the combinatorial wheels and every list of results already given off:

* `trace_equiv`: after `n` moves of the drum from its first step, the card
  machine after `n + n / L` cards (`L` the number of steps; one extra card,
  the return, per completed cycle; `n / 0 = 0` in Lean) is in the
  corresponding state (same card number as the drum's position, same store,
  same results, wheels untouched) if the drum has not erred, and has erred if
  the drum has. So the two give off the same results in the same order, and
  err at the same moves. `trace_equiv_from` is the same from any position.
* `out_equiv`, `err_equiv`: the two halves of `trace_equiv` read off.
* `cards_never_halt`: the card machine on such a deck never halts, at any
  number of cards (empty drum included); `drum_never_halts` the same for the
  drum, which has no halt state at all.
* `empty_idle`: the empty drum moves without doing anything: it stays at
  position 0 with its store and results, for ever; the card deck is then the
  return card alone, which backs to itself.

Not proved, and not claimed: anything about the historical machinery (the
drums' studs, the great wheel, the card mechanism); that the sources' account
is complete (readings B and C of `docs/super-barrels.md` are outside both
models); capacity or extent (a drum's length is any list length here); that
`src/drum.rs` or `src/sketch.rs` implement these models (tested, not proved).
The equivalence is between these two models under shared assumptions: the
same `Arith`, the idealisations of `Machine.lean` (one destination per
operation, results retain their column, no letters), and the reading that a
drum step is exactly one card's action.
-/

namespace Babbage.Drum

open Babbage

variable {V : Type}

/-- One step of a drum: an operation with its variables, the mill's repeated
operation (`c := c o b`, `n` times), or a result given off. -/
inductive DStep where
  | op (o : Op) (a b : Src) (dst : Nat)
  | rep (o : Op) (c : Nat) (b : Src) (n : Src)
  | result (c : Nat)

/-- The drum's state: the step it stands at, the store, the results given off. -/
structure DState (V : Type) where
  pos : Nat
  store : Nat → V
  out : List V

/-- A variable: a store column or a number set on the drum. -/
def dsrc (A : Arith V) (st : Nat → V) : Src → V
  | .col i => st i
  | .num v => A.lit v

/-- The store with column `i` set to `v`. -/
def put (st : Nat → V) (i : Nat) (v : V) : Nat → V :=
  fun j => if j = i then v else st j

/-- The mill's repetition: `x o b o b …`, `k` times. -/
def repeatOp (A : Arith V) (o : Op) (b : V) : Nat → V → Option V
  | 0, x => some x
  | k + 1, x => (A.op o x b).bind (repeatOp A o b k)

/-- What one drum step does to the store and the results (`none`: the mill
fails). -/
def exec (A : Arith V) : DStep → (Nat → V) → List V → Option ((Nat → V) × List V)
  | .op o a b dst, st, out =>
    (A.op o (dsrc A st a) (dsrc A st b)).map fun r => (put st dst r, out)
  | .rep o c b n, st, out =>
    match A.count (dsrc A st n) with
    | none => none
    | some k => (repeatOp A o (dsrc A st b) k (st c)).map fun r => (put st c r, out)
  | .result c, st, out => some (st, out ++ [st c])

/-- One move of the drum: execute the step at the position, then advance one
place; after the last step, back to the first. (A position past the end, which
a drum started at a step never reaches unless it is empty, goes to 0.) -/
def move (A : Arith V) (steps : List DStep) (s : DState V) : Option (DState V) :=
  match steps[s.pos]? with
  | none => some { s with pos := 0 }
  | some d =>
    (exec A d s.store s.out).map fun p =>
      ⟨if s.pos + 1 < steps.length then s.pos + 1 else 0, p.1, p.2⟩

/-- `n` moves of the drum (`none`: an error). -/
def drun (A : Arith V) (steps : List DStep) : Nat → DState V → Option (DState V)
  | 0, s => some s
  | n + 1, s =>
    match move A steps s with
    | some s' => drun A steps n s'
    | none => none

/-! ## The first-card model -/

def toCard : DStep → Card
  | .op o a b dst => .op o a b dst
  | .rep o c b n => .rep o c b n
  | .result c => .result c

/-- The first cards: the drum's steps as cards, then the return to the first. -/
def deck (steps : List DStep) : Deck := steps.map toCard ++ [Card.back 0 false]

/-- The card state that corresponds to a drum state (the wheels `w` are carried
along untouched). -/
def embed (w : Option Nat) (s : DState V) : State V := ⟨s.pos, s.store, w, s.out⟩

def toRes (w : Option Nat) : Option (DState V) → Res V
  | some s => .run (embed w s)
  | none => .err

/-! ## Lemmas -/

theorem deck_lt {steps : List DStep} {i : Nat} (h : i < steps.length) :
    (deck steps)[i]? = some (toCard steps[i]) := by
  rw [deck, List.getElem?_append_left (by simpa using h), List.getElem?_map,
    List.getElem?_eq_getElem h]
  rfl

theorem deck_len (steps : List DStep) :
    (deck steps)[steps.length]? = some (Card.back 0 false) := by
  simp [deck]

theorem deck_gt {steps : List DStep} {i : Nat} (h : steps.length < i) :
    (deck steps)[i]? = none := by
  simp [deck]; omega

theorem repeatOp_eq (A : Arith V) (o : Op) (b : V) :
    ∀ k x, repeatOp A o b k x = iter A o b k x
  | 0, _ => rfl
  | k + 1, x => by
    simp only [repeatOp, iter]
    cases A.op o x b with
    | none => rfl
    | some y => exact repeatOp_eq A o b k y

theorem fetch_embed (A : Arith V) (w : Option Nat) (s : DState V) (a : Src) :
    fetch A (embed w s) a = dsrc A s.store a := by
  cases a <;> rfl

/-- One card for a drum step: the card at the drum's position does what the
step does, and goes to the next card. -/
theorem step_embed (A : Arith V) (steps : List DStep) (w : Option Nat) (s : DState V)
    (h : s.pos < steps.length) :
    step A (deck steps) (embed w s) =
      match exec A steps[s.pos] s.store s.out with
      | some p => .run ⟨s.pos + 1, p.1, w, p.2⟩
      | none => .err := by
  have hg : (deck steps)[(embed w s).pc]? = some (toCard steps[s.pos]) := deck_lt h
  unfold step
  rw [hg]
  cases steps[s.pos] with
  | op o a b dst =>
    simp only [toCard, exec, fetch_embed]
    cases A.op o (dsrc A s.store a) (dsrc A s.store b) <;> rfl
  | rep o c b n =>
    simp only [toCard, exec, fetch_embed]
    cases A.count (dsrc A s.store n) with
    | none => rfl
    | some k =>
      simp only [← repeatOp_eq, embed]
      cases repeatOp A o (dsrc A s.store b) k (s.store c) <;> rfl
  | result c => rfl

theorem step_back (A : Arith V) (steps : List DStep) (w : Option Nat) (st : Nat → V)
    (out : List V) :
    step A (deck steps) ⟨steps.length, st, w, out⟩ = .run ⟨0, st, w, out⟩ := by
  unfold step
  rw [deck_len]

/-- The drum's positions: on a step, or at 0 (the empty drum). -/
def Inv (steps : List DStep) (s : DState V) : Prop := s.pos < steps.length ∨ s.pos = 0

/-- The lock-step, from any position on the drum (or 0): `n` moves from
position `p` correspond to `n + (p + n) / L` cards, one return card for each
time the drum passes from its last step to its first. -/
theorem trace_equiv_from (A : Arith V) (steps : List DStep) (w : Option Nat) :
    ∀ (n : Nat) (s : DState V), Inv steps s →
      run A (deck steps) (n + (s.pos + n) / steps.length) (embed w s) =
        toRes w (drun A steps n s)
  | 0, s, hs => by
    rcases hs with h | h
    · simp [run, drun, toRes, Nat.div_eq_of_lt h]
    · simp [run, drun, toRes, h]
  | n + 1, s, hs => by
    by_cases hp : s.pos < steps.length
    · have hget : steps[s.pos]? = some steps[s.pos] := List.getElem?_eq_getElem hp
      have hmv : move A steps s = (exec A steps[s.pos] s.store s.out).map fun p =>
          ⟨if s.pos + 1 < steps.length then s.pos + 1 else 0, p.1, p.2⟩ := by
        simp only [move, hget]
      by_cases hn : s.pos + 1 < steps.length
      · -- an ordinary step: one card
        have hc : n + 1 + (s.pos + (n + 1)) / steps.length =
            1 + (n + (s.pos + 1 + n) / steps.length) := by
          rw [show s.pos + (n + 1) = s.pos + 1 + n by omega]; omega
        rw [hc, run_add]
        simp only [run, step_embed A steps w s hp, drun, hmv]
        cases exec A steps[s.pos] s.store s.out with
        | none => rfl
        | some p =>
          simp only [Option.map, hn, ↓reduceIte]
          exact trace_equiv_from A steps w n ⟨s.pos + 1, p.1, p.2⟩ (Or.inl hn)
      · -- the last step: its card, then the return
        have hL : s.pos + 1 = steps.length := by omega
        have hpos : 0 < steps.length := by omega
        have hc : n + 1 + (s.pos + (n + 1)) / steps.length =
            2 + (n + (0 + n) / steps.length) := by
          rw [show s.pos + (n + 1) = n + steps.length by omega,
            Nat.add_div_right _ hpos, Nat.zero_add]
          omega
        rw [hc, run_add]
        simp only [run, step_embed A steps w s hp, drun, hmv]
        cases exec A steps[s.pos] s.store s.out with
        | none => rfl
        | some p =>
          simp only [Option.map, hn, ↓reduceIte]
          rw [hL, step_back]
          exact trace_equiv_from A steps w n ⟨0, p.1, p.2⟩ (Or.inr rfl)
    · -- position 0 and an empty drum: the return card alone
      have h0 : s.pos = 0 := by rcases hs with h | h <;> omega
      have hL : steps.length = 0 := by omega
      have hnil : steps = [] := List.eq_nil_of_length_eq_zero hL
      subst hnil
      have hmv : move A [] s = some { s with pos := 0 } := rfl
      have hc : n + 1 + (s.pos + (n + 1)) / ([] : List DStep).length =
          1 + (n + (0 + n) / ([] : List DStep).length) := by simp; omega
      rw [hc, run_add]
      have hst : step A (deck []) (embed w s) = .run (embed w { s with pos := 0 }) := by
        have := step_back A [] w s.store s.out
        simpa [embed, h0] using this
      simp only [run, hst, drun, hmv]
      exact trace_equiv_from A [] w n { s with pos := 0 } (Or.inr rfl)

/-- **Trace equivalence.** For every drum `steps`, every `Arith`, every store
`st`, wheels `w` and results `out`: run the drum `n` moves from its first step,
and the first-card deck `n + n / L` cards from its first card (`L` the number
of steps: one return card per completed cycle). If the drum has not erred, the
cards stand at the card numbered by the drum's position, with the same store
and the same results given off, the wheels untouched; if the drum has erred,
so have the cards. -/
theorem trace_equiv (A : Arith V) (steps : List DStep) (st : Nat → V) (w : Option Nat)
    (out : List V) (n : Nat) :
    run A (deck steps) (n + n / steps.length) ⟨0, st, w, out⟩ =
      toRes w (drun A steps n ⟨0, st, out⟩) := by
  have := trace_equiv_from A steps w n ⟨0, st, out⟩ (Or.inr rfl)
  simpa [embed] using this

/-- The results given off agree: after `n` moves the drum has given off `o`
exactly when the cards, after `n + n / L` cards, are running and have given
off `o`. -/
theorem out_equiv (A : Arith V) (steps : List DStep) (st : Nat → V) (w : Option Nat)
    (out : List V) (n : Nat) (s : DState V) (h : drun A steps n ⟨0, st, out⟩ = some s) :
    ∃ c, run A (deck steps) (n + n / steps.length) ⟨0, st, w, out⟩ = .run c ∧
      c.out = s.out ∧ c.store = s.store ∧ c.pc = s.pos ∧ c.wheels = w := by
  refine ⟨embed w s, ?_, rfl, rfl, rfl, rfl⟩
  rw [trace_equiv, h]; rfl

/-- Errors agree: the drum errs within `n` moves exactly when the cards have
erred after `n + n / L` cards. -/
theorem err_equiv (A : Arith V) (steps : List DStep) (st : Nat → V) (w : Option Nat)
    (out : List V) (n : Nat) :
    drun A steps n ⟨0, st, out⟩ = none ↔
      run A (deck steps) (n + n / steps.length) ⟨0, st, w, out⟩ = .err := by
  rw [trace_equiv]
  cases drun A steps n ⟨0, st, out⟩ <;> simp [toRes]

/-- The drum never halts: `drun` has no halt state, so after any number of
moves it is either running or has erred (stated for the record). -/
theorem drum_never_halts (A : Arith V) (steps : List DStep) (n : Nat) (s : DState V) :
    (∃ s', drun A steps n s = some s') ∨ drun A steps n s = none := by
  cases drun A steps n s <;> simp

/-- The cards never halt: from any card at or before the return card, after any
number of cards, the deck is running (at or before the return card) or has
erred; it never passes its last card. -/
theorem cards_never_halt (A : Arith V) (steps : List DStep) :
    ∀ (k : Nat) (c : State V), c.pc ≤ steps.length →
      run A (deck steps) k c = .err ∨
        ∃ c', run A (deck steps) k c = .run c' ∧ c'.pc ≤ steps.length
  | 0, c, h => Or.inr ⟨c, rfl, h⟩
  | k + 1, c, h => by
    rcases Nat.lt_or_eq_of_le h with hp | hp
    · have hs := step_embed A steps c.wheels ⟨c.pc, c.store, c.out⟩ hp
      have hc : embed c.wheels ⟨c.pc, c.store, c.out⟩ = c := rfl
      rw [hc] at hs
      simp only [run, hs]
      cases exec A steps[c.pc] c.store c.out with
      | none => exact Or.inl rfl
      | some p => exact cards_never_halt A steps k _ (by simp; omega)
    · have hs := step_back A steps c.wheels c.store c.out
      have hc : (⟨steps.length, c.store, c.wheels, c.out⟩ : State V) = c := by
        cases c; simp_all
      rw [hc] at hs
      simp only [run, hs]
      exact cards_never_halt A steps k _ (by simp)

theorem cards_not_halts (A : Arith V) (steps : List DStep) (st : Nat → V)
    (w : Option Nat) (out : List V) : ¬ Halts A (deck steps) ⟨0, st, w, out⟩ := by
  rintro ⟨k, c', hk⟩
  rcases cards_never_halt A steps k ⟨0, st, w, out⟩ (Nat.zero_le _) with h | ⟨c, h, _⟩ <;>
    rw [hk] at h <;> cases h

/-- The empty drum: every move leaves it as it was, at position 0. -/
theorem empty_idle (A : Arith V) (n : Nat) (st : Nat → V) (out : List V) :
    drun A [] n ⟨0, st, out⟩ = some ⟨0, st, out⟩ := by
  induction n with
  | zero => rfl
  | succ n ih => simpa [drun, move] using ih

end Babbage.Drum
