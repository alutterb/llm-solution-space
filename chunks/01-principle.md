# In principle: the answer under each reading, and the limits that have been proved

This chunk holds sections 1 and 2 of the write-up. Section 1 fixes what the four words mean and gives the answer under each reading. Section 2 goes through the limits that have been proved and asks what each one restricts.

## 1. What the four words mean, and the answer under each reading

### Two one-line answers

The question is whether there are problems that humans can solve but LLMs cannot. Our difficulty is that it can be answered in one line, in either direction.

The line that says no: take any single question a person has answered correctly. A model whose weights store that answer returns it. So some LLM answers it too.

The line that says yes: a model reads a bounded window of text and has nowhere else to write. A person with paper can keep counting past any bound. So there is a counting task on which the person stays right for as long as you like, and the model at some point goes wrong.

Both lines are correct, and both are proved below. They disagree because they give "LLM" two different meanings. So we fix the meanings first, then give the answer under each.

### The four words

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

### Figure 1: the answer under each reading

Each row asks the same question, "is there a problem the person can solve and the LLM cannot?", under one pairing of readings.

| Reading of "LLM" | Reading of "human" | Answer | Why | What it rests on |
|---|---|---|---|---|
| Any setting of the weights | Any | **No**, for a single instance that has an answer and for any finite list of instances. The argument stops at a family | A network large enough for the list can store its answers | Lean: `some_model_solves_iff`. A transformer can memorise a finite set [Kajitsuka24] |
| L1, the bare model | H2, a person with paper | **Yes** | The model has finitely many configurations and a fixed rule, so its output must fall into a cycle. The person can count without bound | Lean: `window_model_repeats`, `finite_state_cannot_mark_squares`, `counter_marks_squares` |
| L1, the bare model | H1, a person without paper | **No theorem we found, either way** | If a person's states of mind are finitely many, as Turing assumed, both have finitely many configurations, and the theorem that limits one limits the other | The same Lean theorems, and Turing's assumption about states of mind [Turing36] |
| L2, the model in a loop with memory | H2, a person with paper | **No theorem we found gives one problem the person solves and every such model fails** | Each proved limit we examined is of one of three sorts. It is about a model denied steps, memory or a tool, which L2 has. Or it is about one way of training, which no reading here fixes. Or it binds every program, or every solver that is accurate and trusted, and then it binds a person too unless people can do what no program can | Section 2 |
| L3, a real system and budget | H3, real people and budget | **A dated list**, short on 3 December 2026 among benchmarked problems with a mechanical checker | With a checker, reach is set by budget. The record changes by the month | Sections 3 and 4 |

The first two rows are the two one-line answers. Each comes from one reading of "LLM", and the rest of this section proves them. The last two rows are where the question is still open in any useful sense, and sections 2 to 4 are about them.

### Why "any setting of the weights" makes the answer no

Suppose "an LLM" may be any model at all. A model, at its barest, is a function from problems to answers. Then the statement "some model answers problem p correctly" says exactly that p has a right answer, because the model that returns that answer is one of the models. In Lean this is `some_model_solves_iff`, and its proof is one line.

Nothing in that proof uses what the function is made of. For a finite list of problems the function can be a real network, sized to fit the list: one-layer transformers "have a memorization capacity for finite samples" [Kajitsuka24].

For a family the argument stops. `lookup_table_solves_all` does give one function that is right on every problem with a right answer, but that function is arbitrary, and no finite set of weights need compute it. For a model with a fixed window the failure can be proved outright: `window_misses_parity` says that no function of the last N bits, and so no setting of the weights of a model that sees only those, gets the parity of every input right. The parity of a string of bits is whether it holds an odd or an even number of ones. So the one-line no covers every single instance and every finite benchmark, and it does not cover a family.

Cryptographers met the same trap. One would like to call a hash function collision-resistant when no efficient program outputs two inputs with the same hash. But such inputs exist, so "there is always a simple and compact algorithm that outputs a collision: the algorithm that has one “hardwired in.”" [Rogaway07] The definition fails for the same reason our question does. It asks whether a solver exists, when what matters is whether anyone can build it without already holding the answer.

