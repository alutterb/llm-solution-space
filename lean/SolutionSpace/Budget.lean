module

public import Mathlib

/-!
# What a checker and a budget of attempts can reach

Suppose a mechanical checker recognises a right answer, and a solver may make repeated attempts.
Three facts fix what a budget of attempts buys.

1. If each attempt succeeds with chance at most `p`, then `k` attempts succeed with chance at
   most `k * p`, however the attempts depend on one another. So a problem whose chance per attempt
   is far below `1 / k` is out of reach of `k` attempts.
2. If the attempts are independent draws, `k` of them succeed with chance exactly
   `1 - (1 - p) ^ k`, which is at least `1 - exp (-(k * p))`. So about `1 / p` attempts are enough.
   That is a statement about one problem. Across a set of problems whose chances differ, the
   expected share solved is at most what the same formula gives for the average chance.
3. If each of `n` steps fails with chance at most `δ`, all of them succeed with chance at least
   `1 - n * δ`. A check after every step lets each step be retried on its own, which makes `δ`
   small: about `log (n / ε) / q` tries per step bring the chance of failure below `ε`. Without
   such checks one attempt must get all `n` steps right at once, with chance `q ^ n` when the
   steps are independent.

Probabilities are written `μ.real A`, the probability of the event `A` as a real number.
Independent draws are modelled by the product measure `Measure.pi`.
-/

@[expose] public section

namespace SolutionSpace

open MeasureTheory

variable {Ω : Type*} [MeasurableSpace Ω]

/-! ### Attempts that may depend on one another -/

/-- If each of `k` attempts succeeds with chance at most `p`, the chance that at least one
succeeds is at most `k * p`. Nothing is assumed about how the attempts depend on one another. -/
theorem prob_some_attempt_le (μ : Measure Ω) [IsProbabilityMeasure μ] {k : ℕ} (E : Fin k → Set Ω)
    (p : ℝ) (h : ∀ i, μ.real (E i) ≤ p) : μ.real (⋃ i, E i) ≤ k * p := by
  calc μ.real (⋃ i, E i) ≤ ∑ i, μ.real (E i) := measureReal_iUnion_fintype_le E
    _ ≤ ∑ _i : Fin k, p := Finset.sum_le_sum fun i _ => h i
    _ = k * p := by simp

/-- If each of `n` steps fails with chance at most `δ`, all `n` succeed with chance at least
`1 - n * δ`. Nothing is assumed about how the steps depend on one another. -/
theorem prob_all_steps_ge (μ : Measure Ω) [IsProbabilityMeasure μ] {n : ℕ} (E : Fin n → Set Ω)
    (δ : ℝ) (h : ∀ i, μ.real (E i)ᶜ ≤ δ) : 1 - n * δ ≤ μ.real (⋂ i, E i) := by
  have hc : μ.real (⋂ i, E i)ᶜ ≤ n * δ := by
    rw [Set.compl_iInter]
    exact prob_some_attempt_le μ (fun i => (E i)ᶜ) δ h
  have h1 : (1 : ℝ) ≤ μ.real (⋂ i, E i) + μ.real (⋂ i, E i)ᶜ := by
    have := measureReal_union_le (μ := μ) (⋂ i, E i) (⋂ i, E i)ᶜ
    rwa [Set.union_compl_self, probReal_univ] at this
  linarith

/-! ### Independent attempts -/

/-- For `k` independent draws from `μ`, the chance that every draw lands in `A` is the `k`-th
power of the chance that one does. -/
theorem prob_every_draw (μ : Measure Ω) [IsProbabilityMeasure μ] (k : ℕ) (A : Set Ω) :
    (Measure.pi fun _ : Fin k => μ).real (Set.pi Set.univ fun _ => A) = μ.real A ^ k := by
  simp [Measure.real, Measure.pi_pi]

/-- For `k` independent draws from `μ`, the chance that at least one lands in `A` is
`1 - (1 - p) ^ k`, where `p` is the chance that one does. -/
theorem prob_some_draw (μ : Measure Ω) [IsProbabilityMeasure μ] (k : ℕ) {A : Set Ω}
    (hA : MeasurableSet A) :
    (Measure.pi fun _ : Fin k => μ).real {ω | ∃ i, ω i ∈ A} = 1 - (1 - μ.real A) ^ k := by
  have hset : {ω : Fin k → Ω | ∃ i, ω i ∈ A} = (Set.pi Set.univ fun _ => Aᶜ)ᶜ := by
    ext ω
    simp [Set.mem_pi]
  rw [hset, probReal_compl_eq_one_sub (MeasurableSet.univ_pi fun _ => hA.compl), prob_every_draw,
    probReal_compl_eq_one_sub hA]

