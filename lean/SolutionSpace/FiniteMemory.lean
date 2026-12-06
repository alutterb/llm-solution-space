module

public import Mathlib

/-!
# What a fixed amount of memory rules out, and what outside memory restores

A system whose whole condition at any moment is one of finitely many configurations, and whose
next configuration is fixed by the present one, must come back to a configuration it has been in.
From then on it repeats. So everything it emits is eventually periodic.

This covers a language model with fixed weights that reads only its last `N` tokens and picks the
next token by a fixed rule: its configuration is the window. It covers the same model when its
"random" choices come from a pseudo-random generator, once the generator's state is counted as
part of the configuration. It covers a person working with no paper, if a person's states of mind
are finitely many.

The sequence that marks the perfect squares is not eventually periodic, so no such system emits
it. A fixed rule acting on two counters that may grow without bound does emit it. The rule is
finite. Only the memory is unbounded.

The last section is about input rather than output: a reader that sees only the last `N` symbols
gets the parity of some longer input wrong, and a reader that carries one bit forward gets every
input right.
-/

@[expose] public section

namespace SolutionSpace

/-- A sequence is eventually periodic when, from some step `m` on, it repeats with some period
`p`. -/
def EventuallyPeriodic {α : Type*} (f : ℕ → α) : Prop :=
  ∃ m p, 0 < p ∧ ∀ n, m ≤ n → f (n + p) = f n

/-! ### Finitely many configurations -/

section FiniteState

variable {σ : Type*} [Fintype σ]

/-- A deterministic process with `K` possible configurations comes back to an earlier
configuration within its first `K` steps and repeats from then on. The number of steps before the
repeating block (`m`) plus the length of the block (`p`) is at most `K`. -/
theorem finite_configurations_repeat (step : σ → σ) (s₀ : σ) :
    ∃ m p, 0 < p ∧ m + p ≤ Fintype.card σ ∧ ∀ n, m ≤ n → step^[n + p] s₀ = step^[n] s₀ := by
  -- If steps `i < j` reach the same configuration, the process repeats with period `j - i`.
  have key : ∀ i j : ℕ, i < j → j ≤ Fintype.card σ → step^[i] s₀ = step^[j] s₀ →
      ∃ m p, 0 < p ∧ m + p ≤ Fintype.card σ ∧ ∀ n, m ≤ n → step^[n + p] s₀ = step^[n] s₀ := by
    intro i j hij hj h
    refine ⟨i, j - i, by omega, by omega, fun n hn => ?_⟩
    have h1 : n + (j - i) = (n - i) + j := by omega
    have h2 : (n - i) + i = n := by omega
    rw [h1, Function.iterate_add_apply, ← h, ← Function.iterate_add_apply, h2]
  -- Among the first `K + 1` configurations two must be equal: there are only `K` to choose from.
  obtain ⟨i, j, hij, h⟩ := Fintype.exists_ne_map_eq_of_card_lt
    (fun i : Fin (Fintype.card σ + 1) => step^[(i : ℕ)] s₀) (by simp)
  have hi := i.isLt
  have hj := j.isLt
  rcases Nat.lt_or_gt_of_ne (fun h' => hij (Fin.ext h')) with hlt | hgt
  · exact key i j hlt (by omega) h
  · exact key j i hgt (by omega) h.symm

/-- So whatever such a process emits, one symbol per step, is eventually periodic. -/
theorem finite_state_output_eventuallyPeriodic {α : Type*} (step : σ → σ) (out : σ → α)
    (s₀ : σ) : EventuallyPeriodic fun n => out (step^[n] s₀) := by
  obtain ⟨m, p, hp, -, h⟩ := finite_configurations_repeat step s₀
  exact ⟨m, p, hp, fun n hn => congrArg out (h n hn)⟩

end FiniteState

/-! ### A sequence that never settles into a cycle -/