This tells us how the question has to be asked. The one-line no comes from naming the problem first and then choosing the model. So the model has to be fixed before the problem is posed, or the problem has to be a family, or we have to count what the solver was given. A benchmark whose problems and answers are public runs into the same trap once models have been trained on them, which is why several of the tests in section 4 keep their problems or their solutions private.

### Why a bounded window makes the answer yes

Take the bare model, L1, choosing each token by a fixed rule. At any moment the only thing that decides what it does next is its window, the last N tokens. If the vocabulary has V tokens, there are V^N possible windows and no more. The model's next window is fixed by its present one. So within V^N steps it must come back to a window it has already been in, and from then on it repeats the same stretch of output forever.

In Lean, `finite_configurations_repeat` proves this for any deterministic process with K configurations: the steps before the repeating stretch, plus the length of the stretch, number at most K. `window_model_repeats` is the same statement for a model that reads its last N tokens, with K = V^N.

Now pick a task whose right answer never settles into a cycle. The simplest we know is to mark the perfect squares: for n = 0, 1, 2, 3 and so on, write 1 if n is a perfect square and 0 if not. The answer begins 1, 1, 0, 0, 1, 0, 0, 0, 0, 1. As a problem in our sense it is a family, with one instance for each n: are the first n marks right? The gap between one square and the next keeps growing, so no repeating stretch can match the answer for long: add any fixed period to a large enough square and you land strictly between that square and the next one. That is `squares_not_eventuallyPeriodic`. Put the two facts together and no deterministic process with finitely many configurations marks exactly the perfect squares (`finite_state_cannot_mark_squares`), the bare model included (`window_model_cannot_mark_squares`).

A person with paper does it with two numbers. Keep k, the square root reached so far, and r, how far past k × k the count has gone. Start both at zero. At each step, if r is less than 2k, add one to r. Otherwise add one to k and set r back to zero. Write 1 whenever r is zero. `counter_marks_squares` proves that this rule marks exactly the perfect squares.

Look at what the person used. The rule has two branches and never changes. What grows is the two numbers on the paper. So the yes in this row has nothing to do with insight. Give a model that can follow a two-branch rule a place to keep two growing numbers, and it can run the same rule. That is reading L2, and it is why this row's answer does not carry over to the next one. Schuurmans made the general point. On one side, "Any deterministic language model that conditions on strings of bounded length is equivalent to a finite automaton, hence computationally limited." On the other, "an existing large language model, Flan-U-PaLM 540B, can be combined with an associative read-write memory to exactly simulate the execution of a universal Turing machine" [Schuurmans23]. A universal Turing machine is a single machine that can carry out any program.

The same theorem cuts the other way. If a person's states of mind are finitely many, as Turing assumed, and each state of mind fixes the next, then a person without paper is also a process with finitely many configurations, and cannot mark the squares forever either. So the bare model against a person without paper is a contest between two finite machines, and no theorem says which one runs out first.

It is a result of principle. For a vocabulary of 100,000 tokens and a window of 1,000,000, the number V^N has about five million digits (`analysis/figures.ipynb`, section 1). The cycle is guaranteed, and no experiment will ever run long enough to meet it. What the theorem shows is the kind of limit a bounded window is: a limit on memory, which memory lifts.

It covers a model that picks its next token by a fixed rule. It also covers a model whose "random" choices come from a pseudo-random generator, because the generator's state can be counted as part of the configuration, which makes K larger and leaves it finite. It does not cover a model fed true randomness, and we do not claim the result there.

A bounded window does bite in practice in a plainer way, when the input is longer than the window or the surrounding program trims what the model sees. `window_misses_parity` is the simplest case: a reader that sees only the last N bits gives the wrong parity for some input of N + 1 bits. `one_bit_reader_computes_parity` proves the remedy: a reader that carries one bit forward gets every input right. Section 4 shows something close to this on a current benchmark. A harness is the program around a model that hands it the task and decides what it keeps between steps. Under a harness that discards the model's reasoning after every action and trims its history [Epoch-ARC3], the same models score far lower than under one that "preserves opaque reasoning state between requests and uses compaction for longer conversations" [ARC-Astra].

## 2. The limits that have been proved, and what each one restricts

Section 1 left one question of principle. Take a model run in a loop, with memory it can write to, tools, and as many steps as it needs (reading L2), and a person with paper (reading H2). Is there a theorem that gives a problem the person can solve and no such model can?

