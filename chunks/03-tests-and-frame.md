# Tests and frame: the parts before and after the finding

This chunk holds every part of the write-up except the finding and its predictions, which are in `01-principle` and `02-practice`. The parts are in the order the write-up will use, and the place of the finding is marked.

## Title

The structure asks for the headline claim as one sentence, and for three options.

1. **Whether people can solve a problem that language models cannot is decided by what each side may use, and we found no theorem that gives one once the model has memory, tools and time.**
2. Every proved limit on language models that we examined either stops applying when the model gets back what it was denied, or binds people as well unless people can do what no program can.
3. With a checker and a budget, the problems people have solved and AI systems have not are a short and dated list, and no theorem we found makes it permanent.

The assembled write-up uses the first. `[AUTHOR NEEDED: the author's choice among the three, or a title of the author's own. The choice changes no claim.]`

## Byline

*Written by an AI model and reviewed by a second AI model, on a question set by the author. The part on accountability says who did what. No check by a person is on record for any result in it.*

## Abstract

Whether there is a problem that people can solve and language models cannot is decided by what each side may use: of the twelve proved limits we examined, eight no longer apply once a model is given steps, memory, a tool or a different way of training, and the other four bind people as well unless people can do what no program can (for one of the four that is our reading of its proof), so none gives one problem that a person with paper solves and every model run in a loop with memory and tools fails. Our predictions were committed before any search or proof: the one about the literature held by its own test though its wording was too narrow, all nine mathematical statements were proved in Lean as stated, and of five about the public record three held and two failed, both because we expected people to be further ahead than they were (we forecast a best ARC-AGI-3 score under 50%, and the leaderboard showed 81.2% with one harness and 100.0% with another). The strongest candidate for a counterexample was a 2026 theorem that an accurate and trusted AI system leaves "task instances which are easily and provably solvable by a human but not by the system", and on our reading of its proof it gives each such system an instance of its own, which any other solver that trusts the system could settle, a program as well as a person; the reviewing model filed 6 points as wrong in its 6 rounds on the plan and the four sections, all since fixed, and no check by a person is on record for any claim. With a checker that a program can run, what either side reaches is set by its chance per attempt and its budget of attempts, and the claims stop where there is no such checker, which covers choosing a problem and judging a result; they also rest on a search that can miss and on one day's reading of reports we did not audit, in which people were still ahead at the very top of long optimisation contests, in judgment without quick feedback, in learning a new game from a few plays, and in writing proofs that other people can learn from.

## The claims

In claim 4, p is the chance that one attempt is accepted by the checker, q is the chance that one step of a task is done right, and n is the number of steps.

