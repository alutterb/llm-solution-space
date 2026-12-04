# Source ledger

Every source the write-up cites is listed here under a key such as `[Turing36]`. Each entry gives the link, the day the page was opened, and the exact words relied on. The researcher model opened every source on 3 December 2026 and saved its text. `loop/check_quotes.py` then checked that each quoted passage below appears word for word in the saved text. The saved texts are not in this repository, because most of them are under copyright.

No person has checked these sources. A reader who doubts a quotation can open the link and search for it.

Numbers taken from a table on a web page cannot be checked as a quotation. Those are marked "from the table" with the date the table was read, and the rows used are saved in `analysis/data/`.

## Theory

**[Turing36]** A. M. Turing, *On Computable Numbers, with an Application to the Entscheidungsproblem*, Proceedings of the London Mathematical Society, received 28 May 1936. https://www.cs.virginia.edu/~robins/Turing_Paper_1936.pdf
- Turing's machine is modelled on a person calculating with paper: "the justification lies in the fact that the human memory is necessarily limited."
- "The behaviour of the computer at any moment is determined by the symbols which he is observing"
- "We will also suppose that the number of states of mind which need be taken into account is finite."
- In this paper a "computer" is a person who computes.

**[Feferman06]** S. Feferman, *Are There Absolutely Unsolvable Problems? Gödel's Dichotomy*, Philosophia Mathematica, 2006. https://math.stanford.edu/~feferman/papers/dichotomy.pdf
- Gödel's 1951 statement, as quoted there: "Either mathematics is incompletable in this sense, that its evident axioms can never be comprised in a finite rule, that is to say, the human mind (even within the realm of pure mathematics) infinitely surpasses the powers of any finite machine, or else there exist absolutely unsolvable diophantine problems of the type specified."
- Gödel did not claim to have proved which alternative holds: "he stated his conclusion from the second incompleteness theorem only as a disjunction, despite his personal conviction that mind is not equivalent to a finite machine"
- Feferman on the argument for the first alternative: "It seems to me that there is an equivocation in Gödel's 'proof' of the dichotomy and in the Lucas-Penrose arguments"

**[IEP-LP]** Jason Megill, *The Lucas-Penrose Argument about Gödel's Theorem*, Internet Encyclopedia of Philosophy. https://iep.utm.edu/lp-argue/
- "The argument claims that Gödel's first incompleteness theorem shows that the human mind is not a Turing machine, that is, a computer."
- The core of Lucas's argument, as summarised there: "Lucas then refutes this thesis by producing S's Gödel sentence, which we can see is true, but the Turing machine cannot."
- "if a formal system (in which we can prove a suitable amount of number theory) is consistent, the Gödel sentence is true but unprovable in the system"
- "First, some claim that we cannot establish our own consistency, whether we are consistent or not."
- "Whiteley (1962) responded to Lucas by arguing that humans have similar limitations to the one that Lucas's argument attributes to machines"
- The sentence Whiteley built: "Lucas cannot consistently assert this formula."
- Penrose went on from the argument to claims about physics, which the write-up does not examine: "Penrose thinks the Gödelian argument implies, for example, that consciousness must somehow arise from the quantum realm"
- We did not open Lucas's 1961 paper or Whiteley's 1962 reply. Both are cited only through this article.

**[PS26]** R. Panigrahy and V. Sharan, *Limitations on Accurate, Trusted, Human-level Reasoning*, arXiv:2509.21654v2, 7 May 2026. https://arxiv.org/abs/2509.21654
- "If an AI system is accurate and trusted by some set of individuals H, then it cannot be a human-level reasoning system."
- "for such an accurate, trusted system there are task instances which are easily and provably solvable by a human but not by the system"
- "We define a system to be accurate if it does not make any false claims"
- "We define a program to be well-behaved if it terminates on every input"
- What "trusted" means there: "h has the assumption that the system is accurate"
- The construction is a program that asks the system about itself: "If A outputs that Gödel program is well-behaved, then the program enters an infinite loop."
- "If A is accurate, this is a contradiction, hence A cannot output Gödel program is well-behaved."
- "If A does not output Gödel program is well-behaved, then the program immediately terminates and hence is well-behaved."
- "Therefore if A is accurate and trusted by H, then individuals in H can prove that Gödel program is well-behaved by the proof sketched above."
- "Our proofs draw parallels to Gödel's incompleteness theorems and Turing's proof of the undecidability of the halting problem"
- "The goal of our work is distinct from that of Penrose and Lucas, and we do not aim to show a separation between any AI system and human reasoning."
- "with a core objection being that humans also cannot be certain that their own reasoning process is sound"

