module

public import Mathlib

/-!
# When "an LLM" means "any setting of the weights"

The question "is there a problem a person can solve and no LLM can?" has a trivial answer if
"an LLM" is allowed to be any model at all. A model here is any function from problems to answers,
and a checker `check p a` says whether `a` is a right answer to problem `p`. Then "some model
solves `p`" says only that `p` has a right answer: the model that returns that answer solves it.

Nothing in these two proofs uses what the function is made of. They hold word for word with
"model" replaced by "person who was told the answer".
-/

@[expose] public section

namespace SolutionSpace

variable {Problem Answer : Type*}

/-- "Some model answers problem `p` correctly" holds exactly when `p` has a right answer. -/
theorem some_model_solves_iff (check : Problem → Answer → Prop) (p : Problem) :
    (∃ model : Problem → Answer, check p (model p)) ↔ ∃ a, check p a :=
  ⟨fun ⟨model, h⟩ => ⟨model p, h⟩, fun ⟨a, h⟩ => ⟨fun _ => a, h⟩⟩

/-- One model that returns stored answers is right on every problem that has a right answer. -/
theorem lookup_table_solves_all [Nonempty Answer] (check : Problem → Answer → Prop) :
    ∃ model : Problem → Answer, ∀ p, (∃ a, check p a) → check p (model p) := by
  classical
  refine ⟨fun p => if h : ∃ a, check p a then h.choose else Classical.arbitrary Answer, ?_⟩
  intro p h
  dsimp only
  split_ifs
  exact h.choose_spec

end SolutionSpace