| | Claim | Evidence | What would show it false | Status |
|---|---|---|---|---|
| 1 | Whether there is a problem people can solve and LLMs cannot is decided by what each side may use. Read loosely, the answer is a one-line no or a one-line yes. For a model run in a loop with memory and tools against a person with paper, we found no theorem that gives one problem the person can solve and every such model fails. With real budgets on both sides, the answer is a dated list | Figure 1. Lean: `some_model_solves_iff`, `window_model_repeats`, `finite_state_cannot_mark_squares`, `counter_marks_squares`, `window_misses_parity` | A row of Figure 1 whose answer is wrong. For example, a bare model that reads a bounded window and chooses each token by a fixed rule, and provably emits a sequence that never repeats. Or a theorem that gives one problem a person with paper can solve and no model in a loop with memory and tools can | Supported. The first two rows are proved in Lean. The fourth rests on a search of the literature, and a search can miss |
| 2 | Each proved limit on language models that we examined is of one of two kinds. Either its proof uses nothing about what the solver is made of. It needs only that a program can carry the solver out, or in one case that others assume the solver is accurate, so it binds a person in the same position too unless people can do what no program can. Or it is about a model denied an allowance (steps, memory, a tool, or a different way of training), and it no longer applies once the allowance is given back | Table 2, twelve limits, with what each restricts and what lifts it | A proved limit that still applies to a model given all four allowances, and whose proof does not go through for every program or for a person put in the model's place | Supported for the twelve limits examined. The list of four allowances was drawn up after reading the sources, and the prediction made in advance named only two. That the one limit about accuracy binds a person too is our reading of its proof |
| 3 | The theorems of Gödel and Turing give every solver whose assertions a program could list a problem of its own, built against that solver, which it gets wrong or leaves unanswered. Their proofs never use what the solver is made of, so they separate people from machines only if people can do what no program can | Lean: `sound_listable_solver_misses`, `diagonal_wrong_or_silent`, `sound_solver_silent`. [Feferman06], [IEP-LP], [PS26] | An argument from these theorems to a problem people can solve and programs cannot, which does not assume that people can do what no program can | Supported. The diagonal step is proved in Lean. Gödel's construction is cited and not re-proved. The reading of [PS26] as holding for a person in the system's place is ours |
| 4 | With a mechanical checker, k attempts succeed with chance at most k × p, however the attempts depend on each other. If they are independent draws, about 1/p attempts are enough. If they are distinct candidates tried from most probable to least, a right answer of probability π is reached within 1/π tries. So a budget of B attempts reaches the problems on which one attempt succeeds with chance about 1/B or more. When each step of a long task has its own check, a passed step never has to be undone, and the tries at a step are independent with the same chance q, a number of tries per step that grows like the logarithm of n is enough. With a check only at the end and independent steps, the attempts needed grow like 1/qⁿ | Lean: `prob_some_attempt_le`, `prob_some_draw_bounds`, `rank_le_one_div_prob`, `prob_every_draw`, `prob_checked_chain_ge`, `prob_checked_chain_ge_of_tries`. Tables 3 and 4. [Brown24], [Nexus26], [FP3], [OpenAI-NS] | The mathematics is checked, so what can fail is the fit to real systems: measurements with a mechanical checker in which the share of problems solved does not rise with the number of independent attempts | Supported as arithmetic. Its fit to real systems rests on three published reports and one company's announcement. We ran no experiment of our own |
| 5 | Among the publicly benchmarked problems with a mechanical checker, on the record of 3 December 2026, those that people had solved and no AI system had form a short list that shrank during 2026. The gaps still measured in people's favour are at the very top of long optimisation contests, in judgment without quick feedback, in how much is learned from a few plays of a new game, and in writing a proof others can learn from | Table 5 and Figure 2 | A current benchmark with a mechanical checker and matched budgets on which people lead the best AI system by 20 percentage points or more | Partial. It is one day's reading of reports we did not audit, and in one of the four gaps the budgets were close and the person was still far ahead |

## The finding

*Sections 1 to 4, from `01-principle` and `02-practice`, go here. The predictions made in advance, from the end of `02-practice`, follow the methods.*

## Methods

**The search.** We began from the limit theorems listed in an earlier literature review of the author's, which is private, and added what searches on 3 December 2026 turned up. A limit entered Table 2 if it is stated as a theorem or an argued bound, has been offered as a limit on what language models, transformers, AI systems or programs in general can do, and we could open the paper. For each one we read the statement and its hypotheses and asked two things. What object is the theorem about? And is there a published result in which the same kind of model, given something more, does what the theorem says it cannot? Table 2 lists every limit we examined. We did not read Lucas's or Penrose's own texts, and their argument and the objections to it are cited through an encyclopedia article [IEP-LP]. Gödel's 1951 lecture is quoted through Feferman's paper [Feferman06].

**The sources.** Every source was opened on 3 December 2026 and saved as text. `sources/ledger.md` gives each one's link and the exact words relied on. A script, `loop/check_quotes.py`, looks for every quoted passage of 25 characters or more in the saved texts. On its last run it found all 160. The ledger lists 42 sources, and the write-up cites 41 of them. The saved texts are not in the repository, because most are under copyright.

