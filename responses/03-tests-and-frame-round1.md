# Response to the first review of the parts before and after the finding

The first review scored the chunk 83. It found four errors and asked for four qualifications. All eight were accepted and nothing was declined. The four optional points were taken up as well.

## Errors

1. **The part on what the write-up explains credited [Merrill24] and [Chen24] with the change from one pass to a loop with memory.** Both papers are about intermediate steps. The paragraph now keeps the two changes apart, as section 2 does. For steps it cites [Chen24], which proves a limit for one pass and an advantage for writing intermediate steps in the same paper, and [Merrill24], which measures how much such steps add. For memory it cites [Qiao26], which proves in one paper that a fixed transformer cannot memorise certain Turing machines and that an agent built on one can.

2. **The decision log put the growth from two allowances to four before the plan's first review, and gave the wrong record for it.** The list grew in answer to that review, which found that claim 2 named only a loop with memory though [Abbe24] and [Kalai24] were already in the ledger. The separate row is gone. The row for the plan's first review now says what the three errors were and that the list of allowances grew in answer to them, with the review, the response and commit `c374e2d` as its records.

3. **"Tasks that take a person more than a few days are not in it" contradicted Table 5**, which has three-month contests and a 60-hour record. The sentence now says that the longest tasks in the record are those contests, where a dedicated participant spends an estimated 90 to 180 hours, and that projects taking a person years are not in it.

4. **The text said `prob_checked_chain_ge_of_tries` proves that tries per step have to grow like the logarithm of the length.** The theorem proves that this many are enough. The paragraph now says that the reviewer of the plan pointed out the growth, and that we proved the sufficient number. Claim 4 in the claims table now says "a number of tries per step that grows like the logarithm of n is enough".

## Qualifications

1. The paragraph on [Xu24] now ends "unless people can do what no program can".
2. The paragraph on close budgets now gives the contests' budgets in full: 48 hours for a model, an estimated 90 to 180 for a dedicated participant, and 97 to 413 people searching at once. Its last sentence now says that a reading by budget does not explain the NanoGPT gap, and that section 3 allows the person a higher chance per attempt without saying what sets it.
3. The byline, the abstract and the part on who tested what now say the same thing in the same words: no check by a person is on record. The abstract's last sentence now says that what either side reaches is set by its chance per attempt and its budget of attempts.
4. Claim 4's evidence now lists [OpenAI-NS], and its status says "three published reports and one company's announcement". Its last sentence now says "and independent steps".

## Optional points

- [PS26] is now said to "speak of" the quoted clause, since the ledger does not record where in the paper it stands. The limit our prediction got wrong is named as kind (b) in the predictions file.
- "Nothing else on the list" is replaced by what it meant: the ways of picking a sample that [Brown24] tried without a checker, majority voting and reward models.
- The paragraph on reading the record selectively now points to the part on predictions for the reasons the NanoGPT comparison is not counted toward B1.
- The reproduction part now says that saving a source that is a PDF needs `pdftotext`.

## A change to the reviewer's instructions

`loop/reviewer-prompt.md` has two new notes. One asks the reviewer to work from the files it is given before opening others, because each tool call sends the whole message again and the reviews are paid for from a small fixed credit. The other says what to check in the assembled write-up. Neither changes how a chunk is scored.