**[Merrill23]** W. Merrill and A. Sabharwal, *The Parallelism Tradeoff: Limitations of Log-Precision Transformers*, arXiv:2207.00729v4, 2023. https://arxiv.org/abs/2207.00729
- "We prove that transformers whose arithmetic precision is logarithmic in the number of input tokens (and whose feedforward nets are computable using space linear in their input) can be simulated by constant-depth logspace-uniform threshold circuits."
- What follows from it is conditional on an unproved conjecture of complexity theory, that some problems solvable in polynomial time cannot be solved in logarithmic space. If so, "then transformers cannot even accurately solve linear equalities or check membership in an arbitrary context-free grammar with empty productions"

**[Merrill24]** W. Merrill and A. Sabharwal, *The Expressive Power of Transformers with Chain of Thought*, ICLR 2024. https://arxiv.org/abs/2310.07923
- "provably unsolvable by standard transformers that answer immediately after reading their input"
- "Does such intermediate generation fundamentally extend the computational power of a decoder-only transformer? We show that the answer is yes, but the amount of increase depends crucially on the amount of intermediate generation."
- With a number of steps in proportion to the length of the input: "adds a clear new ability (under standard complexity conjectures): recognizing all regular languages"
- "polynomial steps with generalized pre-norm make them recognize exactly the class of polynomial-time solvable problems"

**[Hahn20]** M. Hahn, *Theoretical Limitations of Self-Attention in Neural Sequence Models*, arXiv:1906.06755v2, 2020. https://arxiv.org/abs/1906.06755
- "Across both soft and hard attention, we show strong theoretical limitations of the computational abilities of self-attention, finding that it cannot model periodic finite-state languages, nor hierarchical structure, unless the number of layers or heads increases with input length."

**[Hao22]** Y. Hao, D. Angluin and R. Frank, *Formal Language Recognition by Hard Attention Transformers: Perspectives from Circuit Complexity*, arXiv:2204.06618v1, 2022. https://arxiv.org/abs/2204.06618
- "We show that UHAT and GUHAT Transformers, viewed as string acceptors, can only recognize formal languages in the complexity class AC0"

**[Perez21]** J. Pérez, P. Barceló and J. Marinkovic, *Attention is Turing Complete*, Journal of Machine Learning Research, 2021. https://jmlr.org/papers/volume22/20-302/20-302.pdf
- "We show that the Transformer with hard-attention is Turing complete exclusively based on their capacity to compute and access internal dense representations of the data."
- The result needs numbers of unlimited precision: "We assume all weights and activations to be rational numbers of arbitrary precision."

**[Schuurmans23]** D. Schuurmans, *Memory Augmented Large Language Models are Computationally Universal*, arXiv:2301.04589, 2023. https://arxiv.org/abs/2301.04589
- "Any deterministic language model that conditions on strings of bounded length is equivalent to a finite automaton, hence computationally limited."
- "We establish that an existing large language model, Flan-U-PaLM 540B, can be combined with an associative read-write memory to exactly simulate the execution of a universal Turing machine"
- "it does not require any modification of the language model weights"

**[Qiao26]** Y. Qiao, L. Yu, R. Qiu and X.-S. Gao, *On the Turing Completeness of Transformers and Agents*, arXiv:2609.20335v1, 17 September 2026. https://arxiv.org/abs/2609.20335
- "We show that a single fixed finite precision transformer cannot memorize certain Turing machines with inputs of arbitrary length"
- "for any Turing machine T, there exists an agent that can memorize T and is computationally the same as T. Thus, agents are Turing complete."

