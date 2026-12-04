# Plan

## The question

The author asked it this way: "trying to define the solution space for LLMs with respect to math and ML. Of course there is goedels incompleteness theorem which is direcly analogous to llms, but a narrower question I have is: are there problems that humans can solve but LLMs cannot?"

Our difficulty with the narrower question is that it can be answered in one line, in either direction, and neither line teaches anything.

Here is the line that says no. Take any single question a person has answered correctly. A model whose weights store that answer returns it, so "some LLM" answers the question too. Here is the line that says yes. A model reads a bounded window of text and has nowhere else to write. A person with paper can keep counting past any bound. So there is a counting task on which the person stays right for as long as you like, and the model at some point goes wrong.

Both lines are correct. They disagree because they give "LLM" two different meanings, and the same happens with "human", "problem" and "solve". So the first job is to fix the four words, and to say how the answer moves when a word is read differently.

## The one idea

The key insight is that the answer is set by what each side is allowed to use. We call each of these an allowance. Four of them do the work: steps the solver may take before it answers, memory it can write to and read back, tools (a code interpreter, a way to look a fact up, a checker that says when an answer is right), and, for a model, the way it was trained.

Every proved limit on language models that we examined is of one of two kinds. A limit of the first kind is about a model that is denied one of these allowances, and it no longer applies once the allowance is given back. A limit of the second kind has a proof that uses nothing about what the solver is made of, beyond the fact that a program can carry it out. It holds for a person as well, unless people can do something no program can, and we found no proof that they can.

So no theorem we found hands us a problem people can solve and LLM systems cannot. We had written that down as a prediction before we searched (A1, below). What is left of the question is a matter of record: with stated budgets on both sides, which problems have people solved that no LLM system has, and what do those problems have in common?

## The four words

A **problem** is a question together with a rule that marks an answer right or wrong. We call the rule the checker. A checker is mechanical when a program applies it, as a proof checker or a test suite does. Otherwise it is a judgment, as when a referee reads a proof. A problem can be a single instance ("prove this statement") or a family, which is a rule to be followed for every input of every length ("say whether n is a perfect square, for every n").

To **solve** a problem within a budget is to produce an answer the checker accepts, with at least a stated probability, while spending no more than the budget. The budget counts attempts, steps, memory and money. "In principle" means the budget is unlimited.

For the **person** we use three readings. H1 is a person working in their head, with nothing to write on. H2 is a person with as much paper and time as needed, which is the reading Turing used when he defined computation [Turing36]. H3 is a person or a community with the budget they really had.

For the **LLM** we use three readings that mirror them. L1 is the bare model: fixed weights and a bounded window. It may generate as many tokens as it likes, but it chooses each one from the last N tokens only, by a fixed rule or with a pseudo-random generator, and it has nowhere else to write. Answering in a single pass, with no intermediate tokens at all, is a further restriction that section 2 treats. L2 is the same model run in a loop, with memory it can write to and read back, tools such as a code interpreter or a proof checker, and as many steps as needed. L3 is a real system with a real budget in dollars and hours.

Two more readings make the question empty, and we name them so they can be set aside. "Any setting of the weights" lets the model be a table of stored answers. "A person who was told the answer" does the same on the other side.

Section 1 gives the answer for each pairing of these readings. In brief: against "any setting of the weights" the answer is no for every single instance that has an answer, and for every finite list of instances. That argument stops at a family, because no finite set of weights holds an infinite table, and for a family the answer depends on the rows that follow. Between H2 and L1 the answer is yes, for a reason that has to do with paper and nothing to do with minds. The same theorem puts a person without paper (H1) below a model with memory (L2), if a person's states of mind are finitely many and each fixes the next, as Turing assumed [Turing36]. Between H2 and L2 we found no theorem that gives one problem the person solves and every such model fails. Between H3 and L3 the answer is a dated list.

## The claims

These five claims are what the write-up will defend. Each names its planned evidence and what would show it false.

