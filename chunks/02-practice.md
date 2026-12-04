# In practice: what a budget reaches, and the record on 3 December 2026

This chunk holds sections 3 and 4 of the write-up. Section 3 works out what a solver with a checker and a budget can reach. Section 4 reads the public record on one day and reports how the predictions made in advance came out.

## 3. What a checker and a budget can reach

Section 2 ended on the words "in principle". A model in a loop can carry out any program, and so can a person with paper. Our difficulty is that this says nothing about which problems either of them will solve this year. The program that solves a hard problem has to be found first. A model finds it by producing candidates, and most candidates are wrong.

The key insight is that a mechanical checker changes what a solver has to be good at. Without a checker, the solver has to be right. With one, it has to be right once, because the checker picks the right attempt out of the wrong ones. A small chance per attempt then becomes a large chance overall, at a price in attempts, and the price can be worked out.

### Attempts

Write p for the chance that a single attempt is accepted by the checker.

Start with what a budget cannot do. If no attempt succeeds with chance more than p, then k attempts succeed with chance at most k × p, whatever the attempts have to do with each other (`prob_some_attempt_le`). A thousand attempts at a problem whose p is one in a million succeed at most one time in a thousand.

Now what a budget can do. If the attempts are independent draws, the chance that at least one of k succeeds is exactly 1 − (1 − p)^k (`prob_some_draw`), and that is at least 1 − exp(−k × p) (`prob_some_draw_bounds`). With 1/p attempts the chance is at least 63%. With three times as many it is at least 95%.

**Table 3. What k independent attempts reach** (`analysis/figures.ipynb`, section 2)

| Chance per attempt, p | Attempts, k | k × p | Chance that at least one succeeds |
|---|---|---|---|
| 1 in 100 | 10 | 0.1 | 0.096 |
| 1 in 100 | 100 | 1 | 0.634 |
| 1 in 100 | 300 | 3 | 0.951 |
| 1 in 10,000 | 1,000 | 0.1 | 0.095 |
| 1 in 10,000 | 10,000 | 1 | 0.632 |
| 1 in 10,000 | 30,000 | 3 | 0.950 |
| 1 in 1,000,000 | 100,000 | 0.1 | 0.095 |
| 1 in 1,000,000 | 1,000,000 | 1 | 0.632 |
| 1 in 1,000,000 | 3,000,000 | 3 | 0.950 |

The chance in the last column is never more than k × p (the notebook prints that bound capped at 1), and what it comes to depends almost entirely on that product: a tenth of 1/p attempts gives about one chance in ten, 1/p attempts give 63%, and three times that give 95%.

So a budget of B attempts reaches the problems whose chance per attempt is about 1/B or more, and does not reach those far below it.

It helps to count in bits. An event of chance p is as unlikely as log2(1/p) fair coins all landing heads: 6.6 coins for one in a hundred, 19.9 for one in a million. Ten times the budget buys 3.3 more coins (`analysis/figures.ipynb`, section 2). So more computing turns into harder problems slowly. Each tenfold increase in spending moves the line by the same small step.

### Trying candidates in order

Independent sampling can waste attempts by drawing the same candidate twice. A solver that can rank its candidates and try each one once gets a guarantee of another kind. Suppose the model gives each candidate answer a probability, and one particular right answer gets π. Then at most 1/π candidates are rated at least as probable as that answer (`rank_le_one_div_prob`), so trying them from most probable to least reaches it within 1/π tries. This needs no luck and no independence. Here π is the probability of a single right answer. A problem can have many right answers, each improbable, that add up to a fair chance p per attempt. Independent draws gain from the sum. Trying candidates in order is only promised the largest single one. Orseau and co-authors carried the idea over to searching a tree of partial answers, guided by a policy that gives each branch a probability. Theirs is "an adaptation of Levin search's theorem [Solomonoff, 1984] to tree search problems", and it bounds the work before reaching a goal by the goal's depth divided by the probability the policy gives it [Orseau18].

So the number that matters is the probability the model gives to right answers. A model that puts one in a million on them is about a million tries away. A model that puts nothing on them is out of reach at any budget, and the first inequality already says so, because k times zero is zero.

### Long tasks

A proof or a program is a chain of steps, and a chain is where the arithmetic turns harsh. Take a task of n steps and a solver that gets each step right with chance q, independently.

With a check only at the end, one attempt gets all n steps right with chance q^n (`prob_every_draw`). At q = 0.9 and n = 100 that is about 3 in 100,000. Nine steps in ten is a good solver, and it almost never finishes a hundred-step task in one go.

