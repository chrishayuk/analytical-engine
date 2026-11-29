import Babbage.Machine
import Babbage.Drum

/-!
# The card sets of 31 July 1836: unrolling, and a window no fixed deck reads

`src/cardsets.rs` and `docs/card-sets-1836.md` model the card sets of Vol II
pp 178–179 and BAB/F/064x No 5 (readings in
`sources/notes/card-sets-july-1836.md`, an AI agent's, unchecked by a person):
a first set F of m cards passed again and again, "once and backs — It then
passes twice / thrice times / four", the variables some of its cards address
changing from pass to pass. This file defines

* `pmove`, `prun`: a **pass machine** of its own, not defined through
  `Babbage.step`. Its state is a mechanism state `M`, the card `r` of F it
  stands at, a store and the results given off. A move executes F's card `r`
  as the mechanism completes it (`inst : M → C → DStep`, with `exec` of
  `Drum.lean`), and goes to the next card; after F's last card it backs to F's
  first, and the mechanism advances (`adv : M → M`). An operation the mill
  cannot do is an error. It never halts.
* Two mechanisms, the two candidates of the note:
  - `lever`, `linst` (candidate L, `1836-07-L`): the mechanism state is
    (k, j), the calculation and the pass, both from 0; a hole addresses a base
    column plus j (the lever "at each backing advances laterally one hole") or
    plus k; after pass j = k the next calculation begins (the stop at hole k).
  - `setsAdv`, `sinst` (candidate S, `1836-07`): the mechanism state is the
    positions of a 2nd and a 3rd set, tapes that never recede, and whether the
    next pass is the first of a calculation (the end-of-calculation mark on the
    auxiliary card); at a first pass the 2nd set's card stands before F,
    otherwise the 3rd set's; a hole a card leaves unfilled makes F's card a
    blank (`blank`, any step the deck chooses for it).
* `unroll`: the fixed-sequence deck of `Machine.lean` that writes out K passes,
  F's m cards for each, its holes filled as the mechanism fills them at that
  pass.

and proves:

* `unroll_equiv` (from `unroll_equiv_from`): for every F (non-empty), every
  mechanism, every `Arith`, store, wheels and earlier results, and every
  `n ≤ K·m`, the card machine after `n` cards of `unroll … K` stands at card
  `n` with the store and results of the pass machine after `n` moves, or both
  have erred. `unroll_halts`: after `K·m` cards (if no error) it halts on its
  next card. `unroll_accepted`: every configuration of `Machine.lean` accepts
  the unrolled deck (it has no combinatorial and no backing card), so a run of
  K passes of the card sets is a run of a halting deck of 1836 (`c1836`).
  `sets_unroll`, `lever_unroll`: the two mechanisms as instances. For K
  calculations of the lever, K(K+1)/2 passes: m·K(K+1)/2 cards.
* `window_computed`: the one-card lever deck `window b` (`result` of the column
  b + j) gives off, as its N-th result, the store at column
  b + (sched N).2; `lever_reaches`: every j is reached, so the table reads
  every column from b on.
* `run_local`: the card machine reads only the columns its cards name: two
  stores that agree on them give the same cards, wheels and results at every
  step (and agree there still), for every deck, with or without combinatorial
  and backing cards, under either reading of where a repetition count comes
  from (a count is a number card or a named column).
* `window_not_computed`: so no deck of `Machine.lean` (any configuration:
  1836, Dec 1837, 30 May 1838, `not-found`), started from any wheels, gives
  off the window's table for every store; `window_not_drum`: nor does any drum
  of `Drum.lean` (through `out_equiv`). The hypothesis is only that the
  numbers have two different values.

Not proved, and not claimed: anything about the historical mechanism (the
lever, the sets, how a blank combines with F's card, how backing stops); that
`src/cardsets.rs` implements these models (tested); that the separation holds
for inputs confined to a fixed set of columns: `window_not_computed` takes the
whole store as the input (`docs/semantics.md` rules 12 and 15), and for a
fixed width the No 5 table is computed by a fixed drum cycle
(`control/cardsets/no5-recurrence-1835.txt`, tested). The configurations of
1842–1843 (`Note43.lean`) are not covered here; their one new card reads a
named column, so the argument is the same (argued, not proved).
-/

namespace Babbage.CardSets

open Babbage Babbage.Drum

variable {V : Type} {C M : Type}

/-! ## The pass machine -/

structure PState (M V : Type) where
  mech : M
  r : Nat
  store : Nat → V
  out : List V

/-- One move: F's card `r`, completed by the mechanism, then the next card; after
F's last card, back to its first and the mechanism advances. (An empty F stands
still.) -/
def pmove (A : Arith V) (F : List C) (adv : M → M) (inst : M → C → DStep)
    (s : PState M V) : Option (PState M V) :=
  match F[s.r]? with
  | none => some s
  | some c =>
    (exec A (inst s.mech c) s.store s.out).map fun p =>
      if s.r + 1 < F.length then ⟨s.mech, s.r + 1, p.1, p.2⟩ else ⟨adv s.mech, 0, p.1, p.2⟩

def prun (A : Arith V) (F : List C) (adv : M → M) (inst : M → C → DStep) :
    Nat → PState M V → Option (PState M V)
  | 0, s => some s
  | n + 1, s =>
    match pmove A F adv inst s with
    | some s' => prun A F adv inst n s'
    | none => none

/-- The card state that corresponds to the pass machine's result, at card `pc`. -/
def pres (pc : Nat) (w : Option Nat) : Option (PState M V) → Res V
  | some s => .run ⟨pc, s.store, w, s.out⟩
  | none => .err

theorem succ_mul' (p m : Nat) : (p + 1) * m = p * m + m := by
  rw [Nat.add_mul, Nat.one_mul]

/-- The mechanism at the start of pass `p`. -/
def sched (adv : M → M) (m0 : M) : Nat → M
  | 0 => m0
  | p + 1 => adv (sched adv m0 p)

/-- `K` passes written out: F's cards for each pass, completed as at that pass. -/
def unroll (F : List C) (adv : M → M) (inst : M → C → DStep) (m0 : M) : Nat → Deck
  | 0 => []
  | K + 1 => unroll F adv inst m0 K ++ F.map fun c => toCard (inst (sched adv m0 K) c)

theorem unroll_length (F : List C) (adv : M → M) (inst : M → C → DStep) (m0 : M) :
    ∀ K, (unroll F adv inst m0 K).length = K * F.length
  | 0 => by simp [unroll]
  | K + 1 => by simp [unroll, unroll_length F adv inst m0 K, Nat.succ_mul]

theorem unroll_get (F : List C) (adv : M → M) (inst : M → C → DStep) (m0 : M) :
    ∀ K p r (hr : r < F.length), p < K →
      (unroll F adv inst m0 K)[p * F.length + r]? =
        some (toCard (inst (sched adv m0 p) F[r]))
  | 0, _, _, _, h => absurd h (Nat.not_lt_zero _)
  | K + 1, p, r, hr, hp => by
    have hl := unroll_length F adv inst m0 K
    rcases Nat.lt_or_eq_of_le (Nat.le_of_lt_succ hp) with h | h
    · have h1 : (p + 1) * F.length ≤ K * F.length := Nat.mul_le_mul_right _ h
      rw [Nat.succ_mul] at h1
      rw [unroll, List.getElem?_append_left (by omega)]
      exact unroll_get F adv inst m0 K p r hr h
    · subst h
      rw [unroll, List.getElem?_append_right (by omega)]
      simp [hl, hr]

theorem unroll_get_end (F : List C) (adv : M → M) (inst : M → C → DStep) (m0 : M) (K : Nat) :
    (unroll F adv inst m0 K)[K * F.length]? = none := by
  simp [unroll_length]

/-- A card that is a drum step does what the step does, and goes to the next card. -/
theorem step_toCard (A : Arith V) (d : Deck) (s : State V) (x : DStep)
    (h : d[s.pc]? = some (toCard x)) :
    step A d s =
      match exec A x s.store s.out with
      | some p => .run ⟨s.pc + 1, p.1, s.wheels, p.2⟩
      | none => .err := by
  unfold step
  rw [h]
  cases x with
  | op o a b dst =>
    simp only [toCard, exec]
    have ha : fetch A s a = dsrc A s.store a := by cases a <;> rfl
    have hb : fetch A s b = dsrc A s.store b := by cases b <;> rfl
    rw [ha, hb]
    cases A.op o (dsrc A s.store a) (dsrc A s.store b) <;> rfl
  | rep o c b n =>
    simp only [toCard, exec]
    have hb : fetch A s b = dsrc A s.store b := by cases b <;> rfl
    have hn : fetch A s n = dsrc A s.store n := by cases n <;> rfl
    rw [hb, hn]
    cases A.count (dsrc A s.store n) with
    | none => rfl
    | some k =>
      simp only [← repeatOp_eq]
      cases repeatOp A o (dsrc A s.store b) k (s.store c) <;> rfl
  | result c => rfl

/-- The lock-step, from the start of card `r` of pass `p`: `n` more cards of the
unrolled deck (as long as they stay within it) do what `n` more moves of the
pass machine do. -/
theorem unroll_equiv_from (A : Arith V) (F : List C) (adv : M → M) (inst : M → C → DStep)
    (m0 : M) (K : Nat) (w : Option Nat) :
    ∀ n p r (st : Nat → V) (out : List V), r < F.length →
      p * F.length + r + n ≤ K * F.length →
      run A (unroll F adv inst m0 K) n ⟨p * F.length + r, st, w, out⟩ =
        pres (p * F.length + r + n) w (prun A F adv inst n ⟨sched adv m0 p, r, st, out⟩)
  | 0, p, r, st, out, _, _ => by simp [run, prun, pres]
  | n + 1, p, r, st, out, hr, hb => by
    have hp : p < K := by
      apply Nat.lt_of_not_le
      intro h
      have := Nat.mul_le_mul_right F.length h
      omega
    have hg := unroll_get F adv inst m0 K p r hr hp
    have hs := step_toCard A (unroll F adv inst m0 K) ⟨p * F.length + r, st, w, out⟩
      (inst (sched adv m0 p) F[r]) hg
    have hF : F[r]? = some F[r] := List.getElem?_eq_getElem hr
    have hm : pmove A F adv inst ⟨sched adv m0 p, r, st, out⟩ =
        (exec A (inst (sched adv m0 p) F[r]) st out).map fun q =>
          if r + 1 < F.length then ⟨sched adv m0 p, r + 1, q.1, q.2⟩
          else ⟨adv (sched adv m0 p), 0, q.1, q.2⟩ := by
      simp only [pmove, hF]
    simp only [run, prun, hs, hm]
    cases exec A (inst (sched adv m0 p) F[r]) st out with
    | none => rfl
    | some q =>
      simp only [Option.map]
      by_cases hn : r + 1 < F.length
      · simp only [hn, ↓reduceIte]
        have := unroll_equiv_from A F adv inst m0 K w n p (r + 1) q.1 q.2 hn (by omega)
        rw [show p * F.length + r + 1 = p * F.length + (r + 1) by omega, this,
          show p * F.length + (r + 1) + n = p * F.length + r + (n + 1) by omega]
      · simp only [hn, ↓reduceIte]
        have hr1 : r + 1 = F.length := by omega
        have hpc : p * F.length + r + 1 = (p + 1) * F.length + 0 := by
          rw [succ_mul']; omega
        have := unroll_equiv_from A F adv inst m0 K w n (p + 1) 0 q.1 q.2 (by omega)
          (by rw [succ_mul']; omega)
        rw [hpc, this, show (p + 1) * F.length + 0 + n = p * F.length + r + (n + 1) by
          rw [succ_mul']; omega]
        rfl

/-- **Unrolling.** For `n ≤ K·m`: the unrolled deck after `n` cards from its first
card stands at card `n` with the pass machine's store and results after `n`
moves from F's first card and the mechanism's first state, or both have erred.
-/
theorem unroll_equiv (A : Arith V) (F : List C) (adv : M → M) (inst : M → C → DStep)
    (m0 : M) (K : Nat) (st : Nat → V) (w : Option Nat) (out : List V) (hF : 0 < F.length)
    (n : Nat) (hn : n ≤ K * F.length) :
    run A (unroll F adv inst m0 K) n ⟨0, st, w, out⟩ =
      pres n w (prun A F adv inst n ⟨m0, 0, st, out⟩) := by
  have := unroll_equiv_from A F adv inst m0 K w n 0 0 st out hF (by simpa using hn)
  simpa [sched] using this

/-- After its `K·m` cards (if none erred) the unrolled deck halts on the next. -/
theorem unroll_halts (A : Arith V) (F : List C) (adv : M → M) (inst : M → C → DStep)
    (m0 : M) (K : Nat) (st : Nat → V) (w : Option Nat) (out : List V) (hF : 0 < F.length)
    (s : PState M V) (h : prun A F adv inst (K * F.length) ⟨m0, 0, st, out⟩ = some s) :
    run A (unroll F adv inst m0 K) (K * F.length + 1) ⟨0, st, w, out⟩ =
      .halt ⟨K * F.length, s.store, w, s.out⟩ := by
  rw [run_add, unroll_equiv A F adv inst m0 K st w out hF _ (Nat.le_refl _), h]
  simp only [pres, run, step, unroll_get_end]

theorem mem_unroll (F : List C) (adv : M → M) (inst : M → C → DStep) (m0 : M) :
    ∀ K card, card ∈ unroll F adv inst m0 K → ∃ x, card = toCard x
  | 0, _, h => by simp [unroll] at h
  | K + 1, card, h => by
    rw [unroll, List.mem_append, List.mem_map] at h
    rcases h with h | ⟨c, _, rfl⟩
    · exact mem_unroll F adv inst m0 K card h
    · exact ⟨_, rfl⟩

/-- Every configuration accepts the unrolled deck: it has only operation,
repetition and result cards. -/
theorem unroll_accepted (c : Config) (F : List C) (adv : M → M) (inst : M → C → DStep)
    (m0 : M) (K : Nat) : Accepts c (unroll F adv inst m0 K) := by
  intro i card h
  obtain ⟨x, rfl⟩ := mem_unroll F adv inst m0 K card (List.mem_of_getElem? h)
  cases x <;> trivial

/-! ## Candidate L: the lever -/

/-- A hole's column: fixed, the base plus the pass j, or the base plus the
calculation k. -/
inductive Addr where
  | fix (i : Nat)
  | pass (b : Nat)
  | calc (b : Nat)

def Addr.col : Addr → Nat × Nat → Nat
  | .fix i, _ => i
  | .pass b, (_, j) => b + j
  | .calc b, (k, _) => b + k

inductive LSrc where
  | addr (a : Addr)
  | num (v : Int)

inductive LCard where
  | op (o : Op) (a b : LSrc) (dst : Addr)
  | rep (o : Op) (c : Addr) (b n : LSrc)
  | result (c : Addr)

def LSrc.at : LSrc → Nat × Nat → Src
  | .addr a, kj => .col (a.col kj)
  | .num v, _ => .num v

/-- F's card as the lever completes it at calculation k, pass j. -/
def linst (kj : Nat × Nat) : LCard → DStep
  | .op o a b dst => .op o (a.at kj) (b.at kj) (dst.col kj)
  | .rep o c b n => .rep o (c.col kj) (b.at kj) (n.at kj)
  | .result c => .result (c.col kj)

/-- At each backing the lever advances one hole; after pass j = k (the stop at
hole k) the next calculation begins with the lever at its first hole. -/
def lever : Nat × Nat → Nat × Nat
  | (k, j) => if j < k then (k, j + 1) else (k + 1, 0)

/-- The lever as an instance: K passes of a lever deck are its unrolling. -/
theorem lever_unroll (A : Arith V) (F : List LCard) (K : Nat) (st : Nat → V) (w : Option Nat)
    (out : List V) (hF : 0 < F.length) (n : Nat) (hn : n ≤ K * F.length) :
    run A (unroll F lever linst (0, 0) K) n ⟨0, st, w, out⟩ =
      pres n w (prun A F lever linst n ⟨(0, 0), 0, st, out⟩) :=
  unroll_equiv A F lever linst (0, 0) K st w out hF n hn

/-- Calculation k passes k + 1 times (k from 0): from (k, 0), i moves of the
lever for i ≤ k reach (k, i), and one more begins calculation k + 1. -/
theorem lever_run (k : Nat) :
    ∀ i, i ≤ k → ∀ p, sched lever (0, 0) p = (k, 0) → sched lever (0, 0) (p + i) = (k, i)
  | 0, _, _, h => h
  | i + 1, hi, p, h => by
    rw [show p + (i + 1) = (p + i) + 1 by omega, sched, lever_run k i (by omega) p h, lever]
    simp [show i < k by omega]

theorem lever_calc : ∀ k, ∃ p, sched lever (0, 0) p = (k, 0)
  | 0 => ⟨0, rfl⟩
  | k + 1 => by
    obtain ⟨p, hp⟩ := lever_calc k
    refine ⟨p + k + 1, ?_⟩
    rw [sched, lever_run k k (Nat.le_refl _) p hp, lever]
    simp

/-- Every lever position is reached: some pass has j = N. -/
theorem lever_reaches (N : Nat) : ∃ p, (sched lever (0, 0) p).2 = N := by
  obtain ⟨p, hp⟩ := lever_calc N
  exact ⟨p + N, by rw [lever_run N N (Nat.le_refl _) p hp]⟩

/-! ## Candidate S: sets one before the other -/

/-- A variable of a card of the first set: a column, a number, or a hole the
auxiliary card fills. -/
inductive SSrc where
  | col (i : Nat)
  | num (v : Int)
  | hole (h : Nat)

inductive SCard where
  | op (o : Op) (a b : SSrc) (dst : SSrc)
  | rep (o : Op) (c : SSrc) (b n : SSrc)
  | result (c : SSrc)

/-- A card of the 2nd or 3rd set: the column it puts in each hole, if any, and
the end-of-calculation mark. -/
structure Aux where
  fills : Nat → Option Nat
  last : Bool

/-- The 2nd set, the 3rd set, and the mechanism's state: the next card of each,
and whether the next pass is the first of a calculation. -/
structure SMech where
  s2 : Nat
  s3 : Nat
  first : Bool

def blankAux : Aux := ⟨fun _ => none, false⟩

/-- The auxiliary card before F at this pass: the 2nd set's at a first pass, the
3rd set's otherwise (a blank once a tape is exhausted: the run is over). -/
def cur (second third : List Aux) (m : SMech) : Aux :=
  if m.first then (second[m.s2]?).getD blankAux else (third[m.s3]?).getD blankAux

/-- At each backing the set that acted moves on one card (neither recedes), and
the mark decides whether the next pass is a first pass. -/
def setsAdv (second third : List Aux) (m : SMech) : SMech :=
  if m.first then ⟨m.s2 + 1, m.s3, (cur second third m).last⟩
  else ⟨m.s2, m.s3 + 1, (cur second third m).last⟩

def SSrc.at (a : Aux) : SSrc → Option Src
  | .col i => some (.col i)
  | .num v => some (.num v)
  | .hole h => (a.fills h).map Src.col

def SSrc.colAt (a : Aux) : SSrc → Option Nat
  | .col i => some i
  | .num _ => none
  | .hole h => a.fills h

/-- F's card as the auxiliary card completes it; `blank` if a hole is unfilled. -/
def sinst (second third : List Aux) (blank : DStep) (m : SMech) : SCard → DStep
  | .op o a b dst =>
    match (a.at (cur second third m)), (b.at (cur second third m)),
      (dst.colAt (cur second third m)) with
    | some a, some b, some d => .op o a b d
    | _, _, _ => blank
  | .rep o c b n =>
    match (c.colAt (cur second third m)), (b.at (cur second third m)),
      (n.at (cur second third m)) with
    | some c, some b, some n => .rep o c b n
    | _, _, _ => blank
  | .result c =>
    match c.colAt (cur second third m) with
    | some c => .result c
    | none => blank

/-- The sets as an instance: K passes of a deck of sets are its unrolling. -/
theorem sets_unroll (A : Arith V) (F : List SCard) (second third : List Aux) (blank : DStep)
    (K : Nat) (st : Nat → V) (w : Option Nat) (out : List V) (hF : 0 < F.length) (n : Nat)
    (hn : n ≤ K * F.length) :
    run A (unroll F (setsAdv second third) (sinst second third blank) ⟨0, 0, true⟩ K) n
        ⟨0, st, w, out⟩ =
      pres n w (prun A F (setsAdv second third) (sinst second third blank) n
          ⟨⟨0, 0, true⟩, 0, st, out⟩) :=
  unroll_equiv A F _ _ _ K st w out hF n hn

/-! ## The window, and what a fixed deck reads -/

/-- The one-card lever deck: the result of column b + j. -/
def window (b : Nat) : List LCard := [.result (.pass b)]

/-- Its table: the N-th result is the store at column b + j of pass N. -/
def windowTable (b : Nat) (st : Nat → V) (N : Nat) : V := st (b + (sched lever (0, 0) N).2)

theorem window_prun (A : Arith V) (b : Nat) (st : Nat → V) :
    ∀ n p (out : List V),
      prun A (window b) lever linst n ⟨sched lever (0, 0) p, 0, st, out⟩ =
        some ⟨sched lever (0, 0) (p + n), 0, st,
          out ++ (List.range' p n).map (windowTable b st)⟩
  | 0, p, out => by simp [prun]
  | n + 1, p, out => by
    have hm : pmove A (window b) lever linst ⟨sched lever (0, 0) p, 0, st, out⟩ =
        some ⟨sched lever (0, 0) (p + 1), 0, st, out ++ [windowTable b st p]⟩ := by
      simp [pmove, window, linst, exec, Addr.col, windowTable, sched]
    simp only [prun, hm]
    rw [window_prun A b st n (p + 1)]
    simp [List.range'_succ, show p + 1 + n = p + (n + 1) by omega]

/-- **The lever's window table.** The one-card lever deck gives off, as its N-th
result, the store at column b + j of pass N; every column from b on is read
(`lever_reaches`). -/
theorem window_computed (A : Arith V) (b : Nat) (st : Nat → V) (N : Nat) :
    ∃ s, prun A (window b) lever linst (N + 1) ⟨(0, 0), 0, st, []⟩ = some s ∧
      s.out[N]? = some (windowTable b st N) := by
  have := window_prun A b st (N + 1) 0 []
  simp only [sched] at this
  refine ⟨_, this, ?_⟩
  simp

/-- The columns a card names. -/
def srcCols : Src → List Nat
  | .col i => [i]
  | .num _ => []

def cardCols : Card → List Nat
  | .op _ a b dst => srcCols a ++ srcCols b ++ [dst]
  | .rep _ c b n => c :: (srcCols b ++ srcCols n)
  | .set s => srcCols s
  | .back _ _ => []
  | .result c => [c]

def deckCols (d : Deck) : List Nat := d.flatMap cardCols

def Agree (S : List Nat) (f g : Nat → V) : Prop := ∀ i ∈ S, f i = g i

/-- Two states alike but for the store, whose stores agree on `S`. -/
def Like (S : List Nat) (a b : State V) : Prop :=
  a.pc = b.pc ∧ a.wheels = b.wheels ∧ a.out = b.out ∧ Agree S a.store b.store

def LikeRes (S : List Nat) : Res V → Res V → Prop
  | .run a, .run b => Like S a b
  | .halt a, .halt b => Like S a b
  | .err, .err => True
  | _, _ => False

theorem fetch_agree (A : Arith V) {S : List Nat} {a b : State V} (h : Agree S a.store b.store)
    (x : Src) (hx : ∀ i ∈ srcCols x, i ∈ S) : fetch A a x = fetch A b x := by
  cases x with
  | col i => exact h i (hx i (by simp [srcCols]))
  | num v => rfl

theorem upd_agree {S : List Nat} {f g : Nat → V} (h : Agree S f g) (i : Nat) (v : V) :
    Agree S (upd f i v) (upd g i v) := by
  intro j hj
  unfold upd
  split
  · rfl
  · exact h j hj

theorem step_local (A : Arith V) (d : Deck) (a b : State V) (h : Like (deckCols d) a b) :
    LikeRes (deckCols d) (step A d a) (step A d b) := by
  obtain ⟨hpc, hw, ho, hs⟩ := h
  have sub : ∀ card, d[a.pc]? = some card → ∀ i ∈ cardCols card, i ∈ deckCols d := by
    intro card hc i hi
    exact List.mem_flatMap.2 ⟨card, List.mem_of_getElem? hc, hi⟩
  unfold step
  rw [← hpc]
  cases hc : d[a.pc]? with
  | none => exact ⟨hpc, hw, ho, hs⟩
  | some card =>
    have sc := sub card hc
    cases card with
    | op o x y dst =>
      have fx := fetch_agree A hs x (fun i hi => sc i (by simp [cardCols, hi]))
      have fy := fetch_agree A hs y (fun i hi => sc i (by simp [cardCols, hi]))
      simp only [fx, fy]
      cases A.op o (fetch A b x) (fetch A b y) with
      | none => trivial
      | some r => exact ⟨by simp [hpc], hw, ho, upd_agree hs dst r⟩
    | rep o c y n =>
      have fy := fetch_agree A hs y (fun i hi => sc i (by simp [cardCols, hi]))
      have fn := fetch_agree A hs n (fun i hi => sc i (by simp [cardCols, hi]))
      have hc' : a.store c = b.store c := hs c (sc c (by simp [cardCols]))
      simp only [fy, fn, hc']
      cases A.count (fetch A b n) with
      | none => trivial
      | some k =>
        simp only
        cases iter A o (fetch A b y) k (b.store c) with
        | none => trivial
        | some r => exact ⟨by simp [hpc], hw, ho, upd_agree hs c r⟩
    | set x =>
      have fx := fetch_agree A hs x (fun i hi => sc i (by simp [cardCols, hi]))
      simp only [fx]
      cases A.count (fetch A b x) with
      | none => trivial
      | some k =>
        cases k with
        | zero => trivial
        | succ k => exact ⟨by simp [hpc], rfl, ho, hs⟩
    | back t counted =>
      cases counted with
      | false => exact ⟨rfl, hw, ho, hs⟩
      | true =>
        simp only [hw]
        cases b.wheels with
        | none => trivial
        | some x =>
          cases x with
          | zero => trivial
          | succ x =>
            cases x with
            | zero => exact ⟨by simp [hpc], rfl, ho, hs⟩
            | succ x => exact ⟨rfl, rfl, ho, hs⟩
    | result c =>
      have hc' : a.store c = b.store c := hs c (sc c (by simp [cardCols]))
      exact ⟨by simp [hpc], hw, by simp [ho, hc'], hs⟩

/-- **Locality.** A deck reads only the columns its cards name: from states alike
but for stores that agree on those columns, every run stays alike. -/
theorem run_local (A : Arith V) (d : Deck) :
    ∀ n (a b : State V), Like (deckCols d) a b →
      LikeRes (deckCols d) (run A d n a) (run A d n b)
  | 0, _, _, h => h
  | n + 1, a, b, h => by
    have hs := step_local A d a b h
    simp only [run]
    cases ha : step A d a <;> cases hb : step A d b <;> rw [ha, hb] at hs <;>
      first
      | exact run_local A d n _ _ hs
      | exact hs
      | exact absurd hs id
      | trivial

theorem step_prefix (A : Arith V) (d : Deck) (s s' : State V) (h : step A d s = .run s') :
    s.out <+: s'.out := by
  unfold step at h
  split at h
  · cases h
  all_goals (repeat' split at h) <;> (try cases h) <;> simp

theorem run_prefix (A : Arith V) (d : Deck) :
    ∀ k (s s' : State V), run A d k s = .run s' → s.out <+: s'.out
  | 0, s, s', h => by cases h; exact List.prefix_refl _
  | k + 1, s, s', h => by
    simp only [run] at h
    cases hs : step A d s with
    | run t =>
      rw [hs] at h
      exact (step_prefix A d s t hs).trans (run_prefix A d k t s' h)
    | halt t => rw [hs] at h; cases h
    | err => rw [hs] at h; cases h

theorem get_of_prefix {l₁ l₂ : List V} (h : l₁ <+: l₂) {i : Nat} {x : V}
    (hx : l₁[i]? = some x) : l₂[i]? = some x := by
  obtain ⟨t, rfl⟩ := h
  have : i < l₁.length := by
    rcases Nat.lt_or_ge i l₁.length with h | h
    · exact h
    · rw [List.getElem?_eq_none h] at hx; cases hx
  rw [List.getElem?_append_left this, hx]

/-- Two results at the same place of one run are the same. -/
theorem out_unique (A : Arith V) (d : Deck) (s0 : State V) {n₁ n₂ : Nat} {s₁ s₂ : State V}
    (h₁ : run A d n₁ s0 = .run s₁) (h₂ : run A d n₂ s0 = .run s₂) {N : Nat} {x y : V}
    (hx : s₁.out[N]? = some x) (hy : s₂.out[N]? = some y) : x = y := by
  rcases Nat.le_total n₁ n₂ with h | h
  · obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le h
    rw [run_add, h₁] at h₂
    have := get_of_prefix (run_prefix A d k s₁ s₂ h₂) hx
    rw [hy] at this; exact (Option.some.inj this).symm
  · obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le h
    rw [run_add, h₂] at h₁
    have := get_of_prefix (run_prefix A d k s₂ s₁ h₁) hy
    rw [hx] at this; exact Option.some.inj this

theorem le_sum_of_mem : ∀ {l : List Nat} {i : Nat}, i ∈ l → i ≤ l.sum
  | _ :: _, _, .head _ => by simp
  | x :: _, _, .tail _ h => by have := le_sum_of_mem h; simp; omega

/-- **No deck of the card machine gives off the window's table.** For every deck
(of any configuration of `Machine.lean`), every wheels, and any numbers with two
different values, there is a store from which the deck does not give off, at
every place N, the window table's N-th result. -/
theorem window_not_computed (A : Arith V) {v v' : V} (hv : v ≠ v') (b : Nat) (d : Deck)
    (w : Option Nat) :
    ¬ ∀ (st : Nat → V) N, ∃ n s, run A d n ⟨0, st, w, []⟩ = .run s ∧
      s.out[N]? = some (windowTable b st N) := by
  intro H
  let B := (deckCols d).sum + 1
  let c := b + B
  have hc : c ∉ deckCols d := by
    intro hm; have := le_sum_of_mem hm; omega
  obtain ⟨N, hN⟩ := lever_reaches B
  let st : Nat → V := fun _ => v
  let st' : Nat → V := fun i => if i = c then v' else v
  have hag : Agree (deckCols d) st st' := by
    intro i hi
    have : i ≠ c := fun h => hc (h ▸ hi)
    simp [st, st', this]
  have ht : windowTable b st N = v := rfl
  have ht' : windowTable b st' N = v' := by simp [windowTable, hN, st', c]
  obtain ⟨n₁, s₁, h₁, o₁⟩ := H st N
  obtain ⟨n₂, s₂, h₂, o₂⟩ := H st' N
  have hl := run_local A d n₂ ⟨0, st, w, []⟩ ⟨0, st', w, []⟩ ⟨rfl, rfl, rfl, hag⟩
  rw [h₂] at hl
  cases hr : run A d n₂ ⟨0, st, w, []⟩ with
  | run t =>
    rw [hr] at hl
    obtain ⟨_, _, hout, _⟩ := hl
    rw [← hout] at o₂
    rw [ht] at o₁; rw [ht'] at o₂
    exact hv (out_unique A d _ h₁ hr o₁ o₂)
  | halt t => rw [hr] at hl; exact hl
  | err => rw [hr] at hl; exact hl

/-- **No drum gives off the window's table** (through `out_equiv`, the drum is its
first-card deck). -/
theorem window_not_drum (A : Arith V) {v v' : V} (hv : v ≠ v') (b : Nat) (steps : List DStep) :
    ¬ ∀ (st : Nat → V) N, ∃ n s, drun A steps n ⟨0, st, []⟩ = some s ∧
      s.out[N]? = some (windowTable b st N) := by
  intro H
  apply window_not_computed A hv b (Drum.deck steps) none
  intro st N
  obtain ⟨n, s, hs, ho⟩ := H st N
  obtain ⟨c, hc, hco, _⟩ := out_equiv A steps st none [] n s hs
  exact ⟨_, c, hc, hco ▸ ho⟩

end Babbage.CardSets
