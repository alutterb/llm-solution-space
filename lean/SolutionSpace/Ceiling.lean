module

public import Mathlib

/-!
# The ceiling every program shares

Mathlib already proves Turing's theorem that no program decides which programs halt, and that
the programs which never halt cannot be listed by any program. This file draws out the form of
that result which matters for our question, and separates the one step of Gödel's argument that
uses nothing about the solver.

A solver here is anything that asserts statements of the form "program `c` never halts on input
`n`". If every such assertion it makes is true, and some program could list its assertions, then
some program never halts and the solver never says so. The proof does not ask what the solver is
made of. It applies to a formal proof system, to a language model run in a loop, and to a person,
if a program could list what that person would ever assert.
-/

@[expose] public section

namespace SolutionSpace

open Nat.Partrec (Code)
open Nat.Partrec.Code (eval)

/-- Any sound solver whose claims can be listed by a program is incomplete. Let `claims c` mean
"the solver asserts that program `c` never halts on input `n`". If the claims can be listed by a
program (`REPred claims`) and are all true, then some program never halts and is never claimed. -/
theorem sound_listable_solver_misses (n : ℕ) (claims : Code → Prop) (listable : REPred claims)
    (sound : ∀ c, claims c → ¬ (eval c n).Dom) :
    ∃ c, ¬ (eval c n).Dom ∧ ¬ claims c := by
  by_contra hne
  push Not at hne
  -- Otherwise the claims are exactly the programs that never halt, and those cannot be listed.
  have h : claims = fun c => ¬ (eval c n).Dom := funext fun c => propext ⟨sound c, hne c⟩
  exact ComputablePred.halting_problem_not_re n (h ▸ listable)

/-! ### The diagonal step on its own -/

section Diagonal

variable {Solver Statement : Type*}

/-- Suppose each solver `s` has a statement `d s` that is true exactly when `s` does not assert
it. Then every solver either asserts something false or leaves something true unasserted. The
proof never looks at what a solver is. -/
theorem diagonal_wrong_or_silent (asserts : Solver → Statement → Prop) (isTrue : Statement → Prop)
    (d : Solver → Statement) (hd : ∀ s, isTrue (d s) ↔ ¬ asserts s (d s)) (s : Solver) :
    (asserts s (d s) ∧ ¬ isTrue (d s)) ∨ (isTrue (d s) ∧ ¬ asserts s (d s)) := by
  by_cases h : asserts s (d s)
  · exact Or.inl ⟨h, fun ht => (hd s).mp ht h⟩
  · exact Or.inr ⟨(hd s).mpr h, h⟩

/-- A solver that asserts only true statements leaves its own diagonal statement, which is true,
unasserted. -/
theorem sound_solver_silent (asserts : Solver → Statement → Prop) (isTrue : Statement → Prop)
    (d : Solver → Statement) (hd : ∀ s, isTrue (d s) ↔ ¬ asserts s (d s)) (s : Solver)
    (sound : ∀ q, asserts s q → isTrue q) : isTrue (d s) ∧ ¬ asserts s (d s) := by
  rcases diagonal_wrong_or_silent asserts isTrue d hd s with h | h
  · exact absurd (sound _ h.1) h.2
  · exact h

end Diagonal

end SolutionSpace