**[Koohestani26]** R. Koohestani, Z. Li, A. Podkopaev and M. Izadi, *Are Agents Probabilistic Automata? A Trace-Based, Memory-Constrained Theory of Agentic AI*, arXiv:2510.23487v2, 30 January 2026. https://arxiv.org/abs/2510.23487
- "we prove that the support of the resulting trace language is regular for bounded-memory controllers, context-free for strict call-return controllers, and recursively enumerable for controllers equipped with unbounded read/write memory."

**[Kajitsuka24]** T. Kajitsuka and I. Sato, *Are Transformers with One Layer Self-Attention Using Low-Rank Weight Matrices Universal Approximators?*, arXiv:2307.14023v3, 2024. https://arxiv.org/abs/2307.14023
- "we show that one-layer and single-head Transformers have a memorization capacity for finite samples"

**[Rogaway07]** P. Rogaway, *Formalizing Human Ignorance: Collision-Resistant Hashing without the Keys*, author's copy dated 31 January 2007. https://web.cs.ucdavis.edu/~rogaway/papers/ignorance.pdf
- "there is always a simple and compact algorithm that outputs a collision: the algorithm that has one “hardwired in.”"

**[Xu24]** Z. Xu, S. Jain and M. Kankanhalli, *Hallucination is Inevitable: An Innate Limitation of Large Language Models*, arXiv:2401.11817v2, 2025. https://arxiv.org/abs/2401.11817
- "we define a formal world where hallucination is defined as inconsistencies between a computable LLM and a computable ground truth function"
- "we show that LLMs cannot learn all the computable functions and will therefore inevitably hallucinate if used as general problem solvers"
- The result is stated for every computable model: "hallucination is inevitable for any computable LLM"
- The method: "Specifically, we will use the diagonalization argument in our proof."
- A model that never answers is outside the result: "If an LLM never answers, then it will never hallucinate."

**[Kalai24]** A. T. Kalai and S. S. Vempala, *Calibrated Language Models Must Hallucinate*, arXiv:2311.14648v3, 2024. https://arxiv.org/abs/2311.14648
- "there is an inherent statistical lower-bound on the rate that pretrained language models hallucinate certain types of facts, having nothing to do with the transformer LM architecture or data quality"
- "For “arbitrary” facts whose veracity cannot be determined from the training data, we show that hallucinations must occur at a certain rate for language models that satisfy a statistical calibration condition"
- What calibrated means there: "Calibration is a natural requirement of a probabilistic predictor meaning that its probabilities can be interpreted as accurate confidences in its own predictions."
- The authors on its reach: "It should not be taken to mean that hallucination is inevitable."
- Further training can lower the rate: "procedures that reduce hallucination rates at the cost of reducing calibration as well"
- So can a lookup: "This also justifies the mitigation of consulting a fact database at generation time"

**[Abbe24]** E. Abbe, S. Bengio, A. Lotfi, C. Sandon and O. Saremi, *How Far Can Transformers Reason? The Globality Barrier and Inductive Scratchpad*, arXiv:2406.06467v3, 2024. https://arxiv.org/abs/2406.06467
- What globality is: "The globality degree measures the least number of tokens required in addition to the token histogram to correlate nontrivially with the target"
- "We show here experimentally and theoretically under additional assumptions that distributions with high globality cannot be learned efficiently."
- Scratch space the model is not taught how to use does not help: "agnostic scratchpads cannot break the globality barrier"
- "educated scratchpads can break the globality with intermediate steps"

**[Chen24]** L. Chen, B. Peng and H. Wu, *Theoretical limitations of multi-layer Transformer*, arXiv:2412.02975v1, 2024. https://arxiv.org/abs/2412.02975
- "we prove the first unconditional lower bound against multi-layer decoder-only transformers"
- "any L-layer decoder-only transformer needs a polynomial model dimension"
- "to perform sequential composition of L functions over an input of n tokens"
- "a provable advantage of chain-of-thought, exhibiting a task that becomes exponentially easier with chain-of-thought"