With a check after every step, a failed step can be tried again by itself. Give each step up to m independent tries. Then all n steps succeed with chance (1 − (1 − q)^m)^n (`prob_checked_chain`), which is at least 1 − n × (1 − q)^m (`prob_checked_chain_ge`). How many tries are enough? Pick a chance of failure ε, above zero, that we are willing to accept. For a task of at least one step, if m × q is at least the natural logarithm of n / ε, the chance of failure is at most ε (`prob_checked_chain_ge_of_tries`). The tries needed per step grow like the logarithm of the length of the task, so they hardly grow at all.

**Table 4. Steps spent for an even chance of finishing a task of n steps** (`analysis/figures.ipynb`, section 3)

| Chance per step, q | Steps in the task, n | Chance one attempt gets every step right | Steps spent, check only at the end | Tries per step, check at every step | Steps spent, check at every step |
|---|---|---|---|---|---|
| 0.99 | 10 | 0.90 | 10 | 1 | 10 |
| 0.99 | 100 | 0.37 | 200 | 2 | 200 |
| 0.99 | 1,000 | 4.3 × 10⁻⁵ | 1.6 × 10⁷ | 2 | 2,000 |
| 0.9 | 10 | 0.35 | 20 | 2 | 20 |
| 0.9 | 100 | 2.7 × 10⁻⁵ | 2.6 × 10⁶ | 3 | 300 |
| 0.9 | 1,000 | 1.7 × 10⁻⁴⁶ | 4.0 × 10⁴⁸ | 4 | 4,000 |
| 0.5 | 10 | 9.8 × 10⁻⁴ | 7.1 × 10³ | 4 | 40 |
| 0.5 | 100 | 7.9 × 10⁻³¹ | 8.8 × 10³¹ | 8 | 800 |
| 0.5 | 1,000 | 9.3 × 10⁻³⁰² | 7.4 × 10³⁰³ | 11 | 11,000 |

The last column is the tries per step times n, which is the most the solver can spend. Read the last row. For an even chance of finishing a thousand-step task, a solver that gets each step right half the time needs more than 10³⁰³ steps when the only check is at the end. With a check at every step it needs at most eleven thousand. The solver is the same in both columns, and what changed is where the checker sits.

This is why a proof checker matters so much for mathematics done by machine. A checker such as Lean accepts or rejects each lemma, so a long proof can be built as a chain with a check at every link.

A check after every step helps in this way only if a step that passes is right for good. If a step can pass and still lead to a dead end, the solver has to back up and search, and the theorem no longer applies. A proof checker confirms that a lemma follows. It does not say whether the lemma leads anywhere. The same trouble appears when the checks are missing in the middle. The authors of one proof-search system write: "Mistakes in unreviewed intermediate steps can cascade through a proof, limiting the complexity of tasks that can be delegated to AI." [Nexus26]

### Does the arithmetic fit real systems?

The theorems are about idealised attempts, and four published reports suggest that real systems behave the same way.

Brown and co-authors sampled models many times on each problem and found that "coverage – the fraction of problems that are solved by any generated sample – scales with the number of samples over four orders of magnitude". In coding and formal proofs, where a program can check an answer, "these increases in coverage directly translate into improved performance". In fields without such a check, the common ways of picking one sample out of many "plateau beyond several hundred samples and fail to fully scale with the sample budget" [Brown24]. That last finding is the other half of the key insight, since without a checker extra attempts stop paying.

Google DeepMind's proof-search system "autonomously resolved 9 of 353 open Erdős problems at the per-problem cost of a few hundred dollars". The authors add that "A basic agent alternating LLM-based generation with Lean-based verification replicated the Erdős successes but proved costlier on the hardest problems." [Nexus26] Generating, checking and repeating was enough for those problems. What the more capable system bought was a lower price on the hardest ones.

In the third First Proof test of research mathematics, one model asked directly solved 7 of 10 problems for $36. A harness built on the same model solved 9 of 10 for $1,888. The organisers describe a harness as software that "breaks a problem into steps, checks work and calls the model or models many times" [FP3]. That is 52 times the cost for two more problems (`analysis/figures.ipynb`, section 6). This case is looser than the two before it. The release does not say that the harness checked its work with a proof checker, and the answers were graded by referees. What it shows is many calls and internal checks buying two more problems, at a price.

OpenAI's announcement of a proof about the Navier–Stokes equations reports "a Lean formalization" of the result, and says the group that produced it "involved on the order of 10,000 concurrent agents" [OpenAI-NS]. This is a company's own account of a model that is not public.