**The mathematics.** Every mathematical claim names a theorem in the Lean 4 project in `lean/`, built with Mathlib. The file `lean/Audit.lean` makes the build fail if a theorem rests on an unfinished proof or on an axiom beyond Lean's three standard ones. Mathlib's proof that the halting problem is undecidable is used and was not written by us. Gödel's theorems, and the published bounds on transformers, are cited and not re-proved.

**The record.** The benchmark pages were read on 3 December 2026. The leaderboard rows behind Figure 2 were taken from a saved copy of the page by `analysis/parse_arc_leaderboard.py`. Every number that is computed, and not quoted, comes from `analysis/figures.ipynb`.

**The review.** A second model, from a different developer, read each unit together with the Lean build log and the files the unit relies on. It sorted its points into wrong, needs a qualification, and wants more, and gave a score out of 100. A unit passed at 90. Every review is in `reviews/` as the reviewer wrote it, and what we changed after a failed round is in `responses/`.

## Attempts to break it

### Who tested what

The writing model ran the search for a counterexample, wrote the proofs, and checked the quotations and the numbers with scripts. The reviewing model read every unit. No check of any claim by a person is on record, the author's included, and nobody outside the project has tested one. The table gives the reviews of the units that passed before this part was written.

| Unit | Rounds | Scores | Points the reviewer filed as wrong |
|---|---|---|---|
| The plan | 2 | 82, 94 | 3, all in round 1 |
| Sections 1 and 2 | 2 | 84, 95 | 2, both in round 1 |
| Sections 3 and 4 | 2 | 86, 96 | 1, in round 1 |

### What the attempts bear on

**That the answer is an artefact of loose definitions.** This is true of both one-line answers, and section 1 proves each and sets it aside. The reviewer broke our first statement of one of them. The plan said that "any setting of the weights" gives a no for every problem that has an answer. That fails for a family, and the project's own theorem `window_misses_parity` shows it. The claim now stops at single instances and finite lists.

**That some theorem does separate people from models, and we misread it.** The test was the search itself, with a miss defined in advance. The closest candidate was [PS26], which speaks of "task instances which are easily and provably solvable by a human but not by the system". We read the proof and found that the instance is built from one system's own code, and that what the people have and the system lacks is the assumption that the system is accurate. This attempt did break something. Two limits, [Abbe24] and [Kalai24], are not lifted by a loop with memory, which is what our prediction had said lifts a limit about a restricted setup (kind (b) in the predictions file). The prediction's test survived and its wording did not.

**That the theorems of Gödel and Turing single out machines.** `diagonal_wrong_or_silent` is proved with nothing assumed about the solver, so the step works against a person as it does against a program. What this does not rule out is Gödel's first alternative, that people can do what no program can. We found no proof of it and none against it.

**That the arithmetic of attempts is a toy.** We compared it with the four reports cited in section 3, and they point the same way. The reviewer broke our first statement here as well. The plan said a check after every step makes a long task cost in proportion to its length. The reviewer pointed out that with a cap on tries per step, holding the chance of finishing fixed takes tries that grow like the logarithm of the length. We proved that this many are enough (`prob_checked_chain_ge_of_tries`) and restated the claim. In section 3 the reviewer corrected a second statement, that samples from the same weights are correlated. Fresh samples on one problem are independent, and what does fail is the use of the formula for one problem on a benchmark that pools many (`pooled_coverage_le`).

**That the record was read selectively.** Our own prediction B1 was that a wide gap in people's favour exists, so we were looking for one. Table 5 holds every test we found on which people are ahead, including the widest gap and the one comparison that could have rescued B1. The part on predictions gives the reasons we do not count that comparison.

**That the two harnesses differ in something other than memory.** They do, and we cannot separate the parts. The comparison shows that the surrounding program moved the score by up to 48 points for the same weights. It does not show which feature of the program did it.

## Where it fails

