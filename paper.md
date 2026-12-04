# Whether people can solve a problem that language models cannot is decided by what each side may use, and we found no theorem that gives one once the model has memory, tools and time.

*Written by an AI model and reviewed by a second AI model, on a question set by the author. The part on accountability says who did what. No check by a person is on record for any result in it.*

## Abstract

Whether there is a problem that people can solve and language models cannot is decided by what each side may use: of the twelve proved limits we examined, eight no longer apply once a model is given steps, memory, a tool or a different way of training, and the other four bind people as well unless people can do what no program can (for one of the four that is our reading of its proof), so none gives one problem that a person with paper solves and every model run in a loop with memory and tools fails. Our predictions were committed before any search or proof: the one about the literature held by its own test though its wording was too narrow, all nine mathematical statements were proved in Lean as stated, and of five about the public record three held and two failed, both because we expected people to be further ahead than they were (we forecast a best ARC-AGI-3 score under 50%, and the leaderboard showed 81.2% with one harness and 100.0% with another). The strongest candidate for a counterexample was a 2026 theorem that an accurate and trusted AI system leaves "task instances which are easily and provably solvable by a human but not by the system", and on our reading of its proof it gives each such system an instance of its own, which any other solver that trusts the system could settle, a program as well as a person; the reviewing model filed 10 points as wrong in its 8 rounds on the plan and on the pieces this write-up was put together from, all since fixed, and no check by a person is on record for any claim. With a checker that a program can run, what either side reaches is set by its chance per attempt and its budget of attempts, and the claims stop where there is no such checker, which covers choosing a problem and judging a result; they also rest on a search that can miss and on one day's reading of reports we did not audit, in which people were still ahead at the very top of long optimisation contests, in judgment without quick feedback, in learning a new game from a few plays, and in writing proofs that other people can learn from.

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

### 1. What the four words mean, and the answer under each reading

#### Two one-line answers

The question is whether there are problems that humans can solve but LLMs cannot. Our difficulty is that it can be answered in one line, in either direction.

The line that says no: take any single question a person has answered correctly. A model whose weights store that answer returns it. So some LLM answers it too.

The line that says yes: a model reads a bounded window of text and has nowhere else to write. A person with paper can keep counting past any bound. So there is a counting task on which the person stays right for as long as you like, and the model at some point goes wrong.

Both lines are correct, and both are proved below. They disagree because they give "LLM" two different meanings. So we fix the meanings first, then give the answer under each.

#### The four words

A **problem** is a question together with a rule that marks an answer right or wrong. We call the rule the checker. A checker is mechanical when a program applies it, as a proof checker or a test suite does. Otherwise it is a judgment, as when a referee reads a proof. A problem can be a single instance ("prove this statement") or a family, which is a rule to be followed for every input of every length ("say whether n is a perfect square, for every n").

To **solve** a problem within a budget is to produce an answer the checker accepts, with at least a stated probability, while spending no more than the budget. The budget counts attempts, steps, memory and money. "In principle" means the budget is unlimited.

For the **person** we use three readings.

- H1 is a person working in their head, with nothing to write on.
- H2 is a person with as much paper and time as the task needs. Nobody has that, but it is the reading Turing used to define what can be computed. His "computer" is a person following rules with a pencil, and what he bounds is the person, while the paper is unlimited: "We will also suppose that the number of states of mind which need be taken into account is finite." [Turing36]
- H3 is a person or a community with the budget they really had: an afternoon, three months, a century.

For the **LLM** we use three readings that mirror them.

- L1 is the bare model: fixed weights and a bounded window. It may generate as many tokens as it likes, but it chooses each one from the last N tokens only, by a fixed rule or with a pseudo-random generator, and it has nowhere else to write.
- L2 is the same model run in a loop, with memory it can write to and read back, tools such as a code interpreter or a proof checker, and as many steps as the task needs.
- L3 is a real system with a real budget in dollars and hours.

None of the three says how the weights were trained. A limit on one way of training is a limit on a recipe, and it leaves these readings open to a model trained another way.

Two more readings make the question empty. "Any setting of the weights" lets the model be a table of stored answers. "A person who was told the answer" does the same on the other side. We name them so they can be set aside.

#### Figure 1: the answer under each reading

Each row asks the same question, "is there a problem the person can solve and the LLM cannot?", under one pairing of readings. The figure is drawn as a table, and the tables after it are numbered from 2.

| Reading of "LLM" | Reading of "human" | Answer | Why | What it rests on |
|---|---|---|---|---|
| Any setting of the weights | Any | **No**, for a single instance that has an answer and for any finite list of instances. The argument stops at a family | A network large enough for the list can store its answers | Lean: `some_model_solves_iff`. A transformer can memorise a finite set [Kajitsuka24] |
| L1, the bare model | H2, a person with paper | **Yes** | The model has finitely many configurations and a fixed rule, so its output must fall into a cycle. The person can count without bound | Lean: `window_model_repeats`, `finite_state_cannot_mark_squares`, `counter_marks_squares` |
| L1, the bare model | H1, a person without paper | **No theorem we found, either way** | If a person's states of mind are finitely many, as Turing assumed, both have finitely many configurations, and the theorem that limits one limits the other | The same Lean theorems, and Turing's assumption about states of mind [Turing36] |
| L2, the model in a loop with memory | H2, a person with paper | **No theorem we found gives one problem the person solves and every such model fails** | Each proved limit we examined is of one of three sorts. It is about a model denied steps, memory or a tool, which L2 has. Or it is about one way of training, which no reading here fixes. Or it binds every program, or every solver that is accurate and trusted, and then it binds a person too unless people can do what no program can | Section 2 |
| L3, a real system and budget | H3, real people and budget | **A dated list**, short on 3 December 2026 among benchmarked problems with a mechanical checker | With a checker, reach is set by the chance per attempt and the budget. The record changes by the month | Sections 3 and 4 |

The first two rows are the two one-line answers. Each comes from one reading of "LLM", and the rest of this section proves them. The last two rows are where the question is still open in any useful sense, and sections 2 to 4 are about them.

#### Why "any setting of the weights" makes the answer no

Suppose "an LLM" may be any model at all. A model, at its barest, is a function from problems to answers. Then the statement "some model answers problem p correctly" says exactly that p has a right answer, because the model that returns that answer is one of the models. In Lean this is `some_model_solves_iff`, and its proof is one line.

Nothing in that proof uses what the function is made of. For a finite list of problems the function can be a real network, sized to fit the list: one-layer transformers "have a memorization capacity for finite samples" [Kajitsuka24].

For a family the argument stops. `lookup_table_solves_all` does give one function that is right on every problem with a right answer, but that function is arbitrary, and no finite set of weights need compute it. For a model with a fixed window the failure can be proved outright: `window_misses_parity` says that no function of the last N bits, and so no setting of the weights of a model that sees only those, gets the parity of every input right. The parity of a string of bits is whether it holds an odd or an even number of ones. So the one-line no covers every single instance and every finite benchmark, and it does not cover a family.

