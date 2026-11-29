import Babbage.Drum
import Babbage.Trap

/-!
# The drums of March 1836 under Model D: conditional universality

`Drum.lean` gives the drum of 1835–1836 a machine of its own (`Drum.move`,
`Drum.drun`): a fixed list of steps (operations, the repeated operation of
7 Mar 1836, results), executed in turn, after the last back to the first. A
drum has no halt: it runs until stopped, or until the mill fails (an error).

**Model D for a drum** (`DTrapped`, `DTrapStops`). The run is *ended by a
trap* when the step the drum stands at is an operation the mill cannot do
(here a division that is not exact, or by zero). The results of the run are
what stands in the store, and what has been given off, at that moment. This is
the drum form of `Trap.lean`'s `TrapStops`, and it is kept apart from

* normal halting: the drum has none (`Drum.drum_never_halts`; its first-card
  deck never passes its last card, `Drum.cards_not_halts`);
* an external observation limit (stopping the drum after a number of moves
  chosen from outside, or reading the table as it is given off): nothing
  here uses one;
* other errors: a repetition count that is not a whole number ≥ 0 is an
  error of the drum but not a trap (as in `Trap.lean`, only operation steps
  trap). The decks below never meet such an error.

Proved here:

* `deck_drum37`: `Trap.lean`'s December 1837 deck `trapDeck37 P k` **is a drum**:
  it is exactly `Drum.deck (drum37 P k)`, the steps of `drum37 P k`
  (operations and repeated operations only) followed by one unconditional
  return to card 0.
* `dtrap_to_cards`, `cards_to_dtrap`: for every list of steps, `Arith`, store,
  wheels and earlier results, the drum's run is ended by a trap in state `s`
  exactly when its first-card deck stops at a trap (`TrapStops`) in the
  corresponding card state (through `Drum.trace_equiv` one way, and a
  lock-step from card states the other).
* `drum_trap_halts`, `machine_halts_of_drum_trap`, `drum_trap_iff`: **for every
  well-formed counter machine `P` with `k` counters and every input `c`, the
  drum `drum37 P k`, started at its first step with the input in its store,
  is ended by a trap exactly when the machine halts, and then the counters of
  the halted machine stand in its counter columns.**

**Assumptions, all explicit.**

1. *Repetition counts read from the store* (`docs/semantics.md`, rule 3a, as
   `src/sketch.rs` reads it). The drum's flag steps repeat `F := F × 0` a
   number of times read from a counter's column (`drum37_count_from_store`).
   No page of 1836 says where the count comes from.
2. *Model D*: an operation the mill cannot do ends the run, with the store as
   the result. This is a project assumption that no page of Babbage's states;
   on the pages a failed operation is not an ending (rule 14a).
3. Unbounded whole numbers (`intArith`) and an unbounded store; a drum of any
   length (capacity is not modelled).
4. Counter machines are `Minsky.lean`'s; Minsky's theorem that they are
   universal is cited, not proved.

So this is a theorem about an idealised reconstruction: it does **not** claim
that Babbage designed, or knew of, a universal computer in March 1836.

**Without each assumption.**

* Without Model D the drum computes nothing by halting: it never halts
  (`Drum.drum_never_halts`, `Drum.cards_not_halts`); `drum37_never_halts`
  restates it for these drums.
* With counts from number cards only (`ConstReps`): the drums here are not
  available (`drum37_count_from_store`). The C1 bound of `Separation.lean`
  (`no_tetration`) does **not** apply to drums: it is about halting runs of
  decks with no unconditional backing card, and a drum's deck has one; nor do
  `Trap.lean`'s `reach_le_tower` and `no_tetration_reach`, which assume no
  unconditional backing either. Whether drums with counts from number cards
  are universal under Model D is not settled here (open).
-/

namespace Babbage.Drum

open Babbage Babbage.Minsky

variable {V : Type}

/-! ## Model D for a drum -/

/-- The step the drum stands at is an operation the mill cannot do. -/
def DTrapped (A : Arith V) (steps : List DStep) (s : DState V) : Prop :=
  ∃ o a b dst, steps[s.pos]? = some (DStep.op o a b dst) ∧
    A.op o (dsrc A s.store a) (dsrc A s.store b) = none

/-- **Model D, for a drum.** The run from `s₀` is ended by a trap, in state `s`:
what stands in its store and what it has given off are the results. -/
def DTrapStops (A : Arith V) (steps : List DStep) (s₀ s : DState V) : Prop :=
  ∃ n, drun A steps n s₀ = some s ∧ DTrapped A steps s

/-! ## The drum and its first-card deck stop at the same traps -/