The literature seems to offer many. There are papers proving that transformers cannot recognise simple languages, that LLMs must hallucinate, that an accurate AI system cannot reason at a human level. Our difficulty was that the theorems are about different objects, and the object is easy to lose in the headline. So we asked the same thing of each one: what, exactly, does it restrict?

In every case we examined, the answer was one of two things. Some theorems are about a model that is denied something it could be given. We call the thing an allowance, and four of them turn up: steps the model may take before it answers, memory it can write to and read back, a tool such as a way to look a fact up, and a different way of training. By the last we mean a different procedure or objective, such as showing the model intermediate steps. We do not mean writing the answers into the weights, which is the reading section 1 set aside. Such a theorem no longer applies once the allowance is given back. The other theorems have proofs that use nothing about what the solver is made of. They need only that a program can carry it out, or in one case that others assume it is accurate. They bind a person in the same position too, unless a person can do what no program can.

### Table 2: every limit we examined

| Limit | What it says | What it restricts | What lifts it, or who else it binds |
|---|---|---|---|
| [Hahn20] | Self-attention "cannot model periodic finite-state languages, nor hierarchical structure, unless the number of layers or heads increases with input length" | One pass through a transformer of fixed size | Steps. A number of intermediate steps in proportion to the input "adds a clear new ability (under standard complexity conjectures): recognizing all regular languages" [Merrill24], and the finite-state languages are the regular ones. Polynomially many steps cover hierarchical structure as well (third row) |
| [Hao22] | Two kinds of hard-attention transformer "can only recognize formal languages in the complexity class AC0". AC0 is the class of problems solved by circuits of AND, OR and NOT gates whose depth stays fixed however long the input is | One pass | Steps. A hard-attention transformer that may go on generating "is Turing complete", if its numbers have unlimited precision [Perez21] |
| [Merrill23] | Transformers of logarithmic precision "can be simulated by constant-depth logspace-uniform threshold circuits", which are again circuits of fixed depth, with gates that fire when enough of their inputs are on | One pass | Steps. With polynomially many intermediate steps a closely related model recognises "exactly the class of polynomial-time solvable problems" [Merrill24] |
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

### The first kind: an allowance

The first four rows are about a model that must answer at once. Merrill and Sabharwal describe that setting as transformers "that answer immediately after reading their input" [Merrill24]. The fifth row counts the operations in one response of bounded length, and it gives way to the same allowance. A transformer of fixed depth does a fixed number of rounds of computation however long the input is, and some problems need more rounds as the input grows. For the simplified models of [Hahn20] and [Hao22], and for the composition task of [Chen24], that is proved outright. For [Merrill23] the examples rest on an unproved conjecture of complexity theory: if some problems solvable in polynomial time cannot be solved in logarithmic space, "then transformers cannot even accurately solve linear equalities".

Give the model steps and the picture changes. A model that writes intermediate tokens and reads them back is doing more rounds of computation, one per token. Merrill and Sabharwal ask whether this adds power and "show that the answer is yes, but the amount of increase depends crucially on the amount of intermediate generation". With polynomially many steps, their model of a transformer recognises exactly the problems solvable in polynomial time [Merrill24]. Chen, Peng and Wu prove a limit for one pass and, in the same paper, "a provable advantage of chain-of-thought" [Chen24].

Steps still happen inside the window, and section 1 showed what a bounded window costs. A second allowance removes that cost. Schuurmans connected an existing language model to an external memory and showed that it could then simulate a universal Turing machine, and that "it does not require any modification of the language model weights" [Schuurmans23]. Qiao and co-authors prove both halves in one paper: "a single fixed finite precision transformer cannot memorize certain Turing machines with inputs of arbitrary length", and "for any Turing machine T, there exists an agent that can memorize T and is computationally the same as T" [Qiao26]. Koohestani and co-authors sort agents by the memory they are given. With bounded memory, the set of action sequences an agent can produce is regular, which means a finite automaton could produce it. With "unbounded read/write memory" that set falls in the widest class there is for programs, the recursively enumerable sets [Koohestani26]. Our own small case of this is in section 1: no deterministic process with finitely many configurations marks the perfect squares, and a fixed rule with two counters does (`finite_state_cannot_mark_squares`, `counter_marks_squares`).