Cryptographers met the same trap. One would like to call a hash function collision-resistant when no efficient program outputs two inputs with the same hash. But such inputs exist, so "there is always a simple and compact algorithm that outputs a collision: the algorithm that has one “hardwired in.”" [Rogaway07] The definition fails for the same reason our question does. It asks whether a solver exists, when what matters is whether anyone can build it without already holding the answer.

This tells us how the question has to be asked. The one-line no comes from naming the problem first and then choosing the model. So the model has to be fixed before the problem is posed, or the problem has to be a family, or we have to count what the solver was given. A benchmark whose problems and answers are public runs into the same trap once models have been trained on them, which is why several of the tests in section 4 keep their problems or their solutions private.

#### Why a bounded window makes the answer yes

Take the bare model, L1, choosing each token by a fixed rule. At any moment the only thing that decides what it does next is its window, the last N tokens. If the vocabulary has V tokens, there are V^N possible windows and no more. The model's next window is fixed by its present one. So within V^N steps it must come back to a window it has already been in, and from then on it repeats the same stretch of output forever.

In Lean, `finite_configurations_repeat` proves this for any deterministic process with K configurations: the steps before the repeating stretch, plus the length of the stretch, number at most K. `window_model_repeats` is the same statement for a model that reads its last N tokens, with K = V^N.

Now pick a task whose right answer never settles into a cycle. The simplest we know is to mark the perfect squares: for n = 0, 1, 2, 3 and so on, write 1 if n is a perfect square and 0 if not. The answer begins 1, 1, 0, 0, 1, 0, 0, 0, 0, 1. As a problem in our sense it is a family, with one instance for each n: are the first n marks right? The gap between one square and the next keeps growing, so no repeating stretch can match the answer for long: add any fixed period to a large enough square and you land strictly between that square and the next one. That is `squares_not_eventuallyPeriodic`. Put the two facts together and no deterministic process with finitely many configurations marks exactly the perfect squares (`finite_state_cannot_mark_squares`), the bare model included (`window_model_cannot_mark_squares`).

A person with paper does it with two numbers. Keep k, the square root reached so far, and r, how far past k × k the count has gone. Start both at zero. At each step, if r is less than 2k, add one to r. Otherwise add one to k and set r back to zero. Write 1 whenever r is zero. `counter_marks_squares` proves that this rule marks exactly the perfect squares.

Look at what the person used. The rule has two branches and never changes. What grows is the two numbers on the paper. So the yes in this row has nothing to do with insight. Give a model that can follow a two-branch rule a place to keep two growing numbers, and it can run the same rule. That is reading L2, and it is why this row's answer does not carry over to the next one. Schuurmans made the general point. On one side, "Any deterministic language model that conditions on strings of bounded length is equivalent to a finite automaton, hence computationally limited." On the other, "an existing large language model, Flan-U-PaLM 540B, can be combined with an associative read-write memory to exactly simulate the execution of a universal Turing machine" [Schuurmans23]. A universal Turing machine is a single machine that can carry out any program.

The same theorem cuts the other way. If a person's states of mind are finitely many, as Turing assumed, and each state of mind fixes the next, then a person without paper is also a process with finitely many configurations, and cannot mark the squares forever either. So the bare model against a person without paper is a contest between two finite machines, and no theorem says which one runs out first.

It is a result of principle. For a vocabulary of 100,000 tokens and a window of 1,000,000, the number V^N has about five million digits (`analysis/figures.ipynb`, section 1). The cycle is guaranteed, and no experiment will ever run long enough to meet it. What the theorem shows is the kind of limit a bounded window is: a limit on memory, which memory lifts.

It covers a model that picks its next token by a fixed rule. It also covers a model whose "random" choices come from a pseudo-random generator, because the generator's state can be counted as part of the configuration, which makes K larger and leaves it finite. It does not cover a model fed true randomness, and we do not claim the result there.

A bounded window does bite in practice in a plainer way, when the input is longer than the window or the surrounding program trims what the model sees. `window_misses_parity` is the simplest case: a reader that sees only the last N bits gives the wrong parity for some input of N + 1 bits. `one_bit_reader_computes_parity` proves the remedy: a reader that carries one bit forward gets every input right. Section 4 shows something close to this on a current benchmark. A harness is the program around a model that hands it the task and decides what it keeps between steps. Under a harness that discards the model's reasoning after every action and trims its history [Epoch-ARC3], the same models score far lower than under one that "preserves opaque reasoning state between requests and uses compaction for longer conversations" [ARC-Astra].

### 2. The limits that have been proved, and what each one restricts

Section 1 left one question of principle. Take a model run in a loop, with memory it can write to, tools, and as many steps as it needs (reading L2), and a person with paper (reading H2). Is there a theorem that gives a problem the person can solve and no such model can?

The literature seems to offer many. There are papers proving that transformers cannot recognise simple languages, that LLMs must hallucinate, that an accurate AI system cannot reason at a human level. Our difficulty was that the theorems are about different objects, and the object is easy to lose in the headline. So we asked the same thing of each one: what, exactly, does it restrict?

In every case we examined, the answer was one of two things. Some theorems are about a model that is denied something it could be given. We call the thing an allowance, and four of them turn up: steps the model may take before it answers, memory it can write to and read back, a tool such as a way to look a fact up, and a different way of training. By the last we mean a different procedure or objective, such as showing the model intermediate steps. We do not mean writing the answers into the weights, which is the reading section 1 set aside. Such a theorem no longer applies once the allowance is given back. The other theorems have proofs that use nothing about what the solver is made of. They need only that a program can carry it out, or in one case that others assume it is accurate. They bind a person in the same position too, unless a person can do what no program can.

#### Table 2: every limit we examined