/-- No sequence that marks exactly the perfect squares is eventually periodic. The gaps between
consecutive squares grow without bound, so any fixed period, added to a large enough square,
lands strictly between that square and the next. -/
theorem squares_not_eventuallyPeriodic (f : ℕ → Bool) (hf : ∀ n, f n = true ↔ IsSquare n) :
    ¬ EventuallyPeriodic f := by
  rintro ⟨m, p, hp, h⟩
  -- Take `k = m + p`. Then `k * k` is past `m`, and `k * k + p` lies before `(k + 1) * (k + 1)`.
  obtain ⟨k, hk⟩ : ∃ k, k = m + p := ⟨_, rfl⟩
  have hmk : m ≤ k * k := by have := Nat.le_mul_self k; omega
  have h1 : f (k * k + p) = f (k * k) := h (k * k) hmk
  have h2 : f (k * k) = true := (hf _).mpr ⟨k, rfl⟩
  obtain ⟨r, hr⟩ := (hf _).mp (h1.trans h2)
  have hlt : k < r := by
    by_contra hle
    have := Nat.mul_le_mul (Nat.le_of_not_lt hle) (Nat.le_of_not_lt hle)
    omega
  have hgt : r < k + 1 := by
    by_contra hle
    have := Nat.mul_le_mul (Nat.le_of_not_lt hle) (Nat.le_of_not_lt hle)
    have h3 : (k + 1) * (k + 1) = k * k + 2 * k + 1 := by ring
    omega
  omega

/-- So no process with finitely many configurations marks exactly the perfect squares. -/
theorem finite_state_cannot_mark_squares {σ : Type*} [Fintype σ] (step : σ → σ) (out : σ → Bool)
    (s₀ : σ) : ¬ ∀ n, out (step^[n] s₀) = true ↔ IsSquare n :=
  fun h => squares_not_eventuallyPeriodic _ h (finite_state_output_eventuallyPeriodic step out s₀)

/-! ### A model that reads only its last `N` tokens -/

/-- One step of a model that reads only its last `N` tokens. The configuration is the window `w`,
a string of `N` tokens. The step drops the oldest token and appends the model's next token,
`next w`. -/
def slide {V : Type*} {N : ℕ} (next : (Fin N → V) → V) (w : Fin N → V) : Fin N → V :=
  fun i => if h : (i : ℕ) + 1 < N then w ⟨i + 1, h⟩ else next w

/-- Such a model, left to generate from any starting window, falls into a cycle. With `|V|`
tokens in the vocabulary, the steps before the cycle plus the cycle's length number at most
`|V| ^ N`. -/
theorem window_model_repeats {V : Type*} [Fintype V] {N : ℕ} (next : (Fin N → V) → V)
    (w₀ : Fin N → V) :
    ∃ m p, 0 < p ∧ m + p ≤ Fintype.card V ^ N ∧
      ∀ n, m ≤ n → (slide next)^[n + p] w₀ = (slide next)^[n] w₀ := by
  classical
  simpa using finite_configurations_repeat (slide next) w₀

/-- So it cannot mark exactly the perfect squares, whatever part of the window is read as its
output. -/
theorem window_model_cannot_mark_squares {V : Type*} [Fintype V] {N : ℕ}
    (next : (Fin N → V) → V) (out : (Fin N → V) → Bool) (w₀ : Fin N → V) :
    ¬ ∀ n, out ((slide next)^[n] w₀) = true ↔ IsSquare n := by
  classical
  exact finite_state_cannot_mark_squares (slide next) out w₀

/-! ### The same kind of rule with memory that can grow -/

/-- One step of a fixed rule on two counters `(k, r)`: count `r` up to `2 * k`, then move on to
`k + 1` and start `r` again from zero. -/
def counterStep (s : ℕ × ℕ) : ℕ × ℕ :=
  if s.2 < 2 * s.1 then (s.1, s.2 + 1) else (s.1 + 1, 0)