Two conditions sit under the word "universal". The loop gives nothing to a model that cannot follow a table of rules. Schuurmans showed that one existing model can, and with a code interpreter as a tool the interpreter does the computing and the model only has to write the program. The second condition is an idealisation, and it is the same one as the person's unlimited paper: no real system has unbounded memory. What the results show is that a model in a loop, like a person with paper, reaches everything a program can compute. Whether the person reaches further is the subject of the rest of this section.

The last two rows of this kind are lifted by other allowances. Abbe and co-authors show that a transformer trained from scratch on questions and answers alone does not learn certain targets efficiently, and that training which shows the intermediate steps does [Abbe24]. That is a limit on one recipe for training. It does not bound what a trained model can do.

Kalai and Vempala show that a language model which meets a calibration condition will sometimes state falsehoods about facts its training data does not settle [Kalai24]. The bound is statistical, and they say it has "nothing to do with the transformer LM architecture". It would hold for any generator that met the same condition from the same data. They also say what lifts it. Further training can lower the rate, through "procedures that reduce hallucination rates at the cost of reducing calibration as well". A lookup can too: the analysis "justifies the mitigation of consulting a fact database at generation time".

So none of the limits of the first kind reaches L2. Each is about a model that was denied steps, memory, a tool or a kind of training.

### The second kind: every program

Once a solver can carry out any program, the limits left on our list are the limits of programs. The oldest is Turing's: no program decides, for every program, whether it halts. Mathlib proves this (`ComputablePred.halting_problem`), and we use that proof without having written it.

The form that matters for our question is this. Call a solver anything that makes claims of the kind "this program never halts". Suppose every such claim it makes is true, and suppose a program could list its claims one after another. Then some program never halts and the solver never says so. This is `sound_listable_solver_misses`. It makes sense for a simple reason. If the solver did claim every program that never halts, we could decide halting: run the program and the list side by side, and wait for the program to stop or for its name to appear. Turing's theorem says we cannot.

This is the form of Gödel's first incompleteness theorem that follows from Turing's work. Gödel's own version says that "if a formal system (in which we can prove a suitable amount of number theory) is consistent, the Gödel sentence is true but unprovable in the system" [IEP-LP]. We cite it and do not re-prove it.

Who is such a solver? A formal proof system is one, if everything it proves about halting is true. A model in a loop is one on the same condition: it is a program, so a program can list what it asserts. A person is one if a program could list everything that person would ever assert, and all of it is true. A solver that fails the condition about truth has already asserted a falsehood. So the theorem binds people and machines alike, unless human reasoning cannot be carried out by any program.

The program a solver misses depends on the solver, and a different solver may well name it. So this theorem gives each solver a blind spot of its own. It does not give one program that every machine misses and a person names. This is the reverse of the one-line no in section 1. There the problem was named first and a model was chosen to fit it. Here the solver is named first and a problem is built against it. Neither order says anything about people against machines, because the first works for any answer a person has given, and the second works against a person as well.

To get one problem that every program fails, take the whole family: decide, for every program, whether it halts. No program does that. Whether a person with paper can is the open question, and Gödel saw exactly this fork. In 1951 he stated the consequence of his theorem as a choice between two alternatives: "Either mathematics is incompletable in this sense, that its evident axioms can never be comprised in a finite rule, that is to say, the human mind (even within the realm of pure mathematics) infinitely surpasses the powers of any finite machine, or else there exist absolutely unsolvable diophantine problems of the type specified." [Feferman06] He believed the first alternative and claimed only the choice: "he stated his conclusion from the second incompleteness theorem only as a disjunction, despite his personal conviction that mind is not equivalent to a finite machine" [Feferman06]. Under the first alternative, people beat every machine. Under the second, some problems are beyond people too, and the theorem does not say which of the two holds.

### Why the argument from Gödel does not separate people from machines

Lucas, and later Penrose, tried to get the first alternative out of the theorem. In the words of a standard summary, "The argument claims that Gödel's first incompleteness theorem shows that the human mind is not a Turing machine, that is, a computer." [IEP-LP] Suppose someone says the mind is a machine with specification S. Then "Lucas then refutes this thesis by producing S's Gödel sentence, which we can see is true, but the Turing machine cannot." [IEP-LP]