| Limit | What it says | What it restricts | What lifts it, or who else it binds |
|---|---|---|---|
| [Hahn20] | Self-attention "cannot model periodic finite-state languages, nor hierarchical structure, unless the number of layers or heads increases with input length" | One pass through a transformer of fixed size | Steps. A number of intermediate steps in proportion to the input "adds a clear new ability (under standard complexity conjectures): recognizing all regular languages" [Merrill24], and the finite-state languages are the regular ones. Polynomially many steps cover hierarchical structure as well (third row) |
| [Hao22] | Two kinds of hard-attention transformer "can only recognize formal languages in the complexity class AC0". AC0 is the class of problems solved by circuits of polynomially many AND, OR and NOT gates whose depth stays fixed however long the input is | One pass | Steps. A hard-attention transformer that may go on generating "is Turing complete", if its numbers have unlimited precision [Perez21] |
| [Merrill23] | Transformers of logarithmic precision "can be simulated by constant-depth logspace-uniform threshold circuits", which are again circuits of fixed depth and polynomially many gates, where a gate fires when enough of its inputs are on | One pass | Steps. With polynomially many intermediate steps a closely related model recognises "exactly the class of polynomial-time solvable problems" [Merrill24] |
| [Chen24] | "any L-layer decoder-only transformer needs a polynomial model dimension", a width that grows with the length of the input, "to perform sequential composition of L functions over an input of n tokens". Proved without relying on any conjecture | One pass at a fixed depth | Steps. The same paper shows "a task that becomes exponentially easier with chain-of-thought", its name for writing intermediate steps |
| [Sikka25] | "beyond a certain complexity, LLMs are incapable of carrying out computational and agentic tasks" | The operations inside one response of bounded length | Steps. The argument counts the operations in one response. Of models that think first it says "the token budget for reasoning steps is far smaller than what would be necessary" |
| [Abbe24] | Targets "with high globality cannot be learned efficiently" by a transformer trained from scratch. Globality is high when no small group of input tokens, even together with a count of how often each token occurs, carries more than a trace of information about the answer. Shown by experiment, and proved under added assumptions | One way of training | A different way of training. Scratch space alone does not help: "agnostic scratchpads cannot break the globality barrier". Training that shows the intermediate steps does: "educated scratchpads can break the globality with intermediate steps" |
| [Schuurmans23], [Qiao26], [Koohestani26], and section 1 | A model that reads a bounded window is a finite automaton, a machine with a fixed, finite set of configurations | Memory | Memory. With memory it can write to and read back, an existing model simulates a universal Turing machine [Schuurmans23] |
| [Kalai24] | A calibrated language model, one whose "probabilities can be interpreted as accurate confidences in its own predictions", must sometimes state falsehoods about facts "whose veracity cannot be determined from the training data" | A model that answers from its training data alone and was trained to be calibrated | A lookup, or further training. The authors say the result "should not be taken to mean that hallucination is inevitable" |
| [Xu24] | "hallucination is inevitable for any computable LLM" | Every program that answers | Binds every solver a program can carry out. A solver that declines is outside it: "If an LLM never answers, then it will never hallucinate." |
| Turing's theorem, in Mathlib | No program decides which programs halt | Every program | Binds every solver a program can carry out |
| Gödel's first theorem, cited. Its halting form is `sound_listable_solver_misses` | A solver whose claims about halting are all true and can be listed by a program misses a true one | Every program | Binds every solver a program can carry out |
| [PS26] | A system that is accurate and trusted "cannot be a human-level reasoning system" | Any solver that others assume to be accurate | On our reading, binds a person in the same position. The authors say they do not aim at a separation |

Of the twelve rows, eight are about a model denied an allowance: steps in five, a way of training in one, memory in one, and a lookup or further training in one. Three bind every program. The last binds any solver, person or machine, that is accurate and assumed to be accurate. None gives one problem that a person with paper has been proved to solve and that every model in a loop with memory and tools fails. Halting is one problem that every such model fails, and nothing proves that a person with paper can solve it.

This was predicted before the search. Prediction A1 in `records/predictions-before-search.md` said every theorem we found would be of one of two kinds, and it named what would count as a miss: a theorem that covers a model in a loop with unbounded memory and tools, is not true of every program, and rests on a mathematically stated property of people. We found no such theorem, so A1 held by its own test. Its wording was too narrow in one respect. It said a limit of the first kind stops holding "for the same model run in a loop with scratch memory". For [Abbe24] the remedy is in the training, and for [Kalai24] it is a lookup or further training. Our list of four allowances was drawn up after reading those two papers. That part is hindsight and should be read as such.

The table is what we examined, and no more. We did not examine arguments from physics. Penrose went on from the Gödel argument to claim "that consciousness must somehow arise from the quantum realm" [IEP-LP], and we did not look at that claim. We looked at one result on what training can learn [Abbe24], and there are many others. A theorem we did not find could still break the claim.

#### The first kind: an allowance

The first four rows are about a model that must answer at once. Merrill and Sabharwal describe that setting as transformers "that answer immediately after reading their input" [Merrill24]. The fifth row counts the operations in one response of bounded length, and it gives way to the same allowance. A transformer of fixed depth does a fixed number of rounds of computation however long the input is, and some problems need more rounds as the input grows. For the simplified models of [Hahn20] and [Hao22], and for the composition task of [Chen24], that is proved outright. For [Merrill23] the examples rest on an unproved conjecture of complexity theory: if some problems solvable in polynomial time cannot be solved in logarithmic space, "then transformers cannot even accurately solve linear equalities".

Give the model steps and the picture changes. A model that writes intermediate tokens and reads them back is doing more rounds of computation, one per token. Merrill and Sabharwal ask whether this adds power and "show that the answer is yes, but the amount of increase depends crucially on the amount of intermediate generation". With polynomially many steps, their model of a transformer recognises exactly the problems solvable in polynomial time [Merrill24]. Chen, Peng and Wu prove a limit for one pass and, in the same paper, "a provable advantage of chain-of-thought" [Chen24].

Steps still happen inside the window, and section 1 showed what a bounded window costs. A second allowance removes that cost. Schuurmans connected an existing language model to an external memory and showed that it could then simulate a universal Turing machine, and that "it does not require any modification of the language model weights" [Schuurmans23]. Qiao and co-authors prove both halves in one paper: "a single fixed finite precision transformer cannot memorize certain Turing machines with inputs of arbitrary length", and "for any Turing machine T, there exists an agent that can memorize T and is computationally the same as T" [Qiao26]. Koohestani and co-authors sort agents by the memory they are given. With bounded memory, the set of action sequences an agent can produce is regular, which means a finite automaton could produce it. With "unbounded read/write memory" that set falls in the widest class there is for programs, the recursively enumerable sets [Koohestani26]. Our own small case of this is in section 1: no deterministic process with finitely many configurations marks the perfect squares, and a fixed rule with two counters does (`finite_state_cannot_mark_squares`, `counter_marks_squares`).

Two conditions sit under the word "universal". The loop gives nothing to a model that cannot follow a table of rules. Schuurmans showed that one existing model can, and with a code interpreter as a tool the interpreter does the computing and the model only has to write the program. The second condition is an idealisation, and it is the same one as the person's unlimited paper: no real system has unbounded memory. What the results show is that a model in a loop, like a person with paper, reaches everything a program can compute. Whether the person reaches further is the subject of the rest of this section.

The last two rows of this kind are lifted by other allowances. Abbe and co-authors show that a transformer trained from scratch on questions and answers alone does not learn certain targets efficiently, and that training which shows the intermediate steps does [Abbe24]. That is a limit on one recipe for training. It does not bound what a trained model can do.

Kalai and Vempala show that a language model which meets a calibration condition will sometimes state falsehoods about facts its training data does not settle [Kalai24]. The bound is statistical, and they say it has "nothing to do with the transformer LM architecture". It would hold for any generator that met the same condition from the same data. They also say what lifts it. Further training can lower the rate, through "procedures that reduce hallucination rates at the cost of reducing calibration as well". A lookup can too: the analysis "justifies the mitigation of consulting a fact database at generation time".

So none of the limits of the first kind reaches L2. Each is about a model that was denied steps, memory, a tool or a kind of training.