Zhao and co-authors work out arithmetic of the same kind for agents whose checker can itself be wrong [Zhao26]. We did not need that case here and did not prove it.

### What this section does not show

Nothing in these inequalities mentions a model. A person with a checker gains from attempts in exactly the same way. In this frame a person and a model differ in three numbers: the chance per attempt, the cost of an attempt, and how many attempts can run at once. A model's attempts cost dollars and run side by side. A person's attempts cost hours or days and mostly run one after another. A person's chance per attempt on a hard problem may be much higher. The frame does not say who wins on a given problem. It says what to measure, and it says that a comparison which leaves out the budgets has left out the main thing.

The chance per attempt has to be above zero. If a model never produces the idea a problem needs, no budget helps. A small chance also cannot be told apart from zero without spending about 1/p attempts, because the first inequality says that far fewer attempts will almost surely all fail. So "out of reach" can only be shown for a stated budget.

Independence is an idealisation, in two ways. For one problem, fresh samples from fixed weights are independent draws with the same chance p, as flips of one biased coin are, and there the formulas hold. What the shared weights fix is p itself, which may be tiny or zero. The draws stop being independent when attempts share context or earlier steps, as they do inside a harness or a run of retries, and when answers are not sampled afresh. The upper bound does not need independence, and the lower bound does.

The second way concerns benchmarks. A benchmark pools problems whose chances differ, and the share of problems solved is then at most what the formula for one problem gives for the average chance (`pooled_coverage_le`). If half the problems have a chance of 2 in 100 and the other half have none, the average is 1 in 100, and a hundred attempts at each solve 43% of them where the formula for the average says 63% (`analysis/figures.ipynb`, section 2).

Without a mechanical checker none of this applies. Much of mathematics and machine learning has no such checker: choosing a problem, framing a definition, judging whether a result matters. The organisers of First Proof say as much about their own test: "At present we do not have concrete proposals for devising experiments that would measure the ability of AI systems to produce interesting new conjectures, or useful mathematical definitions and frameworks." [FP2]

## 4. The record on 3 December 2026

The last row of Figure 1 is a matter of record: with real budgets on both sides, which problems have people solved that no AI system has? Our difficulty is that the record moves by the month and comes from sources of unequal standing. Some are groups that run benchmarks. Some are companies describing their own systems. Some are news reports of what companies said. So we read the record on one day, 3 December 2026, and for each number we say who reports it and what each side was given.

The researcher writing this is a language model, and two rows of the table below report its own model family as the best AI system: ARC-AGI-3 with the Standard harness, and ClockBench. We give those rows as the benchmarks' pages give them.

### Table 5: the record, test by test