| # | Claim | Planned evidence | What would show it false |
|---|---|---|---|
| 1 | Whether there is a problem people can solve and LLMs cannot is decided by what each side may use. Read loosely, the answer is a one-line no or a one-line yes. For a model run in a loop with memory and tools (L2) against a person with paper (H2), we found no theorem that gives one problem the person can solve and every such model fails. With real budgets on both sides (H3, L3), the answer is a dated list. | Figure 1, a table with one row per pairing of readings and a theorem or a checked source behind each row (section 1). | A row whose answer is wrong. For example, a bare model that reads a bounded window and chooses each token by a fixed rule, and provably emits a sequence that never repeats. Or a theorem that gives one problem a person with paper can solve and no model in a loop with memory and tools can. |
| 2 | Each proved limit on language models that we examined is of one of two kinds. Either its proof uses nothing about the solver beyond the fact that a program can carry it out, so it binds every such solver. Or it is about a model denied an allowance (steps, memory, a tool, or a different way of training), and it no longer applies once the allowance is given back. | Table 2, every limit examined, with what each restricts and what lifts it (section 2). Lean theorems for the two kinds. | A proved limit that still applies to a model given all four allowances, and whose proof does not apply to every program. |
| 3 | The theorems of Gödel and Turing give every solver whose assertions a program could list a problem of its own, built against that solver, which it gets wrong or leaves unanswered. Their proofs never use what the solver is made of, so they separate people from machines only if people can do what no program can. | Lean: `sound_listable_solver_misses`, `diagonal_wrong_or_silent`. Gödel's own statement of the two alternatives [Feferman06]. The record of the Lucas and Penrose argument [IEP-LP]. The strongest recent theorem of this kind [PS26]. | An argument from these theorems to a problem people can solve and programs cannot, which does not assume that people can do what no program can. The arguments of Lucas and Penrose were attempts at one. |
| 4 | With a mechanical checker, k attempts succeed with chance at most k times the chance of one attempt, however the attempts depend on each other. If the attempts are independent draws, or distinct candidates tried from most probable to least, about 1/p attempts are enough for a problem whose chance per attempt is p. So a budget of B attempts reaches the problems on which one attempt succeeds with chance about 1/B or more. When each step of a long task has its own check, a step that passed never has to be undone, and the tries at a step are independent with the same chance of success, the tries needed per step grow only like the logarithm of the number of steps. With a check only at the end, and steps that each go right independently with the same chance, the number of whole attempts needed grows exponentially with the number of steps. | Lean: `prob_some_attempt_le`, `prob_some_draw_bounds`, `rank_le_one_div_prob`, `prob_every_draw`, `prob_checked_chain_ge`, `prob_checked_chain_ge_of_tries`. Measurements of repeated sampling with and without a checker [Brown24]. A table of worked numbers from the notebook (section 3). | The mathematics is checked, so what can fail is the fit to real systems. For example: measurements with a mechanical checker in which the share of problems solved does not rise with the number of independent attempts, where [Brown24] found that it does. |
| 5 | Among the publicly benchmarked problems with a mechanical checker, on the record of 3 December 2026, those that people had solved and no AI system had form a short list that shrank during 2026. The gaps still measured in people's favour are at the very top of long optimisation contests, in judgment without quick feedback, in how fast a new game is learned from a few plays, and in writing a proof others can learn from. | The benchmark records in the ledger [ARC-LB] [ARC-Astra] [FP2] [FP3] [METR26] [Epoch-EBR] [IMO26] [NPR-NS] (section 4). | A current benchmark with a mechanical checker and matched budgets on which people lead the best AI system by 20 percentage points or more. |

Claim 5 is the weakest of the five. It rests on reports by benchmark groups and companies that we did not audit, it covers only problems someone has put in a benchmark, and it is a statement about one date. Tasks longer than the benchmarks reach are outside it: the longest tasks at which current systems succeed half the time are measured at about 27 hours of skilled work [METR26], and people finish projects far longer than that.

Claim 4 has a condition that matters. A check after every step helps in this way only when a step that passes is right for good. If a step can pass its check and still lead to a dead end, the solver has to search and back up, and the cost can grow exponentially again. Section 3 will keep the two cases apart.

## What is already on record

Three things were done before this plan was written, and the plan should not pretend otherwise.

The predictions were written first. `records/predictions-before-search.md` was committed on 3 December 2026 (commit `e29e476`), before the first web search and before any proof was tried. It holds one prediction about the literature (A1, the two kinds of limit), five about the public record (B1 to B5), and nine mathematical statements in words (C1 to C9). Section 4 reports every outcome. Two of the five record predictions failed, and we say so here. B2 said the best AI score on ARC-AGI-3, a benchmark of small games that a solver has to work out by playing them, would be below 50%. The leaderboard shows 81.2% with one harness and 100.0% with another [ARC-LB]. A harness is the program around the model that hands it the task and decides what it keeps between steps. B1 said some public benchmark would still show the best AI system at least 20 points below people. We did not find one. The closest we found is 18.8 points, on ARC-AGI-3 with the first of those harnesses. The writer of those predictions is a language model whose training data ends in the middle of 2026, so the two misses are partly a measure of how far the record moved in half a year.

A1 held by its own test: we found no theorem that covers a model in a loop with memory and tools, is not true of every program, and rests on a stated property of people. But its wording of the first kind of limit was too narrow. It said such a limit stops holding "for the same model run in a loop with scratch memory". Two of the limits we then found are lifted by something else: one by training that shows intermediate steps [Abbe24], one by a lookup or by further training that gives up some calibration [Kalai24]. So the list of allowances above has four entries where A1 had two. That widening was made after seeing the sources, and section 2 will mark it as such.

The mathematics was proved next. All nine statements were proved in Lean 4 with Mathlib, in `lean/SolutionSpace/`, and the build passes with the axiom audit in `lean/Audit.lean`. None had to be weakened. Two details were settled in the proving. Independent attempts are modelled as a product measure. C8 is proved for a finite set of candidate answers, as a count of the candidates the model rates at least as probable as the answer. Three theorems were added that the predictions did not list: a bound on k attempts that needs no independence (`prob_some_attempt_le`), the diagonal step with nothing assumed about the solver (`diagonal_wrong_or_silent`), and, after the first review of this plan, a count of how many tries per step are enough (`prob_checked_chain_ge_of_tries`). The decision log will carry these.