#### The second kind: every program

Once a solver can carry out any program, the limits left on our list are the limits of programs. The oldest is Turing's: no program decides, for every program, whether it halts. Mathlib proves this (`ComputablePred.halting_problem`), and we use that proof without having written it.

The form that matters for our question is this. Call a solver anything that makes claims of the kind "this program never halts". Suppose every such claim it makes is true, and suppose a program could list its claims one after another. Then some program never halts and the solver never says so. This is `sound_listable_solver_misses`. It makes sense for a simple reason. If the solver did claim every program that never halts, we could decide halting: run the program and the list side by side, and wait for the program to stop or for its name to appear. Turing's theorem says we cannot.

This is the form of Gödel's first incompleteness theorem that follows from Turing's work. Gödel's own version says that "if a formal system (in which we can prove a suitable amount of number theory) is consistent, the Gödel sentence is true but unprovable in the system" [IEP-LP]. We cite it and do not re-prove it.

Who is such a solver? A formal proof system is one, if everything it proves about halting is true. A model in a loop is one on the same condition: it is a program, so a program can list what it asserts. A person is one if a program could list everything that person would ever assert, and all of it is true. A solver that fails the condition about truth has already asserted a falsehood. So the theorem binds people and machines alike, unless human reasoning cannot be carried out by any program.

The program a solver misses depends on the solver, and a different solver may well name it. So this theorem gives each solver a blind spot of its own. It does not give one program that every machine misses and a person names. This is the reverse of the one-line no in section 1. There the problem was named first and a model was chosen to fit it. Here the solver is named first and a problem is built against it. Neither order says anything about people against machines, because the first works for any answer a person has given, and the second works against a person as well.

To get one problem that every program fails, take the whole family: decide, for every program, whether it halts. No program does that. Whether a person with paper can is the open question, and Gödel saw exactly this fork. In 1951 he stated the consequence of his theorem as a choice between two alternatives: "Either mathematics is incompletable in this sense, that its evident axioms can never be comprised in a finite rule, that is to say, the human mind (even within the realm of pure mathematics) infinitely surpasses the powers of any finite machine, or else there exist absolutely unsolvable diophantine problems of the type specified." [Feferman06] He believed the first alternative and claimed only the choice: "he stated his conclusion from the second incompleteness theorem only as a disjunction, despite his personal conviction that mind is not equivalent to a finite machine" [Feferman06]. Under the first alternative, people beat every machine. Under the second, some problems are beyond people too, and the theorem does not say which of the two holds.

#### Why the argument from Gödel does not separate people from machines

Lucas, and later Penrose, tried to get the first alternative out of the theorem. In the words of a standard summary, "The argument claims that Gödel's first incompleteness theorem shows that the human mind is not a Turing machine, that is, a computer." [IEP-LP] Suppose someone says the mind is a machine with specification S. Then "Lucas then refutes this thesis by producing S's Gödel sentence, which we can see is true, but the Turing machine cannot." [IEP-LP]

The step the objections go for is "which we can see is true". The theorem gives the truth of the sentence on a condition, that the system is consistent. So to see that the sentence is true, the person must know the system is consistent. If the system in question is the person's own reasoning, the person must know that their own reasoning is consistent, and the objection is that "we cannot establish our own consistency, whether we are consistent or not" [IEP-LP]. A machine is in the same position about itself.

Whiteley made the symmetry concrete with one sentence: "Lucas cannot consistently assert this formula." [IEP-LP] The sentence is true, because if Lucas asserts it he contradicts himself. So Lucas is the one person who cannot consistently assert it, and everyone else can. That is the situation Lucas said only machines were in.

The Lean theorem `diagonal_wrong_or_silent` is this step with everything else stripped away. Suppose each solver s has a statement d(s) that is true exactly when s does not assert it. Then every solver either asserts something false or leaves something true unasserted. `sound_solver_silent` adds that a solver which asserts only truths leaves its own d(s), which is true, unasserted. The proof takes two cases and never asks what a solver is, so people and machines enter it as the same kind of thing.

What the Lean theorem does not do is build the statement d(s). For a formal system that is Gödel's construction, and for a person it is a sentence like Whiteley's. We cite both and prove neither.

The author's remark that Gödel's theorem is directly analogous to LLMs fits this theorem well. It leaves a solver two ways out: say something false, or stay silent about something true. A proof system built never to prove a falsehood takes the second way, and that is incompleteness. A language model that always answers takes the first way, and that is what Xu and co-authors prove under the name of hallucination. Their proof uses the same method ("we will use the diagonalization argument in our proof"), and they note the other way out in so many words: "If an LLM never answers, then it will never hallucinate." [Xu24] These are the two branches of one argument, and a person is offered the same two.

#### The closest call

One recent theorem reads at first like the counterexample we were looking for. Panigrahy and Sharan prove: "If an AI system is accurate and trusted by some set of individuals H, then it cannot be a human-level reasoning system." [PS26] They add that for such a system "there are task instances which are easily and provably solvable by a human but not by the system".

In the proof, a system is accurate "if it does not make any false claims", and trusted by a group if each member "has the assumption that the system is accurate". The authors write a program that asks the system about that very program and then does the opposite of what the system says: "If A outputs that Gödel program is well-behaved, then the program enters an infinite loop." A program is well-behaved "if it terminates on every input". So an accurate system can never say this one is well-behaved, because saying so would make it false. But then the program stops at once, so it is well-behaved. The people who trust the system can prove that, because their proof is allowed to start from "the system is accurate".

Does this hand us what the question asks for? It gives one instance for each accurate system, built from that system's own code. The system cannot settle it. Anyone else who takes the system's accuracy as given can, and the argument they need is the short one above. It is our reading that another program could run that argument as well as a person can, so the instance separates one system from everyone who trusts it, and does not separate machines from people. The people's answer is also right only if their assumption is. For a system that sometimes makes a false claim, the theorem says nothing.

Put a person in the system's place and the same thing happens. Ask them a question about their own answer, as Whiteley did. Anyone who assumes the person is accurate can settle it, and the person cannot. The authors point the same way. Their goal "is distinct from that of Penrose and Lucas, and we do not aim to show a separation between any AI system and human reasoning", and they note the standard objection to Penrose and Lucas, "that humans also cannot be certain that their own reasoning process is sound" [PS26].

So the theorem is a limit on any solver that is both accurate and assumed to be accurate, and we count it with the second kind.

#### What this section does and does not show

It shows that the search found no theorem giving one problem that a person with paper solves and every model in a loop with memory fails. The two best-known routes to one, single-pass bounds and Gödel's theorem, stop short for reasons that can be stated exactly. The first is about a model denied steps. The second binds a person as it binds a program, unless people can do what no program can.

It does not show that people and such models are equal. Equality needs the assumption that human reasoning can be carried out by a program, which is the denial of Gödel's first alternative. It is unproved, and nothing here adds to the case for it.