**Where no program can check an answer.** The word "solve" in this write-up needs a checker. Choosing a problem, framing a definition and judging whether a result matters have none, and for those the question as the author asked it gets no answer here. Section 3's arithmetic does not apply to them: without a verifier, picking among samples was found to "plateau beyond several hundred samples" [Brown24]. On the record, tasks of this kind are where people are still measured ahead [METR26]. This is narrower than the author may have hoped. Math and ML, as people practise them, are in large part these tasks.

**Where the budgets were close and the person still won.** We read the gap at the top of the optimisation contests as possibly one of budget. A model had 48 hours, a dedicated participant an estimated 90 to 180, and each contest had 97 to 413 people searching at once. That reading does not cover the NanoGPT task, where the best agent run reached a 15.7% speedup in 48 hours and one person, with AI help for coding, reached 41% in about 60 [METR26]. The two speedups are measured from different starting records and METR calls the comparison rough, but a reading by budget does not explain a gap of that size. Section 3 allows the person a higher chance per attempt, and it says nothing about what sets that chance.

**Where a passed step can still be a dead end.** The gain from checking every step needs each passed step to be right for good. In open-ended proof search a lemma can be correct and lead nowhere, and then the cost is that of a search. We have no theorem for that case.

**Where the chance per attempt is zero, or too small to measure.** If a model never produces the idea a problem needs, no budget reaches it. We cannot tell that case from a chance of one in 10²⁰ without spending about that many attempts. So the frame can say that a problem was not reached at a stated budget, and cannot say that a problem is out of reach.

**Where the solver has true randomness, or the problem is a family.** The theorem that a bare model must repeat itself is proved for a fixed rule and for a pseudo-random generator, and we do not claim it for true randomness. The one-line no is proved for single instances and finite lists, and it fails for a family.

**Where the search stopped.** Twelve limits were examined. We did not examine arguments from physics, limits on what training can learn beyond [Abbe24], or models of computation with real numbers of unlimited precision. A theorem in any of those could break claim 2.

**Where the record stops.** It is one day's reading, of benchmarks only, reported by the groups that ran them or by companies about their own systems. "People" is the general public in one row and the best of several hundred contestants in another. The longest tasks in it are the three-month contests, where a dedicated participant spends an estimated 90 to 180 hours. Projects that take a person years are not in it.

**Where the researcher's judgment was wrong.** Two of five predictions about the record failed, both in the same direction. The same researcher chose which sources to read and which gaps to call small.

## What this explains and retires

### What it explains

**Why proofs that transformers cannot do simple things sit beside agents that do them.** A reader of [Hahn20], [Merrill23] and [Chen24] learns that transformers cannot recognise simple languages or compose functions. A reader of [Schuurmans23] and [Qiao26] learns that systems built on them can simulate any Turing machine. Both are right, because they are about different objects. The first group is about one pass through the model. Steps are one thing that changes the picture: [Chen24] proves a limit for one pass and an advantage for writing intermediate steps in the same paper, and [Merrill24] measures how much such steps add. Memory outside the window is another: [Qiao26] proves in one paper that a fixed transformer cannot memorise certain Turing machines and that an agent built on one can.

**Why the same weights score 70.3% and 100.0% on one benchmark.** If the solver is the weights, that is a puzzle. If the solver is the weights together with what the surrounding program lets them keep, it is what section 1 leads one to expect [ARC-LB].

**Why sampling many answers pays in some fields and stalls in others.** With a mechanical checker, more samples mean more problems solved "over four orders of magnitude". Without one, the gain stops after a few hundred [Brown24]. Section 3 gives the reason. A checker turns a small chance per attempt into a large one, and the ways of picking a sample that were tried without one, majority voting and reward models, do not.

**Why a model can fail a long task in one go and finish it in a loop.** One attempt at n steps succeeds with chance qⁿ. With a check at every step the exponent goes, and a few tries per step are enough (`prob_checked_chain_ge_of_tries`).