**[Sikka25]** V. Sikka and V. Sikka, *Hallucination Stations: On Some Basic Limitations of Transformer-Based Language Models*, arXiv:2507.07505, 2025. https://arxiv.org/abs/2507.07505
- "We show that beyond a certain complexity, LLMs are incapable of carrying out computational and agentic tasks or verifying their accuracy."
- The argument counts the operations in one response. On models that think before answering: "the token budget for reasoning steps is far smaller than what would be necessary to carry out many complex tasks"
- "while our work is about the limitations of individual LLMs, multiple LLMs working together can obviously achieve higher abilities"

**[Shojaee25]** P. Shojaee and others, *The Illusion of Thinking: Understanding the Strengths and Limitations of Reasoning Models via the Lens of Problem Complexity*, arXiv:2506.06941v3, 2025. https://arxiv.org/abs/2506.06941
- "we show that frontier LRMs face a complete accuracy collapse beyond certain complexities"

**[Lawsen25]** A. Lawsen, *The Illusion of the Illusion of Thinking: A Comment on Shojaee et al. (2025)*, arXiv:2506.09250v2, 2025. https://arxiv.org/abs/2506.09250
- "Tower of Hanoi experiments risk exceeding model output token limits, with models explicitly acknowledging these constraints in their outputs"
- "by requesting generating functions instead of exhaustive move lists, preliminary experiments across multiple models indicate high accuracy on Tower of Hanoi instances previously reported as complete failures"

## Search with a checker

**[Orseau18]** L. Orseau, L. Lelis, T. Lattimore and T. Weber, *Single-Agent Policy Tree Search With Guarantees*, NeurIPS 2018. https://arxiv.org/abs/1811.10928
- "The first algorithm is a best-first enumeration that uses a cost function that allows us to prove an upper bound on the number of nodes to be expanded before reaching a goal state."
- "which is an adaptation of Levin search's theorem [Solomonoff, 1984] to tree search problems"
- Theorem 3 of the paper bounds the number of nodes expanded before reaching a target node n by its depth divided by the probability π(n) the policy gives it.

**[Brown24]** B. Brown and others, *Large Language Monkeys: Scaling Inference Compute with Repeated Sampling*, arXiv:2407.21787v3, 2024. https://arxiv.org/abs/2407.21787
- "we observe that coverage – the fraction of problems that are solved by any generated sample – scales with the number of samples over four orders of magnitude"
- "In domains like coding and formal proofs, where answers can be automatically verified, these increases in coverage directly translate into improved performance."
- "In domains without automatic verifiers, we find that common methods for picking from a sample collection (majority voting and reward models) plateau beyond several hundred samples and fail to fully scale with the sample budget."

**[Nexus26]** G. Tsoukalas and others (Google DeepMind), *Advancing Mathematics Research with AI-Driven Formal Proof Search*, arXiv:2605.22763v2, 9 June 2026. The system is called AlphaProof Nexus. https://arxiv.org/abs/2605.22763
- "Our most capable agent autonomously resolved 9 of 353 open Erdős problems at the per-problem cost of a few hundred dollars, proved 44/492 OEIS conjectures"
- "A basic agent alternating LLM-based generation with Lean-based verification replicated the Erdős successes but proved costlier on the hardest problems."
- "Mistakes in unreviewed intermediate steps can cascade through a proof, limiting the complexity of tasks that can be delegated to AI."

**[Zhao26]** Z. Zhao, X. Guo, J. Zhang, Y. Zhang and Y. Chen, *Harnessing LLMs as Agents: What Does It Cost?*, arXiv:2610.02488, 2026. https://arxiv.org/abs/2610.02488
- "we derive tight stage-local sampling bounds, exact imperfect-verification costs, and a Young–Daly-type checkpoint law with a closed-form optimal verification interval"

**[Li26]** J. Li and others, *The Ineliminable Anchor: Human Judgment as a Structural Requirement of Autonomous Artificial Intelligence Systems*, arXiv:2610.41682v1, 30 October 2026. https://arxiv.org/abs/2610.41682
- "If each completed unit has a conditional correctness probability of at least p, given that all preceding units were correct, the probability that all n units are correct is at least" p to the power n.
- The paper's subject is "the point at which reference information and human-authorized standards enter an autonomous system". It argues about who has the authority to set and revise a goal, not about what a system can compute.

## The record in 2026