theorem toCard_op {x : DStep} {o : Op} {a b : Src} {dst : Nat}
    (h : toCard x = Card.op o a b dst) : x = DStep.op o a b dst := by
  cases x <;> simp_all [toCard]

theorem trapped_iff (A : Arith V) (steps : List DStep) (w : Option Nat) (s : DState V) :
    Trapped A (deck steps) (embed w s) ↔ DTrapped A steps s := by
  constructor
  · rintro ⟨o, a, b, dst, hc, hn⟩
    have hp : s.pos < steps.length := by
      rcases Nat.lt_trichotomy s.pos steps.length with h | h | h
      · exact h
      · have := deck_len (steps := steps); simp only [embed] at hc; rw [h, this] at hc; cases hc
      · simp only [embed] at hc; rw [deck_gt h] at hc; cases hc
    simp only [embed] at hc
    rw [deck_lt hp] at hc
    have hx := toCard_op (Option.some.inj hc)
    refine ⟨o, a, b, dst, by rw [List.getElem?_eq_getElem hp, hx], ?_⟩
    simpa [fetch_embed] using hn
  · rintro ⟨o, a, b, dst, hc, hn⟩
    have hp : s.pos < steps.length := by
      rcases List.getElem?_eq_some_iff.mp hc with ⟨h, _⟩; exact h
    have hx : steps[s.pos] = DStep.op o a b dst := by
      rw [List.getElem?_eq_getElem hp] at hc; exact Option.some.inj hc
    refine ⟨o, a, b, dst, ?_, ?_⟩
    · show (deck steps)[s.pos]? = _
      rw [deck_lt hp, hx]; rfl
    · simpa [fetch_embed] using hn

/-- A drum trap is a trap of its first-card deck. -/
theorem dtrap_to_cards (A : Arith V) (steps : List DStep) (st : Nat → V) (w : Option Nat)
    (out : List V) (s : DState V) (h : DTrapStops A steps ⟨0, st, out⟩ s) :
    TrapStops A (deck steps) ⟨0, st, w, out⟩ (embed w s) := by
  obtain ⟨n, hn, ht⟩ := h
  refine ⟨n + n / steps.length, ?_, (trapped_iff A steps w s).2 ht⟩
  rw [trace_equiv, hn]; rfl

/-- The other way: from a drum state, a run of the cards that stands at a card
of the drum's steps (not at the return card) is the image of a run of the
drum. -/
theorem run_to_drum (A : Arith V) (steps : List DStep) (w : Option Nat) :
    ∀ (N : Nat) (s : DState V), s.pos < steps.length → ∀ c : State V,
      run A (deck steps) N (embed w s) = .run c → c.pc < steps.length →
        ∃ n, drun A steps n s = some ⟨c.pc, c.store, c.out⟩ ∧ c.wheels = w := by
  intro N
  induction N using Nat.strongRecOn with
  | _ N ih =>
    intro s hp c hrun hc
    cases N with
    | zero =>
      simp only [run, Res.run.injEq] at hrun
      subst hrun
      exact ⟨0, rfl, rfl⟩
    | succ N =>
      have hget : steps[s.pos]? = some steps[s.pos] := List.getElem?_eq_getElem hp
      have hmv : move A steps s = (exec A steps[s.pos] s.store s.out).map fun p =>
          ⟨if s.pos + 1 < steps.length then s.pos + 1 else 0, p.1, p.2⟩ := by
        simp only [move, hget]
      simp only [run, step_embed A steps w s hp] at hrun
      cases he : exec A steps[s.pos] s.store s.out with
      | none => rw [he] at hrun; cases hrun
      | some p =>
        rw [he] at hrun
        simp only at hrun
        by_cases hn : s.pos + 1 < steps.length
        · obtain ⟨n, hd, hw⟩ := ih N (by omega) ⟨s.pos + 1, p.1, p.2⟩ hn c hrun hc
          refine ⟨n + 1, ?_, hw⟩
          simp only [drun, hmv, he, Option.map, hn, ↓reduceIte]
          exact hd
        · have hL : s.pos + 1 = steps.length := by omega
          cases N with
          | zero =>
            simp only [run, Res.run.injEq] at hrun
            subst hrun
            simp at hc; omega
          | succ N =>
            rw [hL] at hrun
            simp only [run, step_back] at hrun
            obtain ⟨n, hd, hw⟩ := ih N (by omega) ⟨0, p.1, p.2⟩ (by show 0 < steps.length; omega) c hrun hc
            refine ⟨n + 1, ?_, hw⟩
            simp only [drun, hmv, he, Option.map, hn, ↓reduceIte]
            exact hd

