# Response to the first review of sections 1 and 2

The first review scored the chunk 84. It found two errors and asked for six qualifications. All eight were accepted and nothing was declined. The three optional points were taken up as well.

## Errors

1. **Figure 1, fourth row, said that a limit which binds every program "gives each solver a problem of its own".** That is true of the Gödel form and false of Turing's theorem, where deciding halting is one problem that every program fails. It also left out [PS26]. The row now says that such a limit binds every program, or every solver that is accurate and trusted, and then binds a person too unless people can do what no program can. The sentence under Table 2 now says what was not found in the same terms: no problem that a person with paper has been proved to solve and that every model in a loop fails. It adds that halting is one problem every such model fails, and that nothing proves a person with paper can solve it. The paragraph about blind spots now speaks of that one theorem only.

2. **The sentence on the two ARC-AGI-3 harnesses cited [Epoch-ARC3] for what the second harness keeps, and said it "keeps both".** [Epoch-ARC3] describes only what the Standard harness discards. The sentence now cites it for that, and quotes [ARC-Astra] for the other harness, which "preserves opaque reasoning state between requests and uses compaction for longer conversations". The draft of section 4 had the same loose wording in one place and was corrected to match.

## Qualifications

1. The paragraph on who counts as a solver for `sound_listable_solver_misses` now states the condition that every halting claim the solver makes is true, for a proof system, a model in a loop and a person alike. It says that a solver which fails the condition has already asserted a falsehood.
2. Whiteley's sentence: Lucas is now "the one person who cannot consistently assert it".
3. [Chen24]: the table row now quotes the bound in full, with the dimension growing in the length of the input, "over an input of n tokens". The later sentence no longer says the limit and its removal concern the same task. It quotes the paper's own words, "a provable advantage of chain-of-thought".
4. The definition of the second kind of limit now covers [PS26]: the proof needs only that a program can carry the solver out, or in one case that others assume it is accurate.
5. Figure 1, first row, and the paragraph under it now say the network is sized to fit the finite list.
6. The [Hahn20] row now says that polynomially many steps cover hierarchical structure as well, and points to the third row.

## Optional points

- Terms are now explained where they first appear: parity, universal Turing machine, harness, AC0, threshold circuits, globality and calibrated. The ledger has the two source sentences behind the last two ([Abbe24], [Kalai24]).
- The two counters start at zero, so the first marks can be traced by hand.
- The Gödel row of Table 2 now says the claims are about halting.

## Changes the reviewer did not ask for

- Figure 1, third row, now states Turing's assumption about states of mind as a condition, as the paragraph below it already did.
- "The four lines above", for the argument in [PS26], is now "the short one above".
- Three sentences that only announced what came next were removed or joined to the sentence they introduced.
- The ledger grew from 143 checked passages to 153.