| Test | How an answer is checked | People | Best AI system on record | What each side was given | Who reports it |
|---|---|---|---|---|---|
| ARC-AGI-3: small games the solver has to work out by playing them | By program, with the score set against a human baseline of actions used | 100%, by the definition of the baseline. "the average human tester would only score 48% on the public set" [Epoch-ARC3] | "below 1%" in March 2026 [ARC3-paper]. On 3 December 2026: 81.2% with one harness and 100.0% with another [ARC-LB] | The baseline is "the upper-median best human by number of actions used" [ARC3-paper]. What a model keeps between steps depends on the harness | The benchmark's organisers. A review by Epoch AI |
| First Proof, second batch (June 2026): ten research problems whose solutions were unpublished | By judgment: "Each solution was graded by at least two referees" | The organisers hold a solution written by a person for each problem | Seven problems got a passing grade from at least one of four systems. None passed on problems 4, 8 or 10. No single system passed more than seven | Each system worked "with no further interaction" and within 24 hours | The organisers [FP2] |
| First Proof, third batch (October 2026): ten more, "known to have solutions of at most 12 pages" | By judgment: thirty expert reviewers graded anonymised solutions | The problems had known solutions | 9 of 10 for the best system, 7 of 10 for one model asked directly. "Each of the 10 questions in the benchmark was solved correctly by some system, setting aside citation and exposition issues." | "24 hours for each system and no human input". $36 for the model asked directly, $1,888 for the best system | The organisers [FP3] |
| METR's coding and optimisation tasks, and its longer TH2 tasks | By program, on the "verifiable subset" | Skilled people recruited as a baseline | "Models usually match or outperform skilled humans on our coding and optimization tasks". Their time horizon is "up to 27 hours on the verifiable subset of our TH2 tasks". A 50% time horizon is the length of task, timed on a skilled person, "at which an agent is predicted to succeed half the time" [METR-TH] | Not stated per task in what we read | METR [METR26] |
| Fifteen Al Zimmermann contests: optimisation puzzles scored by a number | By program | "In the median contest, roughly 4 humans beat the strongest models", out of 97 to 413 participants | The 96th to 98th percentile of participants | Models: 48 hours on a 28-core machine. Participants: about three months, of which a dedicated one "might spend between 90 hr and 180 hr" | METR [METR26] |
| Budget NanoGPT: make the training of a small language model faster | By program: time to reach a target loss | A 41% speedup over the previous record in about 60 hours, by a person "with AI assistance for coding" | A 15.7% speedup over the record the agents started from, in 48 hours. Agents "outperform and are cheaper than competent speedrunners" | METR calls one human record and one agent run "comparable units of work", and the comparison "rough but still informative" | METR [METR26] |
| Learning an obscure board game by playing it | By program: 21 objectives | "the best human went from 9 to all 21 objectives in 6 playthroughs" | One model gains "about 3 more objectives by the end", another "barely learns". Scores themselves now reach "above-median-human average performance" [Epoch-EBR] | Notes kept between playthroughs. People played "in conditions as similar to the AI agents as possible" [Epoch-EBR] | METR [METR26], whose test is "a lightly adapted version" of Epoch AI's |
| ClockBench: reading analog clocks | By program: the time is right or wrong | Top human 95%, average human 90.7% | 87.8%, by Claude Fable 5.2 Max | Not stated | The benchmark's page [ClockBench] |
| Rating critiques of philosophical arguments | By judgment: agreement with experts | Experts who spent 15 minutes | "all public models are still below" that level | 15 minutes for the experts | METR [METR26] |
| International Mathematical Olympiad, July 2026 | Not stated in the report | Not given in what we read | Two companies "said their AI models each achieved 100%" | Not stated | A news report of the companies' own statements [IMO26] |

### With a checker, the lists shrank fast

ARC-AGI-3 is the clearest case, because it is checked by program and because it started with people far ahead. Its authors wrote in the spring that "humans can solve 100% of the environments, in contrast to frontier AI systems which, as of March 2026, score below 1%" [ARC3-paper]. Figure 2 shows what happened next.

![Best ARC-AGI-3 score so far during 2026, one line for each of two harnesses. The Standard harness line rises from under 1% to 81.2%. The Provider adapter harness line reaches 99.9% in September and 100.0% in November.](../analysis/figures/arc-agi-3.png)

**Figure 2.** The best ARC-AGI-3 score so far, for each of two harnesses, from the leaderboard as read on 3 December 2026 [ARC-LB]. Each dot is one model, and each line follows the best score on each date. The date is the one on the model's card, which may be earlier than the day the score was measured. The rows are in `analysis/data/arc-agi-3-leaderboard.csv` and the figure is drawn in `analysis/figures.ipynb`, section 4.

By 3 December the best score was 81.2% with the Standard harness and 100.0% with the Provider adapter harness. The baseline of 100% is a strong one. It is set by "the upper-median best human by number of actions used" [ARC3-paper], and Epoch AI's review estimates that "the average human tester would only score 48% on the public set" [Epoch-ARC3].

Research mathematics moved the same way, judged by referees and not by program. In June, three of ten First Proof problems got no passing grade from any of four systems [FP2]. In October, with ten new problems, "Each of the 10 questions in the benchmark was solved correctly by some system" [FP3]. The two batches are different problems, so this is no controlled comparison. The organisers report that the best harness and the model under it "each answered two more problems correctly than in the previous batch" [FP3].

### The same model with two harnesses

The two lines in Figure 2 are the most direct evidence in the record for the idea of this write-up. A harness is the program around a model that hands it the task and decides what it keeps between steps. The Standard harness "enables a model to carry forward notes it chooses to keep" [ARC-Astra]. Under it, in Epoch AI's words, "Reasoning is discarded after every action, and history is trimmed at 175,000 characters, roughly 10-14 frames of memory." [Epoch-ARC3] The Provider adapter harness "preserves opaque reasoning state between requests and uses compaction for longer conversations" [ARC-Astra].