/-- A trap of the first-card deck is a drum trap. -/
theorem cards_to_dtrap (A : Arith V) (steps : List DStep) (st : Nat → V) (w : Option Nat)
    (out : List V) (c : State V) (h : TrapStops A (deck steps) ⟨0, st, w, out⟩ c) :
    ∃ s, DTrapStops A steps ⟨0, st, out⟩ s ∧ c = embed w s := by
  obtain ⟨N, hN, ht⟩ := h
  -- the trap stands at an operation card, so before the return card
  have hc : c.pc < steps.length := by
    obtain ⟨o, a, b, dst, hg, _⟩ := ht
    rcases Nat.lt_trichotomy c.pc steps.length with h | h | h
    · exact h
    · rw [h, deck_len] at hg; cases hg
    · rw [deck_gt h] at hg; cases hg
  have hL : 0 < steps.length := by omega
  obtain ⟨n, hd, hw⟩ := run_to_drum A steps w N ⟨0, st, out⟩ hL c hN hc
  have hce : c = embed w ⟨c.pc, c.store, c.out⟩ := by cases c; simp_all [embed]
  refine ⟨⟨c.pc, c.store, c.out⟩, ⟨n, hd, ?_⟩, hce⟩
  rw [hce] at ht
  exact (trapped_iff A steps w _).1 ht

/-! ## The December 1837 trap deck is a drum -/

/-- A card read as a drum step (operations, repetitions and results; other
cards, which the decks below do not contain, become a result of column 0). -/
def toStep : Card → DStep
  | .op o a b dst => .op o a b dst
  | .rep o c b n => .rep o c b n
  | .result c => .result c
  | _ => .result 0

/-- The cards of `trapDeck37` before its return card. -/
def body37 (P : Prog) (k : Nat) : List Card :=
  upTo (repFlag k) k ++ straight P k ++
    [.op .sub (.col W) (.num 1) W, .op .div (.num 1) (.col W) Minsky.T]

/-- **The drum**: `trapDeck37`'s cards before the return, as drum steps. -/
def drum37 (P : Prog) (k : Nat) : List DStep := (body37 P k).map toStep

def DrumCard : Card → Prop
  | .op _ _ _ _ => True
  | .rep _ _ _ _ => True
  | .result _ => True
  | _ => False

theorem toCard_toStep {c : Card} (h : DrumCard c) : toCard (toStep c) = c := by
  cases c <;> simp_all [DrumCard, toStep, toCard]

theorem body37_drum (P : Prog) (k : Nat) : ∀ c ∈ body37 P k, DrumCard c := by
  intro c hc
  simp only [body37, List.mem_append, List.mem_cons, List.not_mem_nil, or_false] at hc
  rcases hc with (h | h) | h | h
  · obtain ⟨j, _, h⟩ := mem_upTo h
    simp only [repFlag, List.mem_cons, List.not_mem_nil, or_false] at h
    rcases h with rfl | rfl | rfl <;> trivial
  · have := straight_ops P k c h
    cases c <;> simp_all [IsOp, DrumCard]
  · subst h; trivial
  · subst h; trivial

/-- **`trapDeck37` has drum form**: the drum's steps followed by one return to
card 0. -/
theorem deck_drum37 (P : Prog) (k : Nat) : deck (drum37 P k) = trapDeck37 P k := by
  have hb : (drum37 P k).map toCard = body37 P k := by
    rw [drum37, List.map_map]
    conv => rhs; rw [← List.map_id (body37 P k)]
    exact List.map_congr_left fun c hc => toCard_toStep (body37_drum P k c hc)
  rw [deck, hb, trapDeck37, trapTail, body37]
  simp

/-- The drum's steps are operations and repeated operations only. -/
theorem drum37_steps (P : Prog) (k : Nat) :
    ∀ x ∈ drum37 P k, (∃ o a b dst, x = DStep.op o a b dst) ∨ ∃ o c b n, x = DStep.rep o c b n := by
  intro x hx
  simp only [drum37, List.mem_map] at hx
  obtain ⟨c, hc, rfl⟩ := hx
  simp only [body37, List.mem_append, List.mem_cons, List.not_mem_nil, or_false] at hc
  rcases hc with (h | h) | h | h
  · obtain ⟨j, _, h⟩ := mem_upTo h
    simp only [repFlag, List.mem_cons, List.not_mem_nil, or_false] at h
    rcases h with rfl | rfl | rfl <;> simp [toStep]
  · have := straight_ops P k c h
    cases c <;> simp_all [IsOp, toStep]
  · subst h; simp [toStep]
  · subst h; simp [toStep]

