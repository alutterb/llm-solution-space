
> reviewer · google/gemini-4-neon

→ Read lean/Audit.lean
→ Read analysis/data/arc-agi-3-leaderboard.csv
→ Read analysis/figures/arc-agi-3.png

$ lake build --dir=lean
ℹ [18261/18263] Replayed Audit
info: Audit.lean:46:0: axiom audit: 52 declarations checked, all depend only on [propext, Classical.choice, Quot.sound]
info: Audit.lean:53:0: 'SolutionSpace.some_model_solves_iff' does not depend on any axioms
info: Audit.lean:54:0: 'SolutionSpace.lookup_table_solves_all' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:57:0: 'SolutionSpace.finite_configurations_repeat' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:58:0: 'SolutionSpace.finite_state_output_eventuallyPeriodic' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:59:0: 'SolutionSpace.squares_not_eventuallyPeriodic' depends on axioms: [propext, Quot.sound]
info: Audit.lean:60:0: 'SolutionSpace.finite_state_cannot_mark_squares' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:61:0: 'SolutionSpace.window_model_repeats' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:62:0: 'SolutionSpace.window_model_cannot_mark_squares' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:63:0: 'SolutionSpace.counter_invariant' depends on axioms: [propext, Quot.sound]
info: Audit.lean:64:0: 'SolutionSpace.counter_marks_squares' depends on axioms: [propext, Quot.sound]
info: Audit.lean:65:0: 'SolutionSpace.one_bit_reader_computes_parity' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:66:0: 'SolutionSpace.window_misses_parity' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:69:0: 'ComputablePred.halting_problem' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:70:0: 'ComputablePred.halting_problem_not_re' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:71:0: 'SolutionSpace.sound_listable_solver_misses' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:72:0: 'SolutionSpace.diagonal_wrong_or_silent' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:73:0: 'SolutionSpace.sound_solver_silent' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:76:0: 'SolutionSpace.prob_some_attempt_le' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:77:0: 'SolutionSpace.prob_all_steps_ge' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:78:0: 'SolutionSpace.prob_every_draw' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:79:0: 'SolutionSpace.prob_some_draw' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:80:0: 'SolutionSpace.one_sub_pow_le_mul' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:81:0: 'SolutionSpace.one_sub_exp_le_one_sub_pow' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:82:0: 'SolutionSpace.prob_some_draw_bounds' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:83:0: 'SolutionSpace.prob_checked_chain' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:84:0: 'SolutionSpace.prob_checked_chain_ge' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:85:0: 'SolutionSpace.prob_checked_chain_ge_of_tries' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:86:0: 'SolutionSpace.rank_le_one_div_prob' depends on axioms: [propext, Classical.choice, Quot.sound]
Build completed successfully (18263 jobs).

→ Read lean/SolutionSpace/Lookup.lean
→ Read lean/SolutionSpace/FiniteMemory.lean
→ Read lean/SolutionSpace/Ceiling.lean
## Wrong

1. **Line 93: fixed weights do not make fresh attempts correlated.** The text says: "A model's attempts come from the same weights and are correlated. The upper bound does not need independence. The lower bound does, and real coverage can fall short of it." Conditioned on fixed weights and one fixed problem, fresh random draws from the model (temperature sampling with independent randomness) *are* mathematically independent—just as flips of the same biased coin are independent. Coming from the same weights gives every draw the same probability `p` (and the same blind spots, which can make `p` tiny or zero), not statistical correlation; for fresh draws on one problem, `1 - (1 - p)^k` and the lower bound `1 - exp(-k × p)` still hold exactly. Independence fails instead when attempts share context or intermediate steps (as in a harness, multi-turn retries, or a chain of proof steps), when decoding is not fresh random sampling, or when pooling "coverage" across a benchmark of problems whose individual `p` values differ (plugging an average `p` into the single-problem formula overpredicts coverage).

## Needs a qualification