/-- More attempts help at most in proportion: `1 - (1 - p) ^ k ≤ k * p`. -/
theorem one_sub_pow_le_mul (p : ℝ) (hp : p ≤ 1) (k : ℕ) : 1 - (1 - p) ^ k ≤ k * p := by
  have h := one_add_mul_le_pow (a := -p) (by linarith) k
  have h2 : (1 + -p) ^ k = (1 - p) ^ k := by ring
  linarith

/-- About `1 / p` attempts are enough: `1 - exp (-(k * p)) ≤ 1 - (1 - p) ^ k`. -/
theorem one_sub_exp_le_one_sub_pow (p : ℝ) (hp : p ≤ 1) (k : ℕ) :
    1 - Real.exp (-(k * p)) ≤ 1 - (1 - p) ^ k := by
  have h : (1 - p) ^ k ≤ Real.exp (-p) ^ k :=
    pow_le_pow_left₀ (by linarith) (Real.one_sub_le_exp_neg p) k
  have h2 : Real.exp (-p) ^ k = Real.exp (-(k * p)) := by
    rw [← Real.exp_nat_mul]
    ring_nf
  linarith

/-- The two bounds together, for `k` independent draws: the chance that at least one lands in `A`
is at least `1 - exp (-(k * p))` and at most `k * p`. -/
theorem prob_some_draw_bounds (μ : Measure Ω) [IsProbabilityMeasure μ] (k : ℕ) {A : Set Ω}
    (hA : MeasurableSet A) :
    1 - Real.exp (-(k * μ.real A)) ≤ (Measure.pi fun _ : Fin k => μ).real {ω | ∃ i, ω i ∈ A} ∧
      (Measure.pi fun _ : Fin k => μ).real {ω | ∃ i, ω i ∈ A} ≤ k * μ.real A := by
  rw [prob_some_draw μ k hA]
  exact ⟨one_sub_exp_le_one_sub_pow _ measureReal_le_one k,
    one_sub_pow_le_mul _ measureReal_le_one k⟩

/-! ### Many problems at once -/