/-- With `k > 0` the drum has a repeated operation whose count is read from a
store column (assumption 1: rule 3a, store reading). -/
theorem drum37_count_from_store (P : Prog) {k : Nat} (hk : 0 < k) :
    ∃ (i : Nat) (o : Op) (c : Nat) (b : Src) (j : Nat), (drum37 P k)[i]? = some (DStep.rep o c b (.col j)) := by
  refine ⟨1, .mul, F k 0, .num 0, C 0, ?_⟩
  obtain ⟨k', rfl⟩ : ∃ k', k = k' + 1 := ⟨k - 1, by omega⟩
  have hu : upTo (repFlag (k' + 1)) (k' + 1) = repFlag (k' + 1) 0 ++
      upTo (fun r => repFlag (k' + 1) (r + 1)) k' := by
    have : ∀ m, upTo (repFlag (k' + 1)) (m + 1) =
        repFlag (k' + 1) 0 ++ upTo (fun r => repFlag (k' + 1) (r + 1)) m := by
      intro m
      induction m with
      | zero => simp [upTo]
      | succ m ih => rw [upTo, ih, upTo, List.append_assoc]
    exact this k'
  simp [drum37, body37, hu, repFlag, toStep]

/-! ## Conditional universality -/

/-- **If the machine halts, the drum is ended by a trap**, with the counters of
the halted machine in its counter columns. -/
theorem drum_trap_halts {P : Prog} {k : Nat} (hwf : WF P k) (hn : 0 < P.length) (c : Nat → Nat)
    (t : Nat) (h : Halted P (mrun P t ⟨0, c⟩)) :
    ∃ s, DTrapStops intArith (drum37 P k) ⟨0, initStore k c, []⟩ s ∧
      ∀ r, r < k → s.store (C r) = (mrun P t ⟨0, c⟩).c r := by
  obtain ⟨c', hc', hcs⟩ := trap37_halts hwf hn c t h
  rw [← deck_drum37] at hc'
  obtain ⟨s, hs, rfl⟩ := cards_to_dtrap intArith (drum37 P k) _ none [] c' hc'
  exact ⟨s, hs, hcs⟩

/-- **If the drum is ended by a trap, the machine halts.** -/
theorem machine_halts_of_drum_trap {P : Prog} {k : Nat} (hwf : WF P k) (hn : 0 < P.length)
    (c : Nat → Nat) (s : DState Int)
    (h : DTrapStops intArith (drum37 P k) ⟨0, initStore k c, []⟩ s) :
    ∃ t, Halted P (mrun P t ⟨0, c⟩) := by
  have h' := dtrap_to_cards intArith (drum37 P k) _ none [] s h
  rw [deck_drum37] at h'
  exact machine_halts_of_trap37 hwf hn c _ h'

/-- **Conditional universality of the drums of March 1836.** Under the store
reading of rule 3a and Model D (assumptions in the module docstring): for every
well-formed counter machine `P` with `k` counters and every input `c`, the drum
`drum37 P k` (operations and repeated operations, counts read from the store,
`drum37_steps`) is ended by a trap from the input exactly when the machine
halts, and every trap state carries the halted machine's counters. -/
theorem drum_trap_iff {P : Prog} {k : Nat} (hwf : WF P k) (hn : 0 < P.length) (c : Nat → Nat) :
    ((∃ s, DTrapStops intArith (drum37 P k) ⟨0, initStore k c, []⟩ s) ↔
      ∃ t, Halted P (mrun P t ⟨0, c⟩)) ∧
    ∀ t, Halted P (mrun P t ⟨0, c⟩) →
      ∃ s, DTrapStops intArith (drum37 P k) ⟨0, initStore k c, []⟩ s ∧
        ∀ r, r < k → s.store (C r) = (mrun P t ⟨0, c⟩).c r := by
  refine ⟨⟨fun ⟨s, hs⟩ => machine_halts_of_drum_trap hwf hn c s hs, fun ⟨t, ht⟩ => ?_⟩,
    fun t ht => drum_trap_halts hwf hn c t ht⟩
  obtain ⟨s, hs, _⟩ := drum_trap_halts hwf hn c t ht
  exact ⟨s, hs⟩

/-- Without Model D, these drums (like every drum) never halt: their first-card
deck never passes its last card. -/
theorem drum37_never_halts (P : Prog) (k : Nat) (st : Nat → Int) (w : Option Nat)
    (out : List Int) : ¬ Halts intArith (deck (drum37 P k)) ⟨0, st, w, out⟩ :=
  cards_not_halts intArith (drum37 P k) st w out

end Babbage.Drum
