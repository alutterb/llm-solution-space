# Response to the first review of the plan

The first review scored the plan 82. It found three errors and asked for four qualifications. All seven were accepted and nothing was declined.

## Errors

1. **Claim 4 said a check after every step makes a long task cost in proportion to its length.** The theorem cited does not give that. With a cap of m tries per step, holding the chance of success fixed needs m to grow like the logarithm of the number of steps. The claim now says so, and a new Lean theorem, `prob_checked_chain_ge_of_tries`, proves the count: if m times q is at least log(n / ε), all n steps succeed with chance at least 1 − ε. The falsifier in the same row was also wrong, because independence does not rule out a chance per step that falls as the task grows. It was replaced by one about the fit to measurements. The condition that a passed step never has to be undone is now stated under the table.

2. **"Any setting of the weights" was said to give a no for every problem that has an answer.** That holds for a single instance or a finite list. It fails for a family, as the project's own theorem `window_misses_parity` shows. The plan now says the lookup argument stops at a family, in the summary of the readings and in the note on `Lookup.lean`.

3. **Claim 2 and its falsifier did not match, and two limits in the ledger did not fit the claim.** Claim 2 named only a loop with memory as what lifts a limit. [Abbe24] is lifted by a different way of training, and [Kalai24] by a lookup or by further training, as their authors say. The claim now lists four allowances (steps, memory, a tool, a different way of training). Its falsifier is a limit that survives all four and does not bind every program. The plan says that this list was widened after reading the sources, and that the wording of prediction A1 was too narrow.

## Qualifications

1. The finite-memory claims now say "by a fixed rule". The plan says a pseudo-random generator is covered and true randomness is not.
2. Claim 5 now covers "publicly benchmarked problems with a mechanical checker", and the plan says that tasks longer than the benchmarks reach are outside it. The ledger now has the AI side of the game-learning comparison from [METR26].
3. Claim 4 now says that reaching a problem within about 1/p attempts needs independent draws or distinct candidates tried in order, and that the upper bound needs neither.
4. `analysis/` is in the repository, with the leaderboard rows, the notebook and the figure.

## Optional points

Both were taken up in the draft of sections 1 and 2: the conditions under which a loop with memory makes a model universal, and the link between the two branches of the diagonal theorem and the author's remark about Gödel.

## Changes the reviewer did not ask for

- Claims 1 and 3 now say that the theorems of Gödel and Turing give each solver a problem of its own, built against that solver. What we did not find is one problem that a person solves and every model in a loop fails. The first wording, "no theorem that gives such a problem", blurred the two.
- The sections are grouped into three chunks where the first plan had six, because the reviewer's budget covers about ten reviews.
- H1 no longer says "in one sitting", which contradicted a task that runs without end.
- The ledger grew from 98 checked passages to 123. Most of the new ones are the exact words for what lifts each limit.