It also says nothing yet about cost. A model that can in principle carry out any program may need more steps than anyone can pay for. That is the subject of the next section.

### 3. What a checker and a budget can reach

Section 2 ended on the words "in principle". A model in a loop can carry out any program, and so can a person with paper. Our difficulty is that this says nothing about which problems either of them will solve this year. The program that solves a hard problem has to be found first. A model finds it by producing candidates, and most candidates are wrong.

The key insight is that a mechanical checker changes what a solver has to be good at. Without a checker, the solver has to be right. With one, it has to be right once, because the checker picks the right attempt out of the wrong ones. A small chance per attempt then becomes a large chance overall, at a price in attempts, and the price can be worked out.

#### Attempts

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

#### Trying candidates in order

Independent sampling can waste attempts by drawing the same candidate twice. A solver that can rank its candidates and try each one once gets a guarantee of another kind. Suppose the model gives each candidate answer a probability, and one particular right answer gets π. Then at most 1/π candidates are rated at least as probable as that answer (`rank_le_one_div_prob`), so trying them from most probable to least reaches it within 1/π tries. This needs no luck and no independence. Here π is the probability of a single right answer. A problem can have many right answers, each improbable, that add up to a fair chance p per attempt. Independent draws gain from the sum. Trying candidates in order is only promised the largest single one. Orseau and co-authors carried the idea over to searching a tree of partial answers, guided by a policy that gives each branch a probability. Theirs is "an adaptation of Levin search's theorem [Solomonoff, 1984] to tree search problems", and it bounds the work before reaching a goal by the goal's depth divided by the probability the policy gives it [Orseau18].

So the number that matters is the probability the model gives to right answers. A model that puts one in a million on them is about a million tries away. A model that puts nothing on them is out of reach at any budget, and the first inequality already says so, because k times zero is zero.

#### Long tasks

A proof or a program is a chain of steps, and a chain is where the arithmetic turns harsh. Take a task of n steps and a solver that gets each step right with chance q, independently.

With a check only at the end, one attempt gets all n steps right with chance q^n (`prob_every_draw`). At q = 0.9 and n = 100 that is about 3 in 100,000. Nine steps in ten is a good solver, and it almost never finishes a hundred-step task in one go.

With a check after every step, a failed step can be tried again by itself. Give each step up to m independent tries. Then all n steps succeed with chance (1 − (1 − q)^m)^n (`prob_checked_chain`), which is at least 1 − n × (1 − q)^m (`prob_checked_chain_ge`). How many tries are enough? Pick a chance of failure ε, above zero, that we are willing to accept. For a task of at least one step, if m × q is at least the natural logarithm of n / ε, the chance of failure is at most ε (`prob_checked_chain_ge_of_tries`). The tries per step that are enough grow like the logarithm of the length of the task, so they hardly grow at all.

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

#### Does the arithmetic fit real systems?

The theorems are about idealised attempts, and four published reports suggest that real systems behave the same way.

Brown and co-authors sampled models many times on each problem and found that "coverage – the fraction of problems that are solved by any generated sample – scales with the number of samples over four orders of magnitude". In coding and formal proofs, where a program can check an answer, "these increases in coverage directly translate into improved performance". In fields without such a check, the common ways of picking one sample out of many "plateau beyond several hundred samples and fail to fully scale with the sample budget" [Brown24]. That last finding is the other half of the key insight, since without a checker extra attempts stop paying.

Google DeepMind's proof-search system "autonomously resolved 9 of 353 open Erdős problems at the per-problem cost of a few hundred dollars". The authors add that "A basic agent alternating LLM-based generation with Lean-based verification replicated the Erdős successes but proved costlier on the hardest problems." [Nexus26] Generating, checking and repeating was enough for those problems. What the more capable system bought was a lower price on the hardest ones.

In the third First Proof test of research mathematics, one model asked directly solved 7 of 10 problems for $36. A harness built on the same model solved 9 of 10 for $1,888. The organisers describe a harness as software that "breaks a problem into steps, checks work and calls the model or models many times" [FP3]. That is 52 times the cost for two more problems (`analysis/figures.ipynb`, section 6). This case is looser than the two before it. The release does not say that the harness checked its work with a proof checker, and the answers were graded by referees. What it shows is many calls and internal checks buying two more problems, at a price.

OpenAI's announcement of a proof about the Navier–Stokes equations reports "a Lean formalization" of the result, and says the group that produced it "involved on the order of 10,000 concurrent agents" [OpenAI-NS]. This is a company's own account of a model that is not public.

Zhao and co-authors work out arithmetic of the same kind for agents whose checker can itself be wrong [Zhao26]. We did not need that case here and did not prove it.

#### What this section does not show

Nothing in these inequalities mentions a model. A person with a checker gains from attempts in exactly the same way. In this frame a person and a model differ in three numbers: the chance per attempt, the cost of an attempt, and how many attempts can run at once. A model's attempts cost dollars and run side by side. A person's attempts cost hours or days and mostly run one after another. A person's chance per attempt on a hard problem may be much higher. The frame does not say who wins on a given problem. It says what to measure, and it says that a comparison which leaves out the budgets has left out the main thing.

The chance per attempt has to be above zero. If a model never produces the idea a problem needs, no budget helps. A small chance also cannot be told apart from zero without spending about 1/p attempts, because the first inequality says that far fewer attempts will almost surely all fail. So "out of reach" can only be shown for a stated budget.

Independence is an idealisation, in two ways. For one problem, fresh samples from fixed weights are independent draws with the same chance p, as flips of one biased coin are, and there the formulas hold. What the shared weights fix is p itself, which may be tiny or zero. The draws stop being independent when attempts share context or earlier steps, as they do inside a harness or a run of retries, and when answers are not sampled afresh. The upper bound does not need independence, and the lower bound does.

The second way concerns benchmarks. A benchmark pools problems whose chances differ, and the expected share of problems solved is then at most what the formula for one problem gives for the average chance (`pooled_coverage_le`). If half the problems have a chance of 2 in 100 and the other half have none, the average is 1 in 100, and a hundred attempts at each solve 43% of them on average where the formula for the average says 63% (`analysis/figures.ipynb`, section 2).

Without a mechanical checker none of this applies. Much of mathematics and machine learning has no such checker: choosing a problem, framing a definition, judging whether a result matters. The organisers of First Proof say as much about their own test: "At present we do not have concrete proposals for devising experiments that would measure the ability of AI systems to produce interesting new conjectures, or useful mathematical definitions and frameworks." [FP2]

### 4. The record on 3 December 2026

The last row of Figure 1 is a matter of record: with real budgets on both sides, which problems have people solved that no AI system has? Our difficulty is that the record moves by the month and comes from sources of unequal standing. Some are groups that run benchmarks. Some are companies describing their own systems. Some are news reports of what companies said. So we read the record on one day, 3 December 2026, and for each number we say who reports it and what each side was given.

The researcher writing this is a language model, and two rows of the table below report its own model family as the best AI system: ARC-AGI-3 with the Standard harness, and ClockBench. We give those rows as the benchmarks' pages give them.

