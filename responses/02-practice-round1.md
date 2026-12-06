# Response to the first review of sections 3 and 4

The first review scored the chunk 86. It found one error and asked for seven qualifications. All eight were accepted and nothing was declined. The three optional points were taken up as well.

## Error

1. **Section 3 said that a model's attempts "come from the same weights and are correlated".** That is wrong for fresh samples on one problem. With the weights fixed, such samples are independent draws with the same chance, as flips of one biased coin are. What the shared weights fix is the chance itself. The paragraph now says so, and says when independence does fail: when attempts share context or earlier steps, and when answers are not sampled afresh. The reviewer's second point, that a benchmark pools problems whose chances differ, is now a theorem. `pooled_coverage_le` proves that the share of problems solved is at most what the formula for one problem gives for the average chance. The notebook has an example in section 2: half the problems at 2 in 100 and half at zero give 43% solved with a hundred attempts each, where the formula for the average says 63%. The Lean build now checks 53 declarations.

## Qualifications

1. The contests' budgets are now stated in full: 48 hours for a model, against 90 to 180 hours for a dedicated participant, which is 1.9 to 3.8 times as much, and a field of 97 to 413 participants searching at once.
2. The game: the text no longer says the gap is in "how many tries are needed" or that models "needed more plays to learn". It says what the sources report, that one model gained about three objectives over its playthroughs and another barely learned, while people learned much more in fewer.
3. The ARC-AGI-3 row of Table 5 now says the answer is checked by program, with the score set against a human baseline of actions used.
4. The METR row now quotes the figure with its subset: "up to 27 hours on the verifiable subset of our TH2 tasks".
5. The paragraph on problems an AI system solved first now says that the Epoch AI page does not separate solutions by AI from solutions by people, so its count adds nothing certain to that list.
6. The paragraph on long tasks now says the m tries at each step are independent, and introduces ε as a chance of failure above zero, for a task of at least one step, before using it.
7. The First Proof case in section 3 now says it is looser than the two before it: the release does not say the harness checked its work with a proof checker, and the answers were graded by referees.

## Optional points

- The sentence on the Navier–Stokes announcement in section 3 now says that it reports "a Lean formalization".
- Figure 2 was redrawn. Each line now takes the best score on each date before stepping, so two models with one date no longer draw a vertical line, and both labels sit above their lines.
- The row for prediction A1 now says which kind was worded too narrowly: the kind about a model denied an allowance, kind (b) in the predictions file.

## Changes made before the review that the plan did not have

These were in the chunk the reviewer read. They are listed because they change what the write-up says.

- Prediction B5 is reported as held on METR's point estimates only. The 95% interval METR gives for the pooled figure starts at 13 hours, so the prediction's mark of 24 hours lies inside it.
- The two NanoGPT speedups are measured from different starting records, and the table and the note on B1 say so. With close budgets on both sides, that comparison is the one case the reading by budget does not cover.
- A sentence that said trying candidates in order "does at least as well" as independent sampling was removed. It is false for a fixed number of tries.
- The ledger grew from 153 checked passages to 160, with a new source for METR's definition of a time horizon.