The sources were opened third. `sources/ledger.md` lists each source with its link and the exact words relied on. A script, `loop/check_quotes.py`, checks that each quoted passage appears word for word in the saved text of its source. At the time of writing it finds all 123. No person has checked them.

## Which chunk holds which part

The author's claim-first structure has twelve parts in a fixed order. Sections 1 to 4 are the argument and together make up part 4, the finding, with its methods. They are reviewed first because every other part quotes them.

The first version of this plan gave each section its own chunk. This one groups them into three, because the number of reviews the loop can pay for is limited to about ten. Sections 1 and 2 are one argument about what is possible in principle. Sections 3 and 4 are one argument about what is reachable with a budget.

| Chunk | Holds | Claim-first part |
|---|---|---|
| `01-principle` | Section 1: the four words, the readings, and Figure 1, the answer under each reading, with the lookup answer and the finite-memory answer and their Lean theorems. Section 2: Table 2, the limits examined and the two kinds; single-pass bounds and what lifts them; Gödel, Turing, and why the argument from them does not separate people from machines. | 4 (the finding) and its methods; claims 1, 2 and 3 |
| `02-practice` | Section 3: what a checker and a budget can reach, with the worked numbers. Section 4: the record on 3 December 2026, and the outcome of every prediction made in advance. | 4 and 5; claims 4 and 5 |
| `03-tests-and-frame` | Attempts to break the claims, where they fail, and what they explain and retire. Then three title options, the four-sentence abstract, the claims ledger with its status column, the decision log, the standing prediction, accountability, and reproduction. | 6, 7 and 8; then 1, 2, 3, 9, 10, 11 and 12 |
| `paper.md` | The twelve parts in order, assembled from the chunks and edited for flow. | all |

The order is the order of the table. Each chunk goes to the reviewer on its own. The frame is written last because the abstract and the ledger's status column can only be filled in once the sections have passed.

## Math

Each mathematical claim in the prose will name its Lean theorem. Four files hold them.

- `Lookup.lean`: if a model may be any function from problems to answers, "some model solves this problem" says only that the problem has an answer (`some_model_solves_iff`). One function is right on every problem that has an answer (`lookup_table_solves_all`). That function is arbitrary. For an infinite family no finite set of weights need compute it, so the write-up uses it only for single instances and finite lists, where a network can store the table [Kajitsuka24].
- `FiniteMemory.lean`: a deterministic process with K configurations repeats within K steps (`finite_configurations_repeat`), so a model that chooses each token from its last N tokens by a fixed rule, out of a vocabulary of V, falls into a cycle within V^N steps (`window_model_repeats`). A pseudo-random generator is covered by counting its state as part of the configuration. True randomness is not covered. The sequence that marks the perfect squares never repeats (`squares_not_eventuallyPeriodic`), so no such process emits it (`finite_state_cannot_mark_squares`). A fixed rule on two counters that may grow does emit it (`counter_marks_squares`). A reader that sees only the last N bits gets some parity wrong, and a reader that carries one bit forward gets every parity right (`window_misses_parity`, `one_bit_reader_computes_parity`).
- `Ceiling.lean`: a solver whose claims "this program never halts" are all true and can be listed by a program misses a true one (`sound_listable_solver_misses`). This rests on Mathlib's proof that the halting problem is undecidable, which we use and did not write. The diagonal step is proved with nothing assumed about the solver (`diagonal_wrong_or_silent`, `sound_solver_silent`).
- `Budget.lean`: the theorems named under claim 4.

Gödel's incompleteness theorems, Rice's theorem and the published bounds on transformers are cited and not re-proved. The write-up will say so each time.

## Numbers and figures

Figure 1 is the answer under each reading, drawn as a table so that each row can carry its anchor. Figure 2 plots the best ARC-AGI-3 score against date for each of the two harnesses, from the leaderboard rows saved in `analysis/data/arc-agi-3-leaderboard.csv`. One table gives worked numbers for claim 4, such as how many tries a hundred-step task needs with and without a check at every step. All of them come from one notebook, `analysis/figures.ipynb`, saved with its outputs.

## What could sink it

Claims 1 and 2 rest on a search, and a search can miss. The write-up will list every limit we examined, so a reader can see what is absent.

The row for H2 against L2 says we found no theorem that separates the two. It does not say the two are equal. Equality would need the assumption that a person's reasoning can be carried out by a program, which we cannot prove and do not claim.

The checker does a lot of work in claims 4 and 5. Much of mathematics and machine learning has no mechanical checker: choosing a problem, framing a definition, judging whether a result matters. For those, "solve" has no agreed meaning yet, so the question as asked has no answer there. This is narrower than the author may have hoped, and the write-up will say it plainly.

The record in claim 5 leans on a few groups that run benchmarks and on company announcements about models that are not public. We quote them and mark which is which.

The researcher is itself an LLM system of the kind the question is about, and one row of the leaderboard we cite belongs to its own model family. Every claim is tied to a Lean theorem or a quoted source so that a reader does not have to take the researcher's word.