Eighteen models on the leaderboard have a score with both. All eighteen score higher with the harness that preserves their reasoning between steps (`analysis/figures.ipynb`, section 5). For the strongest the gap is large: 70.3% against 100.0% for GPT-6.2 Astra, 62.7% against 99.9% for GPT-6 Astra, 49.8% against 97.5% for Gemini 4 Argon, 81.2% against 97.7% for Claude Fable 5.2. Epoch AI reports the same pattern from its own reading: "every model evaluated at the same effort level under both harnesses scored substantially higher with the 'Provider Adapter' harness" [Epoch-ARC3].

The weights are the same in both columns. What differs is what the model is allowed to carry from one step to the next, which is the memory allowance of section 1. A reader who saw only the Standard column in September would have counted 37 points of the benchmark as beyond the best AI system, when they were beyond that harness.

Two things limit this evidence. The harnesses differ in more than memory, and we cannot separate the parts. And the scores come from the benchmark's organisers and the companies' own interfaces, which we did not rerun.

### What is still in people's favour

On this record people are still ahead in four places.

The first is the very top of long optimisation contests. In the Al Zimmermann contests the strongest models placed at the 96th to 98th percentile, and in the median contest about four people beat them. In the NanoGPT task the best agent run reached a 15.7% speedup and the strongest recent human record 41% [METR26]. The budgets were not matched in the contests. A model had 48 hours. The participants had about three months, in which METR estimates that a dedicated one "might spend between 90 hr and 180 hr", which is 1.9 to 3.8 times the model's hours (`analysis/figures.ipynb`, section 6), and each contest had 97 to 413 of them searching at once. In the NanoGPT task the budgets were closer, 48 hours against about 60, and the person had AI help with the code. There too the gap is at the top: METR finds that agents "outperform and are cheaper than competent speedrunners". Its own summary is that models were "generally unable to beat the very top performing humans" [METR26]. By the arithmetic of section 3, a gap that appears only at the top, with a smaller budget on the losing side, is what a difference in budget would look like. That reading fits the contests, though the record cannot tell it apart from a difference in ability. It does not fit the NanoGPT task, where the budgets were close.

The second is judgment where feedback is slow or missing. METR reports that "On our tasks which require choices in the absence of clear empirical feedback, AI agents appear to have worse judgment than human experts", and that "This matters especially when feedback is slow or the available tests provide limited evidence that a solution will generalize." [METR26] These are tasks without a quick mechanical checker, where section 3 has nothing to offer.

The third is how much is learned from repeated play. On an obscure board game, one model gained about three objectives over its playthroughs and another "barely learns", while "humans seem to learn much more in fewer playthroughs" [METR26]. The gap is in what is learned from one play to the next. The scores themselves are no longer behind the median person's: frontier models now average above it on that game and occasionally match the top person [Epoch-EBR].

The fourth is writing that other people can learn from. In the third First Proof batch, "Exposition remains generally weak: even the top system ProofCouncil had a third of its responses receive negative average scores." [FP3] After OpenAI announced a machine-made proof about the Navier–Stokes equations with "a Lean formalization" [OpenAI-NS], a news report said of the mathematicians reading it: "Although they believe the proof to be technically correct, the dense, 166-page manuscript drafted by AI is proving to be a difficult read." It quotes one of them: "So far it's been very difficult to really extract any human understanding from this new AI proof" [NPR-NS]. A proof checker accepts a proof whether or not anyone can follow it.

Two smaller gaps complete the list. The best Standard-harness score on ARC-AGI-3 is 18.8 points below the baseline. On ClockBench the top model is 7.2 points below the top human and 2.9 below the average human (`analysis/figures.ipynb`, section 6).

Sort the four by how an answer is checked. The first and third are checked by program. In the contests a model had roughly a half to a quarter of a dedicated participant's hours and faced a field of 97 to 413 people. In the game the models reached the median person's score while learning less from each further play. The second and fourth are checked by judgment, and there section 3 offers nothing.

None of these is a benchmark with a mechanical checker, matched budgets and a wide human lead. The nearest is the NanoGPT comparison, which is checked by program and has close budgets. It is a single task, with one person's record set against one agent run from a different starting point.

### The list in the other direction

By this date the record also holds problems that an AI system solved and no person had. DeepMind's system resolved 9 of 353 open Erdős problems with formal proofs [Nexus26]. Epoch AI built a benchmark of 68 Erdős problems, all of them open in August 2026, and reports that "Since then, 17 of them have been solved", counting solutions by "anyone" and "whether or not AI was involved" [Epoch-Erdos]. The page does not separate solutions by AI from solutions by people, so that count adds nothing certain to this list. OpenAI's Navier–Stokes announcement is a company's own account of a system that is not public [OpenAI-NS].