#### Table 5: the record, test by test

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

#### With a checker, the lists shrank fast

ARC-AGI-3 is the clearest case, because it is checked by program and because it started with people far ahead. Its authors wrote in the spring that "humans can solve 100% of the environments, in contrast to frontier AI systems which, as of March 2026, score below 1%" [ARC3-paper]. Figure 2 shows what happened next.

![Best ARC-AGI-3 score so far during 2026, one line for each of two harnesses. The Standard harness line rises from under 1% to 81.2%. The Provider adapter harness line reaches 99.9% in September and 100.0% in November.](analysis/figures/arc-agi-3.png)

**Figure 2.** The best ARC-AGI-3 score so far, for each of two harnesses, from the leaderboard as read on 3 December 2026 [ARC-LB]. Each dot is one model, and each line follows the best score on each date. The date is the one on the model's card, which may be earlier than the day the score was measured. The rows are in `analysis/data/arc-agi-3-leaderboard.csv` and the figure is drawn in `analysis/figures.ipynb`, section 4.

By 3 December the best score was 81.2% with the Standard harness and 100.0% with the Provider adapter harness. The baseline of 100% is a strong one. It is set by "the upper-median best human by number of actions used" [ARC3-paper], and Epoch AI's review estimates that "the average human tester would only score 48% on the public set" [Epoch-ARC3].

Research mathematics moved the same way, judged by referees and not by program. In June, three of ten First Proof problems got no passing grade from any of four systems [FP2]. In October, with ten new problems, "Each of the 10 questions in the benchmark was solved correctly by some system" [FP3]. The two batches are different problems, so this is no controlled comparison. The organisers report that the best harness and the model under it "each answered two more problems correctly than in the previous batch" [FP3].

#### The same model with two harnesses

The two lines in Figure 2 are the most direct evidence in the record for the idea of this write-up. A harness is the program around a model that hands it the task and decides what it keeps between steps. The Standard harness "enables a model to carry forward notes it chooses to keep" [ARC-Astra]. Under it, in Epoch AI's words, "Reasoning is discarded after every action, and history is trimmed at 175,000 characters, roughly 10-14 frames of memory." [Epoch-ARC3] The Provider adapter harness "preserves opaque reasoning state between requests and uses compaction for longer conversations" [ARC-Astra].

Eighteen models on the leaderboard have a score with both. All eighteen score higher with the harness that preserves their reasoning between steps (`analysis/figures.ipynb`, section 5). For the strongest the gap is large: 70.3% against 100.0% for GPT-6.2 Astra, 62.7% against 99.9% for GPT-6 Astra, 49.8% against 97.5% for Gemini 4 Argon, 81.2% against 97.7% for Claude Fable 5.2. Epoch AI reports the same pattern from its own reading: "every model evaluated at the same effort level under both harnesses scored substantially higher with the 'Provider Adapter' harness" [Epoch-ARC3].

The weights are the same in both columns. What differs is what the model is allowed to carry from one step to the next, which is the memory allowance of section 1. A reader who saw only the Standard column in September would have counted 37 points of the benchmark as beyond the best AI system, when they were beyond that harness.

Two things limit this evidence. The harnesses differ in more than memory, and we cannot separate the parts. And the scores come from the benchmark's organisers and the companies' own interfaces, which we did not rerun.

#### What is still in people's favour

On this record people are still ahead in four places.

The first is the very top of long optimisation contests. In the Al Zimmermann contests the strongest models placed at the 96th to 98th percentile, and in the median contest about four people beat them. In the NanoGPT task the best agent run reached a 15.7% speedup and the strongest recent human record 41% [METR26]. The budgets were not matched in the contests. A model had 48 hours. The participants had about three months, in which METR estimates that a dedicated one "might spend between 90 hr and 180 hr", which is 1.9 to 3.8 times the model's hours (`analysis/figures.ipynb`, section 6), and each contest had 97 to 413 of them searching at once. In the NanoGPT task the budgets were closer, 48 hours against about 60, and the person had AI help with the code. There too the gap is at the top: METR finds that agents "outperform and are cheaper than competent speedrunners". Its own summary is that models were "generally unable to beat the very top performing humans" [METR26]. By the arithmetic of section 3, a gap that appears only at the top, with a smaller budget on the losing side, is what a difference in budget would look like. That reading fits the contests, though the record cannot tell it apart from a difference in ability. It does not fit the NanoGPT task, where the budgets were close.

The second is judgment where feedback is slow or missing. METR reports that "On our tasks which require choices in the absence of clear empirical feedback, AI agents appear to have worse judgment than human experts", and that "This matters especially when feedback is slow or the available tests provide limited evidence that a solution will generalize." [METR26] These are tasks without a quick mechanical checker, where section 3 has nothing to offer.

The third is how much is learned from repeated play. On an obscure board game, one model gained about three objectives over its playthroughs and another "barely learns", while "humans seem to learn much more in fewer playthroughs" [METR26]. The gap is in what is learned from one play to the next. The scores themselves are no longer behind the median person's: frontier models now average above it on that game and occasionally match the top person [Epoch-EBR].

The fourth is writing that other people can learn from. In the third First Proof batch, "Exposition remains generally weak: even the top system ProofCouncil had a third of its responses receive negative average scores." [FP3] After OpenAI announced a machine-made proof about the Navier–Stokes equations with "a Lean formalization" [OpenAI-NS], a news report said of the mathematicians reading it: "Although they believe the proof to be technically correct, the dense, 166-page manuscript drafted by AI is proving to be a difficult read." It quotes one of them: "So far it's been very difficult to really extract any human understanding from this new AI proof" [NPR-NS]. A proof checker accepts a proof whether or not anyone can follow it.

Two smaller gaps complete the list. The best Standard-harness score on ARC-AGI-3 is 18.8 points below the baseline. On ClockBench the top model is 7.2 points below the top human and 2.9 below the average human (`analysis/figures.ipynb`, section 6).

Sort the four by how an answer is checked. The first and third are checked by program. In the contests a model had roughly a half to a quarter of a dedicated participant's hours and faced a field of 97 to 413 people. In the game the models reached the median person's score while learning less from each further play. The second and fourth are checked by judgment, and there section 3 offers nothing.

None of these is a benchmark with a mechanical checker, matched budgets and a wide human lead. The nearest is the NanoGPT comparison, which is checked by program and has close budgets. It is a single task, with one person's record set against one agent run from a different starting point.

#### The list in the other direction

By this date the record also holds problems that an AI system solved and no person had. DeepMind's system resolved 9 of 353 open Erdős problems with formal proofs [Nexus26]. Epoch AI built a benchmark of 68 Erdős problems, all of them open in August 2026, and reports that "Since then, 17 of them have been solved", counting solutions by "anyone" and "whether or not AI was involved" [Epoch-Erdos]. The page does not separate solutions by AI from solutions by people, so that count adds nothing certain to this list. OpenAI's Navier–Stokes announcement is a company's own account of a system that is not public [OpenAI-NS].