/-- After `n` steps from `(0, 0)` the counters hold `(k, r)` with `n = k * k + r` and
`r ≤ 2 * k`. So `k` is the whole-number square root of `n` and `r` is what is left over. -/
theorem counter_invariant (n : ℕ) :
    n = (counterStep^[n] (0, 0)).1 * (counterStep^[n] (0, 0)).1 + (counterStep^[n] (0, 0)).2 ∧
      (counterStep^[n] (0, 0)).2 ≤ 2 * (counterStep^[n] (0, 0)).1 := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [Function.iterate_succ_apply']
    generalize counterStep^[n] (0, 0) = s at ih ⊢
    obtain ⟨k, r⟩ := s
    obtain ⟨h1, h2⟩ := ih
    dsimp only at h1 h2
    unfold counterStep
    dsimp only
    split_ifs with h
    · exact ⟨by dsimp only; omega, by dsimp only; omega⟩
    · have h3 : (k + 1) * (k + 1) = k * k + 2 * k + 1 := by ring
      exact ⟨by dsimp only; omega, by dsimp only; omega⟩

/-- The two-counter rule marks exactly the perfect squares: its second counter is zero at step
`n` exactly when `n` is a perfect square. -/
theorem counter_marks_squares (n : ℕ) :
    decide ((counterStep^[n] (0, 0)).2 = 0) = true ↔ IsSquare n := by
  have hinv := counter_invariant n
  generalize counterStep^[n] (0, 0) = s at hinv ⊢
  obtain ⟨k, r⟩ := s
  obtain ⟨h1, h2⟩ := hinv
  dsimp only at h1 h2 ⊢
  rw [decide_eq_true_iff]
  constructor
  · intro h0
    exact ⟨k, by omega⟩
  · rintro ⟨t, ht⟩
    by_contra hr
    have hkt : k < t := by
      by_contra hle
      have := Nat.mul_le_mul (Nat.le_of_not_lt hle) (Nat.le_of_not_lt hle)
      omega
    have htk : t < k + 1 := by
      by_contra hle
      have := Nat.mul_le_mul (Nat.le_of_not_lt hle) (Nat.le_of_not_lt hle)
      have h3 : (k + 1) * (k + 1) = k * k + 2 * k + 1 := by ring
      omega
    omega

/-! ### Input longer than the window -/

/-- The parity of a list of bits: `true` when it holds an odd number of `true`s. -/
def parity (l : List Bool) : Bool := (l.count true).bodd

/-- A reader that carries one bit forward, flipping it at each `true`, computes the parity of an
input of any length. -/
theorem one_bit_reader_computes_parity (l : List Bool) : l.foldl xor false = parity l := by
  have key : ∀ (l : List Bool) (b : Bool), l.foldl xor b = xor b (parity l) := by
    intro l
    induction l with
    | nil => intro b; simp [parity]
    | cons a l ih =>
      intro b
      rw [List.foldl_cons, ih]
      cases a <;> cases b <;> simp [parity]
  simpa using key l false

/-- A function that depends only on the last `N` bits of its input gives the wrong parity for
some input of length `N + 1`. -/
theorem window_misses_parity (N : ℕ) (f : List Bool → Bool)
    (hf : ∀ l, f l = f (l.drop (l.length - N))) :
    ∃ l, l.length = N + 1 ∧ f l ≠ parity l := by
  -- Two inputs that differ only in the one bit the window does not reach.
  have h1 := hf (true :: List.replicate N false)
  have h2 := hf (false :: List.replicate N false)
  simp only [List.length_cons, List.length_replicate, Nat.add_sub_cancel_left, List.drop_one,
    List.tail_cons] at h1 h2
  have p1 : parity (true :: List.replicate N false) = true := by
    simp [parity, List.count_replicate]
  have p2 : parity (false :: List.replicate N false) = false := by
    simp [parity, List.count_replicate]
  by_cases h : f (List.replicate N false) = true
  · exact ⟨false :: List.replicate N false, by simp, by rw [h2, h, p2]; simp⟩
  · exact ⟨true :: List.replicate N false, by simp, by rw [h1, p1]; exact h⟩

end SolutionSpace
