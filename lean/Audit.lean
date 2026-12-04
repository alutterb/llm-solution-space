import SolutionSpace
import Lean.Elab.Command
import Lean.Util.CollectAxioms

/-!
# Axiom audit

Lean checks every proof when the project is built. This file adds one more check: that no proof
was left unfinished and no axiom was added. Building it fails unless every declaration in
`SolutionSpace` depends only on Lean's three standard axioms, `propext`, `Classical.choice` and
`Quot.sound`. An unfinished proof (`sorry`) would show up here as the axiom `sorryAx`.

The file contains no mathematics. Part 1 runs the check over every declaration. Part 2 prints the
axioms of each theorem the write-up names, so they appear in the build log.
-/

open Lean Elab Command

/-- `#assert_standard_axioms` fails unless every declaration in a module named `SolutionSpace.*`
depends only on `propext`, `Classical.choice` and `Quot.sound`. -/
elab "#assert_standard_axioms" : command => do
  let env ← getEnv
  let allowed : List Name := [``propext, ``Classical.choice, ``Quot.sound]
  -- Collect every declaration that comes from a module of this project.
  let names := env.constants.fold (init := (#[] : Array Name)) fun acc name _ =>
    match env.getModuleIdxFor? name with
    | some idx =>
      if (`SolutionSpace).isPrefixOf env.header.moduleNames[idx.toNat]! then acc.push name
      else acc
    | none => acc
  -- Ask Lean which axioms each one depends on, and keep any that are not allowed.
  let mut bad : Array MessageData := #[]
  for name in names do
    let axioms ← liftCoreM <| collectAxioms name
    let extra := axioms.filter fun a => !allowed.contains a
    unless extra.isEmpty do
      bad := bad.push m!"{name} depends on {extra.toList}"
  if names.isEmpty then
    throwError "axiom audit: found no declaration to check"
  unless bad.isEmpty do
    throwError "axiom audit failed:\n{MessageData.joinSep bad.toList "\n"}"
  logInfo m!"axiom audit: {names.size} declarations checked, all depend only on {allowed}"

/-! ### Part 1: every declaration of the project -/

#assert_standard_axioms

/-! ### Part 2: the theorems the write-up names -/

open SolutionSpace

-- When "an LLM" means "any setting of the weights".
#print axioms some_model_solves_iff
#print axioms lookup_table_solves_all

-- What a fixed amount of memory rules out, and what outside memory restores.
#print axioms finite_configurations_repeat
#print axioms finite_state_output_eventuallyPeriodic
#print axioms squares_not_eventuallyPeriodic
#print axioms finite_state_cannot_mark_squares
#print axioms window_model_repeats
#print axioms window_model_cannot_mark_squares
#print axioms counter_invariant
#print axioms counter_marks_squares
#print axioms one_bit_reader_computes_parity
#print axioms window_misses_parity

-- The ceiling every program shares. The first two are Mathlib's theorems, used and not re-proved.
#print axioms ComputablePred.halting_problem
#print axioms ComputablePred.halting_problem_not_re
#print axioms sound_listable_solver_misses
#print axioms diagonal_wrong_or_silent
#print axioms sound_solver_silent

-- What a checker and a budget of attempts can reach.
#print axioms prob_some_attempt_le
#print axioms prob_all_steps_ge
#print axioms prob_every_draw
#print axioms prob_some_draw
#print axioms one_sub_pow_le_mul
#print axioms one_sub_exp_le_one_sub_pow
#print axioms prob_some_draw_bounds
#print axioms pooled_coverage_le
#print axioms prob_checked_chain
#print axioms prob_checked_chain_ge
#print axioms prob_checked_chain_ge_of_tries
#print axioms rank_le_one_div_prob