None of this shows that people cannot solve those problems. It shows that "which side has solved it so far" runs in both directions, which is what one would expect if the answer is set by budgets and checkers.

#### What this record does not show

It covers only what someone has put in a benchmark. The longest tasks at which current systems succeed half the time are measured at 27 to 40 hours of skilled work, depending on the set of tasks [METR26], and people finish projects that take years. Nothing here measures those.

It is one day's reading. Two of our own predictions about it were wrong, as the part on predictions reports, and the picture behind them was about six months old. So nobody should expect this reading to hold for long in either direction.

We did not audit any of it. The benchmark groups ran their own tests. One row is a news report of what two companies said about their own systems.

"People" means something different in each row: the general public on ARC-AGI-3, recruited specialists at METR, the best of several hundred contestants in the Al Zimmermann contests, whoever wrote the solutions the organisers hold in First Proof. A gap against the best person in the world and a gap against the average tester are different claims, and the table has both.

## Methods

**The search.** We began from the limit theorems listed in an earlier literature review of the author's, which is private, and added what searches on 3 December 2026 turned up. A limit entered Table 2 if it is stated as a theorem or an argued bound, has been offered as a limit on what language models, transformers, AI systems or programs in general can do, and we could open the paper. For each one we read the statement and its hypotheses and asked two things. What object is the theorem about? And is there a published result in which the same kind of model, given something more, does what the theorem says it cannot? Table 2 lists every limit we examined. We did not read Lucas's or Penrose's own texts, and their argument and the objections to it are cited through an encyclopedia article [IEP-LP]. Gödel's 1951 lecture is quoted through Feferman's paper [Feferman06].

**The sources.** Every source was opened on 3 December 2026 and saved as text. `sources/ledger.md` gives each one's link and the exact words relied on. A script, `loop/check_quotes.py`, looks for every quoted passage of 25 characters or more in the saved texts. On its last run it found all 160. The ledger lists 42 sources, and the write-up cites 41 of them. The saved texts are not in the repository, because most are under copyright.

**The mathematics.** Every mathematical claim names a theorem in the Lean 4 project in `lean/`, built with Mathlib. The file `lean/Audit.lean` makes the build fail if a theorem rests on an unfinished proof or on an axiom beyond Lean's three standard ones. Mathlib's proof that the halting problem is undecidable is used and was not written by us. Gödel's theorems, and the published bounds on transformers, are cited and not re-proved.

**The record.** The benchmark pages were read on 3 December 2026. The leaderboard rows behind Figure 2 were taken from a saved copy of the page by `analysis/parse_arc_leaderboard.py`. Every number that is computed, and not quoted, comes from `analysis/figures.ipynb`.

**The review.** A second model, from a different developer, read each unit together with the Lean build log and the files the unit relies on. It sorted its points into wrong, needs a qualification, and wants more, and gave a score out of 100. A unit passed at 90. Every review is in `reviews/` as the reviewer wrote it, and what we changed after a failed round is in `responses/`.

## Predictions registered in advance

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

## Attempts to break it

### Who tested what

The writing model ran the search for a counterexample, wrote the proofs, and checked the quotations and the numbers with scripts. The reviewing model read every unit. No check of any claim by a person is on record, the author's included, and nobody outside the project has tested one. The table gives the reviews of the plan and of the three units the write-up was put together from. The write-up as a whole goes to the same reviewer afterwards, and those reviews are in `reviews/` under the name `paper`.

| Unit | Rounds | Scores | Points the reviewer filed as wrong |
|---|---|---|---|
| The plan | 2 | 82, 94 | 3, all in round 1 |
| Sections 1 and 2 | 2 | 84, 95 | 2, both in round 1 |
| Sections 3 and 4 | 2 | 86, 96 | 1, in round 1 |
| Every other part, this one among them | 2 | 83, 96 | 4, all in round 1 |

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
| The first review of the other parts scored 83. It found four errors. A sentence credited two papers about steps with the gain from memory. This log dated the growth of the list of allowances before the review that caused it. A sentence said the record has no task longer than a few days, against Table 5. And a theorem that proves a number of tries is enough was said to prove that the tries must grow. All four were fixed | `reviews/03-tests-and-frame-round1.md`; `responses/03-tests-and-frame-round1.md` |
| The other parts passed in their second round with a score of 96 | `reviews/03-tests-and-frame-round2.md`; commit `2df6cfc`; `milestones.json`, entry 4 |
| The write-up was put together from the three units by a script, in the order the structure sets. Every change of wording made after a unit passed is listed with its reason | `loop/assemble.py`; `loop/paper_edits.py` |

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
| One review round | `loop/review.sh chunks/<unit>.md <round> [context files]` | 2 to 21 minutes | A new review file. It needs OpenCode and a paid key, and a second run will not give the same words or the same score |

The loop is not a deterministic program. Run again from the same question, it would give a different write-up. What can be reproduced exactly are the proofs, the numbers and the figure.

## References

The exact words relied on from each source are in `sources/ledger.md`.