**[ARC3-paper]** ARC Prize Foundation, *ARC-AGI-3: A New Challenge for Frontier Agentic Intelligence*, arXiv:2603.24621v2, 17 April 2026. https://arxiv.org/abs/2603.24621
- "Our testing shows humans can solve 100% of the environments, in contrast to frontier AI systems which, as of March 2026, score below 1%."
- "We defined the human baseline as the upper-median best human by number of actions used."

**[ARC-LB]** ARC Prize leaderboard. https://arcprize.org/leaderboard Read 3 December 2026.
- From the table, 127 models. Best ARC-AGI-3 score with the Standard harness: Claude Fable 5.2, 81.2%, dated 2026-11-09. Best with the Provider adapter harness: GPT-6.2 Astra, 100.0%, dated 2026-11-17. The same GPT-6.2 Astra scores 70.3% with the Standard harness, and Claude Fable 5.2 scores 97.7% with the Provider adapter. The rows with an ARC-AGI-3 score are saved in `analysis/data/arc-agi-3-leaderboard.csv`.

**[ARC-Astra]** G. Kamradt, *OpenAI's GPT-6 Astra on ARC-AGI-3*, ARC Prize blog, 3 September 2026. https://arcprize.org/blog/astra
- "With the Provider Adapter harness, Astra's best observed score on ARC-AGI-3 Semi-Private increased from 62.7% to 99.9%."
- The Standard harness "enables a model to carry forward notes it chooses to keep"
- The Provider Adapter harness "preserves opaque reasoning state between requests and uses compaction for longer conversations"
- "we tested approximately 500 members of the general public to establish a human baseline"

**[Epoch-ARC3]** Epoch AI, review of ARC-AGI-3, dated 30 October 2026. https://epoch.ai/benchmarks/arc-agi-3/review
- "All levels were fully solved by at least 2 humans, but only 145/342 of the human attempts on the public set"
- "the average human tester would only score 48% on the public set"
- "The 'Standard' harness substantially under-elicits models."
- Of that harness: "Reasoning is discarded after every action, and history is trimmed at 175,000 characters, roughly 10-14 frames of memory."
- "every model evaluated at the same effort level under both harnesses scored substantially higher with the 'Provider Adapter' harness"

**[METR26]** METR, *AI R&D-relevant model capabilities are improving rapidly and are getting harder to measure*, 20 November 2026. https://metr.org/blog/2026-11-20-q4-2026-capability-update/
- "Models usually match or outperform skilled humans on our coding and optimization tasks"
- "On our tasks which require choices in the absence of clear empirical feedback, AI agents appear to have worse judgment than human experts"
- "This matters especially when feedback is slow or the available tests provide limited evidence that a solution will generalize."
- "Current public frontier models have an estimated time horizon of up to 27 hours on the verifiable subset of our TH2 tasks."
- The test behind the next line is "a benchmark where models need to rate critiques of philosophical arguments"
- "all public models are still below the estimated agreement level of expert humans spending 15 minutes"
- "For instance, in one task we found that compared to an expert scorer, model judges overestimate an output's quality when the output is made by a similarly strong or stronger model."
- The board-game test: "agents aim for as many of 21 objectives as possible, which they discover by playing the game many times and keeping notes that persist across playthroughs"
- On learning that game by playing it: "We find that GPT-6 Astra learns a little from playthroughs, completing about 3 more objectives by the end, while Fable 5.1 barely learns. However, humans seem to learn much more in fewer playthroughs."
- "the best human went from 9 to all 21 objectives in 6 playthroughs"
- "When we recruited our own human baseliners, we typically failed to find humans that outperform the current frontier models."
- "we observe AI agents had high percentile performance but were generally unable to beat the very top performing humans"
- "The first of these two task families was 15 Al Zimmermann contests, multi-month long optimization competitions."
- "We find the median placement of the strongest models (Fable 5.1, Opus 5.5 and GPT-6 Astra) is the 96th to 98th percentile of human participants (97 to 413 participants per contest)."
- "We estimate that a dedicated human participant might spend between 90 hr and 180 hr over the course of the competition."
- "In the median contest, roughly 4 humans beat the strongest models we tested"
- "For AZsPCs, models had 48 hours on a 28-core machine, and participants had about three months."
- "top human contributors still can reach much larger speedups than AI agents"
- "The best AI agent run (of 2 to 5 runs per model) reached a 15.7% speedup over our starting record in 48 hours."
- "The author of a recent unusually strong record (#92), with AI assistance for coding, estimated spending about 60 hours for a 41% speedup over the previous record."
- On the same task: "we find that agents outperform and are cheaper than competent speedrunners"
- On comparing one human record with one agent run: "individual nanoGPT records and agent runs are comparable units of work in terms of time and expenditure, as per contributor interviews", and "believe this comparison is rough but still informative"
- "time horizons are doubling roughly every 3.61 months"
- "automation is highest in well-specified, verifiable execution tasks and lowest in open-ended scientific ideation and long-horizon research taste."
- On the NanoGPT comparison: "Agent solutions (all starting from record #78) and human records aren't perfectly comparable, since each human record builds on previous records."
- The board-game test is Epoch AI's: "This task is a lightly adapted version of Epoch’s EBR-Bench."
- From the table headed "Pooled TH1.1 + TH2 50% time horizon (95% CI)", under the standard time estimates: GPT-6 Astra 40 h (13–2645), Opus 5.5 39 h (12–1253). Under two other sets of time estimates the same table gives 29 to 32 hours.