/-- A benchmark pools problems whose chances differ. Let problem `i` have weight `w i` in the
benchmark and chance `p i` per attempt, with `k` independent attempts at each problem. The
expected share of problems solved is at most what the formula for one problem gives when the
average chance is put in for `p`. So that shortcut never understates the expected share, and it
can overstate it. -/
theorem pooled_coverage_le {ι : Type*} (s : Finset ι) (w p : ι → ℝ) (hw : ∀ i ∈ s, 0 ≤ w i)
    (hw' : ∑ i ∈ s, w i = 1) (hp : ∀ i ∈ s, p i ≤ 1) (k : ℕ) :
    ∑ i ∈ s, w i * (1 - (1 - p i) ^ k) ≤ 1 - (1 - ∑ i ∈ s, w i * p i) ^ k := by
  have h := Real.pow_arith_mean_le_arith_mean_pow s w (fun i => 1 - p i) hw hw'
    (fun i hi => by linarith [hp i hi]) k
  have e1 : ∑ i ∈ s, w i * (1 - p i) = 1 - ∑ i ∈ s, w i * p i := by
    simp only [mul_sub, mul_one, Finset.sum_sub_distrib, hw']
  have e2 : ∑ i ∈ s, w i * (1 - (1 - p i) ^ k) = 1 - ∑ i ∈ s, w i * (1 - p i) ^ k := by
    simp only [mul_sub, mul_one, Finset.sum_sub_distrib, hw']
  rw [e1] at h
  rw [e2]
  linarith

/-! ### A task of many steps, checked at every step -/

/-- A task of `n` steps with a check after every step. Each step gets `m` independent tries, and
each try is right with chance `q = μ.real A`. The chance that every step has at least one right
try is `(1 - (1 - q) ^ m) ^ n`. -/
theorem prob_checked_chain (μ : Measure Ω) [IsProbabilityMeasure μ] (n m : ℕ) {A : Set Ω}
    (hA : MeasurableSet A) :
    (Measure.pi fun _ : Fin n => Measure.pi fun _ : Fin m => μ).real
        (Set.pi Set.univ fun _ => {ω | ∃ j, ω j ∈ A}) = (1 - (1 - μ.real A) ^ m) ^ n := by
  rw [prob_every_draw, prob_some_draw μ m hA]

/-- That chance is at least `1 - n * (1 - q) ^ m`. So a few tries per step are enough, and the
number of tries grows with the number of steps only through `n * m`. -/
theorem prob_checked_chain_ge (μ : Measure Ω) [IsProbabilityMeasure μ] (n m : ℕ) {A : Set Ω}
    (hA : MeasurableSet A) :
    1 - n * (1 - μ.real A) ^ m ≤
      (Measure.pi fun _ : Fin n => Measure.pi fun _ : Fin m => μ).real
        (Set.pi Set.univ fun _ => {ω | ∃ j, ω j ∈ A}) := by
  rw [prob_checked_chain μ n m hA]
  have hx : (1 - μ.real A) ^ m ≤ 1 :=
    pow_le_one₀ (by linarith [measureReal_le_one (μ := μ) (s := A)])
      (by linarith [measureReal_nonneg (μ := μ) (s := A)])
  have h := one_add_mul_le_pow (a := -(1 - μ.real A) ^ m) (by linarith) n
  have h2 : (1 + -(1 - μ.real A) ^ m) ^ n = (1 - (1 - μ.real A) ^ m) ^ n := by ring
  linarith

/-- How many tries per step are enough. If `m * q` is at least `log (n / ε)`, then every step has a
right try with chance at least `1 - ε`. So the tries needed per step grow only like the logarithm
of the number of steps, and the whole task takes about `n * log (n / ε) / q` tries. -/
theorem prob_checked_chain_ge_of_tries (μ : Measure Ω) [IsProbabilityMeasure μ] (n m : ℕ)
    {A : Set Ω} (hA : MeasurableSet A) (ε : ℝ) (hε : 0 < ε) (hn : 0 < n)
    (hm : Real.log (n / ε) ≤ m * μ.real A) :
    1 - ε ≤
      (Measure.pi fun _ : Fin n => Measure.pi fun _ : Fin m => μ).real
        (Set.pi Set.univ fun _ => {ω | ∃ j, ω j ∈ A}) := by
  have hn' : (0 : ℝ) < n := by exact_mod_cast hn
  -- One step fails all `m` tries with chance `(1 - q) ^ m ≤ exp (-(m * q)) ≤ ε / n`.
  have h1 : (1 - μ.real A) ^ m ≤ Real.exp (-(m * μ.real A)) := by
    have h := pow_le_pow_left₀ (by linarith [measureReal_le_one (μ := μ) (s := A)])
      (Real.one_sub_le_exp_neg (μ.real A)) m
    rwa [← Real.exp_nat_mul, show (m : ℝ) * -μ.real A = -(m * μ.real A) by ring] at h
  have h2 : Real.exp (-(m * μ.real A)) ≤ ε / n := by
    have h : Real.exp (-(m * μ.real A)) ≤ Real.exp (-Real.log (n / ε)) :=
      Real.exp_le_exp.mpr (by linarith)
    have h' : Real.exp (-Real.log (n / ε)) = ε / n := by
      rw [Real.exp_neg, Real.exp_log (by positivity), inv_div]
    rwa [h'] at h
  have h3 : n * (1 - μ.real A) ^ m ≤ ε := by
    calc (n : ℝ) * (1 - μ.real A) ^ m ≤ n * (ε / n) := by gcongr; exact h1.trans h2
      _ = ε := by field_simp
  have h4 := prob_checked_chain_ge μ n m hA
  linarith

/-! ### Trying candidates from most probable to least -/

open Classical in
/-- Let `w` give each candidate answer a probability. The number of candidates rated at least as
probable as `a` is at most `1 / w a`. That number is how many tries it takes to reach `a` when
candidates are tried from most probable to least. -/
theorem rank_le_one_div_prob {α : Type*} [Fintype α] (w : α → ℝ) (hw : ∀ b, 0 ≤ w b)
    (hsum : ∑ b, w b ≤ 1) (a : α) (ha : 0 < w a) :
    ((Finset.univ.filter fun b => w a ≤ w b).card : ℝ) ≤ 1 / w a := by
  rw [le_div_iff₀ ha]
  calc ((Finset.univ.filter fun b => w a ≤ w b).card : ℝ) * w a
      = ∑ _b ∈ Finset.univ.filter fun b => w a ≤ w b, w a := by simp
    _ ≤ ∑ b ∈ Finset.univ.filter fun b => w a ≤ w b, w b :=
        Finset.sum_le_sum fun b hb => (Finset.mem_filter.mp hb).2
    _ ≤ ∑ b, w b :=
        Finset.sum_le_sum_of_subset_of_nonneg (Finset.filter_subset _ _) fun b _ _ => hw b
    _ ≤ 1 := hsum

end SolutionSpace