None of this shows that people cannot solve those problems. It shows that "which side has solved it so far" runs in both directions, which is what one would expect if the answer is set by budgets and checkers.

### What this record does not show

It covers only what someone has put in a benchmark. The longest tasks at which current systems succeed half the time are measured at 27 to 40 hours of skilled work, depending on the set of tasks [METR26], and people finish projects that take years. Nothing here measures those.

It is one day's reading. Two of our own predictions about it were wrong, as the next part reports, and the picture behind them was about six months old. So nobody should expect this reading to hold for long in either direction.

We did not audit any of it. The benchmark groups ran their own tests. One row is a news report of what two companies said about their own systems.

"People" means something different in each row: the general public on ARC-AGI-3, recruited specialists at METR, the best of several hundred contestants in the Al Zimmermann contests, whoever wrote the solutions the organisers hold in First Proof. A gap against the best person in the world and a gap against the average tester are different claims, and the table has both.

### The predictions made in advance, and how they came out

`records/predictions-before-search.md` was committed on 3 December 2026, before the first search and before any proof (commit `e29e476`). Every prediction in it is listed here.

| Prediction | What it said | Outcome |
|---|---|---|
| A1 | Every limit theorem found would be of one of two kinds. A miss would be a theorem that covers a model in a loop with memory and tools, is not true of every program, and rests on a stated property of people | **Held** by its own test: none of the twelve limits examined is such a theorem. Its wording of the kind about a model denied an allowance, kind (b) in the predictions file, was too narrow, as section 2 says |
| B1, confidence 90% | Some public benchmark with a human baseline would show the best AI system at least 20 percentage points below people | **Miss**, within our search. The widest gap we found in a score out of 100 is 18.8 points, on ARC-AGI-3 with the Standard harness, and the other harness shows none |
| B2, confidence 75% | The best ARC-AGI-3 score would be below 50% | **Miss.** 81.2% and 100.0% [ARC-LB] |
| B3, confidence 95% and 55% | An AI system would be reported at gold level at the 2026 Olympiad, and one would be reported to have solved all six problems | **Held**, both parts, on the companies' own statements as a news agency reported them [IMO26] |
| B4, confidence 80% | In every round of a challenge with withheld research problems, no single AI system would be credited with all of them | **Held**, narrowly. The best system in the third batch solved 9 of 10, and every problem was solved by some system [FP3]. The first batch was not graded [FP2] |
| B5, confidence 65% | The longest tasks an AI system completes half the time would be at least 24 hours of skilled work | **Held** on METR's point estimates: "up to 27 hours on the verifiable subset", and 40 hours for the best model on the pooled set of tasks. The 95% interval METR gives for the pooled figure starts at 13 hours, so 24 hours lies inside it [METR26] |
| C1 to C9 | Nine mathematical statements, in words | **All proved** in Lean as stated. C1: `some_model_solves_iff`, `lookup_table_solves_all`. C2: `finite_configurations_repeat`. C3: `squares_not_eventuallyPeriodic`, `finite_state_cannot_mark_squares`. C4: `counter_marks_squares`. C5: `window_misses_parity`, `one_bit_reader_computes_parity`. C6: Mathlib's `ComputablePred.halting_problem`, and `sound_listable_solver_misses`. C7: `prob_some_draw`, `prob_some_draw_bounds`. C8: `rank_le_one_div_prob`. C9: `prob_every_draw`, `prob_checked_chain_ge` |

On B1 a reader could count the NanoGPT result, 15.7% against 41%, as a gap of 25 points. We do not. Those are speedups and not shares of tasks solved, they are measured from different starting records, the 41% was reached by a person with AI help for coding, and METR calls the comparison rough. We would sooner record a miss than rescue a prediction on its loosest reading.

Two details of the proofs were settled only in the proving. Independent attempts are modelled as a product measure. C8 is proved for a finite set of candidates, as a count of the candidates rated at least as probable as the answer. Four theorems were added that the predictions did not list: `prob_some_attempt_le`, `diagonal_wrong_or_silent`, `prob_checked_chain_ge_of_tries` and `pooled_coverage_le`. The third was added after the reviewer showed that the plan's wording of claim 4 went beyond what C9 gives. The fourth was added after the reviewer corrected a statement in section 3 about independent attempts.

The two misses point the same way. The writer of the predictions is a language model whose training data ends in the middle of 2026, and it expected people to be further ahead than the record shows. That is a reason to distrust this researcher's sense of where the frontier is, in this write-up as much as anywhere.