**What the dispute over the Tower of Hanoi was about.** Shojaee and co-authors reported that models which reason before answering "face a complete accuracy collapse beyond certain complexities" [Shojaee25]. A short comment replied that the "Tower of Hanoi experiments risk exceeding model output token limits", and that asking for a program in place of the full list of moves gave "high accuracy on Tower of Hanoi instances previously reported as complete failures", in what its author calls preliminary experiments [Lawsen25]. If the comment is right, the collapse was a limit on how much a model may write in one response, and it lifts when the model may answer with a program. We reran neither experiment.

### What it retires, as an argument that people can do what machines cannot

**Gödel's theorem.** The theorem gives each solver a problem of its own. Lucas and Penrose read it as giving people an edge, and the objection that people cannot vouch for their own consistency is old [IEP-LP]. We add only a Lean statement of the diagonal step, in which the solver has no properties at all.

**"Transformers cannot do X."** The bounds in the first four rows of Table 2 are about a model that answers in one pass. Used as a claim about an AI system that may take steps and keep notes, they do not apply.

**"Hallucination is inevitable."** [Xu24] proves it for every computable solver that must answer, so it sets no machine apart from a person who must answer, unless people can do what no program can. [Kalai24] proves a rate for models that meet a calibration condition, and its authors write that the result "should not be taken to mean that hallucination is inevitable".

**A complexity bound on one response.** [Sikka25] counts the operations in a response and concludes that agents cannot carry out tasks beyond that count. The count is per response. The authors note that "multiple LLMs working together can obviously achieve higher abilities", and a loop of responses with memory is such a system.

**A score gap with no budget beside it.** A comparison of people and AI systems that leaves out what each side was given, or which harness was used, cannot be read as a gap in ability. ARC-AGI-3 showed 37 points of such a gap in September that belonged to the harness.

### What it leaves standing

Gödel's first alternative is untouched. People may be able to do what no program can, and nothing here bears on it.

The claim that a person has to answer for what an autonomous system does is a claim about authority. Li and co-authors make it, and describe their subject as "the point at which reference information and human-authorized standards enter an autonomous system" [Li26]. Our claims are about what a system can compute and reach, and they neither support nor weaken that one.

The measured gaps in judgment and in learning from a few tries are real on this record, and the write-up explains neither.

## Decision log

Every row comes from a dated record in the repository: a commit, a review, a response or a milestone. All of it happened on 3 December 2026, and the rows are in the order it happened.

| What was decided or found | Record |
|---|---|
| The author set the question, the two roles, a pass mark of 90, a pause after five failed revisions, Lean for any mathematics, and that results be easy for a person to follow | `README.md` |
| Predictions were written before any search or proof: one about the literature, five about the public record, nine mathematical statements | commit `e29e476`; `records/predictions-before-search.md` |
| All nine statements were proved as stated. Two theorems were added that the predictions did not list | commit `b356b27`; `lean/SolutionSpace/` |
| Two record predictions failed on reading the sources. The best ARC-AGI-3 score was 81.2% or 100.0% where we had forecast under 50%, and no benchmark we found showed a gap of 20 points | `sources/ledger.md`, [ARC-LB]; `chunks/00-plan.md` |
| The reviewer found three errors in the first plan. It overstated what a check at every step saves. It gave the lookup answer for every problem, families included. And its claim 2 named only a loop with memory as what lifts a limit, though [Abbe24] and [Kalai24], already in the ledger, are lifted by other means. In answer a theorem was added, the claims were restated, and the list of allowances grew from two to four | `reviews/00-plan-round1.md`; `responses/00-plan-round1.md`; commit `c374e2d` |
| While answering that review, the writer saw that "no theorem gives such a problem" blurred two things: one problem that every model fails, and a separate problem for each model. Claims 1 and 3 were reworded | `responses/00-plan-round1.md` |
| The sections were grouped into three units where the first plan had six, because the reviewer's budget covers about ten reviews | `responses/00-plan-round1.md` |
| The plan passed in its second round with a score of 94 | `reviews/00-plan-round2.md`; commit `e0862b0`; `milestones.json`, entry 1 |
| The first review of sections 1 and 2 scored 84. One row of Figure 1 said that every limit on programs gives each solver a problem of its own, which is false of halting, and one sentence on the two harnesses said more than its source. Both were fixed, and the second kind of limit was widened to cover [PS26] | `reviews/01-principle-round1.md`; `responses/01-principle-round1.md` |
| Sections 1 and 2 passed in their second round with a score of 95 | `reviews/01-principle-round2.md`; commit `f7bc7bb`; `milestones.json`, entry 2 |
| Before sections 3 and 4 went to review, the writer checked each statement against the sources and cut three back. The long-task prediction held on point estimates only, the two NanoGPT speedups start from different records, and trying candidates in order is not always as good as sampling | `responses/02-practice-round1.md` |
| The first review of sections 3 and 4 scored 86. It corrected a statement that samples from the same weights are correlated. A theorem on benchmarks that pool problems was added, and Figure 2 was redrawn | `reviews/02-practice-round1.md`; `responses/02-practice-round1.md` |
| Sections 3 and 4 passed in their second round with a score of 96 | `reviews/02-practice-round2.md`; commit `7a69bcf`; `milestones.json`, entry 3 |

