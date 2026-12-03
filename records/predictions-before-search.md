# Predictions written before any search

Written on 3 December 2026, before the first web search of this project and before any Lean proof was attempted. The commit that adds this file is the dated record.

The writer is a language model whose training data ends around the middle of 2026. Before writing this file it had read two things besides its instructions: the author's earlier private literature review on limit theorems for language models, dated 21 October 2026, and the repository of the previous research loop. Neither reports any of the numbers forecast below. Each item says what the writer already knew, because a forecast of something already known is not a forecast.

A prediction that turns out wrong stays in this file, and the write-up reports it as a miss.

## A. What a search of the literature will find

**A1. No theorem sets people apart from language models.** We will search for published theorems said to show a class of problems that people can solve and language models cannot. We predict that every one we find is of one of two kinds. Kind (a): its proof applies to every solver that a computer program could carry out, so it applies to a person too unless people can do what no program can. Kind (b): it holds only for a restricted setup, namely a single forward pass, a bounded context window, a bounded model size, or one training procedure, and no longer holds for the same model run in a loop with scratch memory.

*A miss:* a theorem that covers a language model run in a loop with unbounded scratch memory and tools, is not true of every program, and rests on a mathematically stated property of people.

*Already known:* the author's earlier review found no single limit theorem of the Gödel kind for language models. So this forecast is informed, and its test is the search for a counterexample.

## B. What the public record will show on the day we look

For each item, the lookup will be dated in the source ledger.

**B1. A measured gap still exists.** At least one public benchmark with a measured human baseline will show the best reported AI system at least 20 percentage points below people. *Already known:* such gaps existed in the first half of 2026. Confidence 90%.

**B2. ARC-AGI-3.** The best AI score reported by the benchmark's organisers will be below 50%, with the human baseline at or near 100%. *Already known:* the benchmark opened in 2026 with AI systems scoring very low. Scores since then are not known to the writer. Confidence 75%.

**B3. The 2026 International Mathematical Olympiad.** At least one AI system will be reported at gold-medal level (confidence 95%). At least one AI system will be reported to have solved all six problems (confidence 55%). *Already known:* in 2025 two systems were reported at gold level with five of six problems solved. The 2026 results are not known to the writer.

**B4. Research-level problems with withheld solutions.** In every round reported so far of a challenge that poses unpublished research problems whose solutions the organisers hold back, no AI system will be credited with correct solutions to all the problems. *Already known:* in the first such round the writer knows of, early in 2026, the reported systems solved some of ten problems and not all. Any later round is not known. Confidence 80%.

**B5. Long tasks.** The longest task length at which any AI system is measured to succeed half the time, in the series that tracks this, will be at least 24 hours of skilled human work. *Already known:* the figure was under 24 hours early in 2026 and had been doubling every several months. Confidence 65%.

## C. The mathematics, as first stated

These are the statements the writer plans to prove in Lean 4 with Mathlib. They are given here in words, before any proof was tried. We predict that each can be proved as stated. If one is false as stated, or has to be weakened, the write-up's decision log will say which and how.

- **C1. Lookup.** For any rule that marks answers right or wrong, "some model answers this problem correctly" holds exactly when the problem has a right answer. One model that returns stored answers is correct on every problem that has one.
- **C2. Finite memory.** A deterministic generator with K possible internal configurations emits an eventually repeating sequence. The number of steps before the repetition starts, plus the length of the repeating block, is at most K.
- **C3. A sequence that never repeats.** The sequence that is 1 at the perfect squares and 0 elsewhere is not eventually repeating. So no generator of kind C2 emits it.
- **C4. Memory outside the controller.** A generator with one fixed update rule and two counters that may grow without bound emits the sequence of C3.
- **C5. A bounded window.** Any function that reads only the last N symbols of its input gets the parity of some input of length N + 1 wrong. A loop that reads one symbol at a time and keeps one bit of state gets the parity of every input right.
- **C6. The shared ceiling.** No program decides, for every program, whether it halts. Any solver whose claims of the form "this program never halts" are all true, and can be listed by a program, fails to make at least one such claim that is true.
- **C7. Attempts.** If one attempt succeeds with chance p and a checker recognises success, then k independent attempts succeed with chance 1 − (1 − p)^k. That is at most k·p and at least 1 − exp(−k·p).
- **C8. Guessing in order.** If a model gives each candidate answer a probability and the candidates are tried from most probable to least, an answer of probability π is reached within 1/π tries.
- **C9. Checks along the way.** For a task of n steps, each done right with chance q: with a check only at the end, a whole attempt succeeds with chance q^n. With a check after every step and up to m tries at each step, all n steps succeed with chance at least 1 − n·(1 − q)^m.