1. **Lines 144 and 154: Al Zimmermann time gap.** Contrasting 48 hours for a model with "about three months" (line 144) and "far less time" (line 154) leaves out METR's estimate—already in Table 5 and computed in `analysis/figures.ipynb` section 6—that a dedicated individual spent 90 to 180 hours (about 2 to 4 times the model's 48 hours), while also omitting that 97 to 413 human entrants searched in parallel. Name both the 90–180 working hours and the pool of competitors so the budget asymmetry is stated accurately.
2. **Lines 148 and 154: board-game learning.** Saying "This is a gap in how many tries are needed" and that models "needed more plays to learn" goes slightly past `[METR26]` and `[Epoch-EBR]`, which report that one model gained about 3 objectives and another "barely learns" while humans learned much more in fewer plays—not that models catch up on learning if given more plays. Phrase this as models learning less across repeated plays.
3. **Line 107 (Table 5): ARC-AGI-3 scoring rule.** Writing "By program: the game is won or it is not" oversimplifies the scoring rule, since the same row notes the baseline is "the upper-median best human by number of actions used" `[ARC3-paper]` (and `[Epoch-ARC3]` reports 48% average human score alongside 145/342 fully solved attempts). Say "By program: levels solved, scored against a baseline of actions used" (or simply "By program").
4. **Line 110 (Table 5): METR's 27-hour subset.** Writing `Their time horizon is "up to 27 hours" on this subset` under `METR's coding and optimisation tasks` equates that set with `"the verifiable subset of our TH2 tasks"` `[METR26]`, which the ledger does not establish. Write `"on the verifiable subset of METR's TH2 tasks"`.
5. **Line 160: Epoch AI Erdős count under "The list in the other direction".** The paragraph opens with "problems that an AI system solved and no person had", then cites Epoch AI's 17 solved Erdős problems while honestly noting it counts solutions by "anyone" and "whether or not AI was involved" `[Epoch-Erdos]`. Add a brief clause stating that the page does not separate AI-only solutions from human ones, so that figure does not by itself add to the AI-only list.
6. **Line 51: hypotheses of `prob_checked_chain` and `prob_checked_chain_ge_of_tries`.** Say "Give each step up to `m` independent tries" and introduce `ε > 0` (with `n ≥ 1`) before using `ε` in `n / ε`, matching `Budget.lean` and Claim 4 in `chunks/00-plan.md`.
7. **Line 81: ProofCouncil's checker.** Section 3 is scoped to mechanical checkers (line 95), whereas First Proof is graded by referees and `[FP3]` does not state that ProofCouncil's internal "checks work" uses a mechanical proof checker (unlike Lean in `[Nexus26]`). Add a short clause noting that difference.

## Wants more

1. **Line 83 (`[OpenAI-NS]`):** Mentioning here (rather than only at line 150) that OpenAI reported `"a Lean formalization"` makes clear why the 10,000 concurrent agents belong in section 3 alongside mechanical checkers.
2. **Figure 2 (`analysis/figures/arc-agi-3.png`):** On 2026-09-02 the Provider adapter step line draws a vertical jump from 35.0% (Gemini 3.8 Flash) to 99.9% (GPT-6 Astra) on the same date, and the `"Provider adapter harness: 100.0%"` label overlaps that vertical line and nearby dots. Taking the best score per date before drawing the step line and nudging the label slightly would make the chart cleaner.
3. **Line 180 (A1 in the predictions table):** `"Its wording of the first kind was too narrow"` uses section 2's numbering, whereas `records/predictions-before-search.md` called the allowance-denied class "Kind (b)". Writing "the allowance-denied kind" avoids confusion for a reader checking the predictions file directly.

## Verdict

This is a clear, readable, and remarkably well-disciplined chunk: the Lean build passes with only standard axioms, every quotation matches `sources/ledger.md` verbatim, all computed numbers in Tables 3 and 4 match the notebook and independent arithmetic, and the misses on B1 and B2 plus the researcher's conflict of interest are reported candidly. One genuine probability error on line 93 (claiming fixed weights make a model's attempts correlated) must be fixed before the chunk passes, along with a handful of small qualifications to keep the prose tightly inside the quoted sources and Lean hypotheses.

SCORE: 86