The step the objections go for is "which we can see is true". The theorem gives the truth of the sentence on a condition, that the system is consistent. So to see that the sentence is true, the person must know the system is consistent. If the system in question is the person's own reasoning, the person must know that their own reasoning is consistent, and the objection is that "we cannot establish our own consistency, whether we are consistent or not" [IEP-LP]. A machine is in the same position about itself.

Whiteley made the symmetry concrete with one sentence: "Lucas cannot consistently assert this formula." [IEP-LP] The sentence is true, because if Lucas asserts it he contradicts himself. So Lucas is the one person who cannot consistently assert it, and everyone else can. That is the situation Lucas said only machines were in.

The Lean theorem `diagonal_wrong_or_silent` is this step with everything else stripped away. Suppose each solver s has a statement d(s) that is true exactly when s does not assert it. Then every solver either asserts something false or leaves something true unasserted. `sound_solver_silent` adds that a solver which asserts only truths leaves its own d(s), which is true, unasserted. The proof takes two cases and never asks what a solver is, so people and machines enter it as the same kind of thing.

What the Lean theorem does not do is build the statement d(s). For a formal system that is Gödel's construction, and for a person it is a sentence like Whiteley's. We cite both and prove neither.

The author's remark that Gödel's theorem is directly analogous to LLMs fits this theorem well. It leaves a solver two ways out: say something false, or stay silent about something true. A proof system built never to prove a falsehood takes the second way, and that is incompleteness. A language model that always answers takes the first way, and that is what Xu and co-authors prove under the name of hallucination. Their proof uses the same method ("we will use the diagonalization argument in our proof"), and they note the other way out in so many words: "If an LLM never answers, then it will never hallucinate." [Xu24] These are the two branches of one argument, and a person is offered the same two.

### The closest call

One recent theorem reads at first like the counterexample we were looking for. Panigrahy and Sharan prove: "If an AI system is accurate and trusted by some set of individuals H, then it cannot be a human-level reasoning system." [PS26] They add that for such a system "there are task instances which are easily and provably solvable by a human but not by the system".

In the proof, a system is accurate "if it does not make any false claims", and trusted by a group if each member "has the assumption that the system is accurate". The authors write a program that asks the system about that very program and then does the opposite of what the system says: "If A outputs that Gödel program is well-behaved, then the program enters an infinite loop." A program is well-behaved "if it terminates on every input". So an accurate system can never say this one is well-behaved, because saying so would make it false. But then the program stops at once, so it is well-behaved. The people who trust the system can prove that, because their proof is allowed to start from "the system is accurate".

Does this hand us what the question asks for? It gives one instance for each accurate system, built from that system's own code. The system cannot settle it. Anyone else who takes the system's accuracy as given can, and the argument they need is the short one above. It is our reading that another program could run that argument as well as a person can, so the instance separates one system from everyone who trusts it, and does not separate machines from people. The people's answer is also right only if their assumption is. For a system that sometimes makes a false claim, the theorem says nothing.

Put a person in the system's place and the same thing happens. Ask them a question about their own answer, as Whiteley did. Anyone who assumes the person is accurate can settle it, and the person cannot. The authors point the same way. Their goal "is distinct from that of Penrose and Lucas, and we do not aim to show a separation between any AI system and human reasoning", and they note the standard objection to Penrose and Lucas, "that humans also cannot be certain that their own reasoning process is sound" [PS26].

So the theorem is a limit on any solver that is both accurate and assumed to be accurate, and we count it with the second kind.

### What this section does and does not show

It shows that the search found no theorem giving one problem that a person with paper solves and every model in a loop with memory fails. The two best-known routes to one, single-pass bounds and Gödel's theorem, stop short for reasons that can be stated exactly. The first is about a model denied steps. The second binds a person as it binds a program, unless people can do what no program can.

It does not show that people and such models are equal. Equality needs the assumption that human reasoning can be carried out by a program, which is the denial of Gödel's first alternative. It is unproved, and nothing here adds to the case for it.

It also says nothing yet about cost. A model that can in principle carry out any program may need more steps than anyone can pay for. That is the subject of the next section.