What was tried first was a plan with one section to a unit and a claim that a check at every step makes cost proportional to length. What changed the writer's mind most was the leaderboard, more than any review. The predictions had the best AI score on ARC-AGI-3 under 50%, and the page showed one model at 70.3% and 100.0% depending on the program around it. Before that page the allowances were an argument about theorems. After it they were also a measured difference of up to 48 points for the same weights (`analysis/figures.ipynb`, section 5).

## Standing prediction

These are drafts. A standing prediction commits its author, and the author has not committed to these. `[AUTHOR NEEDED: the author's commitment to the three predictions below, or changes to them. Until then they are the writing model's drafts.]`

**Draft 1, on claims 2 and 3. No separating theorem.** By 31 December 2028 nobody will have published a theorem that covers a language model run in a loop with unbounded memory and tools, is not true of every program, and rests on a mathematically stated property of people. This is the test that prediction A1 set for itself. What would count against it: one such theorem. The writing model's own forecast that none appears by then is 0.95.

**Draft 2, on claims 4 and 5. Two gaps that are checked by program will close.** On 3 December 2027 the best ARC-AGI-3 score with the Standard harness will be at least 95%, up from 81.2%, and the top model on ClockBench will be at or above 90.7%, the average human's score today, up from 87.8%. What would count against it: either number below its mark on that day, on the benchmark's own page. The writing model's forecast that both hold is 0.65.

**Draft 3, on claim 4. With matched time, the top of a contest goes too.** If by 31 December 2027 anyone reruns a comparison like METR's on optimisation contests with the models given as many hours as a dedicated participant spends, then in the median contest at most one person will beat the best model, where METR found about four. What would count against it: such a comparison in which two or more people still do. If nobody runs one, the prediction is void. The writing model's forecast, given that one is run, is 0.6.

Counterexamples to any of the three can be posted as issues on the public repository that holds this write-up, https://github.com/alutterb/llm-solution-space. The writing model's forecasts are the least reliable part of this section. Two of its five forecasts about this record were wrong, both by underrating the AI side.

## Accountability

**The author** set the question, the rules of the loop and the pass mark (`README.md`). The author's instructions to the writing model also named the reviewing model and asked for a public record of progress and for this structure. Those instructions are not in the repository. The record does not show the author checking any theorem, number or quotation. `[AUTHOR NEEDED: what the author has read of this write-up, and whether the author vouches for any result in it and for what use. Until then no person answers for any result here.]` The title is the first of three options offered in `chunks/03-tests-and-frame.md`. `[AUTHOR NEEDED: the author's choice among the three titles, or a title of the author's own. The choice changes no claim.]`