**[METR-TH]** METR, *Task-Completion Time Horizons of Frontier AI Models*. https://metr.org/time-horizons/ Read 3 December 2026.
- "The task-completion time horizon is the task duration (measured by human expert completion time) at which an AI agent is predicted to succeed with a given level of reliability."
- "the 50%-time horizon is the duration at which an agent is predicted to succeed half the time"

**[FP2]** M. Abouzaid and others, *First Proof Second Batch*, arXiv:2606.18119v1, 16 June 2026. https://arxiv.org/abs/2606.18119
- On the first batch, early in 2026: "In the first batch, we made our problems public, allowed the community to work on them for a week, and then released the solutions." And: "we did not grade the solutions"
- The organisers hold a solution written by a person for each problem. They commit to releasing "the ten problems, the human-generated solutions, the AI-generated solutions, the cost of creating those solutions"
- Each system had to "solve them in one shot (i.e., with no further interaction), and output the results in within 24 hours"
- "Each solution was graded by at least two referees who are experts in the mathematical area of the problem."
- "Across all four systems, a combined total of 7 problems received at least one passing grade (rated as essentially flawless or requiring only minor revisions)."
- From the report's list of editorial decisions, by our count: system A received a passing grade on six problems (1, 2, 3, 5, 7 and 9), systems B and C on five each, system D on one. No submission passed on problems 4, 8 or 10.
- "most notably Problem 4 (metric geometry), where no system made substantial progress"
- "AI systems tended to perform best when a problem was structurally similar to results already in the literature."
- "At present we do not have concrete proposals for devising experiments that would measure the ability of AI systems to produce interesting new conjectures, or useful mathematical definitions and frameworks."

**[FP3]** First Proof, press release on the third batch, 14 October 2026. https://1stproof.org/third-batch-press-release.html
- "First Proof tested five AI systems on ten research mathematics problems"
- "which were known to have solutions of at most 12 pages"
- "Thirty expert reviewers met at Carnegie Mellon's Institute for Computer-Aided Reasoning in Mathematics (ICARM) on October 8 and 9 to grade the anonymized solutions for correctness, exposition, and attribution of prior work."
- "All testing took place between October 2 and 5, with 24 hours for each system and no human input."
- "The ProofCouncil harness and the underlying OpenAI model each answered two more problems correctly than in the previous batch, reaching 9 of 10 and 7 of 10 respectively."
- "ProofCouncil and OpenAI respectively cost $1,888 and $36"
- The first of those is built on the second: "the ProofCouncil harness, which uses Astra as a base model"
- What the release means by a harness: "Software built around an AI model that breaks a problem into steps, checks work and calls the model or models many times. The same model can perform very differently in different harnesses."
- "Each of the 10 questions in the benchmark was solved correctly by some system, setting aside citation and exposition issues."
- "Exposition remains generally weak: even the top system ProofCouncil had a third of its responses receive negative average scores."

