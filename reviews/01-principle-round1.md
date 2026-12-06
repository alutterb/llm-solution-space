
> reviewer · google/gemini-4-neon

→ Read lean/Audit.lean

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

## Wrong
1. **Figure 1, Row 4 misstates why program-level limits do not separate L2 from H2, and contradicts line 146.** Line 48 says of the remaining limits: *"Or it binds every program, and then it gives each solver a problem of its own."* That is false for Turing's halting theorem (Table 2, line 108): as line 146 correctly states, deciding halting is *one* problem (a family) that *every* program fails, not a per-solver blind spot. The reason Turing's theorem does not produce a "Yes" in Row 4 is that it binds a person too unless human reasoning can do what no program can, which is unproved. Row 4's wording also leaves out `[PS26]`, which line 112 explicitly distinguishes from limits on programs because it binds any accurate, trusted solver—person or machine. Fix line 48 to cover both cleanly (e.g., *"Or it binds every program, or every accurate and trusted solver, and then it binds a person too unless people can do what no program can"*).
2. **Line 85 goes beyond `[Epoch-ARC3]` and misstates what the Provider Adapter harness keeps.** Line 85 says: *"Under a harness that discards a model's reasoning after every action and trims its history, the same models score far lower than under one that keeps both [Epoch-ARC3]."* In `sources/ledger.md`, `[Epoch-ARC3]` does not describe what the Provider Adapter harness keeps; `[ARC-Astra]` does, and it states that the Provider Adapter harness *"preserves opaque reasoning state between requests and uses compaction for longer conversations"*—so it compacts long history rather than keeping it untrimmed. Cite `[ARC-Astra]` alongside `[Epoch-ARC3]` and replace *"keeps both"* with wording that matches the quote (preserves reasoning state and compacts longer conversations).

## Needs a qualification
1. **Line 142 omits the soundness hypothesis of `sound_listable_solver_misses`.** Saying *"A formal proof system is one. A model in a loop is one: it is a program, so a program can list what it asserts"* checks only listability (`REPred`), not that every halting claim it makes is true (`sound`). An unsound formal system or hallucinating model need not miss any non-halting program—it can instead assert falsehoods. Add a short clause such as *"provided all its halting claims are true; otherwise it has already asserted a falsehood."*
2. **Line 154 drops "consistently" when summarizing Whiteley's sentence.** Saying *"So Lucas is the one person who cannot assert it, and everyone else can"* is too strong: Lucas can utter or assert the sentence, he just cannot *consistently* (or truthfully) assert it. Add *"consistently"* (matching Whiteley's own sentence right before it).
3. **Table 2, Row 4 (line 102) and line 122 on `[Chen24]`.** Line 102 says *"needs a polynomial model dimension"* without saying polynomial in what; add *"in the input length"* (matching `"over an input of n tokens"` in the ledger). Line 122 says `[Chen24]` proves *"their limit and its removal in the same paper"*, which slightly outruns the quoted lines in `sources/ledger.md` (which quote the lower bound for composing `L` functions and `"a task that becomes exponentially easier with chain-of-thought"`, without quoting that it is the same task); either match line 102's narrower phrasing or verify and add the connecting quote to the ledger.
4. **Line 93 vs. lines 112 and 172 on `[PS26]`.** Line 93 defines the second kind of limit as proofs using nothing *"beyond the fact that a program can carry it out"*, whereas `[PS26]`—which line 172 assigns to the second kind—binds any accurate, trusted solver (person or machine) even without assuming a person is a program. Broadening line 93 slightly (*"beyond at most the fact that a program can carry it out, or that others assume it is accurate"*) keeps the two-kind taxonomy consistent.
5. **Figure 1, Row 1 (line 45) and line 57 on finite lists.** Storing an arbitrary finite list of instances requires the network to be large enough for the list, not merely changing weights inside one small fixed architecture (line 55 already treats this reading as *"any model at all"*). Add a brief clause in Row 1 or line 57 that the network may be sized to fit the finite list.
6. **Table 2, Row 1 (line 99) on `[Hahn20]`.** `[Hahn20]` mentions both periodic finite-state languages and hierarchical structure; the "What lifts it" column cites `[Merrill24]`'s linear-step result for regular (finite-state) languages, leaving hierarchical structure unmentioned in that row. Noting that polynomial steps (`[Merrill24]`, Row 3) cover hierarchical structure as well closes the gap.

## Wants more
1. **Gloss technical terms on first use for a reader without a background in CS or complexity theory.** Most of the chunk is very readable, but several terms appear without a brief plain-English explanation: *parity* (line 59: whether the number of 1s is odd or even), *universal Turing machine* (line 75: a single machine that can carry out any program), *harness* (line 85: explicitly tie it to *"the surrounding program"* in the same paragraph), *AC0* and *constant-depth logspace-uniform threshold circuits* (lines 100–101: shallow parallel circuits whose depth does not grow with input length), *high globality* (line 104: explain briefly what globality refers to), and *calibrated* (line 106: e.g., matching true/training frequencies).
2. **Line 73 (`counter_marks_squares`).** State the starting values (`k = 0` and `r = 0`) so a reader can trace the first few steps (`1, 1, 0, 0, 1...`) by hand.
3. **Table 2, Row 11 (line 109).** Add *"about halting or arithmetic"* so the row is self-contained before lines 138–140.

## Verdict
This is a strong, clear draft: the framing of the four words is sharp, every Lean theorem is audited and accurately matched in the prose, and the accounting of prediction A1's hindsight widening is commendably honest. Two localized errors keep it below passing—a logical slip in Figure 1 Row 4 that contradicts line 146 on Turing's theorem, and a source overclaim on line 85 about the ARC-AGI-3 Provider Adapter harness—alongside a few small missing qualifications and unexplained complexity terms in Table 2. Fixing those should bring the chunk comfortably past the bar.

SCORE: 84