**The writing model** (Claude Fable 5.2, at the effort setting called max) ran the searches, chose the sources, and wrote every section, theorem, proof, script and ledger entry. It also decided how the sections were grouped for review. It is a language model, so it is a party to the question it was asked. Two of the best AI scores in Table 5 belong to its own model family: ARC-AGI-3 with the Standard harness, and ClockBench.

**The reviewing model** (Gemini 4 Neon, at the effort setting called xhigh, from a different developer) reviewed every unit and scored it. It can read files and run the Lean build, and it cannot change anything (`loop/reviewer-opencode.json`). Its instructions are in `loop/reviewer-prompt.md`. We have not measured how often it misses a mistake.

**An orchestrating agent** passed the author's directions to the writing model. It wrote no part of the research.

The models are tools here. Neither can answer for a result, so neither is an author. The writing model worked under the rules of a published skill for scientific writing: no invented evidence, every claim tied to a checked source, misses kept [Kassis26].

| Kind of statement | Checked by | What the check does not cover |
|---|---|---|
| Mathematics | Lean, with an audit that fails on an unfinished proof or an added axiom (`lean/Audit.lean`) | Whether a theorem is the statement that was wanted, and whether the prose says no more than the theorem |
| Quotations in the ledger | A script that looks for each quoted passage of 25 characters or more in the saved copies of the sources (`loop/check_quotes.py`) | Shorter quotations, whether a passage is in the source it is credited to and not another, whether the write-up quotes the ledger faithfully, and whether the source is right |
| Numbers and Figure 2 | A notebook that recomputes them (`analysis/figures.ipynb`) | Whether the leaderboard rows were read correctly from the page, and whether the benchmark's own numbers are right |
| The match between prose and theorem, source or number, and the reasoning | The reviewing model | Not known, since we have not measured its miss rate |
| Whether the search found every relevant theorem | Nobody | Everything. This is the weakest check in the project |
| The choice of question | The author | Nothing in the loop checks it |

## Reproduction

All of it runs on a laptop. The times below are from one with a 20-thread processor and 62 GB of memory. Nothing uses a graphics card. The mathematics needs `elan`, which fetches the version of Lean named in `lean/lean-toolchain`. The notebook needs `uv`. Saving a source that is a PDF needs `pdftotext`.

| What | Command, from the repository root | Time | What it regenerates |
|---|---|---|---|
| The mathematics | `cd lean && lake exe cache get && lake build` | 25 seconds for `lake build`. Before it, `lake exe cache get` downloads Mathlib's prebuilt files, about 7 GB, which we did not time | The build log, with the line that says how many declarations were checked and on which axioms they depend |
| The numbers, Tables 3 and 4, and Figure 2 | `cd analysis && uv run --with-requirements requirements.txt jupyter nbconvert --to notebook --execute --inplace figures.ipynb` | 5 seconds, once the Python packages are installed | `analysis/figures.ipynb` and `analysis/figures/arc-agi-3.png` |
| The leaderboard rows | Save https://arcprize.org/leaderboard as a file, then `python3 -I analysis/parse_arc_leaderboard.py <saved page> > analysis/data/arc-agi-3-leaderboard.csv` | Under a second | The rows behind Figure 2. The page changes, so a later copy gives later rows |
| The quotations | `python3 loop/save_source.py <key> <link> <folder>` for each source in the ledger, then `python3 loop/check_quotes.py sources/ledger.md <folder>` | 2 seconds for the check | The list of quoted passages not found. The saved copies are not in the repository |
| The write-up | `python3 loop/assemble.py \| python3 loop/paper_edits.py > paper.md` | Under a second | `paper.md`, from the units in `chunks/` and the list of edits in `loop/paper_edits.py` |
| One review round | `loop/review.sh chunks/<unit>.md <round> [context files]` | 3 to 6 minutes | A new review file. It needs OpenCode and a paid key, and a second run will not give the same words or the same score |

The loop is not a deterministic program. Run again from the same question, it would give a different write-up. What can be reproduced exactly are the proofs, the numbers and the figure.