**[Epoch-Erdos]** Epoch AI, FrontierMath Erdős benchmark page. https://epoch.ai/benchmarks/frontiermath-erdos Read 3 December 2026.
- "All 68 problems in FrontierMath Erdős were open when we created the benchmark in August 2026. Since then, 17 of them have been solved."
- That count is not of AI solutions alone: "We list every problem that anyone has solved, whether or not AI was involved."
- "Each model gets one attempt per problem, with a budget of $300 and 72 hours of working time."

**[Epoch-Open]** Epoch AI, FrontierMath Open Problems page. https://epoch.ai/frontiermath/open-problems Read 3 December 2026.
- "potential solutions can be checked for accuracy by a bespoke computer program, which we call a verifier"
- "We hold a high bar for considering a problem “solved by AI”, in particular requiring that the core ideas of the solution be unambiguously contributed by AI."

**[Epoch-EBR]** Epoch AI, EBR-bench page. https://epoch.ai/benchmarks/ebr-bench Read 3 December 2026.
- "Models repeatedly play Earthborne Rangers, a campaign-style board game in which a player explores a wilderness landscape, overcoming obstacles and pursuing objectives."
- "We chose this game because it is relatively obscure, so models are unlikely to have memorized it during training"
- "In our early experiments, we saw little evidence of learning from experience: scores stay roughly flat over repeated play, well below an expert human baseline."
- "As of the release of GPT-6 Astra, we now observe above-median-human average performance, and occasionally top-human performance, from frontier models."
- "A single playthrough of the segment we evaluate takes an experienced human 2–4 hours, and mastering the game can require dozens of playthroughs."
- "The top score from any human so far is 21 out of 21."
- "Participants played in conditions as similar to the AI agents as possible."

**[ClockBench]** ClockBench page. https://clockbench.ai/ Read 3 December 2026.
- "ClockBench evaluates whether models can read analog clocks - a task that is trivial for humans, but many AI models struggle with."
- From the table: top human accuracy 95%, average human 90.7%, top model 87.8% (Claude Fable 5.2 Max).

**[IMO26]** AFP, *AI catches up with humans to score 100% at top maths contest*, The Star, 23 July 2026. https://www.thestar.com.my/tech/tech-news/2026/07/23/ai-catches-up-with-humans-to-score-100-at-top-maths-contest
- "Two Chinese tech companies, Huawei and Xiaohongshu, said their AI models each achieved 100% on the questions given to human hopefuls at this month's International Mathematical Olympiad (IMO)."
- "In 2025, models made by the likes of Google and OpenAI reached gold-level scores for the first time"
- This is a news report of the companies' own statements.

**[OpenAI-NS]** OpenAI, announcement of a Navier–Stokes result, 8 September 2026. https://openai.com/index/navier-stokes-solution/
- "Our system produced an analytical proof and a Lean formalization that an initially smooth fluid at rest can develop a singularity in a finite time."
- "the group that produced the Navier–Stokes resolution involved on the order of 10,000 concurrent agents"
- This is the company's own announcement about a model that is not public.

**[NPR-NS]** NPR, *Mathematicians learn little from AI completing unsolved problem*, 22 September 2026. https://www.npr.org/2026/09/22/nx-s1-5968588/openai-navier-stokes-problem-mathematicians-learn-little
- "Although they believe the proof to be technically correct, the dense, 166-page manuscript drafted by AI is proving to be a difficult read."
- "But mathematicians say that, so far, humanity has learned very little from the solution the company's AI model purportedly found."
- "So far it's been very difficult to really extract any human understanding from this new AI proof", said by James Maynard, a mathematician at the University of Oxford, as the article reports it.

## Tools

**[Kassis26]** T. Kassis and others, *Scientific Agent Skills: A Library of Procedural Knowledge for Research Agents*, arXiv:2609.00065, 2026. https://arxiv.org/abs/2609.00065
- The write-up was drafted under the rules of the scientific-writing skill from this library: no invented evidence, every claim tied to a checked source, misses kept.