- **[Turing36]** A. M. Turing, *On Computable Numbers, with an Application to the Entscheidungsproblem*, Proceedings of the London Mathematical Society, received 28 May 1936. https://www.cs.virginia.edu/~robins/Turing_Paper_1936.pdf
- **[Feferman06]** S. Feferman, *Are There Absolutely Unsolvable Problems? Gödel's Dichotomy*, Philosophia Mathematica, 2006. https://math.stanford.edu/~feferman/papers/dichotomy.pdf
- **[IEP-LP]** Jason Megill, *The Lucas-Penrose Argument about Gödel's Theorem*, Internet Encyclopedia of Philosophy. https://iep.utm.edu/lp-argue/
- **[PS26]** R. Panigrahy and V. Sharan, *Limitations on Accurate, Trusted, Human-level Reasoning*, arXiv:2509.21654v2, 7 May 2026. https://arxiv.org/abs/2509.21654
- **[Merrill23]** W. Merrill and A. Sabharwal, *The Parallelism Tradeoff: Limitations of Log-Precision Transformers*, arXiv:2207.00729v4, 2023. https://arxiv.org/abs/2207.00729
- **[Merrill24]** W. Merrill and A. Sabharwal, *The Expressive Power of Transformers with Chain of Thought*, ICLR 2024. https://arxiv.org/abs/2310.07923
- **[Hahn20]** M. Hahn, *Theoretical Limitations of Self-Attention in Neural Sequence Models*, arXiv:1906.06755v2, 2020. https://arxiv.org/abs/1906.06755
- **[Hao22]** Y. Hao, D. Angluin and R. Frank, *Formal Language Recognition by Hard Attention Transformers: Perspectives from Circuit Complexity*, arXiv:2204.06618v1, 2022. https://arxiv.org/abs/2204.06618
- **[Perez21]** J. Pérez, P. Barceló and J. Marinkovic, *Attention is Turing Complete*, Journal of Machine Learning Research, 2021. https://jmlr.org/papers/volume22/20-302/20-302.pdf
- **[Schuurmans23]** D. Schuurmans, *Memory Augmented Large Language Models are Computationally Universal*, arXiv:2301.04589, 2023. https://arxiv.org/abs/2301.04589
- **[Qiao26]** Y. Qiao, L. Yu, R. Qiu and X.-S. Gao, *On the Turing Completeness of Transformers and Agents*, arXiv:2609.20335v1, 17 September 2026. https://arxiv.org/abs/2609.20335
- **[Koohestani26]** R. Koohestani, Z. Li, A. Podkopaev and M. Izadi, *Are Agents Probabilistic Automata? A Trace-Based, Memory-Constrained Theory of Agentic AI*, arXiv:2510.23487v2, 30 January 2026. https://arxiv.org/abs/2510.23487
- **[Kajitsuka24]** T. Kajitsuka and I. Sato, *Are Transformers with One Layer Self-Attention Using Low-Rank Weight Matrices Universal Approximators?*, arXiv:2307.14023v3, 2024. https://arxiv.org/abs/2307.14023
- **[Rogaway07]** P. Rogaway, *Formalizing Human Ignorance: Collision-Resistant Hashing without the Keys*, author's copy dated 31 January 2007. https://web.cs.ucdavis.edu/~rogaway/papers/ignorance.pdf
- **[Xu24]** Z. Xu, S. Jain and M. Kankanhalli, *Hallucination is Inevitable: An Innate Limitation of Large Language Models*, arXiv:2401.11817v2, 2025. https://arxiv.org/abs/2401.11817
- **[Kalai24]** A. T. Kalai and S. S. Vempala, *Calibrated Language Models Must Hallucinate*, arXiv:2311.14648v3, 2024. https://arxiv.org/abs/2311.14648
- **[Abbe24]** E. Abbe, S. Bengio, A. Lotfi, C. Sandon and O. Saremi, *How Far Can Transformers Reason? The Globality Barrier and Inductive Scratchpad*, arXiv:2406.06467v3, 2024. https://arxiv.org/abs/2406.06467
- **[Chen24]** L. Chen, B. Peng and H. Wu, *Theoretical limitations of multi-layer Transformer*, arXiv:2412.02975v1, 2024. https://arxiv.org/abs/2412.02975
- **[Sikka25]** V. Sikka and V. Sikka, *Hallucination Stations: On Some Basic Limitations of Transformer-Based Language Models*, arXiv:2507.07505, 2025. https://arxiv.org/abs/2507.07505
- **[Shojaee25]** P. Shojaee and others, *The Illusion of Thinking: Understanding the Strengths and Limitations of Reasoning Models via the Lens of Problem Complexity*, arXiv:2506.06941v3, 2025. https://arxiv.org/abs/2506.06941
- **[Lawsen25]** A. Lawsen, *The Illusion of the Illusion of Thinking: A Comment on Shojaee et al. (2025)*, arXiv:2506.09250v2, 2025. https://arxiv.org/abs/2506.09250
- **[Orseau18]** L. Orseau, L. Lelis, T. Lattimore and T. Weber, *Single-Agent Policy Tree Search With Guarantees*, NeurIPS 2018. https://arxiv.org/abs/1811.10928
- **[Brown24]** B. Brown and others, *Large Language Monkeys: Scaling Inference Compute with Repeated Sampling*, arXiv:2407.21787v3, 2024. https://arxiv.org/abs/2407.21787
- **[Nexus26]** G. Tsoukalas and others (Google DeepMind), *Advancing Mathematics Research with AI-Driven Formal Proof Search*, arXiv:2605.22763v2, 9 June 2026. The system is called AlphaProof Nexus. https://arxiv.org/abs/2605.22763
- **[Zhao26]** Z. Zhao, X. Guo, J. Zhang, Y. Zhang and Y. Chen, *Harnessing LLMs as Agents: What Does It Cost?*, arXiv:2610.02488, 2026. https://arxiv.org/abs/2610.02488
- **[Li26]** J. Li and others, *The Ineliminable Anchor: Human Judgment as a Structural Requirement of Autonomous Artificial Intelligence Systems*, arXiv:2610.41682v1, 30 October 2026. https://arxiv.org/abs/2610.41682
- **[ARC3-paper]** ARC Prize Foundation, *ARC-AGI-3: A New Challenge for Frontier Agentic Intelligence*, arXiv:2603.24621v2, 17 April 2026. https://arxiv.org/abs/2603.24621
- **[ARC-LB]** ARC Prize leaderboard. https://arcprize.org/leaderboard Read 3 December 2026.
- **[ARC-Astra]** G. Kamradt, *OpenAI's GPT-6 Astra on ARC-AGI-3*, ARC Prize blog, 3 September 2026. https://arcprize.org/blog/astra
- **[Epoch-ARC3]** Epoch AI, review of ARC-AGI-3, dated 30 October 2026. https://epoch.ai/benchmarks/arc-agi-3/review
- **[METR26]** METR, *AI R&D-relevant model capabilities are improving rapidly and are getting harder to measure*, 20 November 2026. https://metr.org/blog/2026-11-20-q4-2026-capability-update/
- **[METR-TH]** METR, *Task-Completion Time Horizons of Frontier AI Models*. https://metr.org/time-horizons/ Read 3 December 2026.
- **[FP2]** M. Abouzaid and others, *First Proof Second Batch*, arXiv:2606.18119v1, 16 June 2026. https://arxiv.org/abs/2606.18119
- **[FP3]** First Proof, press release on the third batch, 14 October 2026. https://1stproof.org/third-batch-press-release.html
- **[Epoch-Erdos]** Epoch AI, FrontierMath Erdős benchmark page. https://epoch.ai/benchmarks/frontiermath-erdos Read 3 December 2026.
- **[Epoch-EBR]** Epoch AI, EBR-bench page. https://epoch.ai/benchmarks/ebr-bench Read 3 December 2026.
- **[ClockBench]** ClockBench page. https://clockbench.ai/ Read 3 December 2026.
- **[IMO26]** AFP, *AI catches up with humans to score 100% at top maths contest*, The Star, 23 July 2026. https://www.thestar.com.my/tech/tech-news/2026/07/23/ai-catches-up-with-humans-to-score-100-at-top-maths-contest
- **[OpenAI-NS]** OpenAI, announcement of a Navier–Stokes result, 8 September 2026. https://openai.com/index/navier-stokes-solution/
- **[NPR-NS]** NPR, *Mathematicians learn little from AI completing unsolved problem*, 22 September 2026. https://www.npr.org/2026/09/22/nx-s1-5968588/openai-navier-stokes-problem-mathematicians-learn-little
- **[Kassis26]** T. Kassis and others, *Scientific Agent Skills: A Library of Procedural Knowledge for Research Agents*, arXiv:2609.00065, 2026. https://arxiv.org/abs/2609.00065
